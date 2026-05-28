Module: F:\DOS\MICROWEB\dev\src\Interface.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Interface_TEXT BYTE USE16 00003FAA bytes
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
002A    C6 84 26 02 00            MOV         byte ptr 0x226[SI],0x00 
002F    C7 84 28 02 00 00         MOV         word ptr 0x228[SI],0x0000 
0035    C7 84 2A 02 00 00         MOV         word ptr 0x22a[SI],0x0000 
003B    C7 84 2C 02 00 00         MOV         word ptr 0x22c[SI],0x0000 
0041    8D 9C 2E 02               LEA         BX,0x22e[SI] 
0045    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
004A    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
004D    89 47 04                  MOV         word ptr 0x4[BX],AX 
0050    89 47 02                  MOV         word ptr 0x2[BX],AX 
0053    89 07                     MOV         word ptr [BX],AX 
0055    C7 84 36 02 00 00         MOV         word ptr 0x236[SI],0x0000 
005B    C7 84 38 02 00 00         MOV         word ptr 0x238[SI],0x0000 
0061    C7 84 3A 02 00 00         MOV         word ptr 0x23a[SI],0x0000 
0067    C6 84 3C 02 00            MOV         byte ptr 0x23c[SI],0x00 
006C    C7 84 1C 02 00 00         MOV         word ptr 0x21c[SI],0x0000 
0072    C7 84 1E 02 00 00         MOV         word ptr 0x21e[SI],0x0000 
0078    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
007E    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
0084    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
008A    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
0090    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
0096    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
009C    C7 84 54 02 00 00         MOV         word ptr 0x254[SI],0x0000 
00A2    C7 84 56 02 00 00         MOV         word ptr 0x256[SI],0x0000 
00A8    C7 84 58 02 00 00         MOV         word ptr 0x258[SI],0x0000 
00AE    C7 84 5A 02 00 00         MOV         word ptr 0x25a[SI],0x0000 
00B4    C7 84 5C 02 00 00         MOV         word ptr 0x25c[SI],0x0000 
00BA    C7 84 5E 02 00 00         MOV         word ptr 0x25e[SI],0x0000 
00C0    C7 84 60 02 00 00         MOV         word ptr 0x260[SI],0x0000 
00C6    C7 84 62 02 00 00         MOV         word ptr 0x262[SI],0x0000 
00CC    C7 04 00 00               MOV         word ptr [SI],0x0000 
00D0    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
00D5    C7 84 64 02 00 00         MOV         word ptr 0x264[SI],0x0000 
00DB    C7 84 66 02 00 00         MOV         word ptr 0x266[SI],0x0000 
00E1    C7 84 68 02 00 00         MOV         word ptr 0x268[SI],0x0000 
00E7    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
00ED    C7 84 6C 02 00 00         MOV         word ptr 0x26c[SI],0x0000 
00F3    C7 84 6E 02 00 00         MOV         word ptr 0x26e[SI],0x0000 
00F9    C7 84 70 02 00 00         MOV         word ptr 0x270[SI],0x0000 
00FF    8D 9C 04 02               LEA         BX,0x204[SI] 
0103    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0108    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
010B    89 47 04                  MOV         word ptr 0x4[BX],AX 
010E    89 47 02                  MOV         word ptr 0x2[BX],AX 
0111    89 07                     MOV         word ptr [BX],AX 
0113    C6 84 72 02 00            MOV         byte ptr 0x272[SI],0x00 
0118    89 F0                     MOV         AX,SI 
011A    5E                        POP         SI 
011B    CB                        RETF        

Routine Size: 284 bytes,    Routine Base: Interface_TEXT + 0000

011C                          void far AppInterface::Init():
011C    53                        PUSH        BX 
011D    51                        PUSH        CX 
011E    56                        PUSH        SI 
011F    57                        PUSH        DI 
0120    55                        PUSH        BP 
0121    89 E5                     MOV         BP,SP 
0123    83 EC 10                  SUB         SP,0x0010 
0126    89 C6                     MOV         SI,AX 
0128    89 D7                     MOV         DI,DX 
012A    B8 00 00                  MOV         AX,Interface_DATA2 
012D    50                        PUSH        AX 
012E    B8 00 00                  MOV         AX,offset L$547 
0131    50                        PUSH        AX 
0132    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0137    83 C4 04                  ADD         SP,0x0004 
013A    89 F0                     MOV         AX,SI 
013C    0E                        PUSH        CS 
013D    E8 00 00                  CALL        void far AppInterface::GenerateInterfaceNodes() 
0140    B8 00 00                  MOV         AX,Interface_DATA2 
0143    50                        PUSH        AX 
0144    B8 1D 00                  MOV         AX,offset L$548 
0147    50                        PUSH        AX 
0148    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
014D    83 C4 04                  ADD         SP,0x0004 
0150    B8 00 00                  MOV         AX,Interface_DATA2 
0153    50                        PUSH        AX 
0154    B8 39 00                  MOV         AX,offset L$549 
0157    50                        PUSH        AX 
0158    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
015D    83 C4 04                  ADD         SP,0x0004 
0160    BB 51 00                  MOV         BX,offset L$550 
0163    B9 00 00                  MOV         CX,Interface_DATA2 
0166    89 F0                     MOV         AX,SI 
0168    89 FA                     MOV         DX,DI 
016A    0E                        PUSH        CS 
016B    E8 00 00                  CALL        void far AppInterface::SetTitle( char const far * ) 
016E    B8 00 00                  MOV         AX,Interface_DATA2 
0171    50                        PUSH        AX 
0172    B8 5A 00                  MOV         AX,offset L$551 
0175    50                        PUSH        AX 
0176    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
017B    83 C4 04                  ADD         SP,0x0004 
017E    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0183    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0186    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0189    8B 0F                     MOV         CX,word ptr [BX] 
018B    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
018E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0191    89 56 F2                  MOV         word ptr -0xe[BP],DX 
0194    31 C0                     XOR         AX,AX 
0196    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0199    89 46 F6                  MOV         word ptr -0xa[BP],AX 
019C    89 C8                     MOV         AX,CX 
019E    89 4E F8                  MOV         word ptr -0x8[BP],CX 
01A1    89 5E FA                  MOV         word ptr -0x6[BP],BX 
01A4    31 C8                     XOR         AX,CX 
01A6    89 46 FC                  MOV         word ptr -0x4[BP],AX 
01A9    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
01AE    B8 00 00                  MOV         AX,Interface_DATA2 
01B1    50                        PUSH        AX 
01B2    B8 71 00                  MOV         AX,offset L$552 
01B5    50                        PUSH        AX 
01B6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01BB    83 C4 04                  ADD         SP,0x0004 
01BE    B8 01 00                  MOV         AX,0x0001 
01C1    50                        PUSH        AX 
01C2    8C D1                     MOV         CX,SS 
01C4    8D 5E F0                  LEA         BX,-0x10[BP] 
01C7    89 F0                     MOV         AX,SI 
01C9    89 FA                     MOV         DX,DI 
01CB    0E                        PUSH        CS 
01CC    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
01CF    B8 00 00                  MOV         AX,Interface_DATA2 
01D2    50                        PUSH        AX 
01D3    B8 8E 00                  MOV         AX,offset L$553 
01D6                          L$1:
01D6    50                        PUSH        AX 
01D7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01DC    83 C4 04                  ADD         SP,0x0004 
01DF    E9 C0 3D                  JMP         L$544 

Routine Size: 198 bytes,    Routine Base: Interface_TEXT + 011C

01E2                          void far AppInterface::Reset():
01E2    53                        PUSH        BX 
01E3    51                        PUSH        CX 
01E4    56                        PUSH        SI 
01E5    57                        PUSH        DI 
01E6    55                        PUSH        BP 
01E7    89 E5                     MOV         BP,SP 
01E9    50                        PUSH        AX 
01EA    89 C6                     MOV         SI,AX 
01EC    89 56 FE                  MOV         word ptr -0x2[BP],DX 
01EF    31 DB                     XOR         BX,BX 
01F1    0E                        PUSH        CS 
01F2    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
01F5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01F8    C6 84 2D 02 00            MOV         byte ptr 0x22d[SI],0x00 
01FD    C7 84 6C 02 00 00         MOV         word ptr 0x26c[SI],0x0000 
0203    C7 84 6E 02 00 00         MOV         word ptr 0x26e[SI],0x0000 
0209    C6 84 26 02 00            MOV         byte ptr 0x226[SI],0x00 
020E    C7 84 28 02 00 00         MOV         word ptr 0x228[SI],0x0000 
0214    C7 84 2A 02 00 00         MOV         word ptr 0x22a[SI],0x0000 
021A    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
021E    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
0222    85 D2                     TEST        DX,DX 
0224    75 04                     JNE         L$2 
0226    85 C0                     TEST        AX,AX 
0228    74 1F                     JE          L$3 
022A                          L$2:
022A    89 C3                     MOV         BX,AX 
022C    89 D1                     MOV         CX,DX 
022E    89 F0                     MOV         AX,SI 
0230    8C DA                     MOV         DX,DS 
0232    0E                        PUSH        CS 
0233    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
0236    84 C0                     TEST        AL,AL 
0238    75 0F                     JNE         L$3 
023A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
023D    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
0243    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
0249                          L$3:
0249    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
024C    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
0252    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
0258    8B 84 1C 02               MOV         AX,word ptr 0x21c[SI] 
025C    8B 94 1E 02               MOV         DX,word ptr 0x21e[SI] 
0260    85 D2                     TEST        DX,DX 
0262    75 04                     JNE         L$4 
0264    85 C0                     TEST        AX,AX 
0266    74 32                     JE          L$5 
0268                          L$4:
0268    89 C3                     MOV         BX,AX 
026A    89 D1                     MOV         CX,DX 
026C    89 F0                     MOV         AX,SI 
026E    8C DA                     MOV         DX,DS 
0270    0E                        PUSH        CS 
0271    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
0274    84 C0                     TEST        AL,AL 
0276    75 22                     JNE         L$5 
0278    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
027B    C7 84 1C 02 00 00         MOV         word ptr 0x21c[SI],0x0000 
0281    C7 84 1E 02 00 00         MOV         word ptr 0x21e[SI],0x0000 
0287    36 C5 3E 00 00            LDS         DI,dword ptr SS:InputDriver far * far Platform::input 
028C    C4 0D                     LES         CX,dword ptr [DI] 
028E    31 DB                     XOR         BX,BX 
0290    89 F8                     MOV         AX,DI 
0292    8C DA                     MOV         DX,DS 
0294    89 CF                     MOV         DI,CX 
0296    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
029A                          L$5:
029A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
029D    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
02A3    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
02A9    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
02AF    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
02B5    BB 01 00                  MOV         BX,0x0001 
02B8    89 F0                     MOV         AX,SI 
02BA    8C DA                     MOV         DX,DS 
02BC    0E                        PUSH        CS 
02BD    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
02C0    31 DB                     XOR         BX,BX 
02C2    89 F0                     MOV         AX,SI 
02C4    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02C7    0E                        PUSH        CS 
02C8    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
02CB    89 F0                     MOV         AX,SI 
02CD    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02D0    0E                        PUSH        CS 
02D1    E8 00 00                  CALL        void far AppInterface::UpdatePageScrollBar() 
02D4    E9 CB 3C                  JMP         L$544 
02D7                          L$6:
02D7    08 00 09 00 0C 00 1B 00 20 00 6D 00 00 0F 20 39 ........ .m... 9
02E7    00 3C 00 3D 00 3F 00 40 00 41 00 47 00 48 00 49 .<.=.?.@.A.G.H.I
02F7    00 4B 00 4D 00 4F 00 50 00 51                   .K.M.O.P.Q
0301    73 11                                           DW	offset L$191
0303    E6 11                                           DW	offset L$197
0305    98 11                                           DW	offset L$193
0307    BE 10                                           DW	offset L$177
0309    24 11                                           DW	offset L$185
030B    FB 11                                           DW	offset L$200
030D    F6 11                                           DW	offset L$199
030F    13 11                                           DW	offset L$184
0311    88 11                                           DW	offset L$192
0313    C5 11                                           DW	offset L$195
0315    B0 11                                           DW	offset L$194
0317    98 11                                           DW	offset L$193
0319    D1 11                                           DW	offset L$196
031B    36 11                                           DW	offset L$186
031D    D2 10                                           DW	offset L$178
031F    13 11                                           DW	offset L$184
0321    DC 10                                           DW	offset L$180
0323    06 11                                           DW	offset L$183
0325    45 11                                           DW	offset L$188
0327    D7 10                                           DW	offset L$179
0329    24 11                                           DW	offset L$185
032B    9C 0F                                           DW	offset L$166

Routine Size: 331 bytes,    Routine Base: Interface_TEXT + 01E2

032D                          void far AppInterface::Update():
032D    53                        PUSH        BX 
032E    51                        PUSH        CX 
032F    56                        PUSH        SI 
0330    57                        PUSH        DI 
0331    55                        PUSH        BP 
0332    89 E5                     MOV         BP,SP 
0334    81 EC D0 00               SUB         SP,0x00d0 
0338    50                        PUSH        AX 
0339    52                        PUSH        DX 
033A    81 ED 80 00               SUB         BP,0x0080 
033E    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0343    C4 3C                     LES         DI,dword ptr [SI] 
0345    8D 56 62                  LEA         DX,0x62[BP] 
0348    16                        PUSH        SS 
0349    52                        PUSH        DX 
034A    8D 56 60                  LEA         DX,0x60[BP] 
034D    16                        PUSH        SS 
034E    52                        PUSH        DX 
034F    8C D1                     MOV         CX,SS 
0351    8D 5E 42                  LEA         BX,0x42[BP] 
0354    89 F0                     MOV         AX,SI 
0356    8C DA                     MOV         DX,DS 
0358    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
035C    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
035F    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0362    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
0366    8B 76 AE                  MOV         SI,word ptr -0x52[BP] 
0369    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
036D    80 BF 16 24 00            CMP         byte ptr 0x2416[BX],0x00 
0372    75 04                     JNE         L$7 
0374    B0 01                     MOV         AL,0x01 
0376    EB 02                     JMP         L$8 
0378                          L$7:
0378    30 C0                     XOR         AL,AL 
037A                          L$8:
037A    88 46 7A                  MOV         byte ptr 0x7a[BP],AL 
037D    FF 76 42                  PUSH        word ptr 0x42[BP] 
0380    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
0383    8B 5E 60                  MOV         BX,word ptr 0x60[BP] 
0386    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0389    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
038C    0E                        PUSH        CS 
038D    E8 00 00                  CALL        bool far AppInterface::HandleMiddleScroll( int, int, int ) 
0390    84 C0                     TEST        AL,AL 
0392    74 1E                     JE          L$10 
0394                          L$9:
0394    8B 46 60                  MOV         AX,word ptr 0x60[BP] 
0397    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
039A    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
039D    89 87 22 02               MOV         word ptr 0x222[BX],AX 
03A1    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
03A4    89 87 24 02               MOV         word ptr 0x224[BX],AX 
03A8    8B 46 42                  MOV         AX,word ptr 0x42[BP] 
03AB    89 87 20 02               MOV         word ptr 0x220[BX],AX 
03AF    E9 1B 0F                  JMP         L$210 
03B2                          L$10:
03B2    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
03B5    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
03B8    80 BF 2C 02 00            CMP         byte ptr 0x22c[BX],0x00 
03BD    74 14                     JE          L$11 
03BF    FF 76 42                  PUSH        word ptr 0x42[BP] 
03C2    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
03C5    8B 5E 60                  MOV         BX,word ptr 0x60[BP] 
03C8    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
03CB    8C DA                     MOV         DX,DS 
03CD    0E                        PUSH        CS 
03CE    E8 00 00                  CALL        void far AppInterface::UpdateContextMenu( int, int, int ) 
03D1    EB C1                     JMP         L$9 
03D3                          L$11:
03D3    8B 87 1C 02               MOV         AX,word ptr 0x21c[BX] 
03D7    89 46 64                  MOV         word ptr 0x64[BP],AX 
03DA    89 DF                     MOV         DI,BX 
03DC    8B BD 1E 02               MOV         DI,word ptr 0x21e[DI] 
03E0    85 FF                     TEST        DI,DI 
03E2    75 04                     JNE         L$12 
03E4    85 C0                     TEST        AX,AX 
03E6    74 17                     JE          L$13 
03E8                          L$12:
03E8    FF 76 62                  PUSH        word ptr 0x62[BP] 
03EB    FF 76 60                  PUSH        word ptr 0x60[BP] 
03EE    89 C3                     MOV         BX,AX 
03F0    89 F9                     MOV         CX,DI 
03F2    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
03F5    8C DA                     MOV         DX,DS 
03F7    0E                        PUSH        CS 
03F8    E8 00 00                  CALL        bool far AppInterface::IsOverNode( Node far *, int, int ) 
03FB    84 C0                     TEST        AL,AL 
03FD    74 28                     JE          L$14 
03FF                          L$13:
03FF    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0402    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0405    8B 97 1C 02               MOV         DX,word ptr 0x21c[BX] 
0409    8B 87 1E 02               MOV         AX,word ptr 0x21e[BX] 
040D    85 C0                     TEST        AX,AX 
040F    75 34                     JNE         L$15 
0411    85 D2                     TEST        DX,DX 
0413    75 30                     JNE         L$15 
0415    8B 46 60                  MOV         AX,word ptr 0x60[BP] 
0418    3B 87 22 02               CMP         AX,word ptr 0x222[BX] 
041C    75 09                     JNE         L$14 
041E    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
0421    3B 87 24 02               CMP         AX,word ptr 0x224[BX] 
0425    74 1E                     JE          L$15 
0427                          L$14:
0427    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
042A    8B 5E 60                  MOV         BX,word ptr 0x60[BP] 
042D    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0430    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
0433    0E                        PUSH        CS 
0434    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
0437    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
043A    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
043D    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
0441    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
0445                          L$15:
0445    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0449    74 60                     JE          L$16 
044B    F6 46 42 02               TEST        byte ptr 0x42[BP],0x02 
044F    74 5A                     JE          L$16 
0451    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0454    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0457    F6 87 20 02 02            TEST        byte ptr 0x220[BX],0x02 
045C    75 4D                     JNE         L$16 
045E    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
0462    8B 76 AE                  MOV         SI,word ptr -0x52[BP] 
0465    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
0469    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
046C    03 47 09                  ADD         AX,word ptr 0x9[BX] 
046F    3B 46 62                  CMP         AX,word ptr 0x62[BP] 
0472    7F 37                     JG          L$16 
0474    8B 46 60                  MOV         AX,word ptr 0x60[BP] 
0477    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
047A    89 F3                     MOV         BX,SI 
047C    3B 87 04 02               CMP         AX,word ptr 0x204[BX] 
0480    7C 2B                     JL          L$17 
0482    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
0485    3B 87 06 02               CMP         AX,word ptr 0x206[BX] 
0489    7C 22                     JL          L$17 
048B    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
048F    03 87 08 02               ADD         AX,word ptr 0x208[BX] 
0493    3B 46 60                  CMP         AX,word ptr 0x60[BP] 
0496    7E 15                     JLE         L$17 
0498    8B 87 06 02               MOV         AX,word ptr 0x206[BX] 
049C    03 87 0A 02               ADD         AX,word ptr 0x20a[BX] 
04A0    3B 46 62                  CMP         AX,word ptr 0x62[BP] 
04A3    7E 08                     JLE         L$17 
04A5    C6 46 7C 01               MOV         byte ptr 0x7c[BP],0x01 
04A9    EB 06                     JMP         L$18 
04AB                          L$16:
04AB    EB 4E                     JMP         L$20 
04AD                          L$17:
04AD    C6 46 7C 00               MOV         byte ptr 0x7c[BP],0x00 
04B1                          L$18:
04B1    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
04B4    8B 5E 60                  MOV         BX,word ptr 0x60[BP] 
04B7    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
04BA    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
04BD    0E                        PUSH        CS 
04BE    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
04C1    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
04C4    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
04C7    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
04CB    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
04CF    8A 46 7C                  MOV         AL,byte ptr 0x7c[BP] 
04D2    84 C0                     TEST        AL,AL 
04D4    74 02                     JE          L$19 
04D6    B0 01                     MOV         AL,0x01 
04D8                          L$19:
04D8    30 E4                     XOR         AH,AH 
04DA    50                        PUSH        AX 
04DB    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
04DE    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
04E1    FF B7 1E 02               PUSH        word ptr 0x21e[BX] 
04E5    FF B7 1C 02               PUSH        word ptr 0x21c[BX] 
04E9    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
04EC    8B 5E 60                  MOV         BX,word ptr 0x60[BP] 
04EF    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
04F2    8C DA                     MOV         DX,DS 
04F4    0E                        PUSH        CS 
04F5    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
04F8    E9 99 FE                  JMP         L$9 
04FB                          L$20:
04FB    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0500    8B 04                     MOV         AX,word ptr [SI] 
0502    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
0505    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0508    8D 56 6E                  LEA         DX,0x6e[BP] 
050B    16                        PUSH        SS 
050C    52                        PUSH        DX 
050D    8C D1                     MOV         CX,SS 
050F    8D 5E 44                  LEA         BX,0x44[BP] 
0512    89 F0                     MOV         AX,SI 
0514    8C DA                     MOV         DX,DS 
0516    8B 76 4C                  MOV         SI,word ptr 0x4c[BP] 
0519    26 FF 5C 20               CALL        dword ptr ES:0x20[SI] 
051D    84 C0                     TEST        AL,AL 
051F    74 2D                     JE          L$21 
0521    8B 4E 6E                  MOV         CX,word ptr 0x6e[BP] 
0524    8B 5E 44                  MOV         BX,word ptr 0x44[BP] 
0527    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
052A    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
052D    0E                        PUSH        CS 
052E    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
0531    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0534    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0537    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
053B    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
053F    8B 4E 6E                  MOV         CX,word ptr 0x6e[BP] 
0542    8B 5E 44                  MOV         BX,word ptr 0x44[BP] 
0545    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0548    8C DA                     MOV         DX,DS 
054A    0E                        PUSH        CS 
054B    E8 00 00                  CALL        void far AppInterface::HandleClick( int, int ) 
054E                          L$21:
054E    F6 46 42 01               TEST        byte ptr 0x42[BP],0x01 
0552    74 2F                     JE          L$23 
0554    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0557    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
055A    F6 87 20 02 01            TEST        byte ptr 0x220[BX],0x01 
055F    74 22                     JE          L$23 
0561    8B 46 60                  MOV         AX,word ptr 0x60[BP] 
0564    3B 87 22 02               CMP         AX,word ptr 0x222[BX] 
0568    75 09                     JNE         L$22 
056A    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
056D    3B 87 24 02               CMP         AX,word ptr 0x224[BX] 
0571    74 10                     JE          L$23 
0573                          L$22:
0573    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
0576    8B 5E 60                  MOV         BX,word ptr 0x60[BP] 
0579    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
057C    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
057F    0E                        PUSH        CS 
0580    E8 00 00                  CALL        void far AppInterface::HandleDrag( int, int ) 
0583                          L$23:
0583    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0588    8B 04                     MOV         AX,word ptr [SI] 
058A    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
058D    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0590    8D 56 6E                  LEA         DX,0x6e[BP] 
0593    16                        PUSH        SS 
0594    52                        PUSH        DX 
0595    8C D1                     MOV         CX,SS 
0597    8D 5E 44                  LEA         BX,0x44[BP] 
059A    89 F0                     MOV         AX,SI 
059C    8C DA                     MOV         DX,DS 
059E    8B 76 4C                  MOV         SI,word ptr 0x4c[BP] 
05A1    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
05A5    84 C0                     TEST        AL,AL 
05A7    74 10                     JE          L$24 
05A9    8B 4E 6E                  MOV         CX,word ptr 0x6e[BP] 
05AC    8B 5E 44                  MOV         BX,word ptr 0x44[BP] 
05AF    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
05B2    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
05B5    0E                        PUSH        CS 
05B6    E8 00 00                  CALL        void far AppInterface::HandleRelease( int, int ) 
05B9                          L$24:
05B9    8B 46 60                  MOV         AX,word ptr 0x60[BP] 
05BC    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
05BF    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
05C2    89 87 22 02               MOV         word ptr 0x222[BX],AX 
05C6    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
05C9    89 87 24 02               MOV         word ptr 0x224[BX],AX 
05CD    8B 46 42                  MOV         AX,word ptr 0x42[BP] 
05D0    89 87 20 02               MOV         word ptr 0x220[BX],AX 
05D4    8B 97 1C 02               MOV         DX,word ptr 0x21c[BX] 
05D8    8B 87 1E 02               MOV         AX,word ptr 0x21e[BX] 
05DC    39 F8                     CMP         AX,DI 
05DE    75 05                     JNE         L$25 
05E0    3B 56 64                  CMP         DX,word ptr 0x64[BP] 
05E3    74 0F                     JE          L$26 
05E5                          L$25:
05E5    C6 46 7E 00               MOV         byte ptr 0x7e[BP],0x00 
05E9    85 C0                     TEST        AX,AX 
05EB    75 0A                     JNE         L$27 
05ED    85 D2                     TEST        DX,DX 
05EF    75 06                     JNE         L$27 
05F1    E9 65 09                  JMP         L$160 
05F4                          L$26:
05F4    E9 86 09                  JMP         L$163 
05F7                          L$27:
05F7    89 D3                     MOV         BX,DX 
05F9    8B 76 AE                  MOV         SI,word ptr -0x52[BP] 
05FC    8E 9C 1E 02               MOV         DS,word ptr 0x21e[SI] 
0600    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0603    24 7F                     AND         AL,0x7f 
0605    34 C0                     XOR         AL,0xc0 
0607    04 40                     ADD         AL,0x40 
0609    3C 09                     CMP         AL,0x09 
060B    74 0B                     JE          L$28 
060D    3C 06                     CMP         AL,0x06 
060F    74 0D                     JE          L$30 
0611    3C 03                     CMP         AL,0x03 
0613    74 06                     JE          L$29 
0615    E9 36 09                  JMP         L$159 
0618                          L$28:
0618    E9 F8 08                  JMP         L$155 
061B                          L$29:
061B    E9 01 09                  JMP         L$156 
061E                          L$30:
061E    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0623    C4 3C                     LES         DI,dword ptr [SI] 
0625    BB 01 00                  MOV         BX,0x0001 
0628    89 F0                     MOV         AX,SI 
062A    8C DA                     MOV         DX,DS 
062C    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0630    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0633    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0636    8B BF 1C 02               MOV         DI,word ptr 0x21c[BX] 
063A    89 DE                     MOV         SI,BX 
063C    8B B4 1E 02               MOV         SI,word ptr 0x21e[SI] 
0640    83 C7 14                  ADD         DI,0x0014 
0643    B8 0E 00                  MOV         AX,0x000e 
0646    50                        PUSH        AX 
0647    BB AA 00                  MOV         BX,offset L$554 
064A    B9 00 00                  MOV         CX,Interface_DATA2 
064D    89 F8                     MOV         AX,DI 
064F    89 F2                     MOV         DX,SI 
0651    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0656    85 D2                     TEST        DX,DX 
0658    75 07                     JNE         L$31 
065A    85 C0                     TEST        AX,AX 
065C    75 03                     JNE         L$31 
065E    E9 09 09                  JMP         L$162 
0661                          L$31:
0661    B8 01 00                  MOV         AX,0x0001 
0664    50                        PUSH        AX 
0665    B8 0E 00                  MOV         AX,0x000e 
0668    50                        PUSH        AX 
0669    BB AA 00                  MOV         BX,offset L$554 
066C    B9 00 00                  MOV         CX,Interface_DATA2 
066F    89 F8                     MOV         AX,DI 
0671    89 F2                     MOV         DX,SI 
0673    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0678    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
067B    8B 76 AE                  MOV         SI,word ptr -0x52[BP] 
067E    C5 BC 14 02               LDS         DI,dword ptr 0x214[SI] 
0682    83 C7 42                  ADD         DI,0x0042 
0685    8C 5E 3E                  MOV         word ptr 0x3e[BP],DS 
0688    89 C6                     MOV         SI,AX 
068A    89 56 66                  MOV         word ptr 0x66[BP],DX 
068D    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0693    75 0C                     JNE         L$32 
0695    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
069B    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
06A1                          L$32:
06A1    BB C5 00                  MOV         BX,offset L$555 
06A4    B9 00 00                  MOV         CX,Interface_DATA2 
06A7    89 F0                     MOV         AX,SI 
06A9    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
06AC    9A 00 00 00 00            CALL        strstr_ 
06B1    89 C1                     MOV         CX,AX 
06B3    85 D2                     TEST        DX,DX 
06B5    75 04                     JNE         L$33 
06B7    85 C0                     TEST        AX,AX 
06B9    74 64                     JE          L$40 
06BB                          L$33:
06BB    BB 3F 00                  MOV         BX,0x003f 
06BE    89 F0                     MOV         AX,SI 
06C0    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
06C3    9A 00 00 00 00            CALL        strchr_ 
06C8    85 D2                     TEST        DX,DX 
06CA    75 04                     JNE         L$34 
06CC    85 C0                     TEST        AX,AX 
06CE    74 04                     JE          L$35 
06D0                          L$34:
06D0    39 C1                     CMP         CX,AX 
06D2    73 4B                     JAE         L$40 
06D4                          L$35:
06D4    89 F3                     MOV         BX,SI 
06D6    8B 4E 66                  MOV         CX,word ptr 0x66[BP] 
06D9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06DC    8C D2                     MOV         DX,SS 
06DE    9A 00 00 00 00            CALL        strcpy_ 
06E3    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06E6    16                        PUSH        SS 
06E7    1F                        POP         DS 
06E8    EB 01                     JMP         L$37 
06EA                          L$36:
06EA    43                        INC         BX 
06EB                          L$37:
06EB    8A 07                     MOV         AL,byte ptr [BX] 
06ED    84 C0                     TEST        AL,AL 
06EF    74 09                     JE          L$38 
06F1    3C 5C                     CMP         AL,0x5c 
06F3    75 F5                     JNE         L$36 
06F5    C6 07 2F                  MOV         byte ptr [BX],0x2f 
06F8    EB F0                     JMP         L$36 
06FA                          L$38:
06FA    BB C9 00                  MOV         BX,offset L$556 
06FD    B9 00 00                  MOV         CX,Interface_DATA2 
0700    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0703    8C D2                     MOV         DX,SS 
0705    9A 00 00 00 00            CALL        strstr_ 
070A    85 D2                     TEST        DX,DX 
070C    75 04                     JNE         L$39 
070E    85 C0                     TEST        AX,AX 
0710    74 10                     JE          L$41 
0712                          L$39:
0712    89 C3                     MOV         BX,AX 
0714    43                        INC         BX 
0715    43                        INC         BX 
0716    89 D1                     MOV         CX,DX 
0718    9A 00 00 00 00            CALL        strcpy_ 
071D    EB DB                     JMP         L$38 
071F                          L$40:
071F    E9 54 01                  JMP         L$59 
0722                          L$41:
0722    BB CD 00                  MOV         BX,offset L$557 
0725    B9 00 00                  MOV         CX,Interface_DATA2 
0728    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
072B    8C D2                     MOV         DX,SS 
072D    9A 00 00 00 00            CALL        strstr_ 
0732    89 46 68                  MOV         word ptr 0x68[BP],AX 
0735    89 D7                     MOV         DI,DX 
0737    BB D2 00                  MOV         BX,offset L$558 
073A    B9 00 00                  MOV         CX,Interface_DATA2 
073D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0740    8C D2                     MOV         DX,SS 
0742    9A 00 00 00 00            CALL        strstr_ 
0747    89 C6                     MOV         SI,AX 
0749    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
074C    85 D2                     TEST        DX,DX 
074E    75 04                     JNE         L$42 
0750    85 C0                     TEST        AX,AX 
0752    74 06                     JE          L$43 
0754                          L$42:
0754    83 C6 03                  ADD         SI,0x0003 
0757    89 76 5A                  MOV         word ptr 0x5a[BP],SI 
075A                          L$43:
075A    85 FF                     TEST        DI,DI 
075C    75 06                     JNE         L$44 
075E    83 7E 68 00               CMP         word ptr 0x68[BP],0x0000 
0762    74 24                     JE          L$46 
0764                          L$44:
0764    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0767    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
076A    76 1C                     JBE         L$46 
076C    89 7E 50                  MOV         word ptr 0x50[BP],DI 
076F    89 C6                     MOV         SI,AX 
0771    4E                        DEC         SI 
0772    8E 5E 50                  MOV         DS,word ptr 0x50[BP] 
0775                          L$45:
0775    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0779    76 0F                     JBE         L$47 
077B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
077E    74 0A                     JE          L$47 
0780    3B 76 5A                  CMP         SI,word ptr 0x5a[BP] 
0783    76 05                     JBE         L$47 
0785    4E                        DEC         SI 
0786    EB ED                     JMP         L$45 
0788                          L$46:
0788    EB 6A                     JMP         L$51 
078A                          L$47:
078A    8E 5E 50                  MOV         DS,word ptr 0x50[BP] 
078D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0790    75 06                     JNE         L$48 
0792    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0796    77 33                     JA          L$50 
0798                          L$48:
0798    85 FF                     TEST        DI,DI 
079A    75 06                     JNE         L$49 
079C    83 7E 68 00               CMP         word ptr 0x68[BP],0x0000 
07A0    74 52                     JE          L$51 
07A2                          L$49:
07A2    8B 5E 68                  MOV         BX,word ptr 0x68[BP] 
07A5    83 C3 03                  ADD         BX,0x0003 
07A8    89 F9                     MOV         CX,DI 
07AA    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
07AD    89 FA                     MOV         DX,DI 
07AF    9A 00 00 00 00            CALL        strcpy_ 
07B4    BB DB 00                  MOV         BX,offset L$560 
07B7    B9 00 00                  MOV         CX,Interface_DATA2 
07BA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07BD    8C D2                     MOV         DX,SS 
07BF    9A 00 00 00 00            CALL        strstr_ 
07C4    89 46 68                  MOV         word ptr 0x68[BP],AX 
07C7    89 D7                     MOV         DI,DX 
07C9    EB CD                     JMP         L$48 
07CB                          L$50:
07CB    8B 5E 68                  MOV         BX,word ptr 0x68[BP] 
07CE    83 C3 03                  ADD         BX,0x0003 
07D1    89 F9                     MOV         CX,DI 
07D3    89 F0                     MOV         AX,SI 
07D5    8C DA                     MOV         DX,DS 
07D7    9A 00 00 00 00            CALL        strcpy_ 
07DC    BB D6 00                  MOV         BX,offset L$559 
07DF    B9 00 00                  MOV         CX,Interface_DATA2 
07E2    89 F0                     MOV         AX,SI 
07E4    8B 56 50                  MOV         DX,word ptr 0x50[BP] 
07E7    9A 00 00 00 00            CALL        strstr_ 
07EC    89 46 68                  MOV         word ptr 0x68[BP],AX 
07EF    89 D7                     MOV         DI,DX 
07F1    E9 66 FF                  JMP         L$43 
07F4                          L$51:
07F4    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07F7    8C 56 6A                  MOV         word ptr 0x6a[BP],SS 
07FA    16                        PUSH        SS 
07FB    07                        POP         ES 
07FC    EB 01                     JMP         L$53 
07FE                          L$52:
07FE    43                        INC         BX 
07FF                          L$53:
07FF    8E 5E 6A                  MOV         DS,word ptr 0x6a[BP] 
0802    80 3F 00                  CMP         byte ptr [BX],0x00 
0805    74 4B                     JE          L$57 
0807    89 D9                     MOV         CX,BX 
0809    8C D8                     MOV         AX,DS 
080B    8C 5E 78                  MOV         word ptr 0x78[BP],DS 
080E    8D 7E 32                  LEA         DI,0x32[BP] 
0811    16                        PUSH        SS 
0812    1F                        POP         DS 
0813    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0816    A5                        MOVSW       
0817    A5                        MOVSW       
0818    A4                        MOVSB       
0819    8E D8                     MOV         DS,AX 
081B    80 3F 26                  CMP         byte ptr [BX],0x26 
081E    75 DE                     JNE         L$52 
0820    31 F6                     XOR         SI,SI 
0822    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0825    EB 0F                     JMP         L$56 
0827                          L$54:
0827    30 E4                     XOR         AH,AH 
0829    89 C2                     MOV         DX,AX 
082B                          L$55:
082B    3A 52 32                  CMP         DL,byte ptr 0x32[BP+SI] 
082E    75 CE                     JNE         L$52 
0830    46                        INC         SI 
0831    83 FE 04                  CMP         SI,0x0004 
0834    7D 1F                     JGE         L$58 
0836                          L$56:
0836    89 CF                     MOV         DI,CX 
0838    01 F7                     ADD         DI,SI 
083A    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
083D    84 C0                     TEST        AL,AL 
083F    74 BD                     JE          L$52 
0841    3C 41                     CMP         AL,0x41 
0843    72 E2                     JB          L$54 
0845    3C 5A                     CMP         AL,0x5a 
0847    77 DE                     JA          L$54 
0849    30 E4                     XOR         AH,AH 
084B    89 C2                     MOV         DX,AX 
084D    83 C2 20                  ADD         DX,0x0020 
0850    EB D9                     JMP         L$55 
0852                          L$57:
0852    E9 A9 06                  JMP         L$154 
0855                          L$58:
0855    8D 77 05                  LEA         SI,0x5[BX] 
0858    89 F0                     MOV         AX,SI 
085A    8B 56 6A                  MOV         DX,word ptr 0x6a[BP] 
085D    9A 00 00 00 00            CALL        strlen_ 
0862    40                        INC         AX 
0863    50                        PUSH        AX 
0864    8D 47 01                  LEA         AX,0x1[BX] 
0867    89 F3                     MOV         BX,SI 
0869    8B 4E 6A                  MOV         CX,word ptr 0x6a[BP] 
086C    89 CA                     MOV         DX,CX 
086E    9A 00 00 00 00            CALL        memmove_ 
0873    E9 7E FF                  JMP         L$51 
0876                          L$59:
0876    BB E0 00                  MOV         BX,offset L$561 
0879    B9 00 00                  MOV         CX,Interface_DATA2 
087C    89 F0                     MOV         AX,SI 
087E    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
0881    9A 00 00 00 00            CALL        strstr_ 
0886    3B 56 66                  CMP         DX,word ptr 0x66[BP] 
0889    75 5F                     JNE         L$64 
088B    39 F0                     CMP         AX,SI 
088D    75 5B                     JNE         L$64 
088F    BB E3 00                  MOV         BX,offset L$562 
0892    B9 00 00                  MOV         CX,Interface_DATA2 
0895    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0898    8C D2                     MOV         DX,SS 
089A    9A 00 00 00 00            CALL        strcpy_ 
089F    89 F3                     MOV         BX,SI 
08A1    8B 4E 66                  MOV         CX,word ptr 0x66[BP] 
08A4    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
08A7    8C D2                     MOV         DX,SS 
08A9    9A 00 00 00 00            CALL        strcpy_ 
08AE    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08B1    16                        PUSH        SS 
08B2    1F                        POP         DS 
08B3    EB 01                     JMP         L$61 
08B5                          L$60:
08B5    43                        INC         BX 
08B6                          L$61:
08B6    8A 07                     MOV         AL,byte ptr [BX] 
08B8    84 C0                     TEST        AL,AL 
08BA    74 09                     JE          L$62 
08BC    3C 5C                     CMP         AL,0x5c 
08BE    75 F5                     JNE         L$60 
08C0    C6 07 2F                  MOV         byte ptr [BX],0x2f 
08C3    EB F0                     JMP         L$60 
08C5                          L$62:
08C5    BB C9 00                  MOV         BX,offset L$556 
08C8    B9 00 00                  MOV         CX,Interface_DATA2 
08CB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08CE    8C D2                     MOV         DX,SS 
08D0    9A 00 00 00 00            CALL        strstr_ 
08D5    85 D2                     TEST        DX,DX 
08D7    75 04                     JNE         L$63 
08D9    85 C0                     TEST        AX,AX 
08DB    74 10                     JE          L$65 
08DD                          L$63:
08DD    89 C3                     MOV         BX,AX 
08DF    43                        INC         BX 
08E0    43                        INC         BX 
08E1    89 D1                     MOV         CX,DX 
08E3    9A 00 00 00 00            CALL        strcpy_ 
08E8    EB DB                     JMP         L$62 
08EA                          L$64:
08EA    E9 51 01                  JMP         L$83 
08ED                          L$65:
08ED    BB CD 00                  MOV         BX,offset L$557 
08F0    B9 00 00                  MOV         CX,Interface_DATA2 
08F3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08F6    8C D2                     MOV         DX,SS 
08F8    9A 00 00 00 00            CALL        strstr_ 
08FD    89 46 56                  MOV         word ptr 0x56[BP],AX 
0900    89 D7                     MOV         DI,DX 
0902    BB D2 00                  MOV         BX,offset L$558 
0905    B9 00 00                  MOV         CX,Interface_DATA2 
0908    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
090B    8C D2                     MOV         DX,SS 
090D    9A 00 00 00 00            CALL        strstr_ 
0912    89 C3                     MOV         BX,AX 
0914    89 46 58                  MOV         word ptr 0x58[BP],AX 
0917    85 D2                     TEST        DX,DX 
0919    75 04                     JNE         L$66 
091B    85 C0                     TEST        AX,AX 
091D    74 06                     JE          L$67 
091F                          L$66:
091F    83 C3 03                  ADD         BX,0x0003 
0922    89 5E 58                  MOV         word ptr 0x58[BP],BX 
0925                          L$67:
0925    85 FF                     TEST        DI,DI 
0927    75 06                     JNE         L$68 
0929    83 7E 56 00               CMP         word ptr 0x56[BP],0x0000 
092D    74 24                     JE          L$70 
092F                          L$68:
092F    8B 46 56                  MOV         AX,word ptr 0x56[BP] 
0932    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0935    76 1C                     JBE         L$70 
0937    89 7E 6C                  MOV         word ptr 0x6c[BP],DI 
093A    89 C6                     MOV         SI,AX 
093C    4E                        DEC         SI 
093D    8E 5E 6C                  MOV         DS,word ptr 0x6c[BP] 
0940                          L$69:
0940    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0944    76 0F                     JBE         L$71 
0946    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0949    74 0A                     JE          L$71 
094B    3B 76 58                  CMP         SI,word ptr 0x58[BP] 
094E    76 05                     JBE         L$71 
0950    4E                        DEC         SI 
0951    EB ED                     JMP         L$69 
0953                          L$70:
0953    EB 6A                     JMP         L$75 
0955                          L$71:
0955    8E 5E 6C                  MOV         DS,word ptr 0x6c[BP] 
0958    80 3C 2F                  CMP         byte ptr [SI],0x2f 
095B    75 06                     JNE         L$72 
095D    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0961    77 33                     JA          L$74 
0963                          L$72:
0963    85 FF                     TEST        DI,DI 
0965    75 06                     JNE         L$73 
0967    83 7E 56 00               CMP         word ptr 0x56[BP],0x0000 
096B    74 52                     JE          L$75 
096D                          L$73:
096D    8B 5E 56                  MOV         BX,word ptr 0x56[BP] 
0970    83 C3 03                  ADD         BX,0x0003 
0973    89 F9                     MOV         CX,DI 
0975    8B 46 56                  MOV         AX,word ptr 0x56[BP] 
0978    89 FA                     MOV         DX,DI 
097A    9A 00 00 00 00            CALL        strcpy_ 
097F    BB DB 00                  MOV         BX,offset L$560 
0982    B9 00 00                  MOV         CX,Interface_DATA2 
0985    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0988    8C D2                     MOV         DX,SS 
098A    9A 00 00 00 00            CALL        strstr_ 
098F    89 46 56                  MOV         word ptr 0x56[BP],AX 
0992    89 D7                     MOV         DI,DX 
0994    EB CD                     JMP         L$72 
0996                          L$74:
0996    8B 5E 56                  MOV         BX,word ptr 0x56[BP] 
0999    83 C3 03                  ADD         BX,0x0003 
099C    89 F9                     MOV         CX,DI 
099E    89 F0                     MOV         AX,SI 
09A0    8C DA                     MOV         DX,DS 
09A2    9A 00 00 00 00            CALL        strcpy_ 
09A7    BB D6 00                  MOV         BX,offset L$559 
09AA    B9 00 00                  MOV         CX,Interface_DATA2 
09AD    89 F0                     MOV         AX,SI 
09AF    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
09B2    9A 00 00 00 00            CALL        strstr_ 
09B7    89 46 56                  MOV         word ptr 0x56[BP],AX 
09BA    89 D7                     MOV         DI,DX 
09BC    E9 66 FF                  JMP         L$67 
09BF                          L$75:
09BF    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
09C2    8C 56 70                  MOV         word ptr 0x70[BP],SS 
09C5    16                        PUSH        SS 
09C6    07                        POP         ES 
09C7    EB 01                     JMP         L$77 
09C9                          L$76:
09C9    43                        INC         BX 
09CA                          L$77:
09CA    8E 5E 70                  MOV         DS,word ptr 0x70[BP] 
09CD    80 3F 00                  CMP         byte ptr [BX],0x00 
09D0    74 49                     JE          L$81 
09D2    89 5E 74                  MOV         word ptr 0x74[BP],BX 
09D5    8C D9                     MOV         CX,DS 
09D7    8D 7E 2C                  LEA         DI,0x2c[BP] 
09DA    16                        PUSH        SS 
09DB    1F                        POP         DS 
09DC    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
09DF    A5                        MOVSW       
09E0    A5                        MOVSW       
09E1    A4                        MOVSB       
09E2    8E D9                     MOV         DS,CX 
09E4    80 3F 26                  CMP         byte ptr [BX],0x26 
09E7    75 E0                     JNE         L$76 
09E9    31 F6                     XOR         SI,SI 
09EB    8E D9                     MOV         DS,CX 
09ED    EB 0F                     JMP         L$80 
09EF                          L$78:
09EF    30 E4                     XOR         AH,AH 
09F1    89 C2                     MOV         DX,AX 
09F3                          L$79:
09F3    3A 52 2C                  CMP         DL,byte ptr 0x2c[BP+SI] 
09F6    75 D1                     JNE         L$76 
09F8    46                        INC         SI 
09F9    83 FE 04                  CMP         SI,0x0004 
09FC    7D 20                     JGE         L$82 
09FE                          L$80:
09FE    8B 7E 74                  MOV         DI,word ptr 0x74[BP] 
0A01    01 F7                     ADD         DI,SI 
0A03    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0A06    84 C0                     TEST        AL,AL 
0A08    74 BF                     JE          L$76 
0A0A    3C 41                     CMP         AL,0x41 
0A0C    72 E1                     JB          L$78 
0A0E    3C 5A                     CMP         AL,0x5a 
0A10    77 DD                     JA          L$78 
0A12    30 E4                     XOR         AH,AH 
0A14    89 C2                     MOV         DX,AX 
0A16    83 C2 20                  ADD         DX,0x0020 
0A19    EB D8                     JMP         L$79 
0A1B                          L$81:
0A1B    E9 E0 04                  JMP         L$154 
0A1E                          L$82:
0A1E    8D 77 05                  LEA         SI,0x5[BX] 
0A21    89 F0                     MOV         AX,SI 
0A23    8B 56 70                  MOV         DX,word ptr 0x70[BP] 
0A26    9A 00 00 00 00            CALL        strlen_ 
0A2B    40                        INC         AX 
0A2C    50                        PUSH        AX 
0A2D    8D 47 01                  LEA         AX,0x1[BX] 
0A30    89 F3                     MOV         BX,SI 
0A32    8B 4E 70                  MOV         CX,word ptr 0x70[BP] 
0A35    89 CA                     MOV         DX,CX 
0A37    9A 00 00 00 00            CALL        memmove_ 
0A3C    EB 81                     JMP         L$75 
0A3E                          L$83:
0A3E    8E 5E 66                  MOV         DS,word ptr 0x66[BP] 
0A41    80 3C 23                  CMP         byte ptr [SI],0x23 
0A44    75 5B                     JNE         L$88 
0A46    89 FB                     MOV         BX,DI 
0A48    8B 4E 3E                  MOV         CX,word ptr 0x3e[BP] 
0A4B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A4E    8C D2                     MOV         DX,SS 
0A50    9A 00 00 00 00            CALL        strcpy_ 
0A55    BB 23 00                  MOV         BX,0x0023 
0A58    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A5B    8C D2                     MOV         DX,SS 
0A5D    9A 00 00 00 00            CALL        strchr_ 
0A62    89 C3                     MOV         BX,AX 
0A64    85 D2                     TEST        DX,DX 
0A66    75 04                     JNE         L$84 
0A68    85 C0                     TEST        AX,AX 
0A6A    74 05                     JE          L$85 
0A6C                          L$84:
0A6C    8E DA                     MOV         DS,DX 
0A6E    C6 07 00                  MOV         byte ptr [BX],0x00 
0A71                          L$85:
0A71    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A74    8C D2                     MOV         DX,SS 
0A76    9A 00 00 00 00            CALL        strlen_ 
0A7B    8C D2                     MOV         DX,SS 
0A7D    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A80    89 F3                     MOV         BX,SI 
0A82    8B 4E 66                  MOV         CX,word ptr 0x66[BP] 
0A85    9A 00 00 00 00            CALL        strcpy_ 
0A8A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A8D    16                        PUSH        SS 
0A8E    1F                        POP         DS 
0A8F    EB 01                     JMP         L$87 
0A91                          L$86:
0A91    43                        INC         BX 
0A92                          L$87:
0A92    8A 07                     MOV         AL,byte ptr [BX] 
0A94    84 C0                     TEST        AL,AL 
0A96    74 0C                     JE          L$89 
0A98    3C 5C                     CMP         AL,0x5c 
0A9A    75 F5                     JNE         L$86 
0A9C    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0A9F    EB F0                     JMP         L$86 
0AA1                          L$88:
0AA1    E9 76 01                  JMP         L$109 
0AA4                          L$89:
0AA4    BB C9 00                  MOV         BX,offset L$556 
0AA7    B9 00 00                  MOV         CX,Interface_DATA2 
0AAA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AAD    8C D2                     MOV         DX,SS 
0AAF    9A 00 00 00 00            CALL        strstr_ 
0AB4    85 D2                     TEST        DX,DX 
0AB6    75 04                     JNE         L$90 
0AB8    85 C0                     TEST        AX,AX 
0ABA    74 0D                     JE          L$91 
0ABC                          L$90:
0ABC    89 C3                     MOV         BX,AX 
0ABE    43                        INC         BX 
0ABF    43                        INC         BX 
0AC0    89 D1                     MOV         CX,DX 
0AC2    9A 00 00 00 00            CALL        strcpy_ 
0AC7    EB DB                     JMP         L$89 
0AC9                          L$91:
0AC9    BB CD 00                  MOV         BX,offset L$557 
0ACC    B9 00 00                  MOV         CX,Interface_DATA2 
0ACF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AD2    8C D2                     MOV         DX,SS 
0AD4    9A 00 00 00 00            CALL        strstr_ 
0AD9    89 46 48                  MOV         word ptr 0x48[BP],AX 
0ADC    89 D7                     MOV         DI,DX 
0ADE    BB D2 00                  MOV         BX,offset L$558 
0AE1    B9 00 00                  MOV         CX,Interface_DATA2 
0AE4    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AE7    8C D2                     MOV         DX,SS 
0AE9    9A 00 00 00 00            CALL        strstr_ 
0AEE    89 C3                     MOV         BX,AX 
0AF0    89 46 52                  MOV         word ptr 0x52[BP],AX 
0AF3    85 D2                     TEST        DX,DX 
0AF5    75 04                     JNE         L$92 
0AF7    85 C0                     TEST        AX,AX 
0AF9    74 06                     JE          L$93 
0AFB                          L$92:
0AFB    83 C3 03                  ADD         BX,0x0003 
0AFE    89 5E 52                  MOV         word ptr 0x52[BP],BX 
0B01                          L$93:
0B01    85 FF                     TEST        DI,DI 
0B03    75 06                     JNE         L$94 
0B05    83 7E 48 00               CMP         word ptr 0x48[BP],0x0000 
0B09    74 24                     JE          L$96 
0B0B                          L$94:
0B0B    8B 46 48                  MOV         AX,word ptr 0x48[BP] 
0B0E    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B11    76 1C                     JBE         L$96 
0B13    89 7E 4A                  MOV         word ptr 0x4a[BP],DI 
0B16    89 C6                     MOV         SI,AX 
0B18    4E                        DEC         SI 
0B19    8E 5E 4A                  MOV         DS,word ptr 0x4a[BP] 
0B1C                          L$95:
0B1C    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B20    76 0F                     JBE         L$97 
0B22    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0B25    74 0A                     JE          L$97 
0B27    3B 76 52                  CMP         SI,word ptr 0x52[BP] 
0B2A    76 05                     JBE         L$97 
0B2C    4E                        DEC         SI 
0B2D    EB ED                     JMP         L$95 
0B2F                          L$96:
0B2F    EB 6A                     JMP         L$101 
0B31                          L$97:
0B31    8E 5E 4A                  MOV         DS,word ptr 0x4a[BP] 
0B34    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0B37    75 06                     JNE         L$98 
0B39    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B3D    77 33                     JA          L$100 
0B3F                          L$98:
0B3F    85 FF                     TEST        DI,DI 
0B41    75 06                     JNE         L$99 
0B43    83 7E 48 00               CMP         word ptr 0x48[BP],0x0000 
0B47    74 52                     JE          L$101 
0B49                          L$99:
0B49    8B 5E 48                  MOV         BX,word ptr 0x48[BP] 
0B4C    83 C3 03                  ADD         BX,0x0003 
0B4F    89 F9                     MOV         CX,DI 
0B51    8B 46 48                  MOV         AX,word ptr 0x48[BP] 
0B54    89 FA                     MOV         DX,DI 
0B56    9A 00 00 00 00            CALL        strcpy_ 
0B5B    BB DB 00                  MOV         BX,offset L$560 
0B5E    B9 00 00                  MOV         CX,Interface_DATA2 
0B61    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B64    8C D2                     MOV         DX,SS 
0B66    9A 00 00 00 00            CALL        strstr_ 
0B6B    89 46 48                  MOV         word ptr 0x48[BP],AX 
0B6E    89 D7                     MOV         DI,DX 
0B70    EB CD                     JMP         L$98 
0B72                          L$100:
0B72    8B 5E 48                  MOV         BX,word ptr 0x48[BP] 
0B75    83 C3 03                  ADD         BX,0x0003 
0B78    89 F9                     MOV         CX,DI 
0B7A    89 F0                     MOV         AX,SI 
0B7C    8C DA                     MOV         DX,DS 
0B7E    9A 00 00 00 00            CALL        strcpy_ 
0B83    BB D6 00                  MOV         BX,offset L$559 
0B86    B9 00 00                  MOV         CX,Interface_DATA2 
0B89    89 F0                     MOV         AX,SI 
0B8B    8B 56 4A                  MOV         DX,word ptr 0x4a[BP] 
0B8E    9A 00 00 00 00            CALL        strstr_ 
0B93    89 46 48                  MOV         word ptr 0x48[BP],AX 
0B96    89 D7                     MOV         DI,DX 
0B98    E9 66 FF                  JMP         L$93 
0B9B                          L$101:
0B9B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B9E    8C 56 4E                  MOV         word ptr 0x4e[BP],SS 
0BA1    16                        PUSH        SS 
0BA2    07                        POP         ES 
0BA3    EB 01                     JMP         L$103 
0BA5                          L$102:
0BA5    43                        INC         BX 
0BA6                          L$103:
0BA6    8E 5E 4E                  MOV         DS,word ptr 0x4e[BP] 
0BA9    80 3F 00                  CMP         byte ptr [BX],0x00 
0BAC    74 49                     JE          L$107 
0BAE    89 5E 76                  MOV         word ptr 0x76[BP],BX 
0BB1    8C D9                     MOV         CX,DS 
0BB3    8D 7E 26                  LEA         DI,0x26[BP] 
0BB6    16                        PUSH        SS 
0BB7    1F                        POP         DS 
0BB8    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0BBB    A5                        MOVSW       
0BBC    A5                        MOVSW       
0BBD    A4                        MOVSB       
0BBE    8E D9                     MOV         DS,CX 
0BC0    80 3F 26                  CMP         byte ptr [BX],0x26 
0BC3    75 E0                     JNE         L$102 
0BC5    31 F6                     XOR         SI,SI 
0BC7    8E D9                     MOV         DS,CX 
0BC9    EB 0F                     JMP         L$106 
0BCB                          L$104:
0BCB    30 E4                     XOR         AH,AH 
0BCD    89 C2                     MOV         DX,AX 
0BCF                          L$105:
0BCF    3A 52 26                  CMP         DL,byte ptr 0x26[BP+SI] 
0BD2    75 D1                     JNE         L$102 
0BD4    46                        INC         SI 
0BD5    83 FE 04                  CMP         SI,0x0004 
0BD8    7D 20                     JGE         L$108 
0BDA                          L$106:
0BDA    8B 7E 76                  MOV         DI,word ptr 0x76[BP] 
0BDD    01 F7                     ADD         DI,SI 
0BDF    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0BE2    84 C0                     TEST        AL,AL 
0BE4    74 BF                     JE          L$102 
0BE6    3C 41                     CMP         AL,0x41 
0BE8    72 E1                     JB          L$104 
0BEA    3C 5A                     CMP         AL,0x5a 
0BEC    77 DD                     JA          L$104 
0BEE    30 E4                     XOR         AH,AH 
0BF0    89 C2                     MOV         DX,AX 
0BF2    83 C2 20                  ADD         DX,0x0020 
0BF5    EB D8                     JMP         L$105 
0BF7                          L$107:
0BF7    E9 04 03                  JMP         L$154 
0BFA                          L$108:
0BFA    8D 77 05                  LEA         SI,0x5[BX] 
0BFD    89 F0                     MOV         AX,SI 
0BFF    8B 56 4E                  MOV         DX,word ptr 0x4e[BP] 
0C02    9A 00 00 00 00            CALL        strlen_ 
0C07    40                        INC         AX 
0C08    50                        PUSH        AX 
0C09    8D 47 01                  LEA         AX,0x1[BX] 
0C0C    89 F3                     MOV         BX,SI 
0C0E    8B 4E 4E                  MOV         CX,word ptr 0x4e[BP] 
0C11    89 CA                     MOV         DX,CX 
0C13    9A 00 00 00 00            CALL        memmove_ 
0C18    EB 81                     JMP         L$101 
0C1A                          L$109:
0C1A    BB 3F 00                  MOV         BX,0x003f 
0C1D    89 F8                     MOV         AX,DI 
0C1F    8B 56 3E                  MOV         DX,word ptr 0x3e[BP] 
0C22    9A 00 00 00 00            CALL        strchr_ 
0C27    89 C1                     MOV         CX,AX 
0C29    85 D2                     TEST        DX,DX 
0C2B    75 04                     JNE         L$110 
0C2D    85 C0                     TEST        AX,AX 
0C2F    74 3C                     JE          L$114 
0C31                          L$110:
0C31    BB 2F 00                  MOV         BX,0x002f 
0C34    89 F8                     MOV         AX,DI 
0C36    8B 56 3E                  MOV         DX,word ptr 0x3e[BP] 
0C39    9A 00 00 00 00            CALL        strchr_ 
0C3E                          L$111:
0C3E    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
0C41    89 56 38                  MOV         word ptr 0x38[BP],DX 
0C44    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
0C48    75 06                     JNE         L$112 
0C4A    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
0C4E    74 3D                     JE          L$116 
0C50                          L$112:
0C50    8B 46 3A                  MOV         AX,word ptr 0x3a[BP] 
0C53    40                        INC         AX 
0C54    BB 2F 00                  MOV         BX,0x002f 
0C57    8B 56 38                  MOV         DX,word ptr 0x38[BP] 
0C5A    9A 00 00 00 00            CALL        strchr_ 
0C5F    85 D2                     TEST        DX,DX 
0C61    75 04                     JNE         L$113 
0C63    85 C0                     TEST        AX,AX 
0C65    74 5E                     JE          L$119 
0C67                          L$113:
0C67    39 C8                     CMP         AX,CX 
0C69    73 5A                     JAE         L$119 
0C6B    EB D1                     JMP         L$111 
0C6D                          L$114:
0C6D    BB E9 00                  MOV         BX,offset L$563 
0C70    B9 00 00                  MOV         CX,Interface_DATA2 
0C73    89 F8                     MOV         AX,DI 
0C75    8B 56 3E                  MOV         DX,word ptr 0x3e[BP] 
0C78    9A 00 00 00 00            CALL        strstr_ 
0C7D    85 D2                     TEST        DX,DX 
0C7F    75 04                     JNE         L$115 
0C81    85 C0                     TEST        AX,AX 
0C83    74 0A                     JE          L$117 
0C85                          L$115:
0C85    05 03 00                  ADD         AX,0x0003 
0C88    BB 2F 00                  MOV         BX,0x002f 
0C8B    EB 0A                     JMP         L$118 
0C8D                          L$116:
0C8D    EB 36                     JMP         L$119 
0C8F                          L$117:
0C8F    BB 2F 00                  MOV         BX,0x002f 
0C92    89 F8                     MOV         AX,DI 
0C94    8B 56 3E                  MOV         DX,word ptr 0x3e[BP] 
0C97                          L$118:
0C97    9A 00 00 00 00            CALL        strrchr_ 
0C9C    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
0C9F    89 56 38                  MOV         word ptr 0x38[BP],DX 
0CA2    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
0CA6    75 1D                     JNE         L$119 
0CA8    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
0CAC    75 17                     JNE         L$119 
0CAE    89 F8                     MOV         AX,DI 
0CB0    8B 56 3E                  MOV         DX,word ptr 0x3e[BP] 
0CB3    9A 00 00 00 00            CALL        strlen_ 
0CB8    8B 56 3E                  MOV         DX,word ptr 0x3e[BP] 
0CBB    89 56 38                  MOV         word ptr 0x38[BP],DX 
0CBE    89 FA                     MOV         DX,DI 
0CC0    01 C2                     ADD         DX,AX 
0CC2    89 56 3A                  MOV         word ptr 0x3a[BP],DX 
0CC5                          L$119:
0CC5    8E 5E 66                  MOV         DS,word ptr 0x66[BP] 
0CC8    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CCB    75 3C                     JNE         L$124 
0CCD    8E 5E 66                  MOV         DS,word ptr 0x66[BP] 
0CD0                          L$120:
0CD0    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CD3    75 03                     JNE         L$121 
0CD5    46                        INC         SI 
0CD6    EB F8                     JMP         L$120 
0CD8                          L$121:
0CD8    BB ED 00                  MOV         BX,offset L$564 
0CDB    B9 00 00                  MOV         CX,Interface_DATA2 
0CDE    89 F8                     MOV         AX,DI 
0CE0    8B 56 3E                  MOV         DX,word ptr 0x3e[BP] 
0CE3    9A 00 00 00 00            CALL        strstr_ 
0CE8    85 D2                     TEST        DX,DX 
0CEA    75 04                     JNE         L$122 
0CEC    85 C0                     TEST        AX,AX 
0CEE    74 19                     JE          L$124 
0CF0                          L$122:
0CF0    05 03 00                  ADD         AX,0x0003 
0CF3    BB 2F 00                  MOV         BX,0x002f 
0CF6    9A 00 00 00 00            CALL        strchr_ 
0CFB    85 D2                     TEST        DX,DX 
0CFD    75 04                     JNE         L$123 
0CFF    85 C0                     TEST        AX,AX 
0D01    74 06                     JE          L$124 
0D03                          L$123:
0D03    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
0D06    89 56 38                  MOV         word ptr 0x38[BP],DX 
0D09                          L$124:
0D09    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
0D0D    75 06                     JNE         L$125 
0D0F    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
0D13    74 3C                     JE          L$130 
0D15                          L$125:
0D15    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D18    16                        PUSH        SS 
0D19    1F                        POP         DS 
0D1A    8B 4E 3E                  MOV         CX,word ptr 0x3e[BP] 
0D1D    8E C1                     MOV         ES,CX 
0D1F    EB 08                     JMP         L$127 
0D21                          L$126:
0D21    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0D24    88 17                     MOV         byte ptr [BX],DL 
0D26    89 C3                     MOV         BX,AX 
0D28    47                        INC         DI 
0D29                          L$127:
0D29    8D 47 01                  LEA         AX,0x1[BX] 
0D2C    3B 4E 38                  CMP         CX,word ptr 0x38[BP] 
0D2F    75 F0                     JNE         L$126 
0D31    3B 7E 3A                  CMP         DI,word ptr 0x3a[BP] 
0D34    75 EB                     JNE         L$126 
0D36    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D39    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
0D3C    89 C3                     MOV         BX,AX 
0D3E    8E C2                     MOV         ES,DX 
0D40    EB 04                     JMP         L$129 
0D42                          L$128:
0D42    88 07                     MOV         byte ptr [BX],AL 
0D44    43                        INC         BX 
0D45    46                        INC         SI 
0D46                          L$129:
0D46    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0D49    84 C0                     TEST        AL,AL 
0D4B    75 F5                     JNE         L$128 
0D4D    88 07                     MOV         byte ptr [BX],AL 
0D4F    EB 1F                     JMP         L$131 
0D51                          L$130:
0D51    BB F1 00                  MOV         BX,offset L$565 
0D54    B9 00 00                  MOV         CX,Interface_DATA2 
0D57    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D5A    8C D2                     MOV         DX,SS 
0D5C    9A 00 00 00 00            CALL        strcpy_ 
0D61    89 F3                     MOV         BX,SI 
0D63    8B 4E 66                  MOV         CX,word ptr 0x66[BP] 
0D66    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
0D69    8C D2                     MOV         DX,SS 
0D6B    9A 00 00 00 00            CALL        strcpy_ 
0D70                          L$131:
0D70    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D73    16                        PUSH        SS 
0D74    1F                        POP         DS 
0D75    EB 01                     JMP         L$133 
0D77                          L$132:
0D77    43                        INC         BX 
0D78                          L$133:
0D78    8A 07                     MOV         AL,byte ptr [BX] 
0D7A    84 C0                     TEST        AL,AL 
0D7C    74 09                     JE          L$134 
0D7E    3C 5C                     CMP         AL,0x5c 
0D80    75 F5                     JNE         L$132 
0D82    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D85    EB F0                     JMP         L$132 
0D87                          L$134:
0D87    BB C9 00                  MOV         BX,offset L$556 
0D8A    B9 00 00                  MOV         CX,Interface_DATA2 
0D8D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D90    8C D2                     MOV         DX,SS 
0D92    9A 00 00 00 00            CALL        strstr_ 
0D97    85 D2                     TEST        DX,DX 
0D99    75 04                     JNE         L$135 
0D9B    85 C0                     TEST        AX,AX 
0D9D    74 0D                     JE          L$136 
0D9F                          L$135:
0D9F    89 C3                     MOV         BX,AX 
0DA1    43                        INC         BX 
0DA2    43                        INC         BX 
0DA3    89 D1                     MOV         CX,DX 
0DA5    9A 00 00 00 00            CALL        strcpy_ 
0DAA    EB DB                     JMP         L$134 
0DAC                          L$136:
0DAC    BB CD 00                  MOV         BX,offset L$557 
0DAF    B9 00 00                  MOV         CX,Interface_DATA2 
0DB2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DB5    8C D2                     MOV         DX,SS 
0DB7    9A 00 00 00 00            CALL        strstr_ 
0DBC    89 46 3C                  MOV         word ptr 0x3c[BP],AX 
0DBF    89 D7                     MOV         DI,DX 
0DC1    BB D2 00                  MOV         BX,offset L$558 
0DC4    B9 00 00                  MOV         CX,Interface_DATA2 
0DC7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DCA    8C D2                     MOV         DX,SS 
0DCC    9A 00 00 00 00            CALL        strstr_ 
0DD1    89 C3                     MOV         BX,AX 
0DD3    89 46 5C                  MOV         word ptr 0x5c[BP],AX 
0DD6    85 D2                     TEST        DX,DX 
0DD8    75 04                     JNE         L$137 
0DDA    85 C0                     TEST        AX,AX 
0DDC    74 06                     JE          L$138 
0DDE                          L$137:
0DDE    83 C3 03                  ADD         BX,0x0003 
0DE1    89 5E 5C                  MOV         word ptr 0x5c[BP],BX 
0DE4                          L$138:
0DE4    85 FF                     TEST        DI,DI 
0DE6    75 06                     JNE         L$139 
0DE8    83 7E 3C 00               CMP         word ptr 0x3c[BP],0x0000 
0DEC    74 24                     JE          L$141 
0DEE                          L$139:
0DEE    8B 46 3C                  MOV         AX,word ptr 0x3c[BP] 
0DF1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DF4    76 1C                     JBE         L$141 
0DF6    89 7E 5E                  MOV         word ptr 0x5e[BP],DI 
0DF9    89 C6                     MOV         SI,AX 
0DFB    4E                        DEC         SI 
0DFC    8E 5E 5E                  MOV         DS,word ptr 0x5e[BP] 
0DFF                          L$140:
0DFF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E03    76 0F                     JBE         L$142 
0E05    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0E08    74 0A                     JE          L$142 
0E0A    3B 76 5C                  CMP         SI,word ptr 0x5c[BP] 
0E0D    76 05                     JBE         L$142 
0E0F    4E                        DEC         SI 
0E10    EB ED                     JMP         L$140 
0E12                          L$141:
0E12    EB 6A                     JMP         L$146 
0E14                          L$142:
0E14    8E 5E 5E                  MOV         DS,word ptr 0x5e[BP] 
0E17    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0E1A    75 06                     JNE         L$143 
0E1C    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E20    77 33                     JA          L$145 
0E22                          L$143:
0E22    85 FF                     TEST        DI,DI 
0E24    75 06                     JNE         L$144 
0E26    83 7E 3C 00               CMP         word ptr 0x3c[BP],0x0000 
0E2A    74 52                     JE          L$146 
0E2C                          L$144:
0E2C    8B 5E 3C                  MOV         BX,word ptr 0x3c[BP] 
0E2F    83 C3 03                  ADD         BX,0x0003 
0E32    89 F9                     MOV         CX,DI 
0E34    8B 46 3C                  MOV         AX,word ptr 0x3c[BP] 
0E37    89 FA                     MOV         DX,DI 
0E39    9A 00 00 00 00            CALL        strcpy_ 
0E3E    BB DB 00                  MOV         BX,offset L$560 
0E41    B9 00 00                  MOV         CX,Interface_DATA2 
0E44    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E47    8C D2                     MOV         DX,SS 
0E49    9A 00 00 00 00            CALL        strstr_ 
0E4E    89 46 3C                  MOV         word ptr 0x3c[BP],AX 
0E51    89 D7                     MOV         DI,DX 
0E53    EB CD                     JMP         L$143 
0E55                          L$145:
0E55    8B 5E 3C                  MOV         BX,word ptr 0x3c[BP] 
0E58    83 C3 03                  ADD         BX,0x0003 
0E5B    89 F9                     MOV         CX,DI 
0E5D    89 F0                     MOV         AX,SI 
0E5F    8C DA                     MOV         DX,DS 
0E61    9A 00 00 00 00            CALL        strcpy_ 
0E66    BB D6 00                  MOV         BX,offset L$559 
0E69    B9 00 00                  MOV         CX,Interface_DATA2 
0E6C    89 F0                     MOV         AX,SI 
0E6E    8B 56 5E                  MOV         DX,word ptr 0x5e[BP] 
0E71    9A 00 00 00 00            CALL        strstr_ 
0E76    89 46 3C                  MOV         word ptr 0x3c[BP],AX 
0E79    89 D7                     MOV         DI,DX 
0E7B    E9 66 FF                  JMP         L$138 
0E7E                          L$146:
0E7E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E81    8C 56 40                  MOV         word ptr 0x40[BP],SS 
0E84    16                        PUSH        SS 
0E85    07                        POP         ES 
0E86    EB 01                     JMP         L$148 
0E88                          L$147:
0E88    43                        INC         BX 
0E89                          L$148:
0E89    8E 5E 40                  MOV         DS,word ptr 0x40[BP] 
0E8C    80 3F 00                  CMP         byte ptr [BX],0x00 
0E8F    74 4B                     JE          L$152 
0E91    89 D9                     MOV         CX,BX 
0E93    8C D8                     MOV         AX,DS 
0E95    8C 5E 72                  MOV         word ptr 0x72[BP],DS 
0E98    8D 7E 20                  LEA         DI,0x20[BP] 
0E9B    16                        PUSH        SS 
0E9C    1F                        POP         DS 
0E9D    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0EA0    A5                        MOVSW       
0EA1    A5                        MOVSW       
0EA2    A4                        MOVSB       
0EA3    8E D8                     MOV         DS,AX 
0EA5    80 3F 26                  CMP         byte ptr [BX],0x26 
0EA8    75 DE                     JNE         L$147 
0EAA    31 F6                     XOR         SI,SI 
0EAC    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0EAF    EB 0F                     JMP         L$151 
0EB1                          L$149:
0EB1    30 E4                     XOR         AH,AH 
0EB3    89 C2                     MOV         DX,AX 
0EB5                          L$150:
0EB5    3A 52 20                  CMP         DL,byte ptr 0x20[BP+SI] 
0EB8    75 CE                     JNE         L$147 
0EBA    46                        INC         SI 
0EBB    83 FE 04                  CMP         SI,0x0004 
0EBE    7D 1E                     JGE         L$153 
0EC0                          L$151:
0EC0    89 CF                     MOV         DI,CX 
0EC2    01 F7                     ADD         DI,SI 
0EC4    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0EC7    84 C0                     TEST        AL,AL 
0EC9    74 BD                     JE          L$147 
0ECB    3C 41                     CMP         AL,0x41 
0ECD    72 E2                     JB          L$149 
0ECF    3C 5A                     CMP         AL,0x5a 
0ED1    77 DE                     JA          L$149 
0ED3    30 E4                     XOR         AH,AH 
0ED5    89 C2                     MOV         DX,AX 
0ED7    83 C2 20                  ADD         DX,0x0020 
0EDA    EB D9                     JMP         L$150 
0EDC                          L$152:
0EDC    EB 20                     JMP         L$154 
0EDE                          L$153:
0EDE    8D 77 05                  LEA         SI,0x5[BX] 
0EE1    89 F0                     MOV         AX,SI 
0EE3    8B 56 40                  MOV         DX,word ptr 0x40[BP] 
0EE6    9A 00 00 00 00            CALL        strlen_ 
0EEB    40                        INC         AX 
0EEC    50                        PUSH        AX 
0EED    8D 47 01                  LEA         AX,0x1[BX] 
0EF0    89 F3                     MOV         BX,SI 
0EF2    8B 4E 40                  MOV         CX,word ptr 0x40[BP] 
0EF5    89 CA                     MOV         DX,CX 
0EF7    9A 00 00 00 00            CALL        memmove_ 
0EFC    EB 80                     JMP         L$146 
0EFE                          L$154:
0EFE    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F01    8C D0                     MOV         AX,SS 
0F03    89 F3                     MOV         BX,SI 
0F05    89 C1                     MOV         CX,AX 
0F07    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0F0A    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
0F0D    0E                        PUSH        CS 
0F0E    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F11    EB 6A                     JMP         L$163 
0F13                          L$155:
0F13    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F18    C4 3C                     LES         DI,dword ptr [SI] 
0F1A    BB 02 00                  MOV         BX,0x0002 
0F1D    EB 43                     JMP         L$161 
0F1F                          L$156:
0F1F    8B 57 2E                  MOV         DX,word ptr 0x2e[BX] 
0F22    8B 47 30                  MOV         AX,word ptr 0x30[BX] 
0F25    85 C0                     TEST        AX,AX 
0F27    75 04                     JNE         L$157 
0F29    85 D2                     TEST        DX,DX 
0F2B    74 16                     JE          L$158 
0F2D                          L$157:
0F2D    B8 01 00                  MOV         AX,0x0001 
0F30    50                        PUSH        AX 
0F31    8B 4F 30                  MOV         CX,word ptr 0x30[BX] 
0F34    89 D3                     MOV         BX,DX 
0F36    89 F0                     MOV         AX,SI 
0F38    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
0F3B    0E                        PUSH        CS 
0F3C    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F3F    C6 46 7E 01               MOV         byte ptr 0x7e[BP],0x01 
0F43                          L$158:
0F43    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F48    C4 3C                     LES         DI,dword ptr [SI] 
0F4A    31 DB                     XOR         BX,BX 
0F4C    EB 14                     JMP         L$161 
0F4E                          L$159:
0F4E    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F53    C4 3C                     LES         DI,dword ptr [SI] 
0F55    31 D3                     XOR         BX,DX 
0F57    EB 09                     JMP         L$161 
0F59                          L$160:
0F59    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F5E    C4 3C                     LES         DI,dword ptr [SI] 
0F60    31 DB                     XOR         BX,BX 
0F62                          L$161:
0F62    89 F0                     MOV         AX,SI 
0F64    8C DA                     MOV         DX,DS 
0F66    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0F6A                          L$162:
0F6A    80 7E 7E 00               CMP         byte ptr 0x7e[BP],0x00 
0F6E    75 0D                     JNE         L$163 
0F70    BB 01 00                  MOV         BX,0x0001 
0F73    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0F76    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
0F79    0E                        PUSH        CS 
0F7A    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
0F7D                          L$163:
0F7D    31 F6                     XOR         SI,SI 
0F7F    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0F82    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0F85    80 BF 2D 02 00            CMP         byte ptr 0x22d[BX],0x00 
0F8A    74 10                     JE          L$166 
0F8C    56                        PUSH        SI 
0F8D    BB F9 00                  MOV         BX,offset L$566 
0F90                          L$164:
0F90    B9 00 00                  MOV         CX,Interface_DATA2 
0F93    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0F96    8C DA                     MOV         DX,DS 
0F98                          L$165:
0F98    0E                        PUSH        CS 
0F99    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F9C                          L$166:
0F9C    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0FA1    C4 3F                     LES         DI,dword ptr [BX] 
0FA3    89 D8                     MOV         AX,BX 
0FA5    8C DA                     MOV         DX,DS 
0FA7    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
0FAB    89 C2                     MOV         DX,AX 
0FAD    89 46 46                  MOV         word ptr 0x46[BP],AX 
0FB0    85 C0                     TEST        AX,AX 
0FB2    74 59                     JE          L$171 
0FB4    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0FB7    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0FBA    80 BF 2D 02 00            CMP         byte ptr 0x22d[BX],0x00 
0FBF    74 4F                     JE          L$172 
0FC1    3D 79 00                  CMP         AX,0x0079 
0FC4    74 05                     JE          L$167 
0FC6    3D 59 00                  CMP         AX,0x0059 
0FC9    75 18                     JNE         L$168 
0FCB                          L$167:
0FCB    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0FCE    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0FD1    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
0FD5    8B 7E AE                  MOV         DI,word ptr -0x52[BP] 
0FD8    8E 9D 16 02               MOV         DS,word ptr 0x216[DI] 
0FDC    C6 87 1C 24 00            MOV         byte ptr 0x241c[BX],0x00 
0FE1    EB B9                     JMP         L$166 
0FE3                          L$168:
0FE3    3D 6E 00                  CMP         AX,0x006e 
0FE6    74 05                     JE          L$169 
0FE8    3D 4E 00                  CMP         AX,0x004e 
0FEB    75 18                     JNE         L$170 
0FED                          L$169:
0FED    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0FF0    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0FF3    C6 87 2D 02 00            MOV         byte ptr 0x22d[BX],0x00 
0FF8    31 DB                     XOR         BX,BX 
0FFA    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0FFD    8C DA                     MOV         DX,DS 
0FFF    0E                        PUSH        CS 
1000    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
1003    EB 97                     JMP         L$166 
1005                          L$170:
1005    31 C0                     XOR         AX,AX 
1007    50                        PUSH        AX 
1008    BB 0C 01                  MOV         BX,offset L$567 
100B    EB 83                     JMP         L$164 
100D                          L$171:
100D    E9 06 02                  JMP         L$201 
1010                          L$172:
1010    3D 00 39                  CMP         AX,0x3900 
1013    75 11                     JNE         L$173 
1015    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
1019    74 81                     JE          L$166 
101B    89 D8                     MOV         AX,BX 
101D    8C DA                     MOV         DX,DS 
101F    0E                        PUSH        CS 
1020    E8 00 00                  CALL        void far AppInterface::OpenContextMenuForKeyboard() 
1023    E9 76 FF                  JMP         L$166 
1026                          L$173:
1026    8B 9F 18 02               MOV         BX,word ptr 0x218[BX] 
102A    8B 7E AE                  MOV         DI,word ptr -0x52[BP] 
102D    8B 85 1A 02               MOV         AX,word ptr 0x21a[DI] 
1031    85 C0                     TEST        AX,AX 
1033    75 04                     JNE         L$174 
1035    85 DB                     TEST        BX,BX 
1037    74 72                     JE          L$176 
1039                          L$174:
1039    89 FB                     MOV         BX,DI 
103B    8B 9F 18 02               MOV         BX,word ptr 0x218[BX] 
103F    8E D8                     MOV         DS,AX 
1041    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
1044    24 7F                     AND         AL,0x7f 
1046    34 C0                     XOR         AL,0xc0 
1048    04 40                     ADD         AL,0x40 
104A    98                        CBW         
104B    89 C3                     MOV         BX,AX 
104D    D1 E3                     SHL         BX,0x01 
104F    D1 E3                     SHL         BX,0x01 
1051    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
1056    8B 05                     MOV         AX,word ptr [DI] 
1058    89 46 54                  MOV         word ptr 0x54[BP],AX 
105B    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
105E    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
1061    8E 46 AC                  MOV         ES,word ptr -0x54[BP] 
1064    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
1067    26 8B 87 14 02            MOV         AX,word ptr ES:0x214[BX] 
106C    26 8B 8F 16 02            MOV         CX,word ptr ES:0x216[BX] 
1071    89 46 14                  MOV         word ptr 0x14[BP],AX 
1074    89 4E 16                  MOV         word ptr 0x16[BP],CX 
1077    C6 46 18 03               MOV         byte ptr 0x18[BP],0x03 
107B    89 56 1A                  MOV         word ptr 0x1a[BP],DX 
107E    31 C0                     XOR         AX,AX 
1080    89 46 1C                  MOV         word ptr 0x1c[BP],AX 
1083    89 46 1E                  MOV         word ptr 0x1e[BP],AX 
1086    8D 56 14                  LEA         DX,0x14[BP] 
1089    16                        PUSH        SS 
108A    52                        PUSH        DX 
108B    26 8B 87 18 02            MOV         AX,word ptr ES:0x218[BX] 
1090    26 8B 8F 1A 02            MOV         CX,word ptr ES:0x21a[BX] 
1095    89 C3                     MOV         BX,AX 
1097    89 F8                     MOV         AX,DI 
1099    8C DA                     MOV         DX,DS 
109B    8E 5E 4C                  MOV         DS,word ptr 0x4c[BP] 
109E    8B 7E 54                  MOV         DI,word ptr 0x54[BP] 
10A1    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
10A4    84 C0                     TEST        AL,AL 
10A6    74 03                     JE          L$176 
10A8                          L$175:
10A8    E9 F1 FE                  JMP         L$166 
10AB                          L$176:
10AB    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
10AE    0E                        PUSH        CS 
10AF    07                        POP         ES 
10B0    B9 16 00                  MOV         CX,0x0016 
10B3    BF D7 02                  MOV         DI,offset L$6 
10B6    F2 AF                     REPNE SCASW 
10B8    26 8B 45 28               MOV         AX,word ptr ES:0x28[DI] 
10BC    FF E0                     JMP         AX 
10BE                          L$177:
10BE    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
10C1    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
10C4    C6 87 2D 02 01            MOV         byte ptr 0x22d[BX],0x01 
10C9    31 C0                     XOR         AX,AX 
10CB    50                        PUSH        AX 
10CC    BB 1F 01                  MOV         BX,offset L$568 
10CF    E9 BE FE                  JMP         L$164 
10D2                          L$178:
10D2    83 EE 08                  SUB         SI,0x0008 
10D5    EB D1                     JMP         L$175 
10D7                          L$179:
10D7    83 C6 08                  ADD         SI,0x0008 
10DA    EB CC                     JMP         L$175 
10DC                          L$180:
10DC    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
10DF    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
10E2    83 BF 6C 02 08            CMP         word ptr 0x26c[BX],0x0008 
10E7    7C 05                     JL          L$181 
10E9    83 AF 6C 02 08            SUB         word ptr 0x26c[BX],0x0008 
10EE                          L$181:
10EE    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
10F1    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
10F4                          L$182:
10F4    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
10F8    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
10FC    05 E0 02                  ADD         AX,0x02e0 
10FF    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
1104    EB A2                     JMP         L$175 
1106                          L$183:
1106    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1109    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
110C    83 87 6C 02 08            ADD         word ptr 0x26c[BX],0x0008 
1111    EB E1                     JMP         L$182 
1113                          L$184:
1113    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1116    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
1119    8B 87 0A 02               MOV         AX,word ptr 0x20a[BX] 
111D    2D 18 00                  SUB         AX,0x0018 
1120    29 C6                     SUB         SI,AX 
1122    EB 84                     JMP         L$175 
1124                          L$185:
1124    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1127    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
112A    8B 87 0A 02               MOV         AX,word ptr 0x20a[BX] 
112E    2D 18 00                  SUB         AX,0x0018 
1131    01 C6                     ADD         SI,AX 
1133    E9 66 FE                  JMP         L$166 
1136                          L$186:
1136    31 DB                     XOR         BX,BX 
1138    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
113B    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
113E                          L$187:
113E    0E                        PUSH        CS 
113F    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
1142    E9 57 FE                  JMP         L$166 
1145                          L$188:
1145    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1148    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
114B    C5 87 14 02               LDS         AX,dword ptr 0x214[BX] 
114F    89 C3                     MOV         BX,AX 
1151    81 C3 E0 02               ADD         BX,0x02e0 
1155    8B 87 0C 10               MOV         AX,word ptr 0x100c[BX] 
1159    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
115C    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
115F    2B 87 0A 02               SUB         AX,word ptr 0x20a[BX] 
1163    85 C0                     TEST        AX,AX 
1165    7F 03                     JG          L$190 
1167                          L$189:
1167    E9 32 FE                  JMP         L$166 
116A                          L$190:
116A    89 C3                     MOV         BX,AX 
116C    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
116F    8C DA                     MOV         DX,DS 
1171    EB CB                     JMP         L$187 
1173                          L$191:
1173    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1176    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
1179    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
117D    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
1181    9A 00 00 00 00            CALL        void far App::PreviousPage() 
1186    EB DF                     JMP         L$189 
1188                          L$192:
1188    36 A1 00 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video 
118C    36 8B 16 02 00            MOV         DX,word ptr SS:VideoDriver far * far Platform::video+0x2 
1191    9A 00 00 00 00            CALL        void far VideoDriver::InvertVideoOutput() 
1196    EB CF                     JMP         L$189 
1198                          L$193:
1198    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
119B    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
119E    8B 17                     MOV         DX,word ptr [BX] 
11A0    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
11A3    89 D3                     MOV         BX,DX 
11A5    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
11A8    8C DA                     MOV         DX,DS 
11AA    0E                        PUSH        CS 
11AB    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
11AE    EB B7                     JMP         L$189 
11B0                          L$194:
11B0    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
11B3    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
11B6    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
11BA    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
11BE    9A 00 00 00 00            CALL        void far App::ReloadPage() 
11C3    EB A2                     JMP         L$189 
11C5                          L$195:
11C5    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
11C8    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
11CB    0E                        PUSH        CS 
11CC    E8 00 00                  CALL        void far AppInterface::ToggleStatusAndTitleBar() 
11CF    EB 96                     JMP         L$189 
11D1                          L$196:
11D1    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
11D4    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
11D7    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
11DB    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
11DF    9A 00 00 00 00            CALL        void far App::DebugPumpNetwork() 
11E4    EB 81                     JMP         L$189 
11E6                          L$197:
11E6    BB 01 00                  MOV         BX,0x0001 
11E9                          L$198:
11E9    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
11EC    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
11EF    0E                        PUSH        CS 
11F0    E8 00 00                  CALL        void far AppInterface::CycleNodes( int ) 
11F3    E9 A6 FD                  JMP         L$166 
11F6                          L$199:
11F6    BB FF FF                  MOV         BX,0xffff 
11F9    EB EE                     JMP         L$198 
11FB                          L$200:
11FB    8C D2                     MOV         DX,SS 
11FD    8D 46 B0                  LEA         AX,-0x50[BP] 
1200    9A 00 00 00 00            CALL        void far MemoryManager::GenerateMemoryReport( char far * ) 
1205    31 C0                     XOR         AX,AX 
1207    50                        PUSH        AX 
1208    8C D1                     MOV         CX,SS 
120A    8D 5E B0                  LEA         BX,-0x50[BP] 
120D    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
1210    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
1213    E9 82 FD                  JMP         L$165 
1216                          L$201:
1216    85 F6                     TEST        SI,SI 
1218    74 0C                     JE          L$202 
121A    89 F3                     MOV         BX,SI 
121C    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
121F    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
1222    0E                        PUSH        CS 
1223    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
1226                          L$202:
1226    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1229    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
122C    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
1230    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
1234    85 C0                     TEST        AX,AX 
1236    75 04                     JNE         L$203 
1238    85 D2                     TEST        DX,DX 
123A    74 30                     JE          L$206 
123C                          L$203:
123C    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
1241    8B 9C 32 1F               MOV         BX,word ptr 0x1f32[SI] 
1245    8B 94 34 1F               MOV         DX,word ptr 0x1f34[SI] 
1249                          L$204:
1249    85 D2                     TEST        DX,DX 
124B    75 04                     JNE         L$205 
124D    85 DB                     TEST        BX,BX 
124F    74 1D                     JE          L$207 
1251                          L$205:
1251    8E DA                     MOV         DS,DX 
1253    8D 77 07                  LEA         SI,0x7[BX] 
1256    83 3C 00                  CMP         word ptr [SI],0x0000 
1259    75 13                     JNE         L$207 
125B    83 7C 02 00               CMP         word ptr 0x2[SI],0x0000 
125F    75 0D                     JNE         L$207 
1261    89 D8                     MOV         AX,BX 
1263    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
1268    89 C3                     MOV         BX,AX 
126A    EB DD                     JMP         L$204 
126C                          L$206:
126C    EB 5F                     JMP         L$210 
126E                          L$207:
126E    85 D2                     TEST        DX,DX 
1270    75 04                     JNE         L$208 
1272    85 DB                     TEST        BX,BX 
1274    74 57                     JE          L$210 
1276                          L$208:
1276    8E DA                     MOV         DS,DX 
1278    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
127B    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
127E    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
1281    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
1285    8B 76 AE                  MOV         SI,word ptr -0x52[BP] 
1288    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
128C    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
1290    75 1D                     JNE         L$209 
1292    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1295    89 F3                     MOV         BX,SI 
1297    8B 8F 0A 02               MOV         CX,word ptr 0x20a[BX] 
129B    01 C1                     ADD         CX,AX 
129D    C5 97 14 02               LDS         DX,dword ptr 0x214[BX] 
12A1    89 D3                     MOV         BX,DX 
12A3    81 C3 E0 02               ADD         BX,0x02e0 
12A7    8B 97 0C 10               MOV         DX,word ptr 0x100c[BX] 
12AB    39 D1                     CMP         CX,DX 
12AD    7D 1E                     JGE         L$210 
12AF                          L$209:
12AF    89 C3                     MOV         BX,AX 
12B1    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
12B4    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
12B7    0E                        PUSH        CS 
12B8    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
12BB    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
12BE    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
12C1    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
12C7    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
12CD                          L$210:
12CD    8D A6 80 00               LEA         SP,0x80[BP] 
12D1    E9 D0 2C                  JMP         L$545 

Routine Size: 4007 bytes,    Routine Base: Interface_TEXT + 032D

12D4                          char const far * far AppInterface::GetContextName( Node far *, bool ):
12D4    56                        PUSH        SI 
12D5    55                        PUSH        BP 
12D6    89 E5                     MOV         BP,SP 
12D8    89 C6                     MOV         SI,AX 
12DA    8E DA                     MOV         DS,DX 
12DC    85 C9                     TEST        CX,CX 
12DE    75 18                     JNE         L$213 
12E0    85 DB                     TEST        BX,BX 
12E2    75 14                     JNE         L$213 
12E4    80 7E 08 00               CMP         byte ptr 0x8[BP],0x00 
12E8    74 05                     JE          L$211 
12EA    B8 32 01                  MOV         AX,offset L$569 
12ED    EB 03                     JMP         L$212 
12EF                          L$211:
12EF    B8 37 01                  MOV         AX,offset L$570 
12F2                          L$212:
12F2    BA 00 00                  MOV         DX,Interface_DATA2 
12F5    E9 E9 00                  JMP         L$232 
12F8                          L$213:
12F8    8B 04                     MOV         AX,word ptr [SI] 
12FA    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
12FD    39 D1                     CMP         CX,DX 
12FF    75 09                     JNE         L$214 
1301    39 C3                     CMP         BX,AX 
1303    75 05                     JNE         L$214 
1305    B8 3E 01                  MOV         AX,offset L$571 
1308    EB E8                     JMP         L$212 
130A                          L$214:
130A    8B 84 64 02               MOV         AX,word ptr 0x264[SI] 
130E    8B 94 66 02               MOV         DX,word ptr 0x266[SI] 
1312    39 D1                     CMP         CX,DX 
1314    75 09                     JNE         L$215 
1316    39 C3                     CMP         BX,AX 
1318    75 05                     JNE         L$215 
131A    B8 4A 01                  MOV         AX,offset L$572 
131D    EB D3                     JMP         L$212 
131F                          L$215:
131F    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
1323    8B 84 5E 02               MOV         AX,word ptr 0x25e[SI] 
1327    39 C1                     CMP         CX,AX 
1329    75 09                     JNE         L$216 
132B    39 D3                     CMP         BX,DX 
132D    75 05                     JNE         L$216 
132F    B8 55 01                  MOV         AX,offset L$573 
1332    EB BE                     JMP         L$212 
1334                          L$216:
1334    8B 94 60 02               MOV         DX,word ptr 0x260[SI] 
1338    8B 84 62 02               MOV         AX,word ptr 0x262[SI] 
133C    39 C1                     CMP         CX,AX 
133E    75 09                     JNE         L$217 
1340    39 D3                     CMP         BX,DX 
1342    75 05                     JNE         L$217 
1344    B8 61 01                  MOV         AX,offset L$574 
1347    EB A9                     JMP         L$212 
1349                          L$217:
1349    8B 94 68 02               MOV         DX,word ptr 0x268[SI] 
134D    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
1351    39 C1                     CMP         CX,AX 
1353    75 41                     JNE         L$227 
1355    39 D3                     CMP         BX,DX 
1357    75 3D                     JNE         L$227 
1359    B8 70 01                  MOV         AX,offset L$575 
135C    EB 94                     JMP         L$212 
135E                          L$218:
135E    B8 7B 01                  MOV         AX,offset L$576 
1361    EB 8F                     JMP         L$212 
1363                          L$219:
1363    B8 80 01                  MOV         AX,offset L$577 
1366    EB 8A                     JMP         L$212 
1368                          L$220:
1368    89 F0                     MOV         AX,SI 
136A    8C DA                     MOV         DX,DS 
136C    0E                        PUSH        CS 
136D    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
1370    84 C0                     TEST        AL,AL 
1372    74 05                     JE          L$221 
1374    B8 86 01                  MOV         AX,offset L$578 
1377    EB 03                     JMP         L$222 
1379                          L$221:
1379    B8 92 01                  MOV         AX,offset L$579 
137C                          L$222:
137C    BA 00 00                  MOV         DX,Interface_DATA2 
137F    E9 5F 00                  JMP         L$232 
1382                          L$223:
1382    B8 9D 01                  MOV         AX,offset L$580 
1385    EB F5                     JMP         L$222 
1387                          L$224:
1387    B8 A4 01                  MOV         AX,offset L$581 
138A    EB F0                     JMP         L$222 
138C                          L$225:
138C    B8 AB 01                  MOV         AX,offset L$582 
138F    EB EB                     JMP         L$222 
1391                          L$226:
1391    B8 B4 01                  MOV         AX,offset L$583 
1394    EB E6                     JMP         L$222 
1396                          L$227:
1396    8E C1                     MOV         ES,CX 
1398    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
139C    24 7F                     AND         AL,0x7f 
139E    34 C0                     XOR         AL,0xc0 
13A0    04 40                     ADD         AL,0x40 
13A2    3C 06                     CMP         AL,0x06 
13A4    72 18                     JB          L$229 
13A6    76 B6                     JBE         L$218 
13A8    3C 09                     CMP         AL,0x09 
13AA    72 0C                     JB          L$228 
13AC    76 BA                     JBE         L$220 
13AE    3C 14                     CMP         AL,0x14 
13B0    74 DA                     JE          L$225 
13B2    3C 10                     CMP         AL,0x10 
13B4    74 D1                     JE          L$224 
13B6    EB 12                     JMP         L$230 
13B8                          L$228:
13B8    3C 08                     CMP         AL,0x08 
13BA    74 C6                     JE          L$223 
13BC    EB 0C                     JMP         L$230 
13BE                          L$229:
13BE    3C 03                     CMP         AL,0x03 
13C0    74 A1                     JE          L$219 
13C2    3C 02                     CMP         AL,0x02 
13C4    74 CB                     JE          L$226 
13C6    3C 01                     CMP         AL,0x01 
13C8    74 C7                     JE          L$226 
13CA                          L$230:
13CA    89 F0                     MOV         AX,SI 
13CC    8C DA                     MOV         DX,DS 
13CE    0E                        PUSH        CS 
13CF    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
13D2    84 C0                     TEST        AL,AL 
13D4    74 05                     JE          L$231 
13D6    B8 B9 01                  MOV         AX,offset L$584 
13D9    EB A1                     JMP         L$222 
13DB                          L$231:
13DB    B8 C3 01                  MOV         AX,offset L$585 
13DE    BA 00 00                  MOV         DX,Interface_DATA2 
13E1                          L$232:
13E1    5D                        POP         BP 
13E2                          L$233:
13E2    5E                        POP         SI 
13E3    CA 02 00                  RETF        0x0002 
13E6                          int far BuildContextMenuRows( char const far * far * ):
13E6    53                        PUSH        BX 
13E7    51                        PUSH        CX 
13E8    56                        PUSH        SI 
13E9    89 C3                     MOV         BX,AX 
13EB    8E DA                     MOV         DS,DX 
13ED    C7 07 C8 01               MOV         word ptr [BX],offset L$586 
13F1    C7 47 02 00 00            MOV         word ptr 0x2[BX],Interface_DATA2 
13F6    8D 77 04                  LEA         SI,0x4[BX] 
13F9    C7 04 D0 01               MOV         word ptr [SI],offset L$587 
13FD    C7 44 02 00 00            MOV         word ptr 0x2[SI],Interface_DATA2 
1402    B8 03 00                  MOV         AX,0x0003 
1405    8D 77 08                  LEA         SI,0x8[BX] 
1408    C7 04 DB 01               MOV         word ptr [SI],offset L$588 
140C    C7 44 02 00 00            MOV         word ptr 0x2[SI],Interface_DATA2 
1411    36 8A 16 00 00            MOV         DL,byte ptr SS:AppConfig far App::config 
1416    80 E2 01                  AND         DL,0x01 
1419    74 05                     JE          L$234 
141B    BA E4 01                  MOV         DX,offset L$589 
141E    EB 03                     JMP         L$235 
1420                          L$234:
1420    BA EF 01                  MOV         DX,offset L$590 
1423                          L$235:
1423    B9 00 00                  MOV         CX,Interface_DATA2 
1426    89 C6                     MOV         SI,AX 
1428    D1 E6                     SHL         SI,0x01 
142A    D1 E6                     SHL         SI,0x01 
142C    40                        INC         AX 
142D    01 DE                     ADD         SI,BX 
142F    89 14                     MOV         word ptr [SI],DX 
1431    89 4C 02                  MOV         word ptr 0x2[SI],CX 
1434    36 8A 16 00 00            MOV         DL,byte ptr SS:AppConfig far App::config 
1439    80 E2 01                  AND         DL,0x01 
143C    74 4E                     JE          L$240 
143E    B1 03                     MOV         CL,0x03 
1440    36 8A 16 01 00            MOV         DL,byte ptr SS:AppConfig far App::config+0x1 
1445    D2 EA                     SHR         DL,CL 
1447    80 E2 01                  AND         DL,0x01 
144A    74 05                     JE          L$236 
144C    B9 FB 01                  MOV         CX,offset L$591 
144F    EB 03                     JMP         L$237 
1451                          L$236:
1451    B9 04 02                  MOV         CX,offset L$592 
1454                          L$237:
1454    BA 00 00                  MOV         DX,Interface_DATA2 
1457    89 C6                     MOV         SI,AX 
1459    D1 E6                     SHL         SI,0x01 
145B    D1 E6                     SHL         SI,0x01 
145D    40                        INC         AX 
145E    01 DE                     ADD         SI,BX 
1460    89 0C                     MOV         word ptr [SI],CX 
1462    89 54 02                  MOV         word ptr 0x2[SI],DX 
1465    B1 04                     MOV         CL,0x04 
1467    36 8A 16 01 00            MOV         DL,byte ptr SS:AppConfig far App::config+0x1 
146C    D2 EA                     SHR         DL,CL 
146E    80 E2 01                  AND         DL,0x01 
1471    74 05                     JE          L$238 
1473    BA 0E 02                  MOV         DX,offset L$593 
1476    EB 03                     JMP         L$239 
1478                          L$238:
1478    BA 1D 02                  MOV         DX,offset L$594 
147B                          L$239:
147B    B9 00 00                  MOV         CX,Interface_DATA2 
147E    89 C6                     MOV         SI,AX 
1480    D1 E6                     SHL         SI,0x01 
1482    D1 E6                     SHL         SI,0x01 
1484    40                        INC         AX 
1485    01 F3                     ADD         BX,SI 
1487    89 17                     MOV         word ptr [BX],DX 
1489    89 4F 02                  MOV         word ptr 0x2[BX],CX 
148C                          L$240:
148C    5E                        POP         SI 
148D    59                        POP         CX 
148E    5B                        POP         BX 
148F    C3                        RET         
1490                          int far GetContextMenuActionCount():
1490    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
1494    24 01                     AND         AL,0x01 
1496    74 04                     JE          L$241 
1498    B8 06 00                  MOV         AX,0x0006 
149B    C3                        RET         
149C                          L$241:
149C    B8 04 00                  MOV         AX,0x0004 
149F    C3                        RET         

Routine Size: 460 bytes,    Routine Base: Interface_TEXT + 12D4

14A0                          void far AppInterface::OpenContextMenu( int, int, Node far *, bool ):
14A0    56                        PUSH        SI 
14A1    57                        PUSH        DI 
14A2    55                        PUSH        BP 
14A3    89 E5                     MOV         BP,SP 
14A5    83 EC 28                  SUB         SP,0x0028 
14A8    89 C6                     MOV         SI,AX 
14AA    89 56 FE                  MOV         word ptr -0x2[BP],DX 
14AD    89 5E F2                  MOV         word ptr -0xe[BP],BX 
14B0    89 4E F8                  MOV         word ptr -0x8[BP],CX 
14B3    8E DA                     MOV         DS,DX 
14B5    80 BC 2C 02 00            CMP         byte ptr 0x22c[SI],0x00 
14BA    74 07                     JE          L$242 
14BC    BB 01 00                  MOV         BX,0x0001 
14BF    0E                        PUSH        CS 
14C0    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
14C3                          L$242:
14C3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14C6    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
14CA    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
14CE    85 D2                     TEST        DX,DX 
14D0    75 04                     JNE         L$243 
14D2    85 C0                     TEST        AX,AX 
14D4    74 1E                     JE          L$244 
14D6                          L$243:
14D6    89 C3                     MOV         BX,AX 
14D8    8E DA                     MOV         DS,DX 
14DA    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
14DD    24 7F                     AND         AL,0x7f 
14DF    34 C0                     XOR         AL,0xc0 
14E1    04 40                     ADD         AL,0x40 
14E3    3C 10                     CMP         AL,0x10 
14E5    75 0D                     JNE         L$244 
14E7    31 DB                     XOR         BX,BX 
14E9    31 C9                     XOR         CX,CX 
14EB    89 F0                     MOV         AX,SI 
14ED    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
14F0    0E                        PUSH        CS 
14F1    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
14F4                          L$244:
14F4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14F7    C6 84 2C 02 01            MOV         byte ptr 0x22c[SI],0x01 
14FC    C7 84 36 02 00 00         MOV         word ptr 0x236[SI],0x0000 
1502    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1505    89 84 38 02               MOV         word ptr 0x238[SI],AX 
1509    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
150C    89 84 3A 02               MOV         word ptr 0x23a[SI],AX 
1510    B8 18 00                  MOV         AX,0x0018 
1513    50                        PUSH        AX 
1514    8A 46 0E                  MOV         AL,byte ptr 0xe[BP] 
1517    84 C0                     TEST        AL,AL 
1519    74 02                     JE          L$245 
151B    B0 01                     MOV         AL,0x01 
151D                          L$245:
151D    30 E4                     XOR         AH,AH 
151F    50                        PUSH        AX 
1520    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1523    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1526    89 F0                     MOV         AX,SI 
1528    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
152B    0E                        PUSH        CS 
152C    E8 00 00                  CALL        char const far * far AppInterface::GetContextName( Node far *, bool ) 
152F    8D BC 3C 02               LEA         DI,0x23c[SI] 
1533    89 C3                     MOV         BX,AX 
1535    89 D1                     MOV         CX,DX 
1537    89 F8                     MOV         AX,DI 
1539    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
153C    9A 00 00 00 00            CALL        strncpy_ 
1541    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1544    C6 84 53 02 00            MOV         byte ptr 0x253[SI],0x00 
1549    31 C9                     XOR         CX,CX 
154B    BB 01 00                  MOV         BX,0x0001 
154E    B8 00 00                  MOV         AX,offset DataPack far Assets 
1551    8C D2                     MOV         DX,SS 
1553    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1558    89 46 F0                  MOV         word ptr -0x10[BP],AX 
155B    89 56 F4                  MOV         word ptr -0xc[BP],DX 
155E    8C D2                     MOV         DX,SS 
1560    8D 46 D8                  LEA         AX,-0x28[BP] 
1563    E8 00 00                  CALL        int far BuildContextMenuRows( char const far * far * ) 
1566    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1569    31 C0                     XOR         AX,AX 
156B    89 46 FC                  MOV         word ptr -0x4[BP],AX 
156E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1571    EB 03                     JMP         L$247 
1573                          L$246:
1573    FF 46 FA                  INC         word ptr -0x6[BP] 
1576                          L$247:
1576    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1579    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
157C    7D 25                     JGE         L$248 
157E    31 C0                     XOR         AX,AX 
1580    50                        PUSH        AX 
1581    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
1584    D1 E7                     SHL         DI,0x01 
1586    D1 E7                     SHL         DI,0x01 
1588    8B 5B D8                  MOV         BX,word ptr -0x28[BP+DI] 
158B    8B 4B DA                  MOV         CX,word ptr -0x26[BP+DI] 
158E    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1591    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1594    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
1599    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
159C    7E D5                     JLE         L$246 
159E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
15A1    EB D0                     JMP         L$246 
15A3                          L$248:
15A3    83 46 FC 08               ADD         word ptr -0x4[BP],0x0008 
15A7    83 7E FC 50               CMP         word ptr -0x4[BP],0x0050 
15AB    7D 05                     JGE         L$249 
15AD    C7 46 FC 50 00            MOV         word ptr -0x4[BP],0x0050 
15B2                          L$249:
15B2    C5 46 FC                  LDS         AX,dword ptr -0x4[BP] 
15B5    89 84 32 02               MOV         word ptr 0x232[SI],AX 
15B9    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
15BC    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
15BF    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
15C3    30 E4                     XOR         AH,AH 
15C5    F7 6E F6                  IMUL        word ptr -0xa[BP] 
15C8    40                        INC         AX 
15C9    40                        INC         AX 
15CA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15CD    89 84 34 02               MOV         word ptr 0x234[SI],AX 
15D1    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
15D4    89 84 2E 02               MOV         word ptr 0x22e[SI],AX 
15D8    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
15DB    89 84 30 02               MOV         word ptr 0x230[SI],AX 
15DF    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
15E3    03 84 32 02               ADD         AX,word ptr 0x232[SI] 
15E7    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
15EC    3B 07                     CMP         AX,word ptr [BX] 
15EE    7E 0D                     JLE         L$250 
15F0    8B 07                     MOV         AX,word ptr [BX] 
15F2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15F5    2B 84 32 02               SUB         AX,word ptr 0x232[SI] 
15F9    89 84 2E 02               MOV         word ptr 0x22e[SI],AX 
15FD                          L$250:
15FD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1600    8B 84 30 02               MOV         AX,word ptr 0x230[SI] 
1604    03 84 34 02               ADD         AX,word ptr 0x234[SI] 
1608    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
160D    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
1610    7E 0E                     JLE         L$251 
1612    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1615    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1618    2B 84 34 02               SUB         AX,word ptr 0x234[SI] 
161C    89 84 30 02               MOV         word ptr 0x230[SI],AX 
1620                          L$251:
1620    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1623    83 BC 2E 02 00            CMP         word ptr 0x22e[SI],0x0000 
1628    7D 06                     JGE         L$252 
162A    C7 84 2E 02 00 00         MOV         word ptr 0x22e[SI],0x0000 
1630                          L$252:
1630    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1633    83 BC 30 02 00            CMP         word ptr 0x230[SI],0x0000 
1638    7D 06                     JGE         L$253 
163A    C7 84 30 02 00 00         MOV         word ptr 0x230[SI],0x0000 
1640                          L$253:
1640    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1643    C5 9C 58 02               LDS         BX,dword ptr 0x258[SI] 
1647    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
164A    03 47 09                  ADD         AX,word ptr 0x9[BX] 
164D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1650    3B 84 30 02               CMP         AX,word ptr 0x230[SI] 
1654    7E 04                     JLE         L$254 
1656    89 84 30 02               MOV         word ptr 0x230[SI],AX 
165A                          L$254:
165A    8D 9C 3C 02               LEA         BX,0x23c[SI] 
165E    FF 76 FE                  PUSH        word ptr -0x2[BP] 
1661    53                        PUSH        BX 
1662    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1665    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1668    FF 76 F8                  PUSH        word ptr -0x8[BP] 
166B    FF 76 F2                  PUSH        word ptr -0xe[BP] 
166E    B8 00 00                  MOV         AX,Interface_DATA2 
1671    50                        PUSH        AX 
1672    B8 2B 02                  MOV         AX,offset L$595 
1675    50                        PUSH        AX 
1676    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
167B    83 C4 10                  ADD         SP,0x0010 
167E    31 C0                     XOR         AX,AX 
1680    50                        PUSH        AX 
1681    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
1684    89 F0                     MOV         AX,SI 
1686    89 CA                     MOV         DX,CX 
1688    0E                        PUSH        CS 
1689    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
168C    89 F0                     MOV         AX,SI 
168E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1691    0E                        PUSH        CS 
1692    E8 00 00                  CALL        void far AppInterface::DrawContextMenu() 
1695    89 EC                     MOV         SP,BP 
1697    5D                        POP         BP 
1698    5F                        POP         DI 
1699    5E                        POP         SI 
169A    CA 06 00                  RETF        0x0006 

Routine Size: 509 bytes,    Routine Base: Interface_TEXT + 14A0

169D                          void far AppInterface::OpenContextMenuForKeyboard():
169D    53                        PUSH        BX 
169E    51                        PUSH        CX 
169F    56                        PUSH        SI 
16A0    57                        PUSH        DI 
16A1    55                        PUSH        BP 
16A2    89 E5                     MOV         BP,SP 
16A4    83 EC 10                  SUB         SP,0x0010 
16A7    89 C6                     MOV         SI,AX 
16A9    89 56 FA                  MOV         word ptr -0x6[BP],DX 
16AC    8E DA                     MOV         DS,DX 
16AE    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
16B2    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
16B6    85 D2                     TEST        DX,DX 
16B8    75 04                     JNE         L$255 
16BA    85 C0                     TEST        AX,AX 
16BC    74 06                     JE          L$256 
16BE                          L$255:
16BE    89 C3                     MOV         BX,AX 
16C0    89 D1                     MOV         CX,DX 
16C2    EB 08                     JMP         L$257 
16C4                          L$256:
16C4    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
16C8    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
16CC                          L$257:
16CC    89 5E F8                  MOV         word ptr -0x8[BP],BX 
16CF    89 CF                     MOV         DI,CX 
16D1    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
16D5    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
16D8    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
16DC    99                        CWD         
16DD    2B C2                     SUB         AX,DX 
16DF    D1 F8                     SAR         AX,0x01 
16E1    03 84 04 02               ADD         AX,word ptr 0x204[SI] 
16E5    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
16E9    83 C2 08                  ADD         DX,0x0008 
16EC    85 C9                     TEST        CX,CX 
16EE    75 04                     JNE         L$258 
16F0    85 DB                     TEST        BX,BX 
16F2    74 54                     JE          L$261 
16F4                          L$258:
16F4    89 F0                     MOV         AX,SI 
16F6    8C DA                     MOV         DX,DS 
16F8    0E                        PUSH        CS 
16F9    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
16FC    84 C0                     TEST        AL,AL 
16FE    75 06                     JNE         L$259 
1700    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
1704    EB 04                     JMP         L$260 
1706                          L$259:
1706    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
170A                          L$260:
170A    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
170D    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1710    8C D1                     MOV         CX,SS 
1712    8D 5E F0                  LEA         BX,-0x10[BP] 
1715    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1718    89 FA                     MOV         DX,DI 
171A    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
171F    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1722    40                        INC         AX 
1723    40                        INC         AX 
1724    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1727    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
172A    42                        INC         DX 
172B    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
172F    74 17                     JE          L$261 
1731    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1734    8B 9C 04 02               MOV         BX,word ptr 0x204[SI] 
1738    2B 9C 6C 02               SUB         BX,word ptr 0x26c[SI] 
173C    01 D8                     ADD         AX,BX 
173E    8B 9C 06 02               MOV         BX,word ptr 0x206[SI] 
1742    2B 9C 6E 02               SUB         BX,word ptr 0x26e[SI] 
1746    01 DA                     ADD         DX,BX 
1748                          L$261:
1748    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
174C    74 04                     JE          L$262 
174E    B3 01                     MOV         BL,0x01 
1750    EB 02                     JMP         L$263 
1752                          L$262:
1752    30 DB                     XOR         BL,BL 
1754                          L$263:
1754    30 FF                     XOR         BH,BH 
1756    53                        PUSH        BX 
1757    57                        PUSH        DI 
1758    FF 76 F8                  PUSH        word ptr -0x8[BP] 
175B    89 D1                     MOV         CX,DX 
175D    89 C3                     MOV         BX,AX 
175F    89 F0                     MOV         AX,SI 
1761    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1764    0E                        PUSH        CS 
1765    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
1768    E9 37 28                  JMP         L$544 

Routine Size: 206 bytes,    Routine Base: Interface_TEXT + 169D

176B                          void far AppInterface::CloseContextMenu( bool ):
176B    56                        PUSH        SI 
176C    89 C6                     MOV         SI,AX 
176E    8E DA                     MOV         DS,DX 
1770    80 BC 2C 02 00            CMP         byte ptr 0x22c[SI],0x00 
1775    74 37                     JE          L$264 
1777    05 3C 02                  ADD         AX,0x023c 
177A    52                        PUSH        DX 
177B    50                        PUSH        AX 
177C    88 D8                     MOV         AL,BL 
177E    30 E4                     XOR         AH,AH 
1780    50                        PUSH        AX 
1781    B8 00 00                  MOV         AX,Interface_DATA2 
1784    50                        PUSH        AX 
1785    B8 56 02                  MOV         AX,offset L$596 
1788    50                        PUSH        AX 
1789    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
178E    83 C4 0A                  ADD         SP,0x000a 
1791    8E DA                     MOV         DS,DX 
1793    C6 84 2C 02 00            MOV         byte ptr 0x22c[SI],0x00 
1798    C7 84 38 02 00 00         MOV         word ptr 0x238[SI],0x0000 
179E    C7 84 3A 02 00 00         MOV         word ptr 0x23a[SI],0x0000 
17A4    84 DB                     TEST        BL,BL 
17A6    74 06                     JE          L$264 
17A8    89 F0                     MOV         AX,SI 
17AA    0E                        PUSH        CS 
17AB    E8 00 00                  CALL        void far AppInterface::RedrawAfterContextMenu() 
17AE                          L$264:
17AE    5E                        POP         SI 
17AF    CB                        RETF        

Routine Size: 69 bytes,    Routine Base: Interface_TEXT + 176B

17B0                          void far AppInterface::RedrawAfterContextMenu():
17B0    53                        PUSH        BX 
17B1    51                        PUSH        CX 
17B2    56                        PUSH        SI 
17B3    57                        PUSH        DI 
17B4    55                        PUSH        BP 
17B5    89 E5                     MOV         BP,SP 
17B7    83 EC 12                  SUB         SP,0x0012 
17BA    89 C6                     MOV         SI,AX 
17BC    89 56 FC                  MOV         word ptr -0x4[BP],DX 
17BF    8E DA                     MOV         DS,DX 
17C1    8B BC 2E 02               MOV         DI,word ptr 0x22e[SI] 
17C5    8B 84 30 02               MOV         AX,word ptr 0x230[SI] 
17C9    89 46 F8                  MOV         word ptr -0x8[BP],AX 
17CC    8B 84 32 02               MOV         AX,word ptr 0x232[SI] 
17D0    01 F8                     ADD         AX,DI 
17D2    89 46 FA                  MOV         word ptr -0x6[BP],AX 
17D5    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
17D8    03 84 34 02               ADD         AX,word ptr 0x234[SI] 
17DC    89 46 F6                  MOV         word ptr -0xa[BP],AX 
17DF    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
17E2    7C 03                     JL          L$266 
17E4                          L$265:
17E4    E9 BB 27                  JMP         L$544 
17E7                          L$266:
17E7    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
17EA    7E F8                     JLE         L$265 
17EC    85 FF                     TEST        DI,DI 
17EE    7D 02                     JGE         L$267 
17F0    31 FF                     XOR         DI,DI 
17F2                          L$267:
17F2    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
17F6    7D 05                     JGE         L$268 
17F8    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
17FD                          L$268:
17FD    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1802    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1805    3B 07                     CMP         AX,word ptr [BX] 
1807    7E 05                     JLE         L$269 
1809    8B 07                     MOV         AX,word ptr [BX] 
180B    89 46 FA                  MOV         word ptr -0x6[BP],AX 
180E                          L$269:
180E    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1813    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1816    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
1819    7E 06                     JLE         L$270 
181B    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
181E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1821                          L$270:
1821    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
1824    7D BE                     JGE         L$265 
1826    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1829    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
182C    7E B6                     JLE         L$265 
182E    89 7E EE                  MOV         word ptr -0x12[BP],DI 
1831    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1834    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1837    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
183A    89 46 F0                  MOV         word ptr -0x10[BP],AX 
183D    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1840    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1843    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1846    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
184A    39 C7                     CMP         DI,AX 
184C    7D 03                     JGE         L$271 
184E    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1851                          L$271:
1851    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1854    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1857    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
185B    7D 07                     JGE         L$272 
185D    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
1861    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1864                          L$272:
1864    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1867    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
186B    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
186F    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
1872    7D 03                     JGE         L$273 
1874    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1877                          L$273:
1877    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
187A    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
187E    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
1882    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
1885    7D 03                     JGE         L$274 
1887    89 46 F4                  MOV         word ptr -0xc[BP],AX 
188A                          L$274:
188A    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
188D    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1890    7E 0C                     JLE         L$275 
1892    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1895    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
1898    7E 04                     JLE         L$275 
189A    B2 01                     MOV         DL,0x01 
189C    EB 02                     JMP         L$276 
189E                          L$275:
189E    30 D2                     XOR         DL,DL 
18A0                          L$276:
18A0    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
18A3    88 D0                     MOV         AL,DL 
18A5    30 E4                     XOR         AH,AH 
18A7    50                        PUSH        AX 
18A8    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
18AB    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
18AE    50                        PUSH        AX 
18AF    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
18B2    29 F8                     SUB         AX,DI 
18B4    50                        PUSH        AX 
18B5    FF 76 F8                  PUSH        word ptr -0x8[BP] 
18B8    57                        PUSH        DI 
18B9    B8 00 00                  MOV         AX,Interface_DATA2 
18BC    50                        PUSH        AX 
18BD    B8 7A 02                  MOV         AX,offset L$597 
18C0    50                        PUSH        AX 
18C1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
18C6    83 C4 0E                  ADD         SP,0x000e 
18C9    84 D2                     TEST        DL,DL 
18CB    74 1F                     JE          L$277 
18CD    FF 76 F4                  PUSH        word ptr -0xc[BP] 
18D0    FF 76 F0                  PUSH        word ptr -0x10[BP] 
18D3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
18D6    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
18DA    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
18DE    05 E0 02                  ADD         AX,0x02e0 
18E1    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
18E4    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
18E7    9A 00 00 00 00            CALL        void far PageRenderer::MarkScreenRegionDirty( int, int, int, int ) 
18EC                          L$277:
18EC    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
18F0    75 0D                     JNE         L$278 
18F2    FF 76 F6                  PUSH        word ptr -0xa[BP] 
18F5    FF 76 FA                  PUSH        word ptr -0x6[BP] 
18F8    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
18FB    89 FB                     MOV         BX,DI 
18FD    EB 62                     JMP         L$282 
18FF                          L$278:
18FF    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1902    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
1905    7D 13                     JGE         L$279 
1907    FF 76 F2                  PUSH        word ptr -0xe[BP] 
190A    FF 76 FA                  PUSH        word ptr -0x6[BP] 
190D    89 C1                     MOV         CX,AX 
190F    89 FB                     MOV         BX,DI 
1911    89 F0                     MOV         AX,SI 
1913    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1916    0E                        PUSH        CS 
1917    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
191A                          L$279:
191A    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
191D    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1920    7D 13                     JGE         L$280 
1922    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1925    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1928    89 C1                     MOV         CX,AX 
192A    89 FB                     MOV         BX,DI 
192C    89 F0                     MOV         AX,SI 
192E    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1931    0E                        PUSH        CS 
1932    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
1935                          L$280:
1935    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1938    39 C7                     CMP         DI,AX 
193A    7D 12                     JGE         L$281 
193C    FF 76 F4                  PUSH        word ptr -0xc[BP] 
193F    50                        PUSH        AX 
1940    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1943    89 FB                     MOV         BX,DI 
1945    89 F0                     MOV         AX,SI 
1947    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
194A    0E                        PUSH        CS 
194B    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
194E                          L$281:
194E    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1951    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
1954    7D 14                     JGE         L$283 
1956    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1959    FF 76 FA                  PUSH        word ptr -0x6[BP] 
195C    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
195F    89 C3                     MOV         BX,AX 
1961                          L$282:
1961    89 F0                     MOV         AX,SI 
1963    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1966    0E                        PUSH        CS 
1967    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
196A                          L$283:
196A    E9 35 26                  JMP         L$544 

Routine Size: 445 bytes,    Routine Base: Interface_TEXT + 17B0

196D                          void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ):
196D    56                        PUSH        SI 
196E    57                        PUSH        DI 
196F    55                        PUSH        BP 
1970    89 E5                     MOV         BP,SP 
1972    83 EC 10                  SUB         SP,0x0010 
1975    50                        PUSH        AX 
1976    52                        PUSH        DX 
1977    89 DE                     MOV         SI,BX 
1979    3B 5E 0A                  CMP         BX,word ptr 0xa[BP] 
197C    7C 03                     JL          L$285 
197E                          L$284:
197E    E9 8D 00                  JMP         L$286 
1981                          L$285:
1981    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1984    39 C1                     CMP         CX,AX 
1986    7D F6                     JGE         L$284 
1988    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
198D    8B 7F 04                  MOV         DI,word ptr 0x4[BX] 
1990    8B 5F 06                  MOV         BX,word ptr 0x6[BX] 
1993    89 7E F0                  MOV         word ptr -0x10[BP],DI 
1996    89 5E F2                  MOV         word ptr -0xe[BP],BX 
1999    89 76 F4                  MOV         word ptr -0xc[BP],SI 
199C    89 4E F6                  MOV         word ptr -0xa[BP],CX 
199F    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
19A2    89 5E F8                  MOV         word ptr -0x8[BP],BX 
19A5    89 46 FA                  MOV         word ptr -0x6[BP],AX 
19A8    31 C0                     XOR         AX,AX 
19AA    89 46 FC                  MOV         word ptr -0x4[BP],AX 
19AD    89 46 FE                  MOV         word ptr -0x2[BP],AX 
19B0    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
19B5    C4 3F                     LES         DI,dword ptr [BX] 
19B7    89 D8                     MOV         AX,BX 
19B9    8C DA                     MOV         DX,DS 
19BB    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
19BF    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
19C2    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
19C5    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
19CA    8A 5F 08                  MOV         BL,byte ptr 0x8[BX] 
19CD    30 FF                     XOR         BH,BH 
19CF    53                        PUSH        BX 
19D0    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
19D3    29 CB                     SUB         BX,CX 
19D5    53                        PUSH        BX 
19D6    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
19D9    29 F3                     SUB         BX,SI 
19DB    53                        PUSH        BX 
19DC    51                        PUSH        CX 
19DD    56                        PUSH        SI 
19DE    8C D1                     MOV         CX,SS 
19E0    8D 5E F0                  LEA         BX,-0x10[BP] 
19E3    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
19E6    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
19E9    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
19ED    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
19F2    C4 37                     LES         SI,dword ptr [BX] 
19F4    89 D8                     MOV         AX,BX 
19F6    8C DA                     MOV         DX,DS 
19F8    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
19FC    31 DB                     XOR         BX,BX 
19FE    53                        PUSH        BX 
19FF    8C D1                     MOV         CX,SS 
1A01    8D 5E F0                  LEA         BX,-0x10[BP] 
1A04    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1A07    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1A0A    0E                        PUSH        CS 
1A0B    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
1A0E                          L$286:
1A0E    89 EC                     MOV         SP,BP 
1A10                          L$287:
1A10    5D                        POP         BP 
1A11    5F                        POP         DI 
1A12    5E                        POP         SI 
1A13    CA 04 00                  RETF        0x0004 

Routine Size: 169 bytes,    Routine Base: Interface_TEXT + 196D

1A16                          void far AppInterface::DrawContextMenu():
1A16    53                        PUSH        BX 
1A17    51                        PUSH        CX 
1A18    56                        PUSH        SI 
1A19    57                        PUSH        DI 
1A1A    55                        PUSH        BP 
1A1B    89 E5                     MOV         BP,SP 
1A1D    83 EC 3C                  SUB         SP,0x003c 
1A20    89 C6                     MOV         SI,AX 
1A22    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1A25    8E DA                     MOV         DS,DX 
1A27    80 BC 2C 02 00            CMP         byte ptr 0x22c[SI],0x00 
1A2C    75 03                     JNE         L$288 
1A2E    E9 71 25                  JMP         L$544 
1A31                          L$288:
1A31    31 C9                     XOR         CX,CX 
1A33    BB 01 00                  MOV         BX,0x0001 
1A36    B8 00 00                  MOV         AX,offset DataPack far Assets 
1A39    8C D2                     MOV         DX,SS 
1A3B    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1A40    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1A43    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1A46    8C D2                     MOV         DX,SS 
1A48    8D 46 C4                  LEA         AX,-0x3c[BP] 
1A4B    E8 00 00                  CALL        int far BuildContextMenuRows( char const far * far * ) 
1A4E    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1A51    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1A56    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1A59    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
1A5C    8B 3F                     MOV         DI,word ptr [BX] 
1A5E    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
1A61    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1A64    89 56 DE                  MOV         word ptr -0x22[BP],DX 
1A67    31 C0                     XOR         AX,AX 
1A69    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1A6C    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1A6F    89 7E E4                  MOV         word ptr -0x1c[BP],DI 
1A72    89 4E E6                  MOV         word ptr -0x1a[BP],CX 
1A75    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1A78    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1A7B    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1A7E    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1A81    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
1A84    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1A87    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1A8C    C4 3F                     LES         DI,dword ptr [BX] 
1A8E    89 D8                     MOV         AX,BX 
1A90    8C DA                     MOV         DX,DS 
1A92    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1A96    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1A99    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
1A9C    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1A9F    30 E4                     XOR         AH,AH 
1AA1    50                        PUSH        AX 
1AA2    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1AA5    FF B4 34 02               PUSH        word ptr 0x234[SI] 
1AA9    FF B4 32 02               PUSH        word ptr 0x232[SI] 
1AAD    FF B4 30 02               PUSH        word ptr 0x230[SI] 
1AB1    FF B4 2E 02               PUSH        word ptr 0x22e[SI] 
1AB5    8C D1                     MOV         CX,SS 
1AB7    8D 5E DC                  LEA         BX,-0x24[BP] 
1ABA    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1ABD    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1AC0    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1AC4    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1AC7    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1ACA    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1ACD    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1AD0    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1AD3    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
1AD6    C6 46 ED 00               MOV         byte ptr -0x13[BP],0x00 
1ADA    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1ADD    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1AE0    26 FF B4 32 02            PUSH        word ptr ES:0x232[SI] 
1AE5    26 FF B4 30 02            PUSH        word ptr ES:0x230[SI] 
1AEA    26 FF B4 2E 02            PUSH        word ptr ES:0x22e[SI] 
1AEF    8C D1                     MOV         CX,SS 
1AF1    8D 5E DC                  LEA         BX,-0x24[BP] 
1AF4    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1AF7    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1AFA    FF 5D 04                  CALL        dword ptr 0x4[DI] 
1AFD    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1B00    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1B03    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1B06    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B09    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1B0C    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1B0F    26 FF B4 32 02            PUSH        word ptr ES:0x232[SI] 
1B14    26 8B 84 30 02            MOV         AX,word ptr ES:0x230[SI] 
1B19    26 03 84 34 02            ADD         AX,word ptr ES:0x234[SI] 
1B1E    48                        DEC         AX 
1B1F    50                        PUSH        AX 
1B20    26 FF B4 2E 02            PUSH        word ptr ES:0x22e[SI] 
1B25    8C D1                     MOV         CX,SS 
1B27    8D 5E DC                  LEA         BX,-0x24[BP] 
1B2A    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1B2D    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1B30    FF 5D 04                  CALL        dword ptr 0x4[DI] 
1B33    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1B36    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1B39    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1B3C    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B3F    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1B42    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1B45    26 8B 84 34 02            MOV         AX,word ptr ES:0x234[SI] 
1B4A    48                        DEC         AX 
1B4B    48                        DEC         AX 
1B4C    50                        PUSH        AX 
1B4D    26 8B 84 30 02            MOV         AX,word ptr ES:0x230[SI] 
1B52    40                        INC         AX 
1B53    50                        PUSH        AX 
1B54    26 FF B4 2E 02            PUSH        word ptr ES:0x22e[SI] 
1B59    8C D1                     MOV         CX,SS 
1B5B    8D 5E DC                  LEA         BX,-0x24[BP] 
1B5E    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1B61    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1B64    FF 5D 08                  CALL        dword ptr 0x8[DI] 
1B67    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1B6A    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1B6D    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1B70    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B73    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1B76    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1B79    26 8B 84 34 02            MOV         AX,word ptr ES:0x234[SI] 
1B7E    48                        DEC         AX 
1B7F    48                        DEC         AX 
1B80    50                        PUSH        AX 
1B81    26 8B 84 30 02            MOV         AX,word ptr ES:0x230[SI] 
1B86    40                        INC         AX 
1B87    50                        PUSH        AX 
1B88    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1B8D    26 03 84 32 02            ADD         AX,word ptr ES:0x232[SI] 
1B92    48                        DEC         AX 
1B93    50                        PUSH        AX 
1B94    8C D1                     MOV         CX,SS 
1B96    8D 5E DC                  LEA         BX,-0x24[BP] 
1B99    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1B9C    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1B9F    FF 5D 08                  CALL        dword ptr 0x8[DI] 
1BA2    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1BA5    8B 84 30 02               MOV         AX,word ptr 0x230[SI] 
1BA9    40                        INC         AX 
1BAA    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1BAD    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
1BB2    EB 0F                     JMP         L$290 
1BB4                          L$289:
1BB4    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
1BB7    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
1BBB    30 E4                     XOR         AH,AH 
1BBD    01 46 F8                  ADD         word ptr -0x8[BP],AX 
1BC0    FF 46 F6                  INC         word ptr -0xa[BP] 
1BC3                          L$290:
1BC3    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1BC6    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1BC9    7C 03                     JL          L$291 
1BCB    E9 C5 23                  JMP         L$543 
1BCE                          L$291:
1BCE    D1 E0                     SHL         AX,0x01 
1BD0    D1 E0                     SHL         AX,0x01 
1BD2    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1BD5    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1BD8    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1BDB    3B 84 36 02               CMP         AX,word ptr 0x236[SI] 
1BDF    75 7D                     JNE         L$293 
1BE1    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1BE4    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1BE7    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1BEA    30 E4                     XOR         AH,AH 
1BEC    50                        PUSH        AX 
1BED    C4 5E F2                  LES         BX,dword ptr -0xe[BP] 
1BF0    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1BF5    50                        PUSH        AX 
1BF6    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1BF9    26 8B 84 32 02            MOV         AX,word ptr ES:0x232[SI] 
1BFE    48                        DEC         AX 
1BFF    48                        DEC         AX 
1C00    50                        PUSH        AX 
1C01    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1C04    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1C09    40                        INC         AX 
1C0A    50                        PUSH        AX 
1C0B    8C D1                     MOV         CX,SS 
1C0D    8D 5E DC                  LEA         BX,-0x24[BP] 
1C10    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1C13    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1C16    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1C19    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1C1C    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1C1F    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1C22    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1C25    31 C0                     XOR         AX,AX 
1C27    50                        PUSH        AX 
1C28    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1C2B                          L$292:
1C2B    50                        PUSH        AX 
1C2C    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1C2F    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1C32    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1C37    05 03 00                  ADD         AX,0x0003 
1C3A    50                        PUSH        AX 
1C3B    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1C3E    FF 73 C6                  PUSH        word ptr -0x3a[BP+DI] 
1C41    FF 73 C4                  PUSH        word ptr -0x3c[BP+DI] 
1C44    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1C47    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1C4A    8C D1                     MOV         CX,SS 
1C4C    8D 5E DC                  LEA         BX,-0x24[BP] 
1C4F    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1C52    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1C55    8B 7E EC                  MOV         DI,word ptr -0x14[BP] 
1C58    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1C5B    E9 56 FF                  JMP         L$289 
1C5E                          L$293:
1C5E    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1C61    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1C64    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1C67    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1C6A    31 C0                     XOR         AX,AX 
1C6C    50                        PUSH        AX 
1C6D    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1C70    EB B9                     JMP         L$292 

Routine Size: 604 bytes,    Routine Base: Interface_TEXT + 1A16

1C72                          void far AppInterface::DrawContextMenuRow( int ):
1C72    51                        PUSH        CX 
1C73    56                        PUSH        SI 
1C74    57                        PUSH        DI 
1C75    55                        PUSH        BP 
1C76    89 E5                     MOV         BP,SP 
1C78    83 EC 3E                  SUB         SP,0x003e 
1C7B    89 C6                     MOV         SI,AX 
1C7D    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1C80    89 DF                     MOV         DI,BX 
1C82    8C D2                     MOV         DX,SS 
1C84    8D 46 C2                  LEA         AX,-0x3e[BP] 
1C87    E8 00 00                  CALL        int far BuildContextMenuRows( char const far * far * ) 
1C8A    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1C8D    80 BC 2C 02 00            CMP         byte ptr 0x22c[SI],0x00 
1C92    75 03                     JNE         L$295 
1C94                          L$294:
1C94    E9 9D 01                  JMP         L$298 
1C97                          L$295:
1C97    85 DB                     TEST        BX,BX 
1C99    7C F9                     JL          L$294 
1C9B    39 C3                     CMP         BX,AX 
1C9D    7D F5                     JGE         L$294 
1C9F    31 C9                     XOR         CX,CX 
1CA1    BB 01 00                  MOV         BX,0x0001 
1CA4    B8 00 00                  MOV         AX,offset DataPack far Assets 
1CA7    8C D2                     MOV         DX,SS 
1CA9    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1CAE    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1CB1    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1CB4    8E DA                     MOV         DS,DX 
1CB6    89 C3                     MOV         BX,AX 
1CB8    8A 8F 60 04               MOV         CL,byte ptr 0x460[BX] 
1CBC    30 ED                     XOR         CH,CH 
1CBE    8D 45 01                  LEA         AX,0x1[DI] 
1CC1    F7 E9                     IMUL        CX 
1CC3    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1CC6    8B 9C 30 02               MOV         BX,word ptr 0x230[SI] 
1CCA    43                        INC         BX 
1CCB    89 DA                     MOV         DX,BX 
1CCD    01 C2                     ADD         DX,AX 
1CCF    89 56 EA                  MOV         word ptr -0x16[BP],DX 
1CD2    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
1CD6    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1CD9    8B 84 32 02               MOV         AX,word ptr 0x232[SI] 
1CDD    01 46 F0                  ADD         word ptr -0x10[BP],AX 
1CE0    89 F8                     MOV         AX,DI 
1CE2    F7 E9                     IMUL        CX 
1CE4    01 C3                     ADD         BX,AX 
1CE6    89 5E EE                  MOV         word ptr -0x12[BP],BX 
1CE9    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
1CED    40                        INC         AX 
1CEE    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1CF1    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1CF6    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
1CF9    49                        DEC         CX 
1CFA    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
1CFD    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
1D00    89 56 DA                  MOV         word ptr -0x26[BP],DX 
1D03    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1D06    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1D09    89 46 DE                  MOV         word ptr -0x22[BP],AX 
1D0C    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1D0F    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1D12    89 4E E2                  MOV         word ptr -0x1e[BP],CX 
1D15    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1D18    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1D1B    31 C0                     XOR         AX,AX 
1D1D    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1D20    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1D23    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1D26    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1D29    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
1D2C    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1D2F    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
1D32    8A 97 60 04               MOV         DL,byte ptr 0x460[BX] 
1D36    30 F6                     XOR         DH,DH 
1D38    89 F8                     MOV         AX,DI 
1D3A    F7 EA                     IMUL        DX 
1D3C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1D3F    8B 94 30 02               MOV         DX,word ptr 0x230[SI] 
1D43    42                        INC         DX 
1D44    01 C2                     ADD         DX,AX 
1D46    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1D49    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1D4E    C4 0F                     LES         CX,dword ptr [BX] 
1D50    89 D8                     MOV         AX,BX 
1D52    8C DA                     MOV         DX,DS 
1D54    89 CB                     MOV         BX,CX 
1D56    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
1D5A    89 FB                     MOV         BX,DI 
1D5C    D1 E3                     SHL         BX,0x01 
1D5E    D1 E3                     SHL         BX,0x01 
1D60    89 5E F4                  MOV         word ptr -0xc[BP],BX 
1D63    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1D66    3B BC 36 02               CMP         DI,word ptr 0x236[SI] 
1D6A    75 46                     JNE         L$296 
1D6C    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1D6F    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D72    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1D75    30 E4                     XOR         AH,AH 
1D77    50                        PUSH        AX 
1D78    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
1D7B    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1D80    50                        PUSH        AX 
1D81    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1D84    26 8B 84 32 02            MOV         AX,word ptr ES:0x232[SI] 
1D89    48                        DEC         AX 
1D8A    48                        DEC         AX 
1D8B    50                        PUSH        AX 
1D8C    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1D8F    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1D94    40                        INC         AX 
1D95    50                        PUSH        AX 
1D96    8C D1                     MOV         CX,SS 
1D98    8D 5E DA                  LEA         BX,-0x26[BP] 
1D9B    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1D9E    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1DA1    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1DA4    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1DA7    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1DAA    31 C0                     XOR         AX,AX 
1DAC    50                        PUSH        AX 
1DAD    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1DB0    EB 46                     JMP         L$297 
1DB2                          L$296:
1DB2    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1DB5    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1DB8    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
1DBB    30 F6                     XOR         DH,DH 
1DBD    52                        PUSH        DX 
1DBE    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
1DC1    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1DC6    30 E4                     XOR         AH,AH 
1DC8    50                        PUSH        AX 
1DC9    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1DCC    26 8B 84 32 02            MOV         AX,word ptr ES:0x232[SI] 
1DD1    48                        DEC         AX 
1DD2    48                        DEC         AX 
1DD3    50                        PUSH        AX 
1DD4    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1DD7    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1DDC    40                        INC         AX 
1DDD    50                        PUSH        AX 
1DDE    8C D1                     MOV         CX,SS 
1DE0    8D 5E DA                  LEA         BX,-0x26[BP] 
1DE3    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1DE6    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1DE9    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1DEC    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1DEF    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1DF2    31 C0                     XOR         AX,AX 
1DF4    50                        PUSH        AX 
1DF5    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1DF8                          L$297:
1DF8    50                        PUSH        AX 
1DF9    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1DFC    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1DFF    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1E04    05 03 00                  ADD         AX,0x0003 
1E07    50                        PUSH        AX 
1E08    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
1E0B    FF 72 C4                  PUSH        word ptr -0x3c[BP+SI] 
1E0E    FF 72 C2                  PUSH        word ptr -0x3e[BP+SI] 
1E11    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1E14    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1E17    8C D1                     MOV         CX,SS 
1E19    8D 5E DA                  LEA         BX,-0x26[BP] 
1E1C    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1E1F    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1E22    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1E25    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1E2A    C4 37                     LES         SI,dword ptr [BX] 
1E2C    89 D8                     MOV         AX,BX 
1E2E    8C DA                     MOV         DX,DS 
1E30    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
1E34                          L$298:
1E34    89 EC                     MOV         SP,BP 
1E36    5D                        POP         BP 
1E37    5F                        POP         DI 
1E38    5E                        POP         SI 
1E39    59                        POP         CX 
1E3A    CB                        RETF        

Routine Size: 457 bytes,    Routine Base: Interface_TEXT + 1C72

1E3B                          int far AppInterface::PickContextMenuAction( int, int ):
1E3B    56                        PUSH        SI 
1E3C    57                        PUSH        DI 
1E3D    55                        PUSH        BP 
1E3E    89 E5                     MOV         BP,SP 
1E40    50                        PUSH        AX 
1E41    89 C6                     MOV         SI,AX 
1E43    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1E46    89 CF                     MOV         DI,CX 
1E48    8E DA                     MOV         DS,DX 
1E4A    80 BC 2C 02 00            CMP         byte ptr 0x22c[SI],0x00 
1E4F    74 5D                     JE          L$299 
1E51    3B 9C 2E 02               CMP         BX,word ptr 0x22e[SI] 
1E55    7C 57                     JL          L$299 
1E57    3B 8C 30 02               CMP         CX,word ptr 0x230[SI] 
1E5B    7C 51                     JL          L$299 
1E5D    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
1E61    03 84 32 02               ADD         AX,word ptr 0x232[SI] 
1E65    39 C3                     CMP         BX,AX 
1E67    7D 45                     JGE         L$299 
1E69    8B 84 30 02               MOV         AX,word ptr 0x230[SI] 
1E6D    03 84 34 02               ADD         AX,word ptr 0x234[SI] 
1E71    39 C1                     CMP         CX,AX 
1E73    7D 39                     JGE         L$299 
1E75    31 C9                     XOR         CX,CX 
1E77    BB 01 00                  MOV         BX,0x0001 
1E7A    B8 00 00                  MOV         AX,offset DataPack far Assets 
1E7D    8C D2                     MOV         DX,SS 
1E7F    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1E84    89 C3                     MOV         BX,AX 
1E86    8E DA                     MOV         DS,DX 
1E88    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1E8B    89 F8                     MOV         AX,DI 
1E8D    26 2B 84 30 02            SUB         AX,word ptr ES:0x230[SI] 
1E92    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1E96    30 FF                     XOR         BH,BH 
1E98    48                        DEC         AX 
1E99    99                        CWD         
1E9A    F7 FB                     IDIV        BX 
1E9C    89 C3                     MOV         BX,AX 
1E9E    85 C0                     TEST        AX,AX 
1EA0    7C 0C                     JL          L$299 
1EA2    E8 00 00                  CALL        int far GetContextMenuActionCount() 
1EA5    39 C3                     CMP         BX,AX 
1EA7    7D 05                     JGE         L$299 
1EA9    89 D8                     MOV         AX,BX 
1EAB    E9 92 10                  JMP         L$498 
1EAE                          L$299:
1EAE    B8 FF FF                  MOV         AX,0xffff 
1EB1    E9 8C 10                  JMP         L$498 

Routine Size: 121 bytes,    Routine Base: Interface_TEXT + 1E3B

1EB4                          bool far AppInterface::HandleContextMenuKey( short unsigned ):
1EB4    51                        PUSH        CX 
1EB5    56                        PUSH        SI 
1EB6    89 C6                     MOV         SI,AX 
1EB8    89 D1                     MOV         CX,DX 
1EBA    89 D8                     MOV         AX,BX 
1EBC    83 FB 20                  CMP         BX,0x0020 
1EBF    72 58                     JB          L$304 
1EC1    76 58                     JBE         L$305 
1EC3    81 FB 00 4B               CMP         BX,0x4b00 
1EC7    72 54                     JB          L$306 
1EC9    76 18                     JBE         L$301 
1ECB    81 FB 00 50               CMP         BX,0x5000 
1ECF    74 4E                     JE          L$307 
1ED1    81 FB 00 4D               CMP         BX,0x4d00 
1ED5    E9 8F 00                  JMP         L$312 
1ED8                          L$300:
1ED8    BB 01 00                  MOV         BX,0x0001 
1EDB    89 F0                     MOV         AX,SI 
1EDD    0E                        PUSH        CS 
1EDE    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1EE1    EB 31                     JMP         L$303 
1EE3                          L$301:
1EE3    8E D9                     MOV         DS,CX 
1EE5    8B 9C 36 02               MOV         BX,word ptr 0x236[SI] 
1EE9    8D 47 FF                  LEA         AX,-0x1[BX] 
1EEC    89 84 36 02               MOV         word ptr 0x236[SI],AX 
1EF0    85 C0                     TEST        AX,AX 
1EF2    7D 0A                     JGE         L$302 
1EF4    E8 00 00                  CALL        int far GetContextMenuActionCount() 
1EF7    48                        DEC         AX 
1EF8    8E D9                     MOV         DS,CX 
1EFA    89 84 36 02               MOV         word ptr 0x236[SI],AX 
1EFE                          L$302:
1EFE    89 F0                     MOV         AX,SI 
1F00    89 CA                     MOV         DX,CX 
1F02    0E                        PUSH        CS 
1F03    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1F06    8E D9                     MOV         DS,CX 
1F08    8B 9C 36 02               MOV         BX,word ptr 0x236[SI] 
1F0C    89 F0                     MOV         AX,SI 
1F0E    89 CA                     MOV         DX,CX 
1F10    0E                        PUSH        CS 
1F11    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1F14                          L$303:
1F14    B0 01                     MOV         AL,0x01 
1F16    5E                        POP         SI 
1F17    59                        POP         CX 
1F18    CB                        RETF        
1F19                          L$304:
1F19    EB 3C                     JMP         L$310 
1F1B                          L$305:
1F1B    EB 22                     JMP         L$308 
1F1D                          L$306:
1F1D    EB 30                     JMP         L$309 
1F1F                          L$307:
1F1F    8E D9                     MOV         DS,CX 
1F21    8B 9C 36 02               MOV         BX,word ptr 0x236[SI] 
1F25    8D 47 01                  LEA         AX,0x1[BX] 
1F28    89 84 36 02               MOV         word ptr 0x236[SI],AX 
1F2C    E8 00 00                  CALL        int far GetContextMenuActionCount() 
1F2F    8E D9                     MOV         DS,CX 
1F31    3B 84 36 02               CMP         AX,word ptr 0x236[SI] 
1F35    7F C7                     JG          L$302 
1F37    C7 84 36 02 00 00         MOV         word ptr 0x236[SI],0x0000 
1F3D    EB BF                     JMP         L$302 
1F3F                          L$308:
1F3F    8E D9                     MOV         DS,CX 
1F41    8B 9C 36 02               MOV         BX,word ptr 0x236[SI] 
1F45    89 F0                     MOV         AX,SI 
1F47    89 CA                     MOV         DX,CX 
1F49    0E                        PUSH        CS 
1F4A    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1F4D    EB C5                     JMP         L$303 
1F4F                          L$309:
1F4F    81 FB 00 48               CMP         BX,0x4800 
1F53    74 8E                     JE          L$301 
1F55    EB 12                     JMP         L$313 
1F57                          L$310:
1F57    83 FB 1B                  CMP         BX,0x001b 
1F5A    75 03                     JNE         L$311 
1F5C    E9 79 FF                  JMP         L$300 
1F5F                          L$311:
1F5F    83 FB 0D                  CMP         BX,0x000d 
1F62    74 DB                     JE          L$308 
1F64    83 FB 09                  CMP         BX,0x0009 
1F67                          L$312:
1F67    74 B6                     JE          L$307 
1F69                          L$313:
1F69    30 C0                     XOR         AL,AL 
1F6B    5E                        POP         SI 
1F6C    59                        POP         CX 
1F6D    CB                        RETF        

Routine Size: 186 bytes,    Routine Base: Interface_TEXT + 1EB4

1F6E                          void far AppInterface::UpdateContextMenu( int, int, int ):
1F6E    56                        PUSH        SI 
1F6F    57                        PUSH        DI 
1F70    55                        PUSH        BP 
1F71    89 E5                     MOV         BP,SP 
1F73    83 EC 08                  SUB         SP,0x0008 
1F76    89 C6                     MOV         SI,AX 
1F78    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1F7B    F6 46 0A 02               TEST        byte ptr 0xa[BP],0x02 
1F7F    74 1D                     JE          L$314 
1F81    8E DA                     MOV         DS,DX 
1F83    F6 84 20 02 02            TEST        byte ptr 0x220[SI],0x02 
1F88    75 14                     JNE         L$314 
1F8A    BB 01 00                  MOV         BX,0x0001 
1F8D    0E                        PUSH        CS 
1F8E    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1F91    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1F94    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F97    89 84 20 02               MOV         word ptr 0x220[SI],AX 
1F9B    E9 B1 00                  JMP         L$318 
1F9E                          L$314:
1F9E    89 F0                     MOV         AX,SI 
1FA0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1FA3    0E                        PUSH        CS 
1FA4    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1FA7    85 C0                     TEST        AX,AX 
1FA9    7C 28                     JL          L$315 
1FAB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FAE    3B 84 36 02               CMP         AX,word ptr 0x236[SI] 
1FB2    74 1F                     JE          L$315 
1FB4    8B 9C 36 02               MOV         BX,word ptr 0x236[SI] 
1FB8    89 84 36 02               MOV         word ptr 0x236[SI],AX 
1FBC    89 F0                     MOV         AX,SI 
1FBE    8C DA                     MOV         DX,DS 
1FC0    0E                        PUSH        CS 
1FC1    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1FC4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FC7    8B 9C 36 02               MOV         BX,word ptr 0x236[SI] 
1FCB    89 F0                     MOV         AX,SI 
1FCD    8C DA                     MOV         DX,DS 
1FCF    0E                        PUSH        CS 
1FD0    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1FD3                          L$315:
1FD3    36 C5 3E 00 00            LDS         DI,dword ptr SS:InputDriver far * far Platform::input 
1FD8    8B 1D                     MOV         BX,word ptr [DI] 
1FDA    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1FDD    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
1FE0    8D 5E F8                  LEA         BX,-0x8[BP] 
1FE3    16                        PUSH        SS 
1FE4    53                        PUSH        BX 
1FE5    8C D1                     MOV         CX,SS 
1FE7    8D 5E FC                  LEA         BX,-0x4[BP] 
1FEA    89 F8                     MOV         AX,DI 
1FEC    8C DA                     MOV         DX,DS 
1FEE    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
1FF1    26 FF 5D 20               CALL        dword ptr ES:0x20[DI] 
1FF5    84 C0                     TEST        AL,AL 
1FF7    74 2E                     JE          L$317 
1FF9    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1FFC    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1FFF    89 F0                     MOV         AX,SI 
2001    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2004    0E                        PUSH        CS 
2005    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
2008    85 C0                     TEST        AX,AX 
200A    7C 0D                     JL          L$316 
200C    89 C3                     MOV         BX,AX 
200E    89 F0                     MOV         AX,SI 
2010    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2013    0E                        PUSH        CS 
2014    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
2017    EB 36                     JMP         L$318 
2019                          L$316:
2019    BB 01 00                  MOV         BX,0x0001 
201C    89 F0                     MOV         AX,SI 
201E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2021    0E                        PUSH        CS 
2022    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
2025    EB 28                     JMP         L$318 
2027                          L$317:
2027    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
202C    C4 3F                     LES         DI,dword ptr [BX] 
202E    89 D8                     MOV         AX,BX 
2030    8C DA                     MOV         DX,DS 
2032    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
2036    89 C3                     MOV         BX,AX 
2038    85 C0                     TEST        AX,AX 
203A    74 13                     JE          L$318 
203C    89 F0                     MOV         AX,SI 
203E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2041    0E                        PUSH        CS 
2042    E8 00 00                  CALL        bool far AppInterface::HandleContextMenuKey( short unsigned ) 
2045    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2048    80 BC 2C 02 00            CMP         byte ptr 0x22c[SI],0x00 
204D    75 D8                     JNE         L$317 
204F                          L$318:
204F    89 EC                     MOV         SP,BP 
2051                          L$319:
2051    5D                        POP         BP 
2052    5F                        POP         DI 
2053    E9 8C F3                  JMP         L$233 
2056                          L$320:
2056    CE 20                                           DW	offset L$323
2058    E3 20                                           DW	offset L$324
205A    F8 20                                           DW	offset L$325
205C    62 2A                                           DW	offset L$455
205E    D1 2A                                           DW	offset L$462
2060    32 2B                                           DW	offset L$469

Routine Size: 244 bytes,    Routine Base: Interface_TEXT + 1F6E

2062                          void far AppInterface::ExecuteContextMenuAction( int ):
2062    51                        PUSH        CX 
2063    56                        PUSH        SI 
2064    57                        PUSH        DI 
2065    55                        PUSH        BP 
2066    89 E5                     MOV         BP,SP 
2068    83 EC 62                  SUB         SP,0x0062 
206B    50                        PUSH        AX 
206C    52                        PUSH        DX 
206D    89 DF                     MOV         DI,BX 
206F    8E DA                     MOV         DS,DX 
2071    89 C3                     MOV         BX,AX 
2073    8B B7 38 02               MOV         SI,word ptr 0x238[BX] 
2077    8B 87 3A 02               MOV         AX,word ptr 0x23a[BX] 
207B    89 46 D8                  MOV         word ptr -0x28[BP],AX 
207E    B8 18 00                  MOV         AX,0x0018 
2081    50                        PUSH        AX 
2082    81 C3 3C 02               ADD         BX,0x023c 
2086    89 D1                     MOV         CX,DX 
2088    8C D2                     MOV         DX,SS 
208A    8D 46 9E                  LEA         AX,-0x62[BP] 
208D    9A 00 00 00 00            CALL        strncpy_ 
2092    C6 46 B5 00               MOV         byte ptr -0x4b[BP],0x00 
2096    8D 56 9E                  LEA         DX,-0x62[BP] 
2099    16                        PUSH        SS 
209A    52                        PUSH        DX 
209B    FF 76 D8                  PUSH        word ptr -0x28[BP] 
209E    56                        PUSH        SI 
209F    57                        PUSH        DI 
20A0    B8 00 00                  MOV         AX,Interface_DATA2 
20A3    50                        PUSH        AX 
20A4    B8 A6 02                  MOV         AX,offset L$598 
20A7    50                        PUSH        AX 
20A8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
20AD    83 C4 0E                  ADD         SP,0x000e 
20B0    BB 01 00                  MOV         BX,0x0001 
20B3    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
20B6    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
20B9    0E                        PUSH        CS 
20BA    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
20BD    83 FF 05                  CMP         DI,0x0005 
20C0    76 03                     JBE         L$322 
20C2                          L$321:
20C2    E9 6F FD                  JMP         L$298 
20C5                          L$322:
20C5    89 FB                     MOV         BX,DI 
20C7    D1 E3                     SHL         BX,0x01 
20C9    2E FF A7 56 20            JMP         word ptr CS:L$320[BX] 
20CE                          L$323:
20CE    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
20D1    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
20D4    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
20D8    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
20DC    9A 00 00 00 00            CALL        void far App::PreviousPage() 
20E1    EB DF                     JMP         L$321 
20E3                          L$324:
20E3    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
20E6    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
20E9    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
20ED    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
20F1    9A 00 00 00 00            CALL        void far App::NextPage() 
20F6    EB CA                     JMP         L$321 
20F8                          L$325:
20F8    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
20FB    85 C0                     TEST        AX,AX 
20FD    75 07                     JNE         L$327 
20FF    85 F6                     TEST        SI,SI 
2101    75 03                     JNE         L$327 
2103                          L$326:
2103    E9 FD 08                  JMP         L$453 
2106                          L$327:
2106    8E D8                     MOV         DS,AX 
2108    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
210B    24 7F                     AND         AL,0x7f 
210D    34 C0                     XOR         AL,0xc0 
210F    04 40                     ADD         AL,0x40 
2111    3C 06                     CMP         AL,0x06 
2113    75 EE                     JNE         L$326 
2115    83 C6 14                  ADD         SI,0x0014 
2118    B8 0E 00                  MOV         AX,0x000e 
211B    50                        PUSH        AX 
211C    BB AA 00                  MOV         BX,offset L$554 
211F    B9 00 00                  MOV         CX,Interface_DATA2 
2122    89 F0                     MOV         AX,SI 
2124    8C DA                     MOV         DX,DS 
2126    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
212B    85 D2                     TEST        DX,DX 
212D    75 04                     JNE         L$328 
212F    85 C0                     TEST        AX,AX 
2131    74 D0                     JE          L$326 
2133                          L$328:
2133    B8 0E 00                  MOV         AX,0x000e 
2136    50                        PUSH        AX 
2137    BB AA 00                  MOV         BX,offset L$554 
213A    B9 00 00                  MOV         CX,Interface_DATA2 
213D    89 F0                     MOV         AX,SI 
213F    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
2142    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2147    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
214A    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
214D    8B BF 14 02               MOV         DI,word ptr 0x214[BX] 
2151    8B 9F 16 02               MOV         BX,word ptr 0x216[BX] 
2155    83 C7 42                  ADD         DI,0x0042 
2158    89 5E FE                  MOV         word ptr -0x2[BP],BX 
215B    89 C6                     MOV         SI,AX 
215D    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
2160    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
2166    75 0C                     JNE         L$329 
2168    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
216E    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
2174                          L$329:
2174    BB C5 00                  MOV         BX,offset L$555 
2177    B9 00 00                  MOV         CX,Interface_DATA2 
217A    89 F0                     MOV         AX,SI 
217C    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
217F    9A 00 00 00 00            CALL        strstr_ 
2184    89 C1                     MOV         CX,AX 
2186    85 D2                     TEST        DX,DX 
2188    75 04                     JNE         L$330 
218A    85 C0                     TEST        AX,AX 
218C    74 64                     JE          L$337 
218E                          L$330:
218E    BB 3F 00                  MOV         BX,0x003f 
2191    89 F0                     MOV         AX,SI 
2193    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
2196    9A 00 00 00 00            CALL        strchr_ 
219B    85 D2                     TEST        DX,DX 
219D    75 04                     JNE         L$331 
219F    85 C0                     TEST        AX,AX 
21A1    74 04                     JE          L$332 
21A3                          L$331:
21A3    39 C1                     CMP         CX,AX 
21A5    73 4B                     JAE         L$337 
21A7                          L$332:
21A7    89 F3                     MOV         BX,SI 
21A9    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
21AC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21AF    8C D2                     MOV         DX,SS 
21B1    9A 00 00 00 00            CALL        strcpy_ 
21B6    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21B9    16                        PUSH        SS 
21BA    1F                        POP         DS 
21BB    EB 01                     JMP         L$334 
21BD                          L$333:
21BD    43                        INC         BX 
21BE                          L$334:
21BE    8A 07                     MOV         AL,byte ptr [BX] 
21C0    84 C0                     TEST        AL,AL 
21C2    74 09                     JE          L$335 
21C4    3C 5C                     CMP         AL,0x5c 
21C6    75 F5                     JNE         L$333 
21C8    C6 07 2F                  MOV         byte ptr [BX],0x2f 
21CB    EB F0                     JMP         L$333 
21CD                          L$335:
21CD    BB C9 00                  MOV         BX,offset L$556 
21D0    B9 00 00                  MOV         CX,Interface_DATA2 
21D3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21D6    8C D2                     MOV         DX,SS 
21D8    9A 00 00 00 00            CALL        strstr_ 
21DD    85 D2                     TEST        DX,DX 
21DF    75 04                     JNE         L$336 
21E1    85 C0                     TEST        AX,AX 
21E3    74 10                     JE          L$338 
21E5                          L$336:
21E5    89 C3                     MOV         BX,AX 
21E7    43                        INC         BX 
21E8    43                        INC         BX 
21E9    89 D1                     MOV         CX,DX 
21EB    9A 00 00 00 00            CALL        strcpy_ 
21F0    EB DB                     JMP         L$335 
21F2                          L$337:
21F2    E9 51 01                  JMP         L$356 
21F5                          L$338:
21F5    BB CD 00                  MOV         BX,offset L$557 
21F8    B9 00 00                  MOV         CX,Interface_DATA2 
21FB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21FE    8C D2                     MOV         DX,SS 
2200    9A 00 00 00 00            CALL        strstr_ 
2205    89 46 CE                  MOV         word ptr -0x32[BP],AX 
2208    89 D7                     MOV         DI,DX 
220A    BB D2 00                  MOV         BX,offset L$558 
220D    B9 00 00                  MOV         CX,Interface_DATA2 
2210    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2213    8C D2                     MOV         DX,SS 
2215    9A 00 00 00 00            CALL        strstr_ 
221A    89 C6                     MOV         SI,AX 
221C    89 46 EA                  MOV         word ptr -0x16[BP],AX 
221F    85 D2                     TEST        DX,DX 
2221    75 04                     JNE         L$339 
2223    85 C0                     TEST        AX,AX 
2225    74 06                     JE          L$340 
2227                          L$339:
2227    83 C6 03                  ADD         SI,0x0003 
222A    89 76 EA                  MOV         word ptr -0x16[BP],SI 
222D                          L$340:
222D    85 FF                     TEST        DI,DI 
222F    75 06                     JNE         L$341 
2231    83 7E CE 00               CMP         word ptr -0x32[BP],0x0000 
2235    74 24                     JE          L$343 
2237                          L$341:
2237    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
223A    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
223D    76 1C                     JBE         L$343 
223F    89 7E F2                  MOV         word ptr -0xe[BP],DI 
2242    89 C6                     MOV         SI,AX 
2244    4E                        DEC         SI 
2245    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
2248                          L$342:
2248    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
224C    76 0F                     JBE         L$344 
224E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2251    74 0A                     JE          L$344 
2253    3B 76 EA                  CMP         SI,word ptr -0x16[BP] 
2256    76 05                     JBE         L$344 
2258    4E                        DEC         SI 
2259    EB ED                     JMP         L$342 
225B                          L$343:
225B    EB 6A                     JMP         L$348 
225D                          L$344:
225D    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
2260    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2263    75 06                     JNE         L$345 
2265    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2269    77 33                     JA          L$347 
226B                          L$345:
226B    85 FF                     TEST        DI,DI 
226D    75 06                     JNE         L$346 
226F    83 7E CE 00               CMP         word ptr -0x32[BP],0x0000 
2273    74 52                     JE          L$348 
2275                          L$346:
2275    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
2278    83 C3 03                  ADD         BX,0x0003 
227B    89 F9                     MOV         CX,DI 
227D    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
2280    89 FA                     MOV         DX,DI 
2282    9A 00 00 00 00            CALL        strcpy_ 
2287    BB DB 00                  MOV         BX,offset L$560 
228A    B9 00 00                  MOV         CX,Interface_DATA2 
228D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2290    8C D2                     MOV         DX,SS 
2292    9A 00 00 00 00            CALL        strstr_ 
2297    89 46 CE                  MOV         word ptr -0x32[BP],AX 
229A    89 D7                     MOV         DI,DX 
229C    EB CD                     JMP         L$345 
229E                          L$347:
229E    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
22A1    83 C3 03                  ADD         BX,0x0003 
22A4    89 F9                     MOV         CX,DI 
22A6    89 F0                     MOV         AX,SI 
22A8    8C DA                     MOV         DX,DS 
22AA    9A 00 00 00 00            CALL        strcpy_ 
22AF    BB D6 00                  MOV         BX,offset L$559 
22B2    B9 00 00                  MOV         CX,Interface_DATA2 
22B5    89 F0                     MOV         AX,SI 
22B7    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
22BA    9A 00 00 00 00            CALL        strstr_ 
22BF    89 46 CE                  MOV         word ptr -0x32[BP],AX 
22C2    89 D7                     MOV         DI,DX 
22C4    E9 66 FF                  JMP         L$340 
22C7                          L$348:
22C7    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
22CA    8C 56 F6                  MOV         word ptr -0xa[BP],SS 
22CD    16                        PUSH        SS 
22CE    07                        POP         ES 
22CF    EB 01                     JMP         L$350 
22D1                          L$349:
22D1    43                        INC         BX 
22D2                          L$350:
22D2    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
22D5    80 3F 00                  CMP         byte ptr [BX],0x00 
22D8    74 49                     JE          L$354 
22DA    89 5E E2                  MOV         word ptr -0x1e[BP],BX 
22DD    8C D9                     MOV         CX,DS 
22DF    8D 7E BC                  LEA         DI,-0x44[BP] 
22E2    16                        PUSH        SS 
22E3    1F                        POP         DS 
22E4    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
22E7    A5                        MOVSW       
22E8    A5                        MOVSW       
22E9    A4                        MOVSB       
22EA    8E D9                     MOV         DS,CX 
22EC    80 3F 26                  CMP         byte ptr [BX],0x26 
22EF    75 E0                     JNE         L$349 
22F1    31 F6                     XOR         SI,SI 
22F3    8E D9                     MOV         DS,CX 
22F5    EB 0F                     JMP         L$353 
22F7                          L$351:
22F7    30 E4                     XOR         AH,AH 
22F9    89 C2                     MOV         DX,AX 
22FB                          L$352:
22FB    3A 52 BC                  CMP         DL,byte ptr -0x44[BP+SI] 
22FE    75 D1                     JNE         L$349 
2300    46                        INC         SI 
2301    83 FE 04                  CMP         SI,0x0004 
2304    7D 20                     JGE         L$355 
2306                          L$353:
2306    8B 7E E2                  MOV         DI,word ptr -0x1e[BP] 
2309    01 F7                     ADD         DI,SI 
230B    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
230E    84 C0                     TEST        AL,AL 
2310    74 BF                     JE          L$349 
2312    3C 41                     CMP         AL,0x41 
2314    72 E1                     JB          L$351 
2316    3C 5A                     CMP         AL,0x5a 
2318    77 DD                     JA          L$351 
231A    30 E4                     XOR         AH,AH 
231C    89 C2                     MOV         DX,AX 
231E    83 C2 20                  ADD         DX,0x0020 
2321    EB D8                     JMP         L$352 
2323                          L$354:
2323    E9 AC 06                  JMP         L$451 
2326                          L$355:
2326    8D 4F 05                  LEA         CX,0x5[BX] 
2329    89 C8                     MOV         AX,CX 
232B    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
232E    9A 00 00 00 00            CALL        strlen_ 
2333    40                        INC         AX 
2334    50                        PUSH        AX 
2335    8D 47 01                  LEA         AX,0x1[BX] 
2338    89 CB                     MOV         BX,CX 
233A    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
233D    89 CA                     MOV         DX,CX 
233F    9A 00 00 00 00            CALL        memmove_ 
2344    EB 81                     JMP         L$348 
2346                          L$356:
2346    BB E0 00                  MOV         BX,offset L$561 
2349    B9 00 00                  MOV         CX,Interface_DATA2 
234C    89 F0                     MOV         AX,SI 
234E    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
2351    9A 00 00 00 00            CALL        strstr_ 
2356    3B 56 D6                  CMP         DX,word ptr -0x2a[BP] 
2359    75 5F                     JNE         L$361 
235B    39 F0                     CMP         AX,SI 
235D    75 5B                     JNE         L$361 
235F    BB E3 00                  MOV         BX,offset L$562 
2362    B9 00 00                  MOV         CX,Interface_DATA2 
2365    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2368    8C D2                     MOV         DX,SS 
236A    9A 00 00 00 00            CALL        strcpy_ 
236F    89 F3                     MOV         BX,SI 
2371    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
2374    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
2377    8C D2                     MOV         DX,SS 
2379    9A 00 00 00 00            CALL        strcpy_ 
237E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2381    16                        PUSH        SS 
2382    1F                        POP         DS 
2383    EB 01                     JMP         L$358 
2385                          L$357:
2385    43                        INC         BX 
2386                          L$358:
2386    8A 07                     MOV         AL,byte ptr [BX] 
2388    84 C0                     TEST        AL,AL 
238A    74 09                     JE          L$359 
238C    3C 5C                     CMP         AL,0x5c 
238E    75 F5                     JNE         L$357 
2390    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2393    EB F0                     JMP         L$357 
2395                          L$359:
2395    BB C9 00                  MOV         BX,offset L$556 
2398    B9 00 00                  MOV         CX,Interface_DATA2 
239B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
239E    8C D2                     MOV         DX,SS 
23A0    9A 00 00 00 00            CALL        strstr_ 
23A5    85 D2                     TEST        DX,DX 
23A7    75 04                     JNE         L$360 
23A9    85 C0                     TEST        AX,AX 
23AB    74 10                     JE          L$362 
23AD                          L$360:
23AD    89 C3                     MOV         BX,AX 
23AF    43                        INC         BX 
23B0    43                        INC         BX 
23B1    89 D1                     MOV         CX,DX 
23B3    9A 00 00 00 00            CALL        strcpy_ 
23B8    EB DB                     JMP         L$359 
23BA                          L$361:
23BA    E9 54 01                  JMP         L$380 
23BD                          L$362:
23BD    BB CD 00                  MOV         BX,offset L$557 
23C0    B9 00 00                  MOV         CX,Interface_DATA2 
23C3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23C6    8C D2                     MOV         DX,SS 
23C8    9A 00 00 00 00            CALL        strstr_ 
23CD    89 46 D0                  MOV         word ptr -0x30[BP],AX 
23D0    89 D7                     MOV         DI,DX 
23D2    BB D2 00                  MOV         BX,offset L$558 
23D5    B9 00 00                  MOV         CX,Interface_DATA2 
23D8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23DB    8C D2                     MOV         DX,SS 
23DD    9A 00 00 00 00            CALL        strstr_ 
23E2    89 C1                     MOV         CX,AX 
23E4    89 46 E8                  MOV         word ptr -0x18[BP],AX 
23E7    85 D2                     TEST        DX,DX 
23E9    75 04                     JNE         L$363 
23EB    85 C0                     TEST        AX,AX 
23ED    74 06                     JE          L$364 
23EF                          L$363:
23EF    83 C1 03                  ADD         CX,0x0003 
23F2    89 4E E8                  MOV         word ptr -0x18[BP],CX 
23F5                          L$364:
23F5    85 FF                     TEST        DI,DI 
23F7    75 06                     JNE         L$365 
23F9    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
23FD    74 24                     JE          L$367 
23FF                          L$365:
23FF    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
2402    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2405    76 1C                     JBE         L$367 
2407    89 7E F0                  MOV         word ptr -0x10[BP],DI 
240A    89 C6                     MOV         SI,AX 
240C    4E                        DEC         SI 
240D    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
2410                          L$366:
2410    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2414    76 0F                     JBE         L$368 
2416    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2419    74 0A                     JE          L$368 
241B    3B 76 E8                  CMP         SI,word ptr -0x18[BP] 
241E    76 05                     JBE         L$368 
2420    4E                        DEC         SI 
2421    EB ED                     JMP         L$366 
2423                          L$367:
2423    EB 6A                     JMP         L$372 
2425                          L$368:
2425    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
2428    80 3C 2F                  CMP         byte ptr [SI],0x2f 
242B    75 06                     JNE         L$369 
242D    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2431    77 33                     JA          L$371 
2433                          L$369:
2433    85 FF                     TEST        DI,DI 
2435    75 06                     JNE         L$370 
2437    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
243B    74 52                     JE          L$372 
243D                          L$370:
243D    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
2440    83 C3 03                  ADD         BX,0x0003 
2443    89 F9                     MOV         CX,DI 
2445    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
2448    89 FA                     MOV         DX,DI 
244A    9A 00 00 00 00            CALL        strcpy_ 
244F    BB DB 00                  MOV         BX,offset L$560 
2452    B9 00 00                  MOV         CX,Interface_DATA2 
2455    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2458    8C D2                     MOV         DX,SS 
245A    9A 00 00 00 00            CALL        strstr_ 
245F    89 46 D0                  MOV         word ptr -0x30[BP],AX 
2462    89 D7                     MOV         DI,DX 
2464    EB CD                     JMP         L$369 
2466                          L$371:
2466    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
2469    83 C3 03                  ADD         BX,0x0003 
246C    89 F9                     MOV         CX,DI 
246E    89 F0                     MOV         AX,SI 
2470    8C DA                     MOV         DX,DS 
2472    9A 00 00 00 00            CALL        strcpy_ 
2477    BB D6 00                  MOV         BX,offset L$559 
247A    B9 00 00                  MOV         CX,Interface_DATA2 
247D    89 F0                     MOV         AX,SI 
247F    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
2482    9A 00 00 00 00            CALL        strstr_ 
2487    89 46 D0                  MOV         word ptr -0x30[BP],AX 
248A    89 D7                     MOV         DI,DX 
248C    E9 66 FF                  JMP         L$364 
248F                          L$372:
248F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2492    8C 56 F8                  MOV         word ptr -0x8[BP],SS 
2495    16                        PUSH        SS 
2496    07                        POP         ES 
2497    EB 01                     JMP         L$374 
2499                          L$373:
2499    43                        INC         BX 
249A                          L$374:
249A    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
249D    80 3F 00                  CMP         byte ptr [BX],0x00 
24A0    74 4B                     JE          L$378 
24A2    89 D9                     MOV         CX,BX 
24A4    8C D8                     MOV         AX,DS 
24A6    8C 5E DC                  MOV         word ptr -0x24[BP],DS 
24A9    8D 7E C2                  LEA         DI,-0x3e[BP] 
24AC    16                        PUSH        SS 
24AD    1F                        POP         DS 
24AE    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
24B1    A5                        MOVSW       
24B2    A5                        MOVSW       
24B3    A4                        MOVSB       
24B4    8E D8                     MOV         DS,AX 
24B6    80 3F 26                  CMP         byte ptr [BX],0x26 
24B9    75 DE                     JNE         L$373 
24BB    31 F6                     XOR         SI,SI 
24BD    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
24C0    EB 0F                     JMP         L$377 
24C2                          L$375:
24C2    30 E4                     XOR         AH,AH 
24C4    89 C2                     MOV         DX,AX 
24C6                          L$376:
24C6    3A 52 C2                  CMP         DL,byte ptr -0x3e[BP+SI] 
24C9    75 CE                     JNE         L$373 
24CB    46                        INC         SI 
24CC    83 FE 04                  CMP         SI,0x0004 
24CF    7D 1F                     JGE         L$379 
24D1                          L$377:
24D1    89 CF                     MOV         DI,CX 
24D3    01 F7                     ADD         DI,SI 
24D5    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
24D8    84 C0                     TEST        AL,AL 
24DA    74 BD                     JE          L$373 
24DC    3C 41                     CMP         AL,0x41 
24DE    72 E2                     JB          L$375 
24E0    3C 5A                     CMP         AL,0x5a 
24E2    77 DE                     JA          L$375 
24E4    30 E4                     XOR         AH,AH 
24E6    89 C2                     MOV         DX,AX 
24E8    83 C2 20                  ADD         DX,0x0020 
24EB    EB D9                     JMP         L$376 
24ED                          L$378:
24ED    E9 E2 04                  JMP         L$451 
24F0                          L$379:
24F0    8D 4F 05                  LEA         CX,0x5[BX] 
24F3    89 C8                     MOV         AX,CX 
24F5    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
24F8    9A 00 00 00 00            CALL        strlen_ 
24FD    40                        INC         AX 
24FE    50                        PUSH        AX 
24FF    8D 47 01                  LEA         AX,0x1[BX] 
2502    89 CB                     MOV         BX,CX 
2504    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
2507    89 CA                     MOV         DX,CX 
2509    9A 00 00 00 00            CALL        memmove_ 
250E    E9 7E FF                  JMP         L$372 
2511                          L$380:
2511    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
2514    80 3C 23                  CMP         byte ptr [SI],0x23 
2517    75 5B                     JNE         L$385 
2519    89 FB                     MOV         BX,DI 
251B    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
251E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2521    8C D2                     MOV         DX,SS 
2523    9A 00 00 00 00            CALL        strcpy_ 
2528    BB 23 00                  MOV         BX,0x0023 
252B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
252E    8C D2                     MOV         DX,SS 
2530    9A 00 00 00 00            CALL        strchr_ 
2535    89 C3                     MOV         BX,AX 
2537    85 D2                     TEST        DX,DX 
2539    75 04                     JNE         L$381 
253B    85 C0                     TEST        AX,AX 
253D    74 05                     JE          L$382 
253F                          L$381:
253F    8E DA                     MOV         DS,DX 
2541    C6 07 00                  MOV         byte ptr [BX],0x00 
2544                          L$382:
2544    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2547    8C D2                     MOV         DX,SS 
2549    9A 00 00 00 00            CALL        strlen_ 
254E    8C D2                     MOV         DX,SS 
2550    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2553    89 F3                     MOV         BX,SI 
2555    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
2558    9A 00 00 00 00            CALL        strcpy_ 
255D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2560    16                        PUSH        SS 
2561    1F                        POP         DS 
2562    EB 01                     JMP         L$384 
2564                          L$383:
2564    43                        INC         BX 
2565                          L$384:
2565    8A 07                     MOV         AL,byte ptr [BX] 
2567    84 C0                     TEST        AL,AL 
2569    74 0C                     JE          L$386 
256B    3C 5C                     CMP         AL,0x5c 
256D    75 F5                     JNE         L$383 
256F    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2572    EB F0                     JMP         L$383 
2574                          L$385:
2574    E9 79 01                  JMP         L$406 
2577                          L$386:
2577    BB C9 00                  MOV         BX,offset L$556 
257A    B9 00 00                  MOV         CX,Interface_DATA2 
257D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2580    8C D2                     MOV         DX,SS 
2582    9A 00 00 00 00            CALL        strstr_ 
2587    85 D2                     TEST        DX,DX 
2589    75 04                     JNE         L$387 
258B    85 C0                     TEST        AX,AX 
258D    74 0D                     JE          L$388 
258F                          L$387:
258F    89 C3                     MOV         BX,AX 
2591    43                        INC         BX 
2592    43                        INC         BX 
2593    89 D1                     MOV         CX,DX 
2595    9A 00 00 00 00            CALL        strcpy_ 
259A    EB DB                     JMP         L$386 
259C                          L$388:
259C    BB CD 00                  MOV         BX,offset L$557 
259F    B9 00 00                  MOV         CX,Interface_DATA2 
25A2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25A5    8C D2                     MOV         DX,SS 
25A7    9A 00 00 00 00            CALL        strstr_ 
25AC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
25AF    89 D7                     MOV         DI,DX 
25B1    BB D2 00                  MOV         BX,offset L$558 
25B4    B9 00 00                  MOV         CX,Interface_DATA2 
25B7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25BA    8C D2                     MOV         DX,SS 
25BC    9A 00 00 00 00            CALL        strstr_ 
25C1    89 C1                     MOV         CX,AX 
25C3    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
25C6    85 D2                     TEST        DX,DX 
25C8    75 04                     JNE         L$389 
25CA    85 C0                     TEST        AX,AX 
25CC    74 06                     JE          L$390 
25CE                          L$389:
25CE    83 C1 03                  ADD         CX,0x0003 
25D1    89 4E E4                  MOV         word ptr -0x1c[BP],CX 
25D4                          L$390:
25D4    85 FF                     TEST        DI,DI 
25D6    75 06                     JNE         L$391 
25D8    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
25DC    74 24                     JE          L$393 
25DE                          L$391:
25DE    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
25E1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25E4    76 1C                     JBE         L$393 
25E6    89 7E EE                  MOV         word ptr -0x12[BP],DI 
25E9    89 C6                     MOV         SI,AX 
25EB    4E                        DEC         SI 
25EC    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
25EF                          L$392:
25EF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25F3    76 0F                     JBE         L$394 
25F5    80 3C 2F                  CMP         byte ptr [SI],0x2f 
25F8    74 0A                     JE          L$394 
25FA    3B 76 E4                  CMP         SI,word ptr -0x1c[BP] 
25FD    76 05                     JBE         L$394 
25FF    4E                        DEC         SI 
2600    EB ED                     JMP         L$392 
2602                          L$393:
2602    EB 6A                     JMP         L$398 
2604                          L$394:
2604    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
2607    80 3C 2F                  CMP         byte ptr [SI],0x2f 
260A    75 06                     JNE         L$395 
260C    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2610    77 33                     JA          L$397 
2612                          L$395:
2612    85 FF                     TEST        DI,DI 
2614    75 06                     JNE         L$396 
2616    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
261A    74 52                     JE          L$398 
261C                          L$396:
261C    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
261F    83 C3 03                  ADD         BX,0x0003 
2622    89 F9                     MOV         CX,DI 
2624    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2627    89 FA                     MOV         DX,DI 
2629    9A 00 00 00 00            CALL        strcpy_ 
262E    BB DB 00                  MOV         BX,offset L$560 
2631    B9 00 00                  MOV         CX,Interface_DATA2 
2634    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2637    8C D2                     MOV         DX,SS 
2639    9A 00 00 00 00            CALL        strstr_ 
263E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2641    89 D7                     MOV         DI,DX 
2643    EB CD                     JMP         L$395 
2645                          L$397:
2645    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2648    83 C3 03                  ADD         BX,0x0003 
264B    89 F9                     MOV         CX,DI 
264D    89 F0                     MOV         AX,SI 
264F    8C DA                     MOV         DX,DS 
2651    9A 00 00 00 00            CALL        strcpy_ 
2656    BB D6 00                  MOV         BX,offset L$559 
2659    B9 00 00                  MOV         CX,Interface_DATA2 
265C    89 F0                     MOV         AX,SI 
265E    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
2661    9A 00 00 00 00            CALL        strstr_ 
2666    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2669    89 D7                     MOV         DI,DX 
266B    E9 66 FF                  JMP         L$390 
266E                          L$398:
266E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2671    8C 56 D4                  MOV         word ptr -0x2c[BP],SS 
2674    16                        PUSH        SS 
2675    07                        POP         ES 
2676    EB 01                     JMP         L$400 
2678                          L$399:
2678    43                        INC         BX 
2679                          L$400:
2679    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
267C    80 3F 00                  CMP         byte ptr [BX],0x00 
267F    74 4B                     JE          L$404 
2681    89 D9                     MOV         CX,BX 
2683    8C D8                     MOV         AX,DS 
2685    8C 5E DE                  MOV         word ptr -0x22[BP],DS 
2688    8D 7E B6                  LEA         DI,-0x4a[BP] 
268B    16                        PUSH        SS 
268C    1F                        POP         DS 
268D    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2690    A5                        MOVSW       
2691    A5                        MOVSW       
2692    A4                        MOVSB       
2693    8E D8                     MOV         DS,AX 
2695    80 3F 26                  CMP         byte ptr [BX],0x26 
2698    75 DE                     JNE         L$399 
269A    31 F6                     XOR         SI,SI 
269C    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
269F    EB 0F                     JMP         L$403 
26A1                          L$401:
26A1    30 E4                     XOR         AH,AH 
26A3    89 C2                     MOV         DX,AX 
26A5                          L$402:
26A5    3A 52 B6                  CMP         DL,byte ptr -0x4a[BP+SI] 
26A8    75 CE                     JNE         L$399 
26AA    46                        INC         SI 
26AB    83 FE 04                  CMP         SI,0x0004 
26AE    7D 1F                     JGE         L$405 
26B0                          L$403:
26B0    89 CF                     MOV         DI,CX 
26B2    01 F7                     ADD         DI,SI 
26B4    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
26B7    84 C0                     TEST        AL,AL 
26B9    74 BD                     JE          L$399 
26BB    3C 41                     CMP         AL,0x41 
26BD    72 E2                     JB          L$401 
26BF    3C 5A                     CMP         AL,0x5a 
26C1    77 DE                     JA          L$401 
26C3    30 E4                     XOR         AH,AH 
26C5    89 C2                     MOV         DX,AX 
26C7    83 C2 20                  ADD         DX,0x0020 
26CA    EB D9                     JMP         L$402 
26CC                          L$404:
26CC    E9 03 03                  JMP         L$451 
26CF                          L$405:
26CF    8D 4F 05                  LEA         CX,0x5[BX] 
26D2    89 C8                     MOV         AX,CX 
26D4    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
26D7    9A 00 00 00 00            CALL        strlen_ 
26DC    40                        INC         AX 
26DD    50                        PUSH        AX 
26DE    8D 47 01                  LEA         AX,0x1[BX] 
26E1    89 CB                     MOV         BX,CX 
26E3    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
26E6    89 CA                     MOV         DX,CX 
26E8    9A 00 00 00 00            CALL        memmove_ 
26ED    E9 7E FF                  JMP         L$398 
26F0                          L$406:
26F0    BB 3F 00                  MOV         BX,0x003f 
26F3    89 F8                     MOV         AX,DI 
26F5    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
26F8    9A 00 00 00 00            CALL        strchr_ 
26FD    89 C1                     MOV         CX,AX 
26FF    85 D2                     TEST        DX,DX 
2701    75 04                     JNE         L$407 
2703    85 C0                     TEST        AX,AX 
2705    74 3C                     JE          L$411 
2707                          L$407:
2707    BB 2F 00                  MOV         BX,0x002f 
270A    89 F8                     MOV         AX,DI 
270C    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
270F    9A 00 00 00 00            CALL        strchr_ 
2714                          L$408:
2714    89 46 DA                  MOV         word ptr -0x26[BP],AX 
2717    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
271A    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
271E    75 06                     JNE         L$409 
2720    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
2724    74 3D                     JE          L$413 
2726                          L$409:
2726    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
2729    40                        INC         AX 
272A    BB 2F 00                  MOV         BX,0x002f 
272D    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
2730    9A 00 00 00 00            CALL        strchr_ 
2735    85 D2                     TEST        DX,DX 
2737    75 04                     JNE         L$410 
2739    85 C0                     TEST        AX,AX 
273B    74 5E                     JE          L$416 
273D                          L$410:
273D    39 C8                     CMP         AX,CX 
273F    73 5A                     JAE         L$416 
2741    EB D1                     JMP         L$408 
2743                          L$411:
2743    BB E9 00                  MOV         BX,offset L$563 
2746    B9 00 00                  MOV         CX,Interface_DATA2 
2749    89 F8                     MOV         AX,DI 
274B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
274E    9A 00 00 00 00            CALL        strstr_ 
2753    85 D2                     TEST        DX,DX 
2755    75 04                     JNE         L$412 
2757    85 C0                     TEST        AX,AX 
2759    74 0A                     JE          L$414 
275B                          L$412:
275B    05 03 00                  ADD         AX,0x0003 
275E    BB 2F 00                  MOV         BX,0x002f 
2761    EB 0A                     JMP         L$415 
2763                          L$413:
2763    EB 36                     JMP         L$416 
2765                          L$414:
2765    BB 2F 00                  MOV         BX,0x002f 
2768    89 F8                     MOV         AX,DI 
276A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
276D                          L$415:
276D    9A 00 00 00 00            CALL        strrchr_ 
2772    89 46 DA                  MOV         word ptr -0x26[BP],AX 
2775    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
2778    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
277C    75 1D                     JNE         L$416 
277E    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
2782    75 17                     JNE         L$416 
2784    89 F8                     MOV         AX,DI 
2786    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2789    9A 00 00 00 00            CALL        strlen_ 
278E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2791    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
2794    89 FA                     MOV         DX,DI 
2796    01 C2                     ADD         DX,AX 
2798    89 56 DA                  MOV         word ptr -0x26[BP],DX 
279B                          L$416:
279B    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
279E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
27A1    75 3C                     JNE         L$421 
27A3    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
27A6                          L$417:
27A6    80 3C 2F                  CMP         byte ptr [SI],0x2f 
27A9    75 03                     JNE         L$418 
27AB    46                        INC         SI 
27AC    EB F8                     JMP         L$417 
27AE                          L$418:
27AE    BB ED 00                  MOV         BX,offset L$564 
27B1    B9 00 00                  MOV         CX,Interface_DATA2 
27B4    89 F8                     MOV         AX,DI 
27B6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
27B9    9A 00 00 00 00            CALL        strstr_ 
27BE    85 D2                     TEST        DX,DX 
27C0    75 04                     JNE         L$419 
27C2    85 C0                     TEST        AX,AX 
27C4    74 19                     JE          L$421 
27C6                          L$419:
27C6    05 03 00                  ADD         AX,0x0003 
27C9    BB 2F 00                  MOV         BX,0x002f 
27CC    9A 00 00 00 00            CALL        strchr_ 
27D1    85 D2                     TEST        DX,DX 
27D3    75 04                     JNE         L$420 
27D5    85 C0                     TEST        AX,AX 
27D7    74 06                     JE          L$421 
27D9                          L$420:
27D9    89 46 DA                  MOV         word ptr -0x26[BP],AX 
27DC    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
27DF                          L$421:
27DF    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
27E3    75 06                     JNE         L$422 
27E5    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
27E9    74 3C                     JE          L$427 
27EB                          L$422:
27EB    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27EE    16                        PUSH        SS 
27EF    1F                        POP         DS 
27F0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
27F3    8E C1                     MOV         ES,CX 
27F5    EB 08                     JMP         L$424 
27F7                          L$423:
27F7    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
27FA    88 17                     MOV         byte ptr [BX],DL 
27FC    89 C3                     MOV         BX,AX 
27FE    47                        INC         DI 
27FF                          L$424:
27FF    8D 47 01                  LEA         AX,0x1[BX] 
2802    3B 4E D2                  CMP         CX,word ptr -0x2e[BP] 
2805    75 F0                     JNE         L$423 
2807    3B 7E DA                  CMP         DI,word ptr -0x26[BP] 
280A    75 EB                     JNE         L$423 
280C    C6 07 2F                  MOV         byte ptr [BX],0x2f 
280F    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
2812    89 C3                     MOV         BX,AX 
2814    8E C2                     MOV         ES,DX 
2816    EB 04                     JMP         L$426 
2818                          L$425:
2818    88 07                     MOV         byte ptr [BX],AL 
281A    43                        INC         BX 
281B    46                        INC         SI 
281C                          L$426:
281C    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
281F    84 C0                     TEST        AL,AL 
2821    75 F5                     JNE         L$425 
2823    88 07                     MOV         byte ptr [BX],AL 
2825    EB 1F                     JMP         L$428 
2827                          L$427:
2827    BB F1 00                  MOV         BX,offset L$565 
282A    B9 00 00                  MOV         CX,Interface_DATA2 
282D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2830    8C D2                     MOV         DX,SS 
2832    9A 00 00 00 00            CALL        strcpy_ 
2837    89 F3                     MOV         BX,SI 
2839    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
283C    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
283F    8C D2                     MOV         DX,SS 
2841    9A 00 00 00 00            CALL        strcpy_ 
2846                          L$428:
2846    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2849    16                        PUSH        SS 
284A    1F                        POP         DS 
284B    EB 01                     JMP         L$430 
284D                          L$429:
284D    43                        INC         BX 
284E                          L$430:
284E    8A 07                     MOV         AL,byte ptr [BX] 
2850    84 C0                     TEST        AL,AL 
2852    74 09                     JE          L$431 
2854    3C 5C                     CMP         AL,0x5c 
2856    75 F5                     JNE         L$429 
2858    C6 07 2F                  MOV         byte ptr [BX],0x2f 
285B    EB F0                     JMP         L$429 
285D                          L$431:
285D    BB C9 00                  MOV         BX,offset L$556 
2860    B9 00 00                  MOV         CX,Interface_DATA2 
2863    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2866    8C D2                     MOV         DX,SS 
2868    9A 00 00 00 00            CALL        strstr_ 
286D    85 D2                     TEST        DX,DX 
286F    75 04                     JNE         L$432 
2871    85 C0                     TEST        AX,AX 
2873    74 0D                     JE          L$433 
2875                          L$432:
2875    89 C3                     MOV         BX,AX 
2877    43                        INC         BX 
2878    43                        INC         BX 
2879    89 D1                     MOV         CX,DX 
287B    9A 00 00 00 00            CALL        strcpy_ 
2880    EB DB                     JMP         L$431 
2882                          L$433:
2882    BB CD 00                  MOV         BX,offset L$557 
2885    B9 00 00                  MOV         CX,Interface_DATA2 
2888    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
288B    8C D2                     MOV         DX,SS 
288D    9A 00 00 00 00            CALL        strstr_ 
2892    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2895    89 D7                     MOV         DI,DX 
2897    BB D2 00                  MOV         BX,offset L$558 
289A    B9 00 00                  MOV         CX,Interface_DATA2 
289D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28A0    8C D2                     MOV         DX,SS 
28A2    9A 00 00 00 00            CALL        strstr_ 
28A7    89 C1                     MOV         CX,AX 
28A9    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
28AC    85 D2                     TEST        DX,DX 
28AE    75 04                     JNE         L$434 
28B0    85 C0                     TEST        AX,AX 
28B2    74 06                     JE          L$435 
28B4                          L$434:
28B4    83 C1 03                  ADD         CX,0x0003 
28B7    89 4E E6                  MOV         word ptr -0x1a[BP],CX 
28BA                          L$435:
28BA    85 FF                     TEST        DI,DI 
28BC    75 06                     JNE         L$436 
28BE    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
28C2    74 24                     JE          L$438 
28C4                          L$436:
28C4    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
28C7    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28CA    76 1C                     JBE         L$438 
28CC    89 7E EC                  MOV         word ptr -0x14[BP],DI 
28CF    89 C6                     MOV         SI,AX 
28D1    4E                        DEC         SI 
28D2    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
28D5                          L$437:
28D5    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28D9    76 0F                     JBE         L$439 
28DB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
28DE    74 0A                     JE          L$439 
28E0    3B 76 E6                  CMP         SI,word ptr -0x1a[BP] 
28E3    76 05                     JBE         L$439 
28E5    4E                        DEC         SI 
28E6    EB ED                     JMP         L$437 
28E8                          L$438:
28E8    EB 6A                     JMP         L$443 
28EA                          L$439:
28EA    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
28ED    80 3C 2F                  CMP         byte ptr [SI],0x2f 
28F0    75 06                     JNE         L$440 
28F2    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28F6    77 33                     JA          L$442 
28F8                          L$440:
28F8    85 FF                     TEST        DI,DI 
28FA    75 06                     JNE         L$441 
28FC    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
2900    74 52                     JE          L$443 
2902                          L$441:
2902    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2905    83 C3 03                  ADD         BX,0x0003 
2908    89 F9                     MOV         CX,DI 
290A    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
290D    89 FA                     MOV         DX,DI 
290F    9A 00 00 00 00            CALL        strcpy_ 
2914    BB DB 00                  MOV         BX,offset L$560 
2917    B9 00 00                  MOV         CX,Interface_DATA2 
291A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
291D    8C D2                     MOV         DX,SS 
291F    9A 00 00 00 00            CALL        strstr_ 
2924    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2927    89 D7                     MOV         DI,DX 
2929    EB CD                     JMP         L$440 
292B                          L$442:
292B    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
292E    83 C3 03                  ADD         BX,0x0003 
2931    89 F9                     MOV         CX,DI 
2933    89 F0                     MOV         AX,SI 
2935    8C DA                     MOV         DX,DS 
2937    9A 00 00 00 00            CALL        strcpy_ 
293C    BB D6 00                  MOV         BX,offset L$559 
293F    B9 00 00                  MOV         CX,Interface_DATA2 
2942    89 F0                     MOV         AX,SI 
2944    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
2947    9A 00 00 00 00            CALL        strstr_ 
294C    89 46 FC                  MOV         word ptr -0x4[BP],AX 
294F    89 D7                     MOV         DI,DX 
2951    E9 66 FF                  JMP         L$435 
2954                          L$443:
2954    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2957    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
295A    16                        PUSH        SS 
295B    07                        POP         ES 
295C    EB 01                     JMP         L$445 
295E                          L$444:
295E    43                        INC         BX 
295F                          L$445:
295F    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2962    80 3F 00                  CMP         byte ptr [BX],0x00 
2965    74 49                     JE          L$449 
2967    89 5E E0                  MOV         word ptr -0x20[BP],BX 
296A    8C D9                     MOV         CX,DS 
296C    8D 7E C8                  LEA         DI,-0x38[BP] 
296F    16                        PUSH        SS 
2970    1F                        POP         DS 
2971    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2974    A5                        MOVSW       
2975    A5                        MOVSW       
2976    A4                        MOVSB       
2977    8E D9                     MOV         DS,CX 
2979    80 3F 26                  CMP         byte ptr [BX],0x26 
297C    75 E0                     JNE         L$444 
297E    31 F6                     XOR         SI,SI 
2980    8E D9                     MOV         DS,CX 
2982    EB 0F                     JMP         L$448 
2984                          L$446:
2984    30 E4                     XOR         AH,AH 
2986    89 C2                     MOV         DX,AX 
2988                          L$447:
2988    3A 52 C8                  CMP         DL,byte ptr -0x38[BP+SI] 
298B    75 D1                     JNE         L$444 
298D    46                        INC         SI 
298E    83 FE 04                  CMP         SI,0x0004 
2991    7D 1F                     JGE         L$450 
2993                          L$448:
2993    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
2996    01 F7                     ADD         DI,SI 
2998    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
299B    84 C0                     TEST        AL,AL 
299D    74 BF                     JE          L$444 
299F    3C 41                     CMP         AL,0x41 
29A1    72 E1                     JB          L$446 
29A3    3C 5A                     CMP         AL,0x5a 
29A5    77 DD                     JA          L$446 
29A7    30 E4                     XOR         AH,AH 
29A9    89 C2                     MOV         DX,AX 
29AB    83 C2 20                  ADD         DX,0x0020 
29AE    EB D8                     JMP         L$447 
29B0                          L$449:
29B0    EB 20                     JMP         L$451 
29B2                          L$450:
29B2    8D 4F 05                  LEA         CX,0x5[BX] 
29B5    89 C8                     MOV         AX,CX 
29B7    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
29BA    9A 00 00 00 00            CALL        strlen_ 
29BF    40                        INC         AX 
29C0    50                        PUSH        AX 
29C1    8D 47 01                  LEA         AX,0x1[BX] 
29C4    89 CB                     MOV         BX,CX 
29C6    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
29C9    89 CA                     MOV         DX,CX 
29CB    9A 00 00 00 00            CALL        memmove_ 
29D0    EB 82                     JMP         L$443 
29D2                          L$451:
29D2    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
29D5    8C D2                     MOV         DX,SS 
29D7    52                        PUSH        DX 
29D8    53                        PUSH        BX 
29D9    B8 00 00                  MOV         AX,Interface_DATA2 
29DC    50                        PUSH        AX 
29DD    B8 C7 02                  MOV         AX,offset L$599 
29E0    50                        PUSH        AX 
29E1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
29E6    83 C4 08                  ADD         SP,0x0008 
29E9    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
29EC    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
29EF    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
29F3    8B B4 16 02               MOV         SI,word ptr 0x216[SI] 
29F7    89 D1                     MOV         CX,DX 
29F9    89 F2                     MOV         DX,SI 
29FB                          L$452:
29FB    9A 00 00 00 00            CALL        void far App::DownloadURL( char const far * ) 
2A00    E9 31 F4                  JMP         L$298 
2A03                          L$453:
2A03    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2A06    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2A09    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
2A0D    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
2A10    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
2A14    80 7F 42 00               CMP         byte ptr 0x42[BX],0x00 
2A18    74 2B                     JE          L$454 
2A1A    83 C3 42                  ADD         BX,0x0042 
2A1D    1E                        PUSH        DS 
2A1E    53                        PUSH        BX 
2A1F    B8 00 00                  MOV         AX,Interface_DATA2 
2A22    50                        PUSH        AX 
2A23    B8 E0 02                  MOV         AX,offset L$600 
2A26    50                        PUSH        AX 
2A27    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2A2C    83 C4 08                  ADD         SP,0x0008 
2A2F    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2A32    89 F3                     MOV         BX,SI 
2A34    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
2A38    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
2A3C    89 C3                     MOV         BX,AX 
2A3E    83 C3 42                  ADD         BX,0x0042 
2A41    89 D1                     MOV         CX,DX 
2A43    EB B6                     JMP         L$452 
2A45                          L$454:
2A45    B8 00 00                  MOV         AX,Interface_DATA2 
2A48    50                        PUSH        AX 
2A49    B8 FC 02                  MOV         AX,offset L$601 
2A4C    50                        PUSH        AX 
2A4D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2A52    83 C4 04                  ADD         SP,0x0004 
2A55    31 C0                     XOR         AX,AX 
2A57    50                        PUSH        AX 
2A58    BB 27 03                  MOV         BX,offset L$602 
2A5B    B9 00 00                  MOV         CX,Interface_DATA2 
2A5E    89 F0                     MOV         AX,SI 
2A60    EB 65                     JMP         L$461 
2A62                          L$455:
2A62    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2A66    24 01                     AND         AL,0x01 
2A68    75 04                     JNE         L$456 
2A6A    B0 01                     MOV         AL,0x01 
2A6C    EB 02                     JMP         L$457 
2A6E                          L$456:
2A6E    30 C0                     XOR         AL,AL 
2A70                          L$457:
2A70    24 01                     AND         AL,0x01 
2A72    36 80 26 00 00 FE         AND         byte ptr SS:AppConfig far App::config,0xfe 
2A78    36 08 06 00 00            OR          byte ptr SS:AppConfig far App::config,AL 
2A7D    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2A81    24 01                     AND         AL,0x01 
2A83    74 36                     JE          L$459 
2A85    9A 00 00 00 00            CALL        void far ImageDecoder::Allocate() 
2A8A    31 C0                     XOR         AX,AX 
2A8C    50                        PUSH        AX 
2A8D    BB 43 03                  MOV         BX,offset L$603 
2A90    B9 00 00                  MOV         CX,Interface_DATA2 
2A93    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
2A96    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
2A99    0E                        PUSH        CS 
2A9A    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2A9D                          L$458:
2A9D    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2AA0    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2AA3    C5 B7 14 02               LDS         SI,dword ptr 0x214[BX] 
2AA7    8B 9C 5A 02               MOV         BX,word ptr 0x25a[SI] 
2AAB    8B 8C 5C 02               MOV         CX,word ptr 0x25c[SI] 
2AAF    89 F0                     MOV         AX,SI 
2AB1    8C DA                     MOV         DX,DS 
2AB3    9A 00 00 00 00            CALL        void far App::LoadImageNodeContent( Node far * ) 
2AB8    E9 79 F3                  JMP         L$298 
2ABB                          L$459:
2ABB    30 E4                     XOR         AH,AH 
2ABD    50                        PUSH        AX 
2ABE    BB 4E 03                  MOV         BX,offset L$604 
2AC1    B9 00 00                  MOV         CX,Interface_DATA2 
2AC4                          L$460:
2AC4    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
2AC7                          L$461:
2AC7    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
2ACA    0E                        PUSH        CS 
2ACB    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2ACE    E9 63 F3                  JMP         L$298 
2AD1                          L$462:
2AD1    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2AD5    24 01                     AND         AL,0x01 
2AD7    75 03                     JNE         L$464 
2AD9                          L$463:
2AD9    E9 58 F3                  JMP         L$298 
2ADC                          L$464:
2ADC    B1 03                     MOV         CL,0x03 
2ADE    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2AE2    D2 E8                     SHR         AL,CL 
2AE4    24 01                     AND         AL,0x01 
2AE6    75 04                     JNE         L$465 
2AE8    B0 01                     MOV         AL,0x01 
2AEA    EB 02                     JMP         L$466 
2AEC                          L$465:
2AEC    30 C0                     XOR         AL,AL 
2AEE                          L$466:
2AEE    24 01                     AND         AL,0x01 
2AF0    36 80 26 01 00 F7         AND         byte ptr SS:AppConfig far App::config+0x1,0xf7 
2AF6    B1 03                     MOV         CL,0x03 
2AF8    D2 E0                     SHL         AL,CL 
2AFA    36 08 06 01 00            OR          byte ptr SS:AppConfig far App::config+0x1,AL 
2AFF    31 C0                     XOR         AX,AX 
2B01    50                        PUSH        AX 
2B02    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B06    D2 E8                     SHR         AL,CL 
2B08    24 01                     AND         AL,0x01 
2B0A    74 05                     JE          L$467 
2B0C    BB 5A 03                  MOV         BX,offset L$605 
2B0F    EB 03                     JMP         L$468 
2B11                          L$467:
2B11    BB 63 03                  MOV         BX,offset L$606 
2B14                          L$468:
2B14    B8 00 00                  MOV         AX,Interface_DATA2 
2B17    89 C1                     MOV         CX,AX 
2B19    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
2B1C    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
2B1F    0E                        PUSH        CS 
2B20    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2B23    B1 03                     MOV         CL,0x03 
2B25    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B29    D2 E8                     SHR         AL,CL 
2B2B    24 01                     AND         AL,0x01 
2B2D    74 AA                     JE          L$463 
2B2F    E9 6B FF                  JMP         L$458 
2B32                          L$469:
2B32    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2B36    24 01                     AND         AL,0x01 
2B38    74 9F                     JE          L$463 
2B3A    B1 04                     MOV         CL,0x04 
2B3C    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B40    D2 E8                     SHR         AL,CL 
2B42    24 01                     AND         AL,0x01 
2B44    75 04                     JNE         L$470 
2B46    B0 01                     MOV         AL,0x01 
2B48    EB 02                     JMP         L$471 
2B4A                          L$470:
2B4A    30 C0                     XOR         AL,AL 
2B4C                          L$471:
2B4C    24 01                     AND         AL,0x01 
2B4E    36 80 26 01 00 EF         AND         byte ptr SS:AppConfig far App::config+0x1,0xef 
2B54    B1 04                     MOV         CL,0x04 
2B56    D2 E0                     SHL         AL,CL 
2B58    36 08 06 01 00            OR          byte ptr SS:AppConfig far App::config+0x1,AL 
2B5D    31 C0                     XOR         AX,AX 
2B5F    50                        PUSH        AX 
2B60    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B64    D2 E8                     SHR         AL,CL 
2B66    24 01                     AND         AL,0x01 
2B68    74 05                     JE          L$472 
2B6A    BB 6D 03                  MOV         BX,offset L$607 
2B6D    EB 03                     JMP         L$473 
2B6F                          L$472:
2B6F    BB 7C 03                  MOV         BX,offset L$608 
2B72                          L$473:
2B72    B8 00 00                  MOV         AX,Interface_DATA2 
2B75    89 C1                     MOV         CX,AX 
2B77    E9 4A FF                  JMP         L$460 

Routine Size: 2840 bytes,    Routine Base: Interface_TEXT + 2062

2B7A                          bool far AppInterface::IsOverNode( Node far *, int, int ):
2B7A    56                        PUSH        SI 
2B7B    57                        PUSH        DI 
2B7C    55                        PUSH        BP 
2B7D    89 E5                     MOV         BP,SP 
2B7F    50                        PUSH        AX 
2B80    50                        PUSH        AX 
2B81    89 C6                     MOV         SI,AX 
2B83    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2B86    89 DF                     MOV         DI,BX 
2B88    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2B8B    85 C9                     TEST        CX,CX 
2B8D    75 04                     JNE         L$474 
2B8F    85 DB                     TEST        BX,BX 
2B91    74 23                     JE          L$477 
2B93                          L$474:
2B93    0E                        PUSH        CS 
2B94    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2B97    84 C0                     TEST        AL,AL 
2B99    74 1D                     JE          L$478 
2B9B    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2B9E    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2BA1    89 F8                     MOV         AX,DI 
2BA3    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2BA6    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2BAB    84 C0                     TEST        AL,AL 
2BAD    75 03                     JNE         L$476 
2BAF                          L$475:
2BAF    E9 5C EE                  JMP         L$286 
2BB2                          L$476:
2BB2    B0 01                     MOV         AL,0x01 
2BB4    EB F9                     JMP         L$475 
2BB6                          L$477:
2BB6    EB 59                     JMP         L$479 
2BB8                          L$478:
2BB8    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
2BBB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2BBE    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2BC2    7C 4D                     JL          L$479 
2BC4    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
2BC7    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2BCB    7C 44                     JL          L$479 
2BCD    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2BD1    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2BD5    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
2BD8    7E 37                     JLE         L$479 
2BDA    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2BDE    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2BE2    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
2BE5    7E 2A                     JLE         L$479 
2BE7    8D 5E 0C                  LEA         BX,0xc[BP] 
2BEA    16                        PUSH        SS 
2BEB    53                        PUSH        BX 
2BEC    8C D1                     MOV         CX,SS 
2BEE    8D 5E 0A                  LEA         BX,0xa[BP] 
2BF1    89 F0                     MOV         AX,SI 
2BF3    8C DA                     MOV         DX,DS 
2BF5    0E                        PUSH        CS 
2BF6    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2BF9    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2BFC    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2BFF    89 F8                     MOV         AX,DI 
2C01    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2C04    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2C09    84 C0                     TEST        AL,AL 
2C0B    74 A2                     JE          L$475 
2C0D    B0 01                     MOV         AL,0x01 
2C0F    EB 9E                     JMP         L$475 
2C11                          L$479:
2C11    30 C0                     XOR         AL,AL 
2C13    EB 9A                     JMP         L$475 

Routine Size: 155 bytes,    Routine Base: Interface_TEXT + 2B7A

2C15                          Node far * far AppInterface::PickNode( int, int ):
2C15    56                        PUSH        SI 
2C16    57                        PUSH        DI 
2C17    55                        PUSH        BP 
2C18    89 E5                     MOV         BP,SP 
2C1A    83 EC 0A                  SUB         SP,0x000a 
2C1D    89 C6                     MOV         SI,AX 
2C1F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2C22    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2C25    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2C28    8E DA                     MOV         DS,DX 
2C2A    C4 8C 54 02               LES         CX,dword ptr 0x254[SI] 
2C2E    89 CB                     MOV         BX,CX 
2C30    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
2C34    24 7F                     AND         AL,0x7f 
2C36    34 C0                     XOR         AL,0xc0 
2C38    04 40                     ADD         AL,0x40 
2C3A    98                        CBW         
2C3B    89 C3                     MOV         BX,AX 
2C3D    D1 E3                     SHL         BX,0x01 
2C3F    D1 E3                     SHL         BX,0x01 
2C41    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2C46    8B 1D                     MOV         BX,word ptr [DI] 
2C48    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2C4B    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2C4E    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2C51    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2C54    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2C57    89 CB                     MOV         BX,CX 
2C59    8C C1                     MOV         CX,ES 
2C5B    89 F8                     MOV         AX,DI 
2C5D    8C DA                     MOV         DX,DS 
2C5F    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2C62    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
2C65    FF 5D 14                  CALL        dword ptr 0x14[DI] 
2C68    89 D3                     MOV         BX,DX 
2C6A    85 D2                     TEST        DX,DX 
2C6C    74 03                     JE          L$481 
2C6E                          L$480:
2C6E    E9 A3 00                  JMP         L$485 
2C71                          L$481:
2C71    85 C0                     TEST        AX,AX 
2C73    75 F9                     JNE         L$480 
2C75    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2C78    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2C7B    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2C7F    7D 03                     JGE         L$483 
2C81                          L$482:
2C81    E9 8C 00                  JMP         L$484 
2C84                          L$483:
2C84    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2C87    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2C8B    7C F4                     JL          L$482 
2C8D    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2C91    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2C95    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
2C98    7E E7                     JLE         L$482 
2C9A    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2C9E    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2CA2    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
2CA5    7E 69                     JLE         L$484 
2CA7    8D 5E F6                  LEA         BX,-0xa[BP] 
2CAA    16                        PUSH        SS 
2CAB    53                        PUSH        BX 
2CAC    8C D1                     MOV         CX,SS 
2CAE    8D 5E FA                  LEA         BX,-0x6[BP] 
2CB1    89 F0                     MOV         AX,SI 
2CB3    8C DA                     MOV         DX,DS 
2CB5    0E                        PUSH        CS 
2CB6    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2CB9    9A 00 00 00 00            CALL        Node far * far SelectNode::GetActiveDropDownNode() 
2CBE    89 D3                     MOV         BX,DX 
2CC0    85 D2                     TEST        DX,DX 
2CC2    75 50                     JNE         L$485 
2CC4    85 C0                     TEST        AX,AX 
2CC6    75 4C                     JNE         L$485 
2CC8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2CCB    C4 9C 14 02               LES         BX,dword ptr 0x214[SI] 
2CCF    26 C4 BF 5A 02            LES         DI,dword ptr ES:0x25a[BX] 
2CD4    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
2CD8    24 7F                     AND         AL,0x7f 
2CDA    34 C0                     XOR         AL,0xc0 
2CDC    04 40                     ADD         AL,0x40 
2CDE    98                        CBW         
2CDF    89 C3                     MOV         BX,AX 
2CE1    D1 E3                     SHL         BX,0x01 
2CE3    D1 E3                     SHL         BX,0x01 
2CE5    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2CEA    8B 1C                     MOV         BX,word ptr [SI] 
2CEC    89 5E F8                  MOV         word ptr -0x8[BP],BX 
2CEF    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2CF2    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2CF5    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2CF8    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2CFB    89 FB                     MOV         BX,DI 
2CFD    8C C1                     MOV         CX,ES 
2CFF    89 F0                     MOV         AX,SI 
2D01    8C DA                     MOV         DX,DS 
2D03    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2D06    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
2D09    FF 5C 14                  CALL        dword ptr 0x14[SI] 
2D0C    89 D3                     MOV         BX,DX 
2D0E    EB 04                     JMP         L$485 
2D10                          L$484:
2D10    31 C0                     XOR         AX,AX 
2D12    31 DB                     XOR         BX,BX 
2D14                          L$485:
2D14    89 DA                     MOV         DX,BX 
2D16    E9 27 02                  JMP         L$498 

Routine Size: 260 bytes,    Routine Base: Interface_TEXT + 2C15

2D19                          void far AppInterface::TransformScreenToPage( int far &, int far & ):
2D19    56                        PUSH        SI 
2D1A    57                        PUSH        DI 
2D1B    55                        PUSH        BP 
2D1C    89 E5                     MOV         BP,SP 
2D1E    89 C6                     MOV         SI,AX 
2D20    8E DA                     MOV         DS,DX 
2D22    8E C1                     MOV         ES,CX 
2D24    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2D27    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2D2B    2B 84 6C 02               SUB         AX,word ptr 0x26c[SI] 
2D2F    26 29 07                  SUB         word ptr ES:[BX],AX 
2D32    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2D36    2B 84 6E 02               SUB         AX,word ptr 0x26e[SI] 
2D3A    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2D3D    29 05                     SUB         word ptr [DI],AX 
2D3F    E9 CE EC                  JMP         L$287 

Routine Size: 41 bytes,    Routine Base: Interface_TEXT + 2D19

2D42                          bool far AppInterface::HandleMiddleScroll( int, int, int ):
2D42    56                        PUSH        SI 
2D43    57                        PUSH        DI 
2D44    55                        PUSH        BP 
2D45    89 E5                     MOV         BP,SP 
2D47    89 C6                     MOV         SI,AX 
2D49    89 D7                     MOV         DI,DX 
2D4B    F6 46 0A 04               TEST        byte ptr 0xa[BP],0x04 
2D4F    75 16                     JNE         L$486 
2D51    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
2D54    25 03 00                  AND         AX,0x0003 
2D57    3D 03 00                  CMP         AX,0x0003 
2D5A    74 0B                     JE          L$486 
2D5C    8E DA                     MOV         DS,DX 
2D5E    88 A4 26 02               MOV         byte ptr 0x226[SI],AH 
2D62    30 C0                     XOR         AL,AL 
2D64    E9 EA F2                  JMP         L$319 
2D67                          L$486:
2D67    8E DF                     MOV         DS,DI 
2D69    80 BC 26 02 00            CMP         byte ptr 0x226[SI],0x00 
2D6E    75 2F                     JNE         L$487 
2D70    3B 9C 04 02               CMP         BX,word ptr 0x204[SI] 
2D74    7C 43                     JL          L$488 
2D76    3B 8C 06 02               CMP         CX,word ptr 0x206[SI] 
2D7A    7C 3D                     JL          L$488 
2D7C    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2D80    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2D84    39 C3                     CMP         BX,AX 
2D86    7D 31                     JGE         L$488 
2D88    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2D8C    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2D90    39 C1                     CMP         CX,AX 
2D92    7D 25                     JGE         L$488 
2D94    C6 84 26 02 01            MOV         byte ptr 0x226[SI],0x01 
2D99    89 8C 28 02               MOV         word ptr 0x228[SI],CX 
2D9D    EB 1A                     JMP         L$488 
2D9F                          L$487:
2D9F    8B 84 28 02               MOV         AX,word ptr 0x228[SI] 
2DA3    39 C1                     CMP         CX,AX 
2DA5    74 12                     JE          L$488 
2DA7    89 CB                     MOV         BX,CX 
2DA9    29 C3                     SUB         BX,AX 
2DAB    89 F0                     MOV         AX,SI 
2DAD    89 FA                     MOV         DX,DI 
2DAF    0E                        PUSH        CS 
2DB0    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
2DB3    8E DF                     MOV         DS,DI 
2DB5    89 8C 28 02               MOV         word ptr 0x228[SI],CX 
2DB9                          L$488:
2DB9    B0 01                     MOV         AL,0x01 
2DBB    E9 93 F2                  JMP         L$319 

Routine Size: 124 bytes,    Routine Base: Interface_TEXT + 2D42

2DBE                          void far AppInterface::HandleClick( int, int ):
2DBE    56                        PUSH        SI 
2DBF    57                        PUSH        DI 
2DC0    55                        PUSH        BP 
2DC1    89 E5                     MOV         BP,SP 
2DC3    83 EC 16                  SUB         SP,0x0016 
2DC6    89 C6                     MOV         SI,AX 
2DC8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2DCB    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2DCE    89 4E F8                  MOV         word ptr -0x8[BP],CX 
2DD1    8E DA                     MOV         DS,DX 
2DD3    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2DD7    8B 84 1E 02               MOV         AX,word ptr 0x21e[SI] 
2DDB    85 C0                     TEST        AX,AX 
2DDD    75 07                     JNE         L$489 
2DDF    85 DB                     TEST        BX,BX 
2DE1    75 03                     JNE         L$489 
2DE3    E9 88 00                  JMP         L$491 
2DE6                          L$489:
2DE6    89 C1                     MOV         CX,AX 
2DE8    89 F0                     MOV         AX,SI 
2DEA    0E                        PUSH        CS 
2DEB    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2DEE    84 C0                     TEST        AL,AL 
2DF0    75 13                     JNE         L$490 
2DF2    8D 5E F8                  LEA         BX,-0x8[BP] 
2DF5    16                        PUSH        SS 
2DF6    53                        PUSH        BX 
2DF7    8C D1                     MOV         CX,SS 
2DF9    8D 5E F6                  LEA         BX,-0xa[BP] 
2DFC    89 F0                     MOV         AX,SI 
2DFE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2E01    0E                        PUSH        CS 
2E02    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2E05                          L$490:
2E05    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E08    C5 9C 1C 02               LDS         BX,dword ptr 0x21c[SI] 
2E0C    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2E0F    24 7F                     AND         AL,0x7f 
2E11    34 C0                     XOR         AL,0xc0 
2E13    04 40                     ADD         AL,0x40 
2E15    98                        CBW         
2E16    89 C3                     MOV         BX,AX 
2E18    D1 E3                     SHL         BX,0x01 
2E1A    D1 E3                     SHL         BX,0x01 
2E1C    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2E21    8B 1D                     MOV         BX,word ptr [DI] 
2E23    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2E26    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2E29    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2E2C    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2E2F    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2E34    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2E39    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2E3C    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2E3F    30 C0                     XOR         AL,AL 
2E41    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
2E44    30 E4                     XOR         AH,AH 
2E46    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2E49    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2E4C    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2E4F    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2E52    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2E55    8D 5E EA                  LEA         BX,-0x16[BP] 
2E58    16                        PUSH        SS 
2E59    53                        PUSH        BX 
2E5A    26 8B 9C 1C 02            MOV         BX,word ptr ES:0x21c[SI] 
2E5F    26 8B 8C 1E 02            MOV         CX,word ptr ES:0x21e[SI] 
2E64    89 F8                     MOV         AX,DI 
2E66    8C DA                     MOV         DX,DS 
2E68    C5 76 FA                  LDS         SI,dword ptr -0x6[BP] 
2E6B    E9 CF 00                  JMP         L$497 
2E6E                          L$491:
2E6E    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
2E72    8B 9C 1A 02               MOV         BX,word ptr 0x21a[SI] 
2E76    85 DB                     TEST        BX,BX 
2E78    75 04                     JNE         L$492 
2E7A    85 C0                     TEST        AX,AX 
2E7C    74 0A                     JE          L$493 
2E7E                          L$492:
2E7E    31 DB                     XOR         BX,BX 
2E80    31 C9                     XOR         CX,CX 
2E82    89 F0                     MOV         AX,SI 
2E84    0E                        PUSH        CS 
2E85    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
2E88                          L$493:
2E88    E9 B5 00                  JMP         L$498 

Routine Size: 205 bytes,    Routine Base: Interface_TEXT + 2DBE

2E8B                          void far AppInterface::HandleDrag( int, int ):
2E8B    56                        PUSH        SI 
2E8C    57                        PUSH        DI 
2E8D    55                        PUSH        BP 
2E8E    89 E5                     MOV         BP,SP 
2E90    83 EC 16                  SUB         SP,0x0016 
2E93    89 C6                     MOV         SI,AX 
2E95    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2E98    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2E9B    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2E9E    8E DA                     MOV         DS,DX 
2EA0    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2EA4    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2EA8    85 C0                     TEST        AX,AX 
2EAA    75 04                     JNE         L$494 
2EAC    85 DB                     TEST        BX,BX 
2EAE    74 D8                     JE          L$493 
2EB0                          L$494:
2EB0    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2EB4    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2EB8    89 F0                     MOV         AX,SI 
2EBA    0E                        PUSH        CS 
2EBB    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2EBE    84 C0                     TEST        AL,AL 
2EC0    75 13                     JNE         L$495 
2EC2    8D 5E F6                  LEA         BX,-0xa[BP] 
2EC5    16                        PUSH        SS 
2EC6    53                        PUSH        BX 
2EC7    8C D1                     MOV         CX,SS 
2EC9    8D 5E FA                  LEA         BX,-0x6[BP] 
2ECC    89 F0                     MOV         AX,SI 
2ECE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2ED1    0E                        PUSH        CS 
2ED2    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2ED5                          L$495:
2ED5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2ED8    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2EDC    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2EDF    24 7F                     AND         AL,0x7f 
2EE1    34 C0                     XOR         AL,0xc0 
2EE3    04 40                     ADD         AL,0x40 
2EE5    98                        CBW         
2EE6    89 C3                     MOV         BX,AX 
2EE8    D1 E3                     SHL         BX,0x01 
2EEA    D1 E3                     SHL         BX,0x01 
2EEC    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2EF1    8B 1D                     MOV         BX,word ptr [DI] 
2EF3    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2EF6    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2EF9    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2EFC    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2EFF    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2F04    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2F09    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2F0C    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2F0F    C6 46 EE 02               MOV         byte ptr -0x12[BP],0x02 
2F13                          L$496:
2F13    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
2F18    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2F1B    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2F1E    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2F21    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2F24    8D 5E EA                  LEA         BX,-0x16[BP] 
2F27    16                        PUSH        SS 
2F28    53                        PUSH        BX 
2F29    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
2F2E    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
2F33    89 F8                     MOV         AX,DI 
2F35    8C DA                     MOV         DX,DS 
2F37    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2F3A    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
2F3D                          L$497:
2F3D    FF 5C 1C                  CALL        dword ptr 0x1c[SI] 
2F40                          L$498:
2F40    89 EC                     MOV         SP,BP 
2F42    5D                        POP         BP 
2F43    5F                        POP         DI 
2F44    5E                        POP         SI 
2F45    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: Interface_TEXT + 2E8B

2F46                          void far AppInterface::HandleRelease( int, int ):
2F46    56                        PUSH        SI 
2F47    57                        PUSH        DI 
2F48    55                        PUSH        BP 
2F49    89 E5                     MOV         BP,SP 
2F4B    83 EC 16                  SUB         SP,0x0016 
2F4E    89 C6                     MOV         SI,AX 
2F50    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2F53    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2F56    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2F59    8E DA                     MOV         DS,DX 
2F5B    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2F5F    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2F63    85 C0                     TEST        AX,AX 
2F65    75 04                     JNE         L$499 
2F67    85 DB                     TEST        BX,BX 
2F69    74 D5                     JE          L$498 
2F6B                          L$499:
2F6B    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2F6F    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2F73    89 F0                     MOV         AX,SI 
2F75    0E                        PUSH        CS 
2F76    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2F79    84 C0                     TEST        AL,AL 
2F7B    75 13                     JNE         L$500 
2F7D    8D 5E F6                  LEA         BX,-0xa[BP] 
2F80    16                        PUSH        SS 
2F81    53                        PUSH        BX 
2F82    8C D1                     MOV         CX,SS 
2F84    8D 5E FA                  LEA         BX,-0x6[BP] 
2F87    89 F0                     MOV         AX,SI 
2F89    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2F8C    0E                        PUSH        CS 
2F8D    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2F90                          L$500:
2F90    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2F93    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2F97    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2F9A    24 7F                     AND         AL,0x7f 
2F9C    34 C0                     XOR         AL,0xc0 
2F9E    04 40                     ADD         AL,0x40 
2FA0    98                        CBW         
2FA1    89 C3                     MOV         BX,AX 
2FA3    D1 E3                     SHL         BX,0x01 
2FA5    D1 E3                     SHL         BX,0x01 
2FA7    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2FAC    8B 1D                     MOV         BX,word ptr [DI] 
2FAE    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2FB1    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2FB4    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2FB7    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2FBA    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2FBF    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2FC4    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2FC7    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2FCA    C6 46 EE 01               MOV         byte ptr -0x12[BP],0x01 
2FCE    E9 42 FF                  JMP         L$496 

Routine Size: 139 bytes,    Routine Base: Interface_TEXT + 2F46

2FD1                          void far AppInterface::UpdateAddressBar( URL const far & ):
2FD1    56                        PUSH        SI 
2FD2    57                        PUSH        DI 
2FD3    55                        PUSH        BP 
2FD4    89 E5                     MOV         BP,SP 
2FD6    50                        PUSH        AX 
2FD7    50                        PUSH        AX 
2FD8    89 C6                     MOV         SI,AX 
2FDA    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2FDD    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2FE0    89 CF                     MOV         DI,CX 
2FE2    05 04 00                  ADD         AX,0x0004 
2FE5    9A 00 00 00 00            CALL        strcpy_ 
2FEA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2FED    8B 04                     MOV         AX,word ptr [SI] 
2FEF    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
2FF2    9A 00 00 00 00            CALL        void far Node::Redraw() 
2FF7    BB 8A 03                  MOV         BX,offset L$609 
2FFA    B9 00 00                  MOV         CX,Interface_DATA2 
2FFD    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3000    89 FA                     MOV         DX,DI 
3002    9A 00 00 00 00            CALL        strstr_ 
3007    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
300A    89 84 0C 02               MOV         word ptr 0x20c[SI],AX 
300E    89 94 0E 02               MOV         word ptr 0x20e[SI],DX 
3012    E9 2B FF                  JMP         L$498 

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2FD1

3015                          void far AppInterface::UpdatePageScrollBar():
3015    53                        PUSH        BX 
3016    56                        PUSH        SI 
3017    57                        PUSH        DI 
3018    89 C3                     MOV         BX,AX 
301A    8E DA                     MOV         DS,DX 
301C    C4 B7 14 02               LES         SI,dword ptr 0x214[BX] 
3020    8D BC E0 02               LEA         DI,0x2e0[SI] 
3024    26 8B 85 0C 10            MOV         AX,word ptr ES:0x100c[DI] 
3029    26 2B 84 2C 1F            SUB         AX,word ptr ES:0x1f2c[SI] 
302E    85 C0                     TEST        AX,AX 
3030    7D 02                     JGE         L$501 
3032    31 C0                     XOR         AX,AX 
3034                          L$501:
3034    C4 B7 68 02               LES         SI,dword ptr 0x268[BX] 
3038    8B 97 6E 02               MOV         DX,word ptr 0x26e[BX] 
303C    26 89 54 14               MOV         word ptr ES:0x14[SI],DX 
3040    C4 B7 68 02               LES         SI,dword ptr 0x268[BX] 
3044    26 89 44 16               MOV         word ptr ES:0x16[SI],AX 
3048    8B 87 68 02               MOV         AX,word ptr 0x268[BX] 
304C    8B 97 6A 02               MOV         DX,word ptr 0x26a[BX] 
3050    9A 00 00 00 00            CALL        void far Node::Redraw() 
3055    5F                        POP         DI 
3056    5E                        POP         SI 
3057    5B                        POP         BX 
3058    CB                        RETF        

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 3015

3059                          void far AppInterface::GenerateInterfaceNodes():
3059    53                        PUSH        BX 
305A    51                        PUSH        CX 
305B    56                        PUSH        SI 
305C    57                        PUSH        DI 
305D    55                        PUSH        BP 
305E    89 E5                     MOV         BP,SP 
3060    83 EC 1A                  SUB         SP,0x001a 
3063    50                        PUSH        AX 
3064    52                        PUSH        DX 
3065    B8 00 00                  MOV         AX,Interface_DATA2 
3068    50                        PUSH        AX 
3069    B8 8C 03                  MOV         AX,offset L$610 
306C    50                        PUSH        AX 
306D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3072    83 C4 04                  ADD         SP,0x0004 
3075    80 66 F1 00               AND         byte ptr -0xf[BP],0x00 
3079    C6 46 EF 01               MOV         byte ptr -0x11[BP],0x01 
307D    80 66 EE 00               AND         byte ptr -0x12[BP],0x00 
3081    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3086    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
3089    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
308C    BB 07 00                  MOV         BX,0x0007 
308F    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3092    8C D2                     MOV         DX,SS 
3094    9A 00 00 00 00            CALL        SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type ) 
3099    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
309C    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
309F    89 87 54 02               MOV         word ptr 0x254[BX],AX 
30A3    89 97 56 02               MOV         word ptr 0x256[BX],DX 
30A7    8B 87 54 02               MOV         AX,word ptr 0x254[BX] 
30AB    89 DE                     MOV         SI,BX 
30AD    8B B4 56 02               MOV         SI,word ptr 0x256[SI] 
30B1    8C D1                     MOV         CX,SS 
30B3    8D 5E EE                  LEA         BX,-0x12[BP] 
30B6    89 F2                     MOV         DX,SI 
30B8    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
30BD    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30C0    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
30C3    FF B7 56 02               PUSH        word ptr 0x256[BX] 
30C7    FF B7 54 02               PUSH        word ptr 0x254[BX] 
30CB    B8 00 00                  MOV         AX,Interface_DATA2 
30CE    50                        PUSH        AX 
30CF    B8 A5 03                  MOV         AX,offset L$611 
30D2    50                        PUSH        AX 
30D3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
30D8    83 C4 08                  ADD         SP,0x0008 
30DB    31 C9                     XOR         CX,CX 
30DD    BB 01 00                  MOV         BX,0x0001 
30E0    B8 00 00                  MOV         AX,offset DataPack far Assets 
30E3    8C D2                     MOV         DX,SS 
30E5    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
30EA    89 C7                     MOV         DI,AX 
30EC    89 56 FC                  MOV         word ptr -0x4[BP],DX 
30EF    31 C9                     XOR         CX,CX 
30F1    31 DB                     XOR         BX,BX 
30F3    B8 00 00                  MOV         AX,offset DataPack far Assets 
30F6    8C D2                     MOV         DX,SS 
30F8    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
30FD    89 C6                     MOV         SI,AX 
30FF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3102    52                        PUSH        DX 
3103    50                        PUSH        AX 
3104    FF 76 FC                  PUSH        word ptr -0x4[BP] 
3107    57                        PUSH        DI 
3108    B8 00 00                  MOV         AX,Interface_DATA2 
310B    50                        PUSH        AX 
310C    B8 C5 03                  MOV         AX,offset L$612 
310F    50                        PUSH        AX 
3110    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3115    83 C4 0C                  ADD         SP,0x000c 
3118    B8 00 00                  MOV         AX,Interface_DATA2 
311B    50                        PUSH        AX 
311C    B8 EF 03                  MOV         AX,offset L$613 
311F    50                        PUSH        AX 
3120    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3125    83 C4 04                  ADD         SP,0x0004 
3128    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
312B    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
312E    C6 87 72 02 00            MOV         byte ptr 0x272[BX],0x00 
3133    8D 87 72 02               LEA         AX,0x272[BX] 
3137    C6 46 E6 01               MOV         byte ptr -0x1a[BP],0x01 
313B    89 46 E7                  MOV         word ptr -0x19[BP],AX 
313E    8C 5E E9                  MOV         word ptr -0x17[BP],DS 
3141    FF 76 EC                  PUSH        word ptr -0x14[BP] 
3144    FF 76 EA                  PUSH        word ptr -0x16[BP] 
3147    FF 76 E8                  PUSH        word ptr -0x18[BP] 
314A    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
314D    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3150    8C D2                     MOV         DX,SS 
3152    9A 00 00 00 00            CALL        TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ) 
3157    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
315A    89 87 58 02               MOV         word ptr 0x258[BX],AX 
315E    89 97 5A 02               MOV         word ptr 0x25a[BX],DX 
3162    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3166    8E DA                     MOV         DS,DX 
3168    83 C3 03                  ADD         BX,0x0003 
316B    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
3170    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
3173    89 07                     MOV         word ptr [BX],AX 
3175    36 C4 16 00 00            LES         DX,dword ptr SS:VideoDriver far * far Platform::video 
317A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
317D    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3180    C5 87 58 02               LDS         AX,dword ptr 0x258[BX] 
3184    89 D3                     MOV         BX,DX 
3186    26 8B 17                  MOV         DX,word ptr ES:[BX] 
3189    89 C3                     MOV         BX,AX 
318B    89 57 07                  MOV         word ptr 0x7[BX],DX 
318E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
3191    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
3195    30 E4                     XOR         AH,AH 
3197    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
319A    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
319D    C5 BF 58 02               LDS         DI,dword ptr 0x258[BX] 
31A1    89 45 09                  MOV         word ptr 0x9[DI],AX 
31A4    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31A7    C4 BF 54 02               LES         DI,dword ptr 0x254[BX] 
31AB    C5 97 58 02               LDS         DX,dword ptr 0x258[BX] 
31AF    26 8B 05                  MOV         AX,word ptr ES:[DI] 
31B2    89 D3                     MOV         BX,DX 
31B4    89 07                     MOV         word ptr [BX],AX 
31B6    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31B9    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
31BC    8B 8F 58 02               MOV         CX,word ptr 0x258[BX] 
31C0    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
31C4    8B BF 54 02               MOV         DI,word ptr 0x254[BX] 
31C8    8B 97 56 02               MOV         DX,word ptr 0x256[BX] 
31CC    89 CB                     MOV         BX,CX 
31CE    89 C1                     MOV         CX,AX 
31D0    89 F8                     MOV         AX,DI 
31D2    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
31D7    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31DA    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
31DD    FF B7 5A 02               PUSH        word ptr 0x25a[BX] 
31E1    FF B7 58 02               PUSH        word ptr 0x258[BX] 
31E5    B8 00 00                  MOV         AX,Interface_DATA2 
31E8    50                        PUSH        AX 
31E9    B8 09 04                  MOV         AX,offset L$614 
31EC    50                        PUSH        AX 
31ED    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
31F2    83 C4 08                  ADD         SP,0x0008 
31F5    B8 00 00                  MOV         AX,Interface_DATA2 
31F8    50                        PUSH        AX 
31F9    B8 2A 04                  MOV         AX,offset L$615 
31FC    50                        PUSH        AX 
31FD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3202    83 C4 04                  ADD         SP,0x0004 
3205    B8 00 00                  MOV         AX,seg void far AppInterface::OnBackButtonPressed( Node far * ) 
3208    50                        PUSH        AX 
3209    B8 00 00                  MOV         AX,offset void far AppInterface::OnBackButtonPressed( Node far * ) 
320C    50                        PUSH        AX 
320D    BB 46 04                  MOV         BX,offset L$616 
3210    B9 00 00                  MOV         CX,Interface_DATA2 
3213    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3216    8C D2                     MOV         DX,SS 
3218    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
321D    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3220    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3223    89 87 5C 02               MOV         word ptr 0x25c[BX],AX 
3227    89 97 5E 02               MOV         word ptr 0x25e[BX],DX 
322B    C4 87 54 02               LES         AX,dword ptr 0x254[BX] 
322F    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
3233    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3236    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
323A    89 C7                     MOV         DI,AX 
323C    26 8B 05                  MOV         AX,word ptr ES:[DI] 
323F    89 07                     MOV         word ptr [BX],AX 
3241    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3244    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3247    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
324B    8B 97 5E 02               MOV         DX,word ptr 0x25e[BX] 
324F    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
3254    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3257    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
325B    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
325E    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
3262    89 47 07                  MOV         word ptr 0x7[BX],AX 
3265    89 57 09                  MOV         word ptr 0x9[BX],DX 
3268    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
326B    89 FB                     MOV         BX,DI 
326D    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
3271    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
3275    C7 47 03 01 00            MOV         word ptr 0x3[BX],0x0001 
327A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
327D    89 FB                     MOV         BX,DI 
327F    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3283    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
3287    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
328A    26 8B 95 5C 02            MOV         DX,word ptr ES:0x25c[DI] 
328F    26 8B 8D 5E 02            MOV         CX,word ptr ES:0x25e[DI] 
3294    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3297    8E D9                     MOV         DS,CX 
3299    89 D3                     MOV         BX,DX 
329B    89 47 05                  MOV         word ptr 0x5[BX],AX 
329E    06                        PUSH        ES 
329F    1F                        POP         DS 
32A0    89 FB                     MOV         BX,DI 
32A2    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
32A6    8B 85 5E 02               MOV         AX,word ptr 0x25e[DI] 
32AA    8B 95 54 02               MOV         DX,word ptr 0x254[DI] 
32AE    8B 8D 56 02               MOV         CX,word ptr 0x256[DI] 
32B2    89 4E FA                  MOV         word ptr -0x6[BP],CX 
32B5    89 C1                     MOV         CX,AX 
32B7    89 D0                     MOV         AX,DX 
32B9    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
32BC    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
32C1    B8 00 00                  MOV         AX,seg void far AppInterface::OnForwardButtonPressed( Node far * ) 
32C4    50                        PUSH        AX 
32C5    B8 00 00                  MOV         AX,offset void far AppInterface::OnForwardButtonPressed( Node far * ) 
32C8    50                        PUSH        AX 
32C9    BB 4A 04                  MOV         BX,offset L$617 
32CC    B9 00 00                  MOV         CX,Interface_DATA2 
32CF    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
32D2    8C D2                     MOV         DX,SS 
32D4    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
32D9    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32DC    89 FB                     MOV         BX,DI 
32DE    89 87 60 02               MOV         word ptr 0x260[BX],AX 
32E2    89 97 62 02               MOV         word ptr 0x262[BX],DX 
32E6    C4 87 54 02               LES         AX,dword ptr 0x254[BX] 
32EA    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
32EE    8E 9D 62 02               MOV         DS,word ptr 0x262[DI] 
32F2    89 C7                     MOV         DI,AX 
32F4    26 8B 05                  MOV         AX,word ptr ES:[DI] 
32F7    89 07                     MOV         word ptr [BX],AX 
32F9    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32FC    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
32FF    8B 87 60 02               MOV         AX,word ptr 0x260[BX] 
3303    8B 97 62 02               MOV         DX,word ptr 0x262[BX] 
3307    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
330C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
330F    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
3313    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3316    8E 9D 62 02               MOV         DS,word ptr 0x262[DI] 
331A    89 47 07                  MOV         word ptr 0x7[BX],AX 
331D    89 57 09                  MOV         word ptr 0x9[BX],DX 
3320    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3323    89 FB                     MOV         BX,DI 
3325    C5 BF 5C 02               LDS         DI,dword ptr 0x25c[BX] 
3329    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
332C    03 45 07                  ADD         AX,word ptr 0x7[DI] 
332F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3332    C5 BF 60 02               LDS         DI,dword ptr 0x260[BX] 
3336    40                        INC         AX 
3337    40                        INC         AX 
3338    89 45 03                  MOV         word ptr 0x3[DI],AX 
333B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
333E    C4 87 58 02               LES         AX,dword ptr 0x258[BX] 
3342    C5 BF 60 02               LDS         DI,dword ptr 0x260[BX] 
3346    89 C3                     MOV         BX,AX 
3348    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
334C    89 45 05                  MOV         word ptr 0x5[DI],AX 
334F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3352    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3355    8B 87 60 02               MOV         AX,word ptr 0x260[BX] 
3359    8B 8F 62 02               MOV         CX,word ptr 0x262[BX] 
335D    8B BF 54 02               MOV         DI,word ptr 0x254[BX] 
3361    8B 97 56 02               MOV         DX,word ptr 0x256[BX] 
3365    89 C3                     MOV         BX,AX 
3367    89 F8                     MOV         AX,DI 
3369    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
336E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3371    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3374    FF B7 62 02               PUSH        word ptr 0x262[BX] 
3378    FF B7 60 02               PUSH        word ptr 0x260[BX] 
337C    FF B7 5E 02               PUSH        word ptr 0x25e[BX] 
3380    FF B7 5C 02               PUSH        word ptr 0x25c[BX] 
3384    B8 00 00                  MOV         AX,Interface_DATA2 
3387    50                        PUSH        AX 
3388    B8 4E 04                  MOV         AX,offset L$618 
338B    50                        PUSH        AX 
338C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3391    83 C4 0C                  ADD         SP,0x000c 
3394    B8 00 00                  MOV         AX,Interface_DATA2 
3397    50                        PUSH        AX 
3398    B8 7C 04                  MOV         AX,offset L$619 
339B    50                        PUSH        AX 
339C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
33A1    83 C4 04                  ADD         SP,0x0004 
33A4    B8 00 00                  MOV         AX,seg void far AppInterface::OnAddressBarSubmit( Node far * ) 
33A7    50                        PUSH        AX 
33A8    B8 00 00                  MOV         AX,offset void far AppInterface::OnAddressBarSubmit( Node far * ) 
33AB    50                        PUSH        AX 
33AC    B8 FF 01                  MOV         AX,0x01ff 
33AF    50                        PUSH        AX 
33B0    83 C3 04                  ADD         BX,0x0004 
33B3    8B 4E E2                  MOV         CX,word ptr -0x1e[BP] 
33B6    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
33B9    8C D2                     MOV         DX,SS 
33BB    9A 00 00 00 00            CALL        TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( )) 
33C0    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33C3    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
33C6    89 07                     MOV         word ptr [BX],AX 
33C8    89 57 02                  MOV         word ptr 0x2[BX],DX 
33CB    C4 87 54 02               LES         AX,dword ptr 0x254[BX] 
33CF    8B 1F                     MOV         BX,word ptr [BX] 
33D1    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
33D4    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
33D7    89 C7                     MOV         DI,AX 
33D9    26 8B 05                  MOV         AX,word ptr ES:[DI] 
33DC    89 07                     MOV         word ptr [BX],AX 
33DE    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33E1    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
33E4    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
33E8    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
33EB    8E 9D 62 02               MOV         DS,word ptr 0x262[DI] 
33EF    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
33F2    03 47 07                  ADD         AX,word ptr 0x7[BX] 
33F5    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33F8    89 FB                     MOV         BX,DI 
33FA    8B 1F                     MOV         BX,word ptr [BX] 
33FC    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
33FF    40                        INC         AX 
3400    40                        INC         AX 
3401    89 47 03                  MOV         word ptr 0x3[BX],AX 
3404    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3407    89 FB                     MOV         BX,DI 
3409    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
340D    8E 85 5A 02               MOV         ES,word ptr 0x25a[DI] 
3411    C5 15                     LDS         DX,dword ptr [DI] 
3413    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
3417    89 D3                     MOV         BX,DX 
3419    89 47 05                  MOV         word ptr 0x5[BX],AX 
341C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
341F    89 FB                     MOV         BX,DI 
3421    8B 1F                     MOV         BX,word ptr [BX] 
3423    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
3426    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
342B    26 8B 05                  MOV         AX,word ptr ES:[DI] 
342E    2B 47 03                  SUB         AX,word ptr 0x3[BX] 
3431    48                        DEC         AX 
3432    89 47 07                  MOV         word ptr 0x7[BX],AX 
3435    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3438    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
343B    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
343F    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3442    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
3446    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
3449    26 8B 15                  MOV         DX,word ptr ES:[DI] 
344C    26 8B 4D 02               MOV         CX,word ptr ES:0x2[DI] 
3450    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3453    8E D9                     MOV         DS,CX 
3455    89 D3                     MOV         BX,DX 
3457    89 47 09                  MOV         word ptr 0x9[BX],AX 
345A    06                        PUSH        ES 
345B    1F                        POP         DS 
345C    89 FB                     MOV         BX,DI 
345E    8B 07                     MOV         AX,word ptr [BX] 
3460    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3463    8B BD 54 02               MOV         DI,word ptr 0x254[DI] 
3467    8B 8F 56 02               MOV         CX,word ptr 0x256[BX] 
346B    89 4E FA                  MOV         word ptr -0x6[BP],CX 
346E    89 C3                     MOV         BX,AX 
3470    89 D1                     MOV         CX,DX 
3472    89 F8                     MOV         AX,DI 
3474    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
3477    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
347C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
347F    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3482    FF 77 02                  PUSH        word ptr 0x2[BX] 
3485    FF 37                     PUSH        word ptr [BX] 
3487    B8 00 00                  MOV         AX,Interface_DATA2 
348A    50                        PUSH        AX 
348B    B8 98 04                  MOV         AX,offset L$620 
348E    50                        PUSH        AX 
348F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3494    83 C4 08                  ADD         SP,0x0008 
3497    B8 00 00                  MOV         AX,Interface_DATA2 
349A    50                        PUSH        AX 
349B    B8 BB 04                  MOV         AX,offset L$621 
349E    50                        PUSH        AX 
349F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
34A4    83 C4 04                  ADD         SP,0x0004 
34A7    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
34AA    8C D2                     MOV         DX,SS 
34AC    9A 00 00 00 00            CALL        StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & ) 
34B1    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34B4    89 87 64 02               MOV         word ptr 0x264[BX],AX 
34B8    89 97 66 02               MOV         word ptr 0x266[BX],DX 
34BC    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
34C1    C5 97 64 02               LDS         DX,dword ptr 0x264[BX] 
34C5    26 8B 05                  MOV         AX,word ptr ES:[DI] 
34C8    89 D3                     MOV         BX,DX 
34CA    89 47 07                  MOV         word ptr 0x7[BX],AX 
34CD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
34D0    8A 84 60 04               MOV         AL,byte ptr 0x460[SI] 
34D4    30 E4                     XOR         AH,AH 
34D6    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34D9    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
34DC    C5 B7 64 02               LDS         SI,dword ptr 0x264[BX] 
34E0    40                        INC         AX 
34E1    40                        INC         AX 
34E2    89 44 09                  MOV         word ptr 0x9[SI],AX 
34E5    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34E8    C5 B7 64 02               LDS         SI,dword ptr 0x264[BX] 
34EC    C7 44 03 00 00            MOV         word ptr 0x3[SI],0x0000 
34F1    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34F4    C5 B7 64 02               LDS         SI,dword ptr 0x264[BX] 
34F8    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
34FD    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
3501    2B 44 09                  SUB         AX,word ptr 0x9[SI] 
3504    89 44 05                  MOV         word ptr 0x5[SI],AX 
3507    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
350A    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
350D    8B 97 64 02               MOV         DX,word ptr 0x264[BX] 
3511    8B 8F 66 02               MOV         CX,word ptr 0x266[BX] 
3515    8B 87 54 02               MOV         AX,word ptr 0x254[BX] 
3519    8B B7 56 02               MOV         SI,word ptr 0x256[BX] 
351D    89 D3                     MOV         BX,DX 
351F    89 F2                     MOV         DX,SI 
3521    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3526    16                        PUSH        SS 
3527    07                        POP         ES 
3528    8D 7E F4                  LEA         DI,-0xc[BP] 
352B    16                        PUSH        SS 
352C    1F                        POP         DS 
352D    8D 76 EE                  LEA         SI,-0x12[BP] 
3530    A5                        MOVSW       
3531    A5                        MOVSW       
3532    A4                        MOVSB       
3533    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
3537    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
353A    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
353D    8B 87 64 02               MOV         AX,word ptr 0x264[BX] 
3541    8B 97 66 02               MOV         DX,word ptr 0x266[BX] 
3545    8C D1                     MOV         CX,SS 
3547    8D 5E F4                  LEA         BX,-0xc[BP] 
354A    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
354F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3552    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3555    FF B7 66 02               PUSH        word ptr 0x266[BX] 
3559    FF B7 64 02               PUSH        word ptr 0x264[BX] 
355D    B8 00 00                  MOV         AX,Interface_DATA2 
3560    50                        PUSH        AX 
3561    B8 D6 04                  MOV         AX,offset L$622 
3564    50                        PUSH        AX 
3565    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
356A    83 C4 08                  ADD         SP,0x0008 
356D    B8 00 00                  MOV         AX,Interface_DATA2 
3570    50                        PUSH        AX 
3571    B8 F8 04                  MOV         AX,offset L$623 
3574    50                        PUSH        AX 
3575    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
357A    83 C4 04                  ADD         SP,0x0004 
357D    B8 00 00                  MOV         AX,seg void far AppInterface::OnScrollBarMoved( Node far * ) 
3580    50                        PUSH        AX 
3581    B8 00 00                  MOV         AX,offset void far AppInterface::OnScrollBarMoved( Node far * ) 
3584    50                        PUSH        AX 
3585    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3588    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
358C    8B 76 E4                  MOV         SI,word ptr -0x1c[BP] 
358F    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
3593    8B 8F 50 02               MOV         CX,word ptr 0x250[BX] 
3597    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
359A    89 F3                     MOV         BX,SI 
359C    8B 9F 6E 02               MOV         BX,word ptr 0x26e[BX] 
35A0    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
35A3    8C D2                     MOV         DX,SS 
35A5    9A 00 00 00 00            CALL        ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( )) 
35AA    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
35AD    89 F3                     MOV         BX,SI 
35AF    89 87 68 02               MOV         word ptr 0x268[BX],AX 
35B3    89 97 6A 02               MOV         word ptr 0x26a[BX],DX 
35B7    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
35BB    8E 84 56 02               MOV         ES,word ptr 0x256[SI] 
35BF    8B B4 68 02               MOV         SI,word ptr 0x268[SI] 
35C3    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
35C6    8E 9D 6A 02               MOV         DS,word ptr 0x26a[DI] 
35CA    26 8B 07                  MOV         AX,word ptr ES:[BX] 
35CD    89 04                     MOV         word ptr [SI],AX 
35CF    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
35D2    89 FB                     MOV         BX,DI 
35D4    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
35D8    89 FE                     MOV         SI,DI 
35DA    8E 9C 5E 02               MOV         DS,word ptr 0x25e[SI] 
35DE    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
35E1    03 47 09                  ADD         AX,word ptr 0x9[BX] 
35E4    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
35E7    89 FB                     MOV         BX,DI 
35E9    8B 9F 68 02               MOV         BX,word ptr 0x268[BX] 
35ED    8E 9C 6A 02               MOV         DS,word ptr 0x26a[SI] 
35F1    40                        INC         AX 
35F2    40                        INC         AX 
35F3    89 47 05                  MOV         word ptr 0x5[BX],AX 
35F6    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
35F9    89 FB                     MOV         BX,DI 
35FB    8B 9F 68 02               MOV         BX,word ptr 0x268[BX] 
35FF    8E 9C 6A 02               MOV         DS,word ptr 0x26a[SI] 
3603    C7 47 07 10 00            MOV         word ptr 0x7[BX],0x0010 
3608    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
360B    89 FB                     MOV         BX,DI 
360D    8B 9F 68 02               MOV         BX,word ptr 0x268[BX] 
3611    8E 9C 6A 02               MOV         DS,word ptr 0x26a[SI] 
3615    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
361A    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
361E    2B 47 05                  SUB         AX,word ptr 0x5[BX] 
3621    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
3624    89 FE                     MOV         SI,DI 
3626    26 8B B4 64 02            MOV         SI,word ptr ES:0x264[SI] 
362B    26 8E 85 66 02            MOV         ES,word ptr ES:0x266[DI] 
3630    26 2B 44 09               SUB         AX,word ptr ES:0x9[SI] 
3634    89 47 09                  MOV         word ptr 0x9[BX],AX 
3637    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
363A    89 FB                     MOV         BX,DI 
363C    8B 9F 68 02               MOV         BX,word ptr 0x268[BX] 
3640    89 FE                     MOV         SI,DI 
3642    8E 9C 6A 02               MOV         DS,word ptr 0x26a[SI] 
3646    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
364B    26 8B 04                  MOV         AX,word ptr ES:[SI] 
364E    2B 47 07                  SUB         AX,word ptr 0x7[BX] 
3651    89 47 03                  MOV         word ptr 0x3[BX],AX 
3654    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3657    89 FB                     MOV         BX,DI 
3659    8B 9F 68 02               MOV         BX,word ptr 0x268[BX] 
365D    89 FE                     MOV         SI,DI 
365F    8B 8C 6A 02               MOV         CX,word ptr 0x26a[SI] 
3663    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
3667    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
366B    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3670    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3673    89 FB                     MOV         BX,DI 
3675    FF B7 6A 02               PUSH        word ptr 0x26a[BX] 
3679    FF B7 68 02               PUSH        word ptr 0x268[BX] 
367D    B8 00 00                  MOV         AX,Interface_DATA2 
3680    50                        PUSH        AX 
3681    B8 16 05                  MOV         AX,offset L$624 
3684    50                        PUSH        AX 
3685    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
368A    83 C4 08                  ADD         SP,0x0008 
368D    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3690    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
3696    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
369A    8E 9C 5E 02               MOV         DS,word ptr 0x25e[SI] 
369E    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
36A1    03 47 09                  ADD         AX,word ptr 0x9[BX] 
36A4    40                        INC         AX 
36A5    40                        INC         AX 
36A6    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
36A9    89 FB                     MOV         BX,DI 
36AB    89 87 06 02               MOV         word ptr 0x206[BX],AX 
36AF    8B B4 68 02               MOV         SI,word ptr 0x268[SI] 
36B3    8E 87 6A 02               MOV         ES,word ptr 0x26a[BX] 
36B7    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
36BC    8B 07                     MOV         AX,word ptr [BX] 
36BE    26 2B 44 07               SUB         AX,word ptr ES:0x7[SI] 
36C2    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
36C5    89 FB                     MOV         BX,DI 
36C7    89 87 08 02               MOV         word ptr 0x208[BX],AX 
36CB    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
36D0    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
36D3    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
36D6    89 FB                     MOV         BX,DI 
36D8    2B 87 06 02               SUB         AX,word ptr 0x206[BX] 
36DC    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
36E0    89 FE                     MOV         SI,DI 
36E2    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
36E6    8B 57 09                  MOV         DX,word ptr 0x9[BX] 
36E9    29 D0                     SUB         AX,DX 
36EB    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
36EE    89 FB                     MOV         BX,DI 
36F0    89 87 0A 02               MOV         word ptr 0x20a[BX],AX 
36F4    89 87 70 02               MOV         word ptr 0x270[BX],AX 
36F8    B8 00 00                  MOV         AX,Interface_DATA2 
36FB    50                        PUSH        AX 
36FC    B8 3B 05                  MOV         AX,offset L$625 
36FF    50                        PUSH        AX 
3700    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3705    83 C4 04                  ADD         SP,0x0004 
3708    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
370D    89 C3                     MOV         BX,AX 
370F    8E DA                     MOV         DS,DX 
3711    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
3714    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
3717    B8 00 00                  MOV         AX,Interface_DATA2 
371A    50                        PUSH        AX 
371B    B8 5B 05                  MOV         AX,offset L$626 
371E    50                        PUSH        AX 
371F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3724    83 C4 04                  ADD         SP,0x0004 
3727    B8 00 00                  MOV         AX,Interface_DATA2 
372A    50                        PUSH        AX 
372B    B8 7A 05                  MOV         AX,offset L$627 
372E    50                        PUSH        AX 
372F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3734    83 C4 04                  ADD         SP,0x0004 
3737    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
373A    89 FB                     MOV         BX,DI 
373C    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
3740    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
3744    EB 0F                     JMP         L$503 
3746                          L$502:
3746    8E DA                     MOV         DS,DX 
3748    80 4F 02 80               OR          byte ptr 0x2[BX],0x80 
374C    89 D8                     MOV         AX,BX 
374E    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
3753    89 C3                     MOV         BX,AX 
3755                          L$503:
3755    85 D2                     TEST        DX,DX 
3757    75 ED                     JNE         L$502 
3759    85 DB                     TEST        BX,BX 
375B    75 E9                     JNE         L$502 
375D    B8 00 00                  MOV         AX,Interface_DATA2 
3760    50                        PUSH        AX 
3761    B8 9A 05                  MOV         AX,offset L$628 
3764    E9 6F CA                  JMP         L$1 

Routine Size: 1806 bytes,    Routine Base: Interface_TEXT + 3059

3767                          void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ):
3767    56                        PUSH        SI 
3768    57                        PUSH        DI 
3769    55                        PUSH        BP 
376A    89 E5                     MOV         BP,SP 
376C    83 EC 0A                  SUB         SP,0x000a 
376F    89 C6                     MOV         SI,AX 
3771    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3774    89 DF                     MOV         DI,BX 
3776    89 4E FC                  MOV         word ptr -0x4[BP],CX 
3779    B8 00 00                  MOV         AX,Interface_DATA2 
377C    50                        PUSH        AX 
377D    B8 B9 05                  MOV         AX,offset L$629 
3780    50                        PUSH        AX 
3781    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3786    83 C4 04                  ADD         SP,0x0004 
3789    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
378E    C4 0F                     LES         CX,dword ptr [BX] 
3790    89 D8                     MOV         AX,BX 
3792    8C DA                     MOV         DX,DS 
3794    89 CB                     MOV         BX,CX 
3796    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
379A    80 7E 0A 00               CMP         byte ptr 0xa[BP],0x00 
379E    74 24                     JE          L$504 
37A0    B8 00 00                  MOV         AX,Interface_DATA2 
37A3    50                        PUSH        AX 
37A4    B8 D7 05                  MOV         AX,offset L$630 
37A7    50                        PUSH        AX 
37A8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
37AD    83 C4 04                  ADD         SP,0x0004 
37B0    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
37B5    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
37B8    89 C3                     MOV         BX,AX 
37BA    C4 4F 0A                  LES         CX,dword ptr 0xa[BX] 
37BD    8C DA                     MOV         DX,DS 
37BF    89 CB                     MOV         BX,CX 
37C1    26 FF 1F                  CALL        dword ptr ES:[BX] 
37C4                          L$504:
37C4    B8 00 00                  MOV         AX,Interface_DATA2 
37C7    50                        PUSH        AX 
37C8    B8 F0 05                  MOV         AX,offset L$631 
37CB    50                        PUSH        AX 
37CC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
37D1    83 C4 04                  ADD         SP,0x0004 
37D4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
37D7    FF B4 56 02               PUSH        word ptr 0x256[SI] 
37DB    FF B4 54 02               PUSH        word ptr 0x254[SI] 
37DF    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
37E3    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
37E7    05 E0 02                  ADD         AX,0x02e0 
37EA    89 FB                     MOV         BX,DI 
37EC    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
37EF    9A 00 00 00 00            CALL        void far PageRenderer::DrawAll( DrawContext far &, Node far * ) 
37F4    B8 00 00                  MOV         AX,Interface_DATA2 
37F7    50                        PUSH        AX 
37F8    B8 09 06                  MOV         AX,offset L$632 
37FB    50                        PUSH        AX 
37FC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3801    83 C4 04                  ADD         SP,0x0004 
3804    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3809    8A 57 09                  MOV         DL,byte ptr 0x9[BX] 
380C    B8 00 00                  MOV         AX,Interface_DATA2 
380F    50                        PUSH        AX 
3810    B8 21 06                  MOV         AX,offset L$633 
3813    50                        PUSH        AX 
3814    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3819    83 C4 04                  ADD         SP,0x0004 
381C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
381F    8B 1D                     MOV         BX,word ptr [DI] 
3821    89 5E F6                  MOV         word ptr -0xa[BP],BX 
3824    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
3827    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
382A    89 5E F8                  MOV         word ptr -0x8[BP],BX 
382D    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
3830    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
3833    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3836    88 D3                     MOV         BL,DL 
3838    30 FF                     XOR         BH,BH 
383A    53                        PUSH        BX 
383B    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
3840    26 FF 37                  PUSH        word ptr ES:[BX] 
3843    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
3846    26 8B 84 06 02            MOV         AX,word ptr ES:0x206[SI] 
384B    48                        DEC         AX 
384C    50                        PUSH        AX 
384D    31 C0                     XOR         AX,AX 
384F    50                        PUSH        AX 
3850    89 FB                     MOV         BX,DI 
3852    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
3855    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
3858    8C DA                     MOV         DX,DS 
385A    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
385D    FF 5C 04                  CALL        dword ptr 0x4[SI] 
3860    B8 00 00                  MOV         AX,Interface_DATA2 
3863    50                        PUSH        AX 
3864    B8 3C 06                  MOV         AX,offset L$634 
3867    50                        PUSH        AX 
3868    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
386D    83 C4 04                  ADD         SP,0x0004 
3870    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3875    C4 37                     LES         SI,dword ptr [BX] 
3877    89 D8                     MOV         AX,BX 
3879    8C DA                     MOV         DX,DS 
387B    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
387F    B8 00 00                  MOV         AX,Interface_DATA2 
3882    50                        PUSH        AX 
3883    B8 5A 06                  MOV         AX,offset L$635 
3886    50                        PUSH        AX 
3887    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
388C    83 C4 04                  ADD         SP,0x0004 
388F    E9 BD E7                  JMP         L$318 

Routine Size: 299 bytes,    Routine Base: Interface_TEXT + 3767

3892                          void far AppInterface::SetTitle( char const far * ):
3892    56                        PUSH        SI 
3893    57                        PUSH        DI 
3894    55                        PUSH        BP 
3895    89 E5                     MOV         BP,SP 
3897    83 EC 16                  SUB         SP,0x0016 
389A    89 C6                     MOV         SI,AX 
389C    89 56 FA                  MOV         word ptr -0x6[BP],DX 
389F    B8 50 00                  MOV         AX,0x0050 
38A2    50                        PUSH        AX 
38A3    8D BC 72 02               LEA         DI,0x272[SI] 
38A7    89 F8                     MOV         AX,DI 
38A9    9A 00 00 00 00            CALL        strncpy_ 
38AE    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
38B1    C6 84 C1 02 00            MOV         byte ptr 0x2c1[SI],0x00 
38B6    8B 84 58 02               MOV         AX,word ptr 0x258[SI] 
38BA    8B 94 5A 02               MOV         DX,word ptr 0x25a[SI] 
38BE    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
38C3    89 46 FC                  MOV         word ptr -0x4[BP],AX 
38C6    89 56 FE                  MOV         word ptr -0x2[BP],DX 
38C9    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
38CC    8B 84 58 02               MOV         AX,word ptr 0x258[SI] 
38D0    8B 94 5A 02               MOV         DX,word ptr 0x25a[SI] 
38D4    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
38D9    89 C3                     MOV         BX,AX 
38DB    8E DA                     MOV         DS,DX 
38DD    8A 07                     MOV         AL,byte ptr [BX] 
38DF    34 80                     XOR         AL,0x80 
38E1    04 80                     ADD         AL,0x80 
38E3    98                        CBW         
38E4    50                        PUSH        AX 
38E5    89 FB                     MOV         BX,DI 
38E7    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
38EA    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
38ED    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
38F0    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
38F5    89 C3                     MOV         BX,AX 
38F7    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
38FC    8B 05                     MOV         AX,word ptr [DI] 
38FE    99                        CWD         
38FF    2B C2                     SUB         AX,DX 
3901    D1 F8                     SAR         AX,0x01 
3903    89 C1                     MOV         CX,AX 
3905    89 D8                     MOV         AX,BX 
3907    99                        CWD         
3908    2B C2                     SUB         AX,DX 
390A    D1 F8                     SAR         AX,0x01 
390C    29 C1                     SUB         CX,AX 
390E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3911    C5 9C 58 02               LDS         BX,dword ptr 0x258[SI] 
3915    89 4F 03                  MOV         word ptr 0x3[BX],CX 
3918    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
391B    C5 9C 58 02               LDS         BX,dword ptr 0x258[SI] 
391F    83 7F 03 00               CMP         word ptr 0x3[BX],0x0000 
3923    7D 05                     JGE         L$505 
3925    C7 47 03 00 00            MOV         word ptr 0x3[BX],0x0000 
392A                          L$505:
392A    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
392F    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
3932    8B 7F 06                  MOV         DI,word ptr 0x6[BX] 
3935    8B 07                     MOV         AX,word ptr [BX] 
3937    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
393A    89 4E EA                  MOV         word ptr -0x16[BP],CX 
393D    89 7E EC                  MOV         word ptr -0x14[BP],DI 
3940    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
3945    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
394A    89 46 F2                  MOV         word ptr -0xe[BP],AX 
394D    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3950    31 C0                     XOR         AX,AX 
3952    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3955    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3958    36 C4 3E 00 00            LES         DI,dword ptr SS:InputDriver far * far Platform::input 
395D    26 C5 1D                  LDS         BX,dword ptr ES:[DI] 
3960    89 F8                     MOV         AX,DI 
3962    8C C2                     MOV         DX,ES 
3964    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
3967    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
396C    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
396F    C4 5E EA                  LES         BX,dword ptr -0x16[BP] 
3972    26 8B 57 0A               MOV         DX,word ptr ES:0xa[BX] 
3976    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3979    26 8B 57 0C               MOV         DX,word ptr ES:0xc[BX] 
397D    89 56 FC                  MOV         word ptr -0x4[BP],DX 
3980    30 E4                     XOR         AH,AH 
3982    50                        PUSH        AX 
3983    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
3986    26 8B 9C 58 02            MOV         BX,word ptr ES:0x258[SI] 
398B    26 8B 84 5A 02            MOV         AX,word ptr ES:0x25a[SI] 
3990    8E C0                     MOV         ES,AX 
3992    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
3996    FF 35                     PUSH        word ptr [DI] 
3998    8E D8                     MOV         DS,AX 
399A    FF 77 05                  PUSH        word ptr 0x5[BX] 
399D    31 C0                     XOR         AX,AX 
399F    50                        PUSH        AX 
39A0    8C D1                     MOV         CX,SS 
39A2    8D 5E EA                  LEA         BX,-0x16[BP] 
39A5    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
39A8    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
39AB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
39AE    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
39B1    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
39B4    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
39B7    C4 BC 58 02               LES         DI,dword ptr 0x258[SI] 
39BB    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
39BF    24 7F                     AND         AL,0x7f 
39C1    34 C0                     XOR         AL,0xc0 
39C3    04 40                     ADD         AL,0x40 
39C5    98                        CBW         
39C6    89 C3                     MOV         BX,AX 
39C8    D1 E3                     SHL         BX,0x01 
39CA    D1 E3                     SHL         BX,0x01 
39CC    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
39D1    8B 1C                     MOV         BX,word ptr [SI] 
39D3    89 5E FE                  MOV         word ptr -0x2[BP],BX 
39D6    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
39D9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
39DC    06                        PUSH        ES 
39DD    57                        PUSH        DI 
39DE    8C D1                     MOV         CX,SS 
39E0    8D 5E EA                  LEA         BX,-0x16[BP] 
39E3    89 F0                     MOV         AX,SI 
39E5    8C DA                     MOV         DX,DS 
39E7    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
39EA    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
39ED    FF 1C                     CALL        dword ptr [SI] 
39EF    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
39F4    C4 37                     LES         SI,dword ptr [BX] 
39F6    89 D8                     MOV         AX,BX 
39F8    8C DA                     MOV         DX,DS 
39FA    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
39FE    E9 3F F5                  JMP         L$498 

Routine Size: 367 bytes,    Routine Base: Interface_TEXT + 3892

3A01                          bool far AppInterface::IsInterfaceNode( Node far * ):
3A01    56                        PUSH        SI 
3A02    89 C6                     MOV         SI,AX 
3A04    8E DA                     MOV         DS,DX 
3A06    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
3A0A    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
3A0E    39 D1                     CMP         CX,DX 
3A10    75 04                     JNE         L$506 
3A12    39 C3                     CMP         BX,AX 
3A14    74 24                     JE          L$508 
3A16                          L$506:
3A16    85 C9                     TEST        CX,CX 
3A18    75 04                     JNE         L$507 
3A1A    85 DB                     TEST        BX,BX 
3A1C    74 20                     JE          L$509 
3A1E                          L$507:
3A1E    8E C1                     MOV         ES,CX 
3A20    83 C3 0B                  ADD         BX,0x000b 
3A23    89 C2                     MOV         DX,AX 
3A25    8B 84 56 02               MOV         AX,word ptr 0x256[SI] 
3A29    26 8A 4F 02               MOV         CL,byte ptr ES:0x2[BX] 
3A2D    30 ED                     XOR         CH,CH 
3A2F    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
3A32    39 C3                     CMP         BX,AX 
3A34    75 08                     JNE         L$509 
3A36    39 D1                     CMP         CX,DX 
3A38    75 04                     JNE         L$509 
3A3A                          L$508:
3A3A    B0 01                     MOV         AL,0x01 
3A3C    5E                        POP         SI 
3A3D    CB                        RETF        
3A3E                          L$509:
3A3E    30 C0                     XOR         AL,AL 
3A40    5E                        POP         SI 
3A41    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: Interface_TEXT + 3A01

3A42                          bool far AppInterface::FocusNode( Node far * ):
3A42    56                        PUSH        SI 
3A43    57                        PUSH        DI 
3A44    55                        PUSH        BP 
3A45    89 E5                     MOV         BP,SP 
3A47    83 EC 22                  SUB         SP,0x0022 
3A4A    89 C6                     MOV         SI,AX 
3A4C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3A4F    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3A52    89 4E FC                  MOV         word ptr -0x4[BP],CX 
3A55    8E DA                     MOV         DS,DX 
3A57    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3A5B    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3A5F    39 C8                     CMP         AX,CX 
3A61    75 08                     JNE         L$510 
3A63    3B 5E FA                  CMP         BX,word ptr -0x6[BP] 
3A66    75 03                     JNE         L$510 
3A68    E9 F4 00                  JMP         L$514 
3A6B                          L$510:
3A6B    85 C0                     TEST        AX,AX 
3A6D    75 04                     JNE         L$511 
3A6F    85 DB                     TEST        BX,BX 
3A71    74 5C                     JE          L$512 
3A73                          L$511:
3A73    8E D8                     MOV         DS,AX 
3A75    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3A78    24 7F                     AND         AL,0x7f 
3A7A    34 C0                     XOR         AL,0xc0 
3A7C    04 40                     ADD         AL,0x40 
3A7E    98                        CBW         
3A7F    89 C3                     MOV         BX,AX 
3A81    D1 E3                     SHL         BX,0x01 
3A83    D1 E3                     SHL         BX,0x01 
3A85    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3A8A    8B 1D                     MOV         BX,word ptr [DI] 
3A8C    89 5E F6                  MOV         word ptr -0xa[BP],BX 
3A8F    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
3A92    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3A95    8E C2                     MOV         ES,DX 
3A97    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
3A9C    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
3AA1    89 46 DE                  MOV         word ptr -0x22[BP],AX 
3AA4    89 5E E0                  MOV         word ptr -0x20[BP],BX 
3AA7    C6 46 E2 05               MOV         byte ptr -0x1e[BP],0x05 
3AAB    31 C0                     XOR         AX,AX 
3AAD    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
3AB0    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
3AB3    89 46 E8                  MOV         word ptr -0x18[BP],AX 
3AB6    8D 5E DE                  LEA         BX,-0x22[BP] 
3AB9    16                        PUSH        SS 
3ABA    53                        PUSH        BX 
3ABB    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
3AC0    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
3AC5    89 F8                     MOV         AX,DI 
3AC7    8C DA                     MOV         DX,DS 
3AC9    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
3ACC    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
3ACF                          L$512:
3ACF    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3AD2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3AD5    89 84 18 02               MOV         word ptr 0x218[SI],AX 
3AD9    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3ADC    89 84 1A 02               MOV         word ptr 0x21a[SI],AX 
3AE0    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3AE4    85 C0                     TEST        AX,AX 
3AE6    75 04                     JNE         L$513 
3AE8    85 DB                     TEST        BX,BX 
3AEA    74 73                     JE          L$514 
3AEC                          L$513:
3AEC    8E D8                     MOV         DS,AX 
3AEE    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3AF1    24 7F                     AND         AL,0x7f 
3AF3    34 C0                     XOR         AL,0xc0 
3AF5    04 40                     ADD         AL,0x40 
3AF7    98                        CBW         
3AF8    89 C3                     MOV         BX,AX 
3AFA    D1 E3                     SHL         BX,0x01 
3AFC    D1 E3                     SHL         BX,0x01 
3AFE    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3B03    8B 1D                     MOV         BX,word ptr [DI] 
3B05    89 5E F6                  MOV         word ptr -0xa[BP],BX 
3B08    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
3B0B    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3B0E    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
3B11    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
3B16    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
3B1B    89 46 EA                  MOV         word ptr -0x16[BP],AX 
3B1E    89 5E EC                  MOV         word ptr -0x14[BP],BX 
3B21    C6 46 EE 04               MOV         byte ptr -0x12[BP],0x04 
3B25    31 C0                     XOR         AX,AX 
3B27    89 46 F0                  MOV         word ptr -0x10[BP],AX 
3B2A    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3B2D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3B30    8D 5E EA                  LEA         BX,-0x16[BP] 
3B33    16                        PUSH        SS 
3B34    53                        PUSH        BX 
3B35    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
3B3A    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
3B3F    89 F8                     MOV         AX,DI 
3B41    8C DA                     MOV         DX,DS 
3B43    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
3B46    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
3B49    84 C0                     TEST        AL,AL 
3B4B    75 12                     JNE         L$514 
3B4D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3B50    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
3B56    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
3B5C    E9 E1 F3                  JMP         L$498 
3B5F                          L$514:
3B5F    B0 01                     MOV         AL,0x01 
3B61    E9 DC F3                  JMP         L$498 

Routine Size: 290 bytes,    Routine Base: Interface_TEXT + 3A42

3B64                          void far AppInterface::OnBackButtonPressed( Node far * ):
3B64    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
3B68    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3B6D    EA 00 00 00 00            JMP         void far App::PreviousPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 3B64

3B72                          void far AppInterface::OnForwardButtonPressed( Node far * ):
3B72    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
3B76    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3B7B    EA 00 00 00 00            JMP         void far App::NextPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 3B72

3B80                          void far AppInterface::OnAddressBarSubmit( Node far * ):
3B80    53                        PUSH        BX 
3B81    51                        PUSH        CX 
3B82    56                        PUSH        SI 
3B83    89 C3                     MOV         BX,AX 
3B85    8E DA                     MOV         DS,DX 
3B87    36 8B 0E 00 00            MOV         CX,word ptr SS:App far * far App::app 
3B8C    36 8B 36 02 00            MOV         SI,word ptr SS:App far * far App::app+0x2 
3B91    31 C0                     XOR         AX,AX 
3B93    50                        PUSH        AX 
3B94    50                        PUSH        AX 
3B95    FF 77 16                  PUSH        word ptr 0x16[BX] 
3B98    FF 77 14                  PUSH        word ptr 0x14[BX] 
3B9B    31 DB                     XOR         BX,BX 
3B9D    89 C8                     MOV         AX,CX 
3B9F    89 F2                     MOV         DX,SI 
3BA1    9A 00 00 00 00            CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
3BA6    89 C8                     MOV         AX,CX 
3BA8    05 22 1D                  ADD         AX,0x1d22 
3BAB    31 DB                     XOR         BX,BX 
3BAD    31 C9                     XOR         CX,CX 
3BAF    89 F2                     MOV         DX,SI 
3BB1    0E                        PUSH        CS 
3BB2    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3BB5    E9 EE 03                  JMP         L$546 

Routine Size: 56 bytes,    Routine Base: Interface_TEXT + 3B80

3BB8                          void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ):
3BB8    56                        PUSH        SI 
3BB9    55                        PUSH        BP 
3BBA    89 E5                     MOV         BP,SP 
3BBC    89 C6                     MOV         SI,AX 
3BBE    8E DA                     MOV         DS,DX 
3BC0    8A 46 08                  MOV         AL,byte ptr 0x8[BP] 
3BC3    85 C9                     TEST        CX,CX 
3BC5    75 04                     JNE         L$515 
3BC7    85 DB                     TEST        BX,BX 
3BC9    74 12                     JE          L$516 
3BCB                          L$515:
3BCB    98                        CBW         
3BCC    50                        PUSH        AX 
3BCD    8B 84 64 02               MOV         AX,word ptr 0x264[SI] 
3BD1    8B 94 66 02               MOV         DX,word ptr 0x266[SI] 
3BD5    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
3BDA    E9 04 D8                  JMP         L$232 
3BDD                          L$516:
3BDD    98                        CBW         
3BDE    89 C3                     MOV         BX,AX 
3BE0    89 F0                     MOV         AX,SI 
3BE2    0E                        PUSH        CS 
3BE3    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
3BE6    E9 F8 D7                  JMP         L$232 

Routine Size: 49 bytes,    Routine Base: Interface_TEXT + 3BB8

3BE9                          void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ):
3BE9    51                        PUSH        CX 
3BEA    56                        PUSH        SI 
3BEB    89 C6                     MOV         SI,AX 
3BED    8E DA                     MOV         DS,DX 
3BEF    88 D8                     MOV         AL,BL 
3BF1    98                        CBW         
3BF2    50                        PUSH        AX 
3BF3    8B 84 64 02               MOV         AX,word ptr 0x264[SI] 
3BF7    8B 94 66 02               MOV         DX,word ptr 0x266[SI] 
3BFB    BB 6C 06                  MOV         BX,offset L$636 
3BFE    B9 00 00                  MOV         CX,Interface_DATA2 
3C01    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
3C06    5E                        POP         SI 
3C07    59                        POP         CX 
3C08    CB                        RETF        

Routine Size: 32 bytes,    Routine Base: Interface_TEXT + 3BE9

3C09                          void far AppInterface::UpdateStatusBarNetwork():
3C09    53                        PUSH        BX 
3C0A    89 C3                     MOV         BX,AX 
3C0C    8E DA                     MOV         DS,DX 
3C0E    8B 87 64 02               MOV         AX,word ptr 0x264[BX] 
3C12    8B 97 66 02               MOV         DX,word ptr 0x266[BX] 
3C16    9A 00 00 00 00            CALL        void far StatusBarNode::UpdateNetworkStatus( Node far * ) 
3C1B    5B                        POP         BX 
3C1C    CB                        RETF        

Routine Size: 20 bytes,    Routine Base: Interface_TEXT + 3C09

3C1D                          void far AppInterface::ScrollRelative( int ):
3C1D    51                        PUSH        CX 
3C1E    56                        PUSH        SI 
3C1F    89 C6                     MOV         SI,AX 
3C21    89 D1                     MOV         CX,DX 
3C23    8E DA                     MOV         DS,DX 
3C25    8B 84 6E 02               MOV         AX,word ptr 0x26e[SI] 
3C29    89 C2                     MOV         DX,AX 
3C2B    01 DA                     ADD         DX,BX 
3C2D    89 94 6E 02               MOV         word ptr 0x26e[SI],DX 
3C31    85 D2                     TEST        DX,DX 
3C33    7D 06                     JGE         L$517 
3C35    C7 84 6E 02 00 00         MOV         word ptr 0x26e[SI],0x0000 
3C3B                          L$517:
3C3B    8E D9                     MOV         DS,CX 
3C3D    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3C41    81 C3 E0 02               ADD         BX,0x02e0 
3C45    8B 9F 0C 10               MOV         BX,word ptr 0x100c[BX] 
3C49    8E D9                     MOV         DS,CX 
3C4B    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3C4F    85 DB                     TEST        BX,BX 
3C51    7D 02                     JGE         L$518 
3C53    31 DB                     XOR         BX,BX 
3C55                          L$518:
3C55    8E D9                     MOV         DS,CX 
3C57    3B 9C 6E 02               CMP         BX,word ptr 0x26e[SI] 
3C5B    7D 04                     JGE         L$519 
3C5D    89 9C 6E 02               MOV         word ptr 0x26e[SI],BX 
3C61                          L$519:
3C61    8E D9                     MOV         DS,CX 
3C63    8B 9C 6E 02               MOV         BX,word ptr 0x26e[SI] 
3C67    29 C3                     SUB         BX,AX 
3C69    89 F0                     MOV         AX,SI 
3C6B    89 CA                     MOV         DX,CX 
3C6D    0E                        PUSH        CS 
3C6E    E8 00 00                  CALL        void far AppInterface::UpdatePageScrollBar() 
3C71    8E D9                     MOV         DS,CX 
3C73    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3C77    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3C7B    05 E0 02                  ADD         AX,0x02e0 
3C7E    9A 00 00 00 00            CALL        void far PageRenderer::OnPageScroll( int ) 
3C83    5E                        POP         SI 
3C84    59                        POP         CX 
3C85    CB                        RETF        

Routine Size: 105 bytes,    Routine Base: Interface_TEXT + 3C1D

3C86                          void far AppInterface::ScrollAbsolute( int ):
3C86    56                        PUSH        SI 
3C87    89 C6                     MOV         SI,AX 
3C89    8E DA                     MOV         DS,DX 
3C8B    2B 9C 6E 02               SUB         BX,word ptr 0x26e[SI] 
3C8F    74 04                     JE          L$520 
3C91    0E                        PUSH        CS 
3C92    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3C95                          L$520:
3C95    5E                        POP         SI 
3C96    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Interface_TEXT + 3C86

3C97                          void far AppInterface::CycleNodes( int ):
3C97    51                        PUSH        CX 
3C98    56                        PUSH        SI 
3C99    57                        PUSH        DI 
3C9A    55                        PUSH        BP 
3C9B    89 E5                     MOV         BP,SP 
3C9D    83 EC 1C                  SUB         SP,0x001c 
3CA0    89 C6                     MOV         SI,AX 
3CA2    89 56 F6                  MOV         word ptr -0xa[BP],DX 
3CA5    89 5E FC                  MOV         word ptr -0x4[BP],BX 
3CA8    8E DA                     MOV         DS,DX 
3CAA    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3CAE    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3CB1    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3CB5    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3CB8    85 C0                     TEST        AX,AX 
3CBA    75 16                     JNE         L$521 
3CBC    85 DB                     TEST        BX,BX 
3CBE    75 12                     JNE         L$521 
3CC0    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3CC4    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3CC8    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3CCC    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3CCF    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3CD2                          L$521:
3CD2    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
3CD6    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3CD9    8B 94 18 02               MOV         DX,word ptr 0x218[SI] 
3CDD    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3CE1    85 C0                     TEST        AX,AX 
3CE3    75 04                     JNE         L$522 
3CE5    85 D2                     TEST        DX,DX 
3CE7    74 4E                     JE          L$525 
3CE9                          L$522:
3CE9    8C D1                     MOV         CX,SS 
3CEB    8D 5E EC                  LEA         BX,-0x14[BP] 
3CEE    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3CF1    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3CF4    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3CF9    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
3CFC    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
3CFF    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3D02    3B 84 6E 02               CMP         AX,word ptr 0x26e[SI] 
3D06    7C 11                     JL          L$523 
3D08    8B 84 6E 02               MOV         AX,word ptr 0x26e[SI] 
3D0C    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3D10    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
3D13    7C 04                     JL          L$523 
3D15    B0 01                     MOV         AL,0x01 
3D17    EB 02                     JMP         L$524 
3D19                          L$523:
3D19    30 C0                     XOR         AL,AL 
3D1B                          L$524:
3D1B    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
3D1E    84 C0                     TEST        AL,AL 
3D20    75 15                     JNE         L$525 
3D22    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3D25    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3D29    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3D2D    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3D31    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3D34    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3D37                          L$525:
3D37    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3D3B    75 06                     JNE         L$526 
3D3D    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3D41    74 32                     JE          L$529 
3D43                          L$526:
3D43    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3D46    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3D49    89 F0                     MOV         AX,SI 
3D4B    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3D4E    0E                        PUSH        CS 
3D4F    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
3D52    84 C0                     TEST        AL,AL 
3D54    75 1F                     JNE         L$529 
3D56                          L$527:
3D56    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3D5A    75 06                     JNE         L$528 
3D5C    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3D60    74 13                     JE          L$529 
3D62                          L$528:
3D62    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
3D66    7E 10                     JLE         L$530 
3D68    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3D6B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3D6E    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
3D73    EB 0E                     JMP         L$531 
3D75                          L$529:
3D75    E9 D0 00                  JMP         L$541 
3D78                          L$530:
3D78    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3D7B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3D7E    9A 00 00 00 00            CALL        Node far * far Node::GetPreviousInTree() 
3D83                          L$531:
3D83    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3D86    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3D89    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3D8D    75 06                     JNE         L$532 
3D8F    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3D93    74 C1                     JE          L$527 
3D95                          L$532:
3D95    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
3D98    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3D9B    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3D9E    24 7F                     AND         AL,0x7f 
3DA0    34 C0                     XOR         AL,0xc0 
3DA2    04 40                     ADD         AL,0x40 
3DA4    98                        CBW         
3DA5    89 C3                     MOV         BX,AX 
3DA7    D1 E3                     SHL         BX,0x01 
3DA9    D1 E3                     SHL         BX,0x01 
3DAB    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3DB0    8B 1D                     MOV         BX,word ptr [DI] 
3DB2    89 5E F8                  MOV         word ptr -0x8[BP],BX 
3DB5    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
3DB8    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3DBB    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3DBE    89 F8                     MOV         AX,DI 
3DC0    8C DA                     MOV         DX,DS 
3DC2    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
3DC5    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
3DC9    84 C0                     TEST        AL,AL 
3DCB    74 89                     JE          L$527 
3DCD    8C D1                     MOV         CX,SS 
3DCF    8D 5E E4                  LEA         BX,-0x1c[BP] 
3DD2    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3DD5    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3DD8    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3DDD    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
3DE1    75 1F                     JNE         L$535 
3DE3    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3DE6    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
3DE9    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3DEC    3B 84 6E 02               CMP         AX,word ptr 0x26e[SI] 
3DF0    7D 03                     JGE         L$534 
3DF2                          L$533:
3DF2    E9 61 FF                  JMP         L$527 
3DF5                          L$534:
3DF5    8B 84 6E 02               MOV         AX,word ptr 0x26e[SI] 
3DF9    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3DFD    3B 46 E6                  CMP         AX,word ptr -0x1a[BP] 
3E00    7C F0                     JL          L$533 
3E02                          L$535:
3E02    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3E05    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3E08    3B 84 6E 02               CMP         AX,word ptr 0x26e[SI] 
3E0C    7D 04                     JGE         L$536 
3E0E    89 C3                     MOV         BX,AX 
3E10    EB 16                     JMP         L$537 
3E12                          L$536:
3E12    8B 84 6E 02               MOV         AX,word ptr 0x26e[SI] 
3E16    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3E1A    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3E1D    03 5E EA                  ADD         BX,word ptr -0x16[BP] 
3E20    39 C3                     CMP         BX,AX 
3E22    7E 0C                     JLE         L$538 
3E24    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3E28                          L$537:
3E28    89 F0                     MOV         AX,SI 
3E2A    8C DA                     MOV         DX,DS 
3E2C    0E                        PUSH        CS 
3E2D    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
3E30                          L$538:
3E30    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3E33    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3E36    89 F0                     MOV         AX,SI 
3E38    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3E3B    0E                        PUSH        CS 
3E3C    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3E3F    84 C0                     TEST        AL,AL 
3E41    74 03                     JE          L$540 
3E43                          L$539:
3E43    E9 EE DF                  JMP         L$298 
3E46                          L$540:
3E46    EB AA                     JMP         L$533 
3E48                          L$541:
3E48    31 DB                     XOR         BX,BX 
3E4A    31 C9                     XOR         CX,CX 
3E4C    89 F0                     MOV         AX,SI 
3E4E    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3E51    0E                        PUSH        CS 
3E52    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3E55    EB EC                     JMP         L$539 

Routine Size: 448 bytes,    Routine Base: Interface_TEXT + 3C97

3E57                          void far AppInterface::OnScrollBarMoved( Node far * ):
3E57    53                        PUSH        BX 
3E58    56                        PUSH        SI 
3E59    89 C3                     MOV         BX,AX 
3E5B    8E DA                     MOV         DS,DX 
3E5D    36 8B 36 00 00            MOV         SI,word ptr SS:App far * far App::app 
3E62    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3E67    8E C2                     MOV         ES,DX 
3E69    81 C6 22 1D               ADD         SI,0x1d22 
3E6D    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
3E70    26 2B 9C 6E 02            SUB         BX,word ptr ES:0x26e[SI] 
3E75    89 F0                     MOV         AX,SI 
3E77    0E                        PUSH        CS 
3E78    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3E7B    5E                        POP         SI 
3E7C    5B                        POP         BX 
3E7D    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Interface_TEXT + 3E57

3E7E                          void far AppInterface::ToggleStatusAndTitleBar():
3E7E    53                        PUSH        BX 
3E7F    51                        PUSH        CX 
3E80    56                        PUSH        SI 
3E81    57                        PUSH        DI 
3E82    55                        PUSH        BP 
3E83    89 E5                     MOV         BP,SP 
3E85    83 EC 16                  SUB         SP,0x0016 
3E88    89 C6                     MOV         SI,AX 
3E8A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3E8D    8E DA                     MOV         DS,DX 
3E8F    C5 9C 58 02               LDS         BX,dword ptr 0x258[SI] 
3E93    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3E96    8E C2                     MOV         ES,DX 
3E98    26 C4 BC 64 02            LES         DI,dword ptr ES:0x264[SI] 
3E9D    26 8B 55 09               MOV         DX,word ptr ES:0x9[DI] 
3EA1    83 7F 05 00               CMP         word ptr 0x5[BX],0x0000 
3EA5    7D 04                     JGE         L$542 
3EA7    F7 D8                     NEG         AX 
3EA9    F7 DA                     NEG         DX 
3EAB                          L$542:
3EAB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3EAE    C5 9C 58 02               LDS         BX,dword ptr 0x258[SI] 
3EB2    29 47 05                  SUB         word ptr 0x5[BX],AX 
3EB5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3EB8    29 84 06 02               SUB         word ptr 0x206[SI],AX 
3EBC    01 84 0A 02               ADD         word ptr 0x20a[SI],AX 
3EC0    C5 9C 5C 02               LDS         BX,dword ptr 0x25c[SI] 
3EC4    29 47 05                  SUB         word ptr 0x5[BX],AX 
3EC7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3ECA    C5 9C 60 02               LDS         BX,dword ptr 0x260[SI] 
3ECE    29 47 05                  SUB         word ptr 0x5[BX],AX 
3ED1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3ED4    C5 1C                     LDS         BX,dword ptr [SI] 
3ED6    29 47 05                  SUB         word ptr 0x5[BX],AX 
3ED9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3EDC    C5 9C 68 02               LDS         BX,dword ptr 0x268[SI] 
3EE0    29 47 05                  SUB         word ptr 0x5[BX],AX 
3EE3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3EE6    C5 9C 68 02               LDS         BX,dword ptr 0x268[SI] 
3EEA    01 47 09                  ADD         word ptr 0x9[BX],AX 
3EED    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3EF0    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3EF4    01 57 05                  ADD         word ptr 0x5[BX],DX 
3EF7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3EFA    C5 9C 68 02               LDS         BX,dword ptr 0x268[SI] 
3EFE    01 57 09                  ADD         word ptr 0x9[BX],DX 
3F01    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3F04    01 94 0A 02               ADD         word ptr 0x20a[SI],DX 
3F08    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3F0D    C4 3F                     LES         DI,dword ptr [BX] 
3F0F    89 D8                     MOV         AX,BX 
3F11    8C DA                     MOV         DX,DS 
3F13    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
3F17    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3F1C    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
3F1F    8B 07                     MOV         AX,word ptr [BX] 
3F21    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3F24    89 7E EA                  MOV         word ptr -0x16[BP],DI 
3F27    8C 46 EC                  MOV         word ptr -0x14[BP],ES 
3F2A    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
3F2F    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
3F34    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3F37    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3F3A    31 C0                     XOR         AX,AX 
3F3C    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3F3F    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3F42    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
3F46    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3F49    26 8B 45 0C               MOV         AX,word ptr ES:0xc[DI] 
3F4D    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3F50    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
3F53    30 E4                     XOR         AH,AH 
3F55    50                        PUSH        AX 
3F56    FF 77 02                  PUSH        word ptr 0x2[BX] 
3F59    FF 37                     PUSH        word ptr [BX] 
3F5B    30 C0                     XOR         AL,AL 
3F5D    50                        PUSH        AX 
3F5E    50                        PUSH        AX 
3F5F    8C D1                     MOV         CX,SS 
3F61    8D 5E EA                  LEA         BX,-0x16[BP] 
3F64    89 F8                     MOV         AX,DI 
3F66    8C C2                     MOV         DX,ES 
3F68    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
3F6B    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
3F6E    B8 01 00                  MOV         AX,0x0001 
3F71    50                        PUSH        AX 
3F72    8C D1                     MOV         CX,SS 
3F74    8D 5E EA                  LEA         BX,-0x16[BP] 
3F77    89 F0                     MOV         AX,SI 
3F79    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3F7C    0E                        PUSH        CS 
3F7D    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
3F80    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3F83    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3F87    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3F8B    05 E0 02                  ADD         AX,0x02e0 
3F8E    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
3F93                          L$543:
3F93    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3F98    C4 37                     LES         SI,dword ptr [BX] 
3F9A    89 D8                     MOV         AX,BX 
3F9C    8C DA                     MOV         DX,DS 
3F9E    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3FA2                          L$544:
3FA2    89 EC                     MOV         SP,BP 
3FA4                          L$545:
3FA4    5D                        POP         BP 
3FA5    5F                        POP         DI 
3FA6                          L$546:
3FA6    5E                        POP         SI 
3FA7    59                        POP         CX 
3FA8    5B                        POP         BX 
3FA9    CB                        RETF        

Routine Size: 300 bytes,    Routine Base: Interface_TEXT + 3E7E

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	123F 3B66 3B6B 3B74 3B79 3B8A 3B8F 3E60 3E65 
AppConfig far App::config
			1414 1437 1443 146A 1492 2A64 2A75 2A7B 2A7F 2AD3 2AE0 2AF3 2AFD 2B04 2B27 2B34 2B3E 2B51 2B5B 2B62 
bool far AppInterface::FocusNode( Node far * )
			11AC 14F2 2E86 3BB3 3E3D 3E53 
bool far AppInterface::HandleContextMenuKey( short unsigned )
			2043 
bool far AppInterface::HandleMiddleScroll( int, int, int )
			038E 
bool far AppInterface::IsInterfaceNode( Node far * )
			0234 0272 136E 13D0 16FA 2B95 2DEC 2EBC 2F77 3D50 
bool far AppInterface::IsOverNode( Node far *, int, int )
			03F9 
bool far Node::IsPointInsideChildren( int, int )
			2BA7 2C05 
ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( ))
			3219 32D5 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			0814 09DD 0BB9 0E9E 22E5 24AF 268E 2972 
char const far * far AppInterface::GetContextName( Node far *, bool )
			152D 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			0690 0698 2163 216B 
Coord far ButtonNode::CalculateSize( Node far * )
			3250 3308 
DataPack far Assets	154F 1A37 1CA5 1E7B 30E1 30F4 
ElementStyle const far & far Node::GetStyle()
			38D5 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			1554 1A3C 1CAA 1E80 30E6 30F9 
Font far * far Node::GetStyleFont()
			38BF 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			069E 06DA 06E4 0701 0729 073E 0768 0777 0794 07BB 07F5 0896 08A5 08AF 08CC 08F4 0909 0933 0942 095F 0986 09C0 0A4C 0A59 0A72 0A7E 0A8B 0AAB 0AD0 0AE5 0B0F 0B1E 0B3B 0B62 0B9C 0D16 0D58 0D67 0D71 0D8E 0DB3 0DC8 0DF2 0E01 0E1E 0E45 0E7F 0EFF 2171 21AD 21B7 21D4 21FC 2211 223B 224A 2267 228E 22C8 2366 2375 237F 239C 23C4 23D9 2403 2412 242F 2456 2490 251F 252C 2545 2551 255E 257E 25A3 25B8 25E2 25F1 260E 2635 266F 27EC 282E 283D 2847 2864 2889 289E 28C8 28D7 28F4 291B 2955 29D3 
InputDriver far * far Platform::input
			028A 0341 04FE 0586 0621 0F16 0F46 0F51 0F5C 0F9F 19B3 19F0 1A8A 1D4C 1E28 1FD6 202A 378C 3873 395B 39F2 3F0B 3F96 
int far AppInterface::PickContextMenuAction( int, int )
			1FA5 2006 
int far BuildContextMenuRows( char const far * far * )
			1564 1A4C 1C88 
int far Font::CalculateWidth( char const far *, FontStyle::Type )
			1595 38F1 
int far GetContextMenuActionCount()
			1EA3 1EF5 1F2D 
MallocWrapper far MemoryManager::interfaceAllocator
			3090 314E 3214 32D0 33B7 34A8 35A1 
memmove_		086F 0A38 0C14 0EF8 2340 250A 26E9 29CC 
Node far * far AppInterface::PickNode( int, int )
			0435 04BF 052F 
Node far * far Node::GetNextInTree()
			1264 374F 3D6F 
Node far * far Node::GetPreviousInTree()
			3D7F 
Node far * far SelectNode::GetActiveDropDownNode()
			2CBA 
NodeHandler far * far Node::nodeHandlers[]
			1054 2C44 2CE8 2E1F 2EEF 2FAA 39CF 3A88 3B01 3DAE 
ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( ))
			35A6 
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			3095 
StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & )
			34AD 
strchr_			06C4 0A5E 0C23 0C3A 0C5B 0CF7 2197 2531 26F9 2710 2731 27CD 
strcpy_			06DF 0719 07B0 07D8 089B 08AA 08E4 097B 09A3 0A51 0A86 0AC3 0B57 0B7F 0D5D 0D6C 0DA6 0E3A 0E62 21B2 21EC 2283 22AB 236B 237A 23B4 244B 2473 2524 2559 2596 262A 2652 2833 2842 287C 2910 2938 2FE6 
strlen_			085E 0A27 0A77 0C03 0CB4 0EE7 232F 24F9 254A 26D8 278A 29BB 
strncpy_		153D 208E 38AA 
strrchr_		0C98 276E 
strstr_			06AD 0706 072E 0743 07C0 07E8 0882 08D1 08F9 090E 098B 09B3 0AB0 0AD5 0AEA 0B67 0B8F 0C79 0CE4 0D93 0DB8 0DCD 0E4A 0E72 2180 21D9 2201 2216 2293 22BB 2352 23A1 23C9 23DE 245B 2483 2583 25A8 25BD 263A 2662 274F 27BA 2869 288E 28A3 2920 2948 3003 
StylePool far & far StylePool::Get()
			3709 
TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle )
			3153 
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( ))
			33BC 
VideoDriver far * far Platform::video
			0181 118A 118F 15EA 160B 1800 1811 198B 19C8 1A54 1CF4 3084 3178 3429 34BF 34FB 3618 3649 36BA 36CE 37B3 3807 383E 38FA 392D 396A 3F1A 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			0652 0674 2127 2143 
void far App::DebugPumpNetwork()
			11E0 
void far App::DownloadURL( char const far * )
			29FC 
void far App::LoadImageNodeContent( Node far * )
			2AB4 
void far App::NextPage()20F2 3B7C 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			3BA2 
void far App::PreviousPage()
			1182 20DD 3B6E 
void far App::ReloadPage()
			11BF 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			02BE 02C9 0F7B 1001 3BE4 
void far AppInterface::CloseContextMenu( bool )
			01F3 14C1 1EDF 1F8F 2023 20BB 
void far AppInterface::CycleNodes( int )
			11F1 
void far AppInterface::DrawContextMenu()
			1693 
void far AppInterface::DrawContextMenuRow( int )
			1F04 1F12 1FC2 1FD1 
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			01CD 1A0C 3F7E 
void far AppInterface::ExecuteContextMenuAction( int )
			1F4B 2015 
void far AppInterface::GenerateInterfaceNodes()
			013E 
void far AppInterface::HandleClick( int, int )
			054C 
void far AppInterface::HandleDrag( int, int )
			0581 
void far AppInterface::HandleRelease( int, int )
			05B7 
void far AppInterface::OnAddressBarSubmit( Node far * )
			33A5 33A9 
void far AppInterface::OnBackButtonPressed( Node far * )
			3206 320A 
void far AppInterface::OnForwardButtonPressed( Node far * )
			32C2 32C6 
void far AppInterface::OnScrollBarMoved( Node far * )
			357E 3582 
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			04F6 1766 
void far AppInterface::OpenContextMenuForKeyboard()
			1021 
void far AppInterface::RedrawAfterContextMenu()
			17AC 
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			1918 1933 194C 1968 
void far AppInterface::ScrollAbsolute( int )
			1140 12B9 3E2E 
void far AppInterface::ScrollRelative( int )
			1224 2DB1 3C93 3E79 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0F0F 0F3D 0F9A 168A 2A9B 2ACC 2B21 
void far AppInterface::SetTitle( char const far * )
			016C 
void far AppInterface::ToggleStatusAndTitleBar()
			11CD 
void far AppInterface::TransformScreenToPage( int far &, int far & )
			2BF7 2CB7 2E03 2ED3 2F8E 
void far AppInterface::UpdateContextMenu( int, int, int )
			03CF 
void far AppInterface::UpdatePageScrollBar()
			02D2 3C6F 
void far ImageDecoder::Allocate()
			2A86 
void far MemoryDebugLog( char const far *, ... )
			0133 0149 0159 0177 01B7 01D8 1677 178A 18C2 20A9 29E2 2A28 2A4E 306E 30D4 3111 3121 31EE 31FE 338D 339D 3490 34A0 3566 3576 3686 3701 3720 3730 3782 37A9 37CD 37FD 3815 3869 3888 
void far MemoryManager::GenerateMemoryReport( char far * )
			1201 
void far Node::AddChild( Node far * )
			31D3 32BD 336A 3478 3522 366C 
void far Node::CalculateEncapsulatingRect( Rect far & )
			171B 3CF5 3DD9 
void far Node::Redraw()	2FF3 3051 
void far Node::SetStyle( ElementStyle const far & )
			30B9 354B 
void far PageRenderer::DrawAll( DrawContext far &, Node far * )
			37F0 
void far PageRenderer::MarkScreenRegionDirty( int, int, int, int )
			18E8 
void far PageRenderer::OnPageScroll( int )
			3C7F 
void far PageRenderer::RefreshAll()
			1100 3F8F 
void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType )
			3BD6 3C02 
void far StatusBarNode::UpdateNetworkStatus( Node far * )
			3C17 
void far VideoDriver::InvertVideoOutput()
			1192 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: Interface_DATA1 PARA USE16 00000000 bytes

Segment: Interface_DATA2 BYTE USE16 0000066D bytes
0000                          L$547:
0000    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
0010    20 6E 6F 64 65 73 20 62 65 67 69 6E 00           nodes begin.
001D                          L$548:
001D    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
002D    20 6E 6F 64 65 73 20 64 6F 6E 65 00              nodes done.
0039                          L$549:
0039    42 4F 4F 54 20 75 69 20 73 65 74 20 74 69 74 6C BOOT ui set titl
0049    65 20 62 65 67 69 6E 00                         e begin.
0051                          L$550:
0051    4D 69 63 72 6F 57 65 62 00                      MicroWeb.
005A                          L$551:
005A    42 4F 4F 54 20 75 69 20 73 65 74 20 74 69 74 6C BOOT ui set titl
006A    65 20 64 6F 6E 65 00                            e done.
0071                          L$552:
0071    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
0081    65 72 66 61 63 65 20 62 65 67 69 6E 00          erface begin.
008E                          L$553:
008E    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
009E    65 72 66 61 63 65 20 64 6F 6E 65 00             erface done.
00AA                          L$554:
00AA    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
00BA    4C 69 6E 6B 4E 6F 64 65 2E 68 00                LinkNode.h.
00C5                          L$555:
00C5    3A 2F 2F 00                                     ://.
00C9                          L$556:
00C9    2F 2E 2F 00                                     /./.
00CD                          L$557:
00CD    2F 2E 2E 2F 00                                  /../.
00D2                          L$558:
00D2    3A 2F 2F 00                                     ://.
00D6                          L$559:
00D6    2F 2E 2E 2F 00                                  /../.
00DB                          L$560:
00DB    2F 2E 2E 2F 00                                  /../.
00E0                          L$561:
00E0    2F 2F 00                                        //.
00E3                          L$562:
00E3    68 74 74 70 3A 00                               http:.
00E9                          L$563:
00E9    3A 2F 2F 00                                     ://.
00ED                          L$564:
00ED    3A 2F 2F 00                                     ://.
00F1                          L$565:
00F1    68 74 74 70 3A 2F 2F 00                         http://.
00F9                          L$566:
00F9    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
0109    3F 5D 00                                        ?].
010C                          L$567:
010C    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
011C    3F 5D 00                                        ?].
011F                          L$568:
011F    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
012F    3F 5D 00                                        ?].
0132                          L$569:
0132    70 61 67 65 00                                  page.
0137                          L$570:
0137    73 63 72 65 65 6E 00                            screen.
013E                          L$571:
013E    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
014A                          L$572:
014A    73 74 61 74 75 73 20 62 61 72 00                status bar.
0155                          L$573:
0155    62 61 63 6B 20 62 75 74 74 6F 6E 00             back button.
0161                          L$574:
0161    66 6F 72 77 61 72 64 20 62 75 74 74 6F 6E 00    forward button.
0170                          L$575:
0170    73 63 72 6F 6C 6C 20 62 61 72 00                scroll bar.
017B                          L$576:
017B    6C 69 6E 6B 00                                  link.
0180                          L$577:
0180    69 6D 61 67 65 00                               image.
0186                          L$578:
0186    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
0192                          L$579:
0192    74 65 78 74 20 66 69 65 6C 64 00                text field.
019D                          L$580:
019D    62 75 74 74 6F 6E 00                            button.
01A4                          L$581:
01A4    73 65 6C 65 63 74 00                            select.
01AB                          L$582:
01AB    63 68 65 63 6B 62 6F 78 00                      checkbox.
01B4                          L$583:
01B4    74 65 78 74 00                                  text.
01B9                          L$584:
01B9    69 6E 74 65 72 66 61 63 65 00                   interface.
01C3                          L$585:
01C3    70 61 67 65 00                                  page.
01C8                          L$586:
01C8    47 6F 20 42 61 63 6B 00                         Go Back.
01D0                          L$587:
01D0    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
01DB                          L$588:
01DB    44 6F 77 6E 6C 6F 61 64 00                      Download.
01E4                          L$589:
01E4    49 6D 61 67 65 73 3A 20 4F 4E 00                Images: ON.
01EF                          L$590:
01EF    49 6D 61 67 65 73 3A 20 4F 46 46 00             Images: OFF.
01FB                          L$591:
01FB    4A 50 45 47 3A 20 4F 4E 00                      JPEG: ON.
0204                          L$592:
0204    4A 50 45 47 3A 20 4F 46 46 00                   JPEG: OFF.
020E                          L$593:
020E    4A 50 45 47 20 62 65 73 74 3A 20 4F 46 46 00    JPEG best: OFF.
021D                          L$594:
021D    4A 50 45 47 20 62 65 73 74 3A 20 4F 4E 00       JPEG best: ON.
022B                          L$595:
022B    43 54 58 20 6D 65 6E 75 20 6F 70 65 6E 20 78 3D CTX menu open x=
023B    25 64 20 79 3D 25 64 20 6E 6F 64 65 3D 25 70 20 %d y=%d node=%p 
024B    63 6F 6E 74 65 78 74 3D 25 73 00                context=%s.
0256                          L$596:
0256    43 54 58 20 6D 65 6E 75 20 63 6C 6F 73 65 20 72 CTX menu close r
0266    65 64 72 61 77 3D 25 64 20 63 6F 6E 74 65 78 74 edraw=%d context
0276    3D 25 73 00                                     =%s.
027A                          L$597:
027A    43 54 58 20 72 65 64 72 61 77 20 72 65 63 74 20 CTX redraw rect 
028A    78 3D 25 64 20 79 3D 25 64 20 77 3D 25 64 20 68 x=%d y=%d w=%d h
029A    3D 25 64 20 70 61 67 65 3D 25 64 00             =%d page=%d.
02A6                          L$598:
02A6    43 54 58 20 61 63 74 69 6F 6E 3D 25 64 20 6E 6F CTX action=%d no
02B6    64 65 3D 25 70 20 63 6F 6E 74 65 78 74 3D 25 73 de=%p context=%s
02C6    00                                              .
02C7                          L$599:
02C7    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 6C 69 6E CTX download lin
02D7    6B 20 75 72 6C 3D 25 73 00                      k url=%s.
02E0                          L$600:
02E0    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 63 75 72 CTX download cur
02F0    72 65 6E 74 20 75 72 6C 3D 25 73 00             rent url=%s.
02FC                          L$601:
02FC    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 75 6E 61 CTX download una
030C    76 61 69 6C 61 62 6C 65 20 63 75 72 72 65 6E 74 vailable current
031C    20 55 52 4C 20 65 6D 70 74 79 00                 URL empty.
0327                          L$602:
0327    4E 6F 20 63 75 72 72 65 6E 74 20 70 61 67 65 20 No current page 
0337    74 6F 20 64 6F 77 6E 6C 6F 61 64 00             to download.
0343                          L$603:
0343    49 6D 61 67 65 73 3A 20 4F 4E 00                Images: ON.
034E                          L$604:
034E    49 6D 61 67 65 73 3A 20 4F 46 46 00             Images: OFF.
035A                          L$605:
035A    4A 50 45 47 3A 20 4F 4E 00                      JPEG: ON.
0363                          L$606:
0363    4A 50 45 47 3A 20 4F 46 46 00                   JPEG: OFF.
036D                          L$607:
036D    4A 50 45 47 20 62 65 73 74 3A 20 4F 46 46 00    JPEG best: OFF.
037C                          L$608:
037C    4A 50 45 47 20 62 65 73 74 3A 20 4F 4E 00       JPEG best: ON.
038A                          L$609:
038A    23 00                                           #.
038C                          L$610:
038C    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 72 6F BOOT ui nodes ro
039C    6F 74 20 62 65 67 69 6E 00                      ot begin.
03A5                          L$611:
03A5    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 72 6F BOOT ui nodes ro
03B5    6F 74 20 64 6F 6E 65 20 72 6F 6F 74 3D 25 70 00 ot done root=%p.
03C5                          L$612:
03C5    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 66 6F BOOT ui nodes fo
03D5    6E 74 73 20 64 6F 6E 65 20 66 6F 6E 74 3D 25 70 nts done font=%p
03E5    20 73 6D 61 6C 6C 3D 25 70 00                    small=%p.
03EF                          L$613:
03EF    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 BOOT ui nodes ti
03FF    74 6C 65 20 62 65 67 69 6E 00                   tle begin.
0409                          L$614:
0409    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 BOOT ui nodes ti
0419    74 6C 65 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 70 tle done node=%p
0429    00                                              .
042A                          L$615:
042A    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
043A    74 74 6F 6E 73 20 62 65 67 69 6E 00             ttons begin.
0446                          L$616:
0446    20 3C 20 00                                      < .
044A                          L$617:
044A    20 3E 20 00                                      > .
044E                          L$618:
044E    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
045E    74 74 6F 6E 73 20 64 6F 6E 65 20 62 61 63 6B 3D ttons done back=
046E    25 70 20 66 6F 72 77 61 72 64 3D 25 70 00       %p forward=%p.
047C                          L$619:
047C    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 BOOT ui nodes ad
048C    64 72 65 73 73 20 62 65 67 69 6E 00             dress begin.
0498                          L$620:
0498    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 BOOT ui nodes ad
04A8    64 72 65 73 73 20 64 6F 6E 65 20 6E 6F 64 65 3D dress done node=
04B8    25 70 00                                        %p.
04BB                          L$621:
04BB    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 74 BOOT ui nodes st
04CB    61 74 75 73 20 62 65 67 69 6E 00                atus begin.
04D6                          L$622:
04D6    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 74 BOOT ui nodes st
04E6    61 74 75 73 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 atus done node=%
04F6    70 00                                           p.
04F8                          L$623:
04F8    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 BOOT ui nodes sc
0508    72 6F 6C 6C 62 61 72 20 62 65 67 69 6E 00       rollbar begin.
0516                          L$624:
0516    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 BOOT ui nodes sc
0526    72 6F 6C 6C 62 61 72 20 64 6F 6E 65 20 6E 6F 64 rollbar done nod
0536    65 3D 25 70 00                                  e=%p.
053B                          L$625:
053B    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
054B    72 6B 20 73 74 79 6C 65 73 20 62 65 67 69 6E 00 rk styles begin.
055B                          L$626:
055B    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
056B    72 6B 20 73 74 79 6C 65 73 20 64 6F 6E 65 00    rk styles done.
057A                          L$627:
057A    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
058A    72 6B 20 6C 61 79 6F 75 74 20 62 65 67 69 6E 00 rk layout begin.
059A                          L$628:
059A    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
05AA    72 6B 20 6C 61 79 6F 75 74 20 64 6F 6E 65 00    rk layout done.
05B9                          L$629:
05B9    42 4F 4F 54 20 75 69 20 64 72 61 77 20 68 69 64 BOOT ui draw hid
05C9    65 20 6D 6F 75 73 65 20 62 65 67 69 6E 00       e mouse begin.
05D7                          L$630:
05D7    42 4F 4F 54 20 75 69 20 64 72 61 77 20 63 6C 65 BOOT ui draw cle
05E7    61 72 20 62 65 67 69 6E 00                      ar begin.
05F0                          L$631:
05F0    42 4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 BOOT ui draw nod
0600    65 73 20 62 65 67 69 6E 00                      es begin.
0609                          L$632:
0609    42 4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 BOOT ui draw nod
0619    65 73 20 64 6F 6E 65 00                         es done.
0621                          L$633:
0621    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 69 76 BOOT ui draw div
0631    69 64 65 72 20 62 65 67 69 6E 00                ider begin.
063C                          L$634:
063C    42 4F 4F 54 20 75 69 20 64 72 61 77 20 73 68 6F BOOT ui draw sho
064C    77 20 6D 6F 75 73 65 20 62 65 67 69 6E 00       w mouse begin.
065A                          L$635:
065A    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 6F 6E BOOT ui draw don
066A    65 00                                           e.
066C                          L$636:
066C    00                                              .

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Interface_TEXT' 00000018 bytes
0000                          L$637:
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
0015    75 04                     JNE         L$638 
0017    85 C0                     TEST        AX,AX 
0019    74 39                     JE          L$640 
001B                          L$638:
001B    89 C3                     MOV         BX,AX 
001D    89 D1                     MOV         CX,DX 
001F    B8 1E 00                  MOV         AX,0x001e 
0022    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0027    85 D2                     TEST        DX,DX 
0029    75 04                     JNE         L$639 
002B    85 C0                     TEST        AX,AX 
002D    74 29                     JE          L$641 
002F                          L$639:
002F    BB 01 00                  MOV         BX,0x0001 
0032    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0037    05 14 00                  ADD         AX,0x0014 
003A    8C D1                     MOV         CX,SS 
003C    8D 5E 0E                  LEA         BX,0xe[BP] 
003F    9A 00 00 00 00            CALL        L$637 
0044    8E DA                     MOV         DS,DX 
0046    89 C3                     MOV         BX,AX 
0048    83 EB 14                  SUB         BX,0x0014 
004B    C7 47 1C FF FF            MOV         word ptr 0x1c[BX],0xffff 
0050    89 D8                     MOV         AX,BX 
0052    EB 04                     JMP         L$641 
0054                          L$640:
0054    31 C0                     XOR         AX,AX 
0056    31 D2                     XOR         DX,DX 
0058                          L$641:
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
0012    75 04                     JNE         L$642 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$643 
0018                          L$642:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$644 
0026                          L$643:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$644:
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
0012    75 04                     JNE         L$645 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$646 
0018                          L$645:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$647 
0026                          L$646:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$647:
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
			Interface_TEXT		00003A42
bool far AppInterface::HandleContextMenuKey( short unsigned )
			Interface_TEXT		00001EB4
bool far AppInterface::HandleMiddleScroll( int, int, int )
			Interface_TEXT		00002D42
bool far AppInterface::IsInterfaceNode( Node far * )
			Interface_TEXT		00003A01
bool far AppInterface::IsOverNode( Node far *, int, int )
			Interface_TEXT		00002B7A
char const far * far AppInterface::GetContextName( Node far *, bool )
			Interface_TEXT		000012D4
far AppInterface::AppInterface( App far & )
			Interface_TEXT		00000000
int far AppInterface::PickContextMenuAction( int, int )
			Interface_TEXT		00001E3B
Node far * far AppInterface::PickNode( int, int )
			Interface_TEXT		00002C15
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			Interface_TEXT		00003BE9
void far AppInterface::CloseContextMenu( bool )
			Interface_TEXT		0000176B
void far AppInterface::CycleNodes( int )
			Interface_TEXT		00003C97
void far AppInterface::DrawContextMenu()
			Interface_TEXT		00001A16
void far AppInterface::DrawContextMenuRow( int )
			Interface_TEXT		00001C72
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			Interface_TEXT		00003767
void far AppInterface::ExecuteContextMenuAction( int )
			Interface_TEXT		00002062
void far AppInterface::GenerateInterfaceNodes()
			Interface_TEXT		00003059
void far AppInterface::HandleClick( int, int )
			Interface_TEXT		00002DBE
void far AppInterface::HandleDrag( int, int )
			Interface_TEXT		00002E8B
void far AppInterface::HandleRelease( int, int )
			Interface_TEXT		00002F46
void far AppInterface::Init()
			Interface_TEXT		0000011C
void far AppInterface::OnAddressBarSubmit( Node far * )
			Interface_TEXT		00003B80
void far AppInterface::OnBackButtonPressed( Node far * )
			Interface_TEXT		00003B64
void far AppInterface::OnForwardButtonPressed( Node far * )
			Interface_TEXT		00003B72
void far AppInterface::OnScrollBarMoved( Node far * )
			Interface_TEXT		00003E57
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			Interface_TEXT		000014A0
void far AppInterface::OpenContextMenuForKeyboard()
			Interface_TEXT		0000169D
void far AppInterface::RedrawAfterContextMenu()
			Interface_TEXT		000017B0
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			Interface_TEXT		0000196D
void far AppInterface::Reset()
			Interface_TEXT		000001E2
void far AppInterface::ScrollAbsolute( int )
			Interface_TEXT		00003C86
void far AppInterface::ScrollRelative( int )
			Interface_TEXT		00003C1D
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			Interface_TEXT		00003BB8
void far AppInterface::SetTitle( char const far * )
			Interface_TEXT		00003892
void far AppInterface::ToggleStatusAndTitleBar()
			Interface_TEXT		00003E7E
void far AppInterface::TransformScreenToPage( int far &, int far & )
			Interface_TEXT		00002D19
void far AppInterface::Update()
			Interface_TEXT		0000032D
void far AppInterface::UpdateAddressBar( URL const far & )
			Interface_TEXT		00002FD1
void far AppInterface::UpdateContextMenu( int, int, int )
			Interface_TEXT		00001F6E
void far AppInterface::UpdatePageScrollBar()
			Interface_TEXT		00003015
void far AppInterface::UpdateStatusBarNetwork()
			Interface_TEXT		00003C09
