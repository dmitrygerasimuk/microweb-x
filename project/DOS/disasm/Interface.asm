Module: F:\DOS\MICROWEB\dev\src\Interface.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Interface_TEXT BYTE USE16 00003D5B bytes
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
0030    C6 84 28 02 00            MOV         byte ptr 0x228[SI],0x00 
0035    8D 9C 2A 02               LEA         BX,0x22a[SI] 
0039    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
003E    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0041    89 47 04                  MOV         word ptr 0x4[BX],AX 
0044    89 47 02                  MOV         word ptr 0x2[BX],AX 
0047    89 07                     MOV         word ptr [BX],AX 
0049    C7 84 32 02 00 00         MOV         word ptr 0x232[SI],0x0000 
004F    C7 84 34 02 00 00         MOV         word ptr 0x234[SI],0x0000 
0055    C7 84 36 02 00 00         MOV         word ptr 0x236[SI],0x0000 
005B    C6 84 38 02 00            MOV         byte ptr 0x238[SI],0x00 
0060    C7 84 1C 02 00 00         MOV         word ptr 0x21c[SI],0x0000 
0066    C7 84 1E 02 00 00         MOV         word ptr 0x21e[SI],0x0000 
006C    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
0072    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
0078    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
007E    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
0084    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
008A    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
0090    C7 84 50 02 00 00         MOV         word ptr 0x250[SI],0x0000 
0096    C7 84 52 02 00 00         MOV         word ptr 0x252[SI],0x0000 
009C    C7 84 54 02 00 00         MOV         word ptr 0x254[SI],0x0000 
00A2    C7 84 56 02 00 00         MOV         word ptr 0x256[SI],0x0000 
00A8    C7 84 58 02 00 00         MOV         word ptr 0x258[SI],0x0000 
00AE    C7 84 5A 02 00 00         MOV         word ptr 0x25a[SI],0x0000 
00B4    C7 84 5C 02 00 00         MOV         word ptr 0x25c[SI],0x0000 
00BA    C7 84 5E 02 00 00         MOV         word ptr 0x25e[SI],0x0000 
00C0    C7 04 00 00               MOV         word ptr [SI],0x0000 
00C4    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
00C9    C7 84 60 02 00 00         MOV         word ptr 0x260[SI],0x0000 
00CF    C7 84 62 02 00 00         MOV         word ptr 0x262[SI],0x0000 
00D5    C7 84 64 02 00 00         MOV         word ptr 0x264[SI],0x0000 
00DB    C7 84 66 02 00 00         MOV         word ptr 0x266[SI],0x0000 
00E1    C7 84 68 02 00 00         MOV         word ptr 0x268[SI],0x0000 
00E7    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
00ED    C7 84 6C 02 00 00         MOV         word ptr 0x26c[SI],0x0000 
00F3    8D 9C 04 02               LEA         BX,0x204[SI] 
00F7    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
00FC    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
00FF    89 47 04                  MOV         word ptr 0x4[BX],AX 
0102    89 47 02                  MOV         word ptr 0x2[BX],AX 
0105    89 07                     MOV         word ptr [BX],AX 
0107    C6 84 6E 02 00            MOV         byte ptr 0x26e[SI],0x00 
010C    89 F0                     MOV         AX,SI 
010E    5E                        POP         SI 
010F    CB                        RETF        

Routine Size: 272 bytes,    Routine Base: Interface_TEXT + 0000

0110                          void far AppInterface::Init():
0110    53                        PUSH        BX 
0111    51                        PUSH        CX 
0112    56                        PUSH        SI 
0113    57                        PUSH        DI 
0114    55                        PUSH        BP 
0115    89 E5                     MOV         BP,SP 
0117    83 EC 10                  SUB         SP,0x0010 
011A    89 C6                     MOV         SI,AX 
011C    89 D7                     MOV         DI,DX 
011E    B8 00 00                  MOV         AX,Interface_DATA2 
0121    50                        PUSH        AX 
0122    B8 00 00                  MOV         AX,offset L$510 
0125    50                        PUSH        AX 
0126    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
012B    83 C4 04                  ADD         SP,0x0004 
012E    89 F0                     MOV         AX,SI 
0130    0E                        PUSH        CS 
0131    E8 00 00                  CALL        void far AppInterface::GenerateInterfaceNodes() 
0134    B8 00 00                  MOV         AX,Interface_DATA2 
0137    50                        PUSH        AX 
0138    B8 1D 00                  MOV         AX,offset L$511 
013B    50                        PUSH        AX 
013C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0141    83 C4 04                  ADD         SP,0x0004 
0144    B8 00 00                  MOV         AX,Interface_DATA2 
0147    50                        PUSH        AX 
0148    B8 39 00                  MOV         AX,offset L$512 
014B    50                        PUSH        AX 
014C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0151    83 C4 04                  ADD         SP,0x0004 
0154    BB 51 00                  MOV         BX,offset L$513 
0157    B9 00 00                  MOV         CX,Interface_DATA2 
015A    89 F0                     MOV         AX,SI 
015C    89 FA                     MOV         DX,DI 
015E    0E                        PUSH        CS 
015F    E8 00 00                  CALL        void far AppInterface::SetTitle( char const far * ) 
0162    B8 00 00                  MOV         AX,Interface_DATA2 
0165    50                        PUSH        AX 
0166    B8 5A 00                  MOV         AX,offset L$514 
0169    50                        PUSH        AX 
016A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
016F    83 C4 04                  ADD         SP,0x0004 
0172    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0177    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
017A    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
017D    8B 0F                     MOV         CX,word ptr [BX] 
017F    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0182    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0185    89 56 F2                  MOV         word ptr -0xe[BP],DX 
0188    31 C0                     XOR         AX,AX 
018A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
018D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0190    89 C8                     MOV         AX,CX 
0192    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0195    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0198    31 C8                     XOR         AX,CX 
019A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
019D    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
01A2    B8 00 00                  MOV         AX,Interface_DATA2 
01A5    50                        PUSH        AX 
01A6    B8 71 00                  MOV         AX,offset L$515 
01A9    50                        PUSH        AX 
01AA    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01AF    83 C4 04                  ADD         SP,0x0004 
01B2    B8 01 00                  MOV         AX,0x0001 
01B5    50                        PUSH        AX 
01B6    8C D1                     MOV         CX,SS 
01B8    8D 5E F0                  LEA         BX,-0x10[BP] 
01BB    89 F0                     MOV         AX,SI 
01BD    89 FA                     MOV         DX,DI 
01BF    0E                        PUSH        CS 
01C0    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
01C3    B8 00 00                  MOV         AX,Interface_DATA2 
01C6    50                        PUSH        AX 
01C7    B8 8E 00                  MOV         AX,offset L$516 
01CA                          L$1:
01CA    50                        PUSH        AX 
01CB    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01D0    83 C4 04                  ADD         SP,0x0004 
01D3    E9 7D 3B                  JMP         L$507 

Routine Size: 198 bytes,    Routine Base: Interface_TEXT + 0110

01D6                          void far AppInterface::Reset():
01D6    53                        PUSH        BX 
01D7    51                        PUSH        CX 
01D8    56                        PUSH        SI 
01D9    57                        PUSH        DI 
01DA    55                        PUSH        BP 
01DB    89 E5                     MOV         BP,SP 
01DD    50                        PUSH        AX 
01DE    89 C6                     MOV         SI,AX 
01E0    89 56 FE                  MOV         word ptr -0x2[BP],DX 
01E3    31 DB                     XOR         BX,BX 
01E5    0E                        PUSH        CS 
01E6    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
01E9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01EC    C7 84 68 02 00 00         MOV         word ptr 0x268[SI],0x0000 
01F2    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
01F8    C7 84 26 02 00 00         MOV         word ptr 0x226[SI],0x0000 
01FE    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
0202    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
0206    85 D2                     TEST        DX,DX 
0208    75 04                     JNE         L$2 
020A    85 C0                     TEST        AX,AX 
020C    74 1F                     JE          L$3 
020E                          L$2:
020E    89 C3                     MOV         BX,AX 
0210    89 D1                     MOV         CX,DX 
0212    89 F0                     MOV         AX,SI 
0214    8C DA                     MOV         DX,DS 
0216    0E                        PUSH        CS 
0217    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
021A    84 C0                     TEST        AL,AL 
021C    75 0F                     JNE         L$3 
021E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0221    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
0227    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
022D                          L$3:
022D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0230    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
0236    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
023C    8B 84 1C 02               MOV         AX,word ptr 0x21c[SI] 
0240    8B 94 1E 02               MOV         DX,word ptr 0x21e[SI] 
0244    85 D2                     TEST        DX,DX 
0246    75 04                     JNE         L$4 
0248    85 C0                     TEST        AX,AX 
024A    74 32                     JE          L$5 
024C                          L$4:
024C    89 C3                     MOV         BX,AX 
024E    89 D1                     MOV         CX,DX 
0250    89 F0                     MOV         AX,SI 
0252    8C DA                     MOV         DX,DS 
0254    0E                        PUSH        CS 
0255    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
0258    84 C0                     TEST        AL,AL 
025A    75 22                     JNE         L$5 
025C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
025F    C7 84 1C 02 00 00         MOV         word ptr 0x21c[SI],0x0000 
0265    C7 84 1E 02 00 00         MOV         word ptr 0x21e[SI],0x0000 
026B    36 C5 3E 00 00            LDS         DI,dword ptr SS:InputDriver far * far Platform::input 
0270    C4 0D                     LES         CX,dword ptr [DI] 
0272    31 DB                     XOR         BX,BX 
0274    89 F8                     MOV         AX,DI 
0276    8C DA                     MOV         DX,DS 
0278    89 CF                     MOV         DI,CX 
027A    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
027E                          L$5:
027E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0281    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
0287    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
028D    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
0293    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
0299    BB 01 00                  MOV         BX,0x0001 
029C    89 F0                     MOV         AX,SI 
029E    8C DA                     MOV         DX,DS 
02A0    0E                        PUSH        CS 
02A1    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
02A4    31 DB                     XOR         BX,BX 
02A6    89 F0                     MOV         AX,SI 
02A8    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02AB    0E                        PUSH        CS 
02AC    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
02AF    89 F0                     MOV         AX,SI 
02B1    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02B4    0E                        PUSH        CS 
02B5    E8 00 00                  CALL        void far AppInterface::UpdatePageScrollBar() 
02B8    E9 98 3A                  JMP         L$507 
02BB                          L$6:
02BB    08 00 09 00 0C 00 1B 00 20 00 6D 00 00 0F 20 39 ........ .m... 9
02CB    00 3C 00 3D 00 3F 00 40 00 47 00 48 00 49 00 4B .<.=.?.@.G.H.I.K
02DB    00 4D 00 4F 00 50 00 51                         .M.O.P.Q
02E3    A1 10                                           DW	offset L$179
02E5    FF 10                                           DW	offset L$184
02E7    C6 10                                           DW	offset L$181
02E9    EC 0F                                           DW	offset L$166
02EB    57 10                                           DW	offset L$175
02ED    43 11                                           DW	offset L$189
02EF    3E 11                                           DW	offset L$188
02F1    45 10                                           DW	offset L$173
02F3    B6 10                                           DW	offset L$180
02F5    F3 10                                           DW	offset L$183
02F7    DE 10                                           DW	offset L$182
02F9    C6 10                                           DW	offset L$181
02FB    68 10                                           DW	offset L$176
02FD    04 10                                           DW	offset L$167
02FF    45 10                                           DW	offset L$173
0301    0E 10                                           DW	offset L$169
0303    38 10                                           DW	offset L$172
0305    76 10                                           DW	offset L$178
0307    09 10                                           DW	offset L$168
0309    57 10                                           DW	offset L$175
030B    0C 11                                           DW	offset L$186

Routine Size: 311 bytes,    Routine Base: Interface_TEXT + 01D6

030D                          void far AppInterface::Update():
030D    53                        PUSH        BX 
030E    51                        PUSH        CX 
030F    56                        PUSH        SI 
0310    57                        PUSH        DI 
0311    55                        PUSH        BP 
0312    89 E5                     MOV         BP,SP 
0314    81 EC D2 00               SUB         SP,0x00d2 
0318    50                        PUSH        AX 
0319    52                        PUSH        DX 
031A    81 ED 80 00               SUB         BP,0x0080 
031E    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0323    C4 3C                     LES         DI,dword ptr [SI] 
0325    8D 56 64                  LEA         DX,0x64[BP] 
0328    16                        PUSH        SS 
0329    52                        PUSH        DX 
032A    8D 56 50                  LEA         DX,0x50[BP] 
032D    16                        PUSH        SS 
032E    52                        PUSH        DX 
032F    8C D1                     MOV         CX,SS 
0331    8D 5E 38                  LEA         BX,0x38[BP] 
0334    89 F0                     MOV         AX,SI 
0336    8C DA                     MOV         DX,DS 
0338    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
033C    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
033F    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0342    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
0346    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
0349    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
034D    80 BF 12 24 00            CMP         byte ptr 0x2412[BX],0x00 
0352    75 04                     JNE         L$7 
0354    B0 01                     MOV         AL,0x01 
0356    EB 02                     JMP         L$8 
0358                          L$7:
0358    30 C0                     XOR         AL,AL 
035A                          L$8:
035A    88 46 7E                  MOV         byte ptr 0x7e[BP],AL 
035D    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0360    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0363    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
0368    74 30                     JE          L$10 
036A    FF 76 38                  PUSH        word ptr 0x38[BP] 
036D    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
0370    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
0373    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0376    8C DA                     MOV         DX,DS 
0378    0E                        PUSH        CS 
0379    E8 00 00                  CALL        void far AppInterface::UpdateContextMenu( int, int, int ) 
037C                          L$9:
037C    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
037F    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0382    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0385    89 87 22 02               MOV         word ptr 0x222[BX],AX 
0389    8B 46 64                  MOV         AX,word ptr 0x64[BP] 
038C    89 87 24 02               MOV         word ptr 0x224[BX],AX 
0390    8B 46 38                  MOV         AX,word ptr 0x38[BP] 
0393    89 87 20 02               MOV         word ptr 0x220[BX],AX 
0397    E9 93 0E                  JMP         L$200 
039A                          L$10:
039A    89 DF                     MOV         DI,BX 
039C    8B BD 1C 02               MOV         DI,word ptr 0x21c[DI] 
03A0    8B 87 1E 02               MOV         AX,word ptr 0x21e[BX] 
03A4    89 46 66                  MOV         word ptr 0x66[BP],AX 
03A7    85 C0                     TEST        AX,AX 
03A9    75 04                     JNE         L$11 
03AB    85 FF                     TEST        DI,DI 
03AD    74 17                     JE          L$12 
03AF                          L$11:
03AF    FF 76 64                  PUSH        word ptr 0x64[BP] 
03B2    FF 76 50                  PUSH        word ptr 0x50[BP] 
03B5    89 FB                     MOV         BX,DI 
03B7    89 C1                     MOV         CX,AX 
03B9    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
03BC    8C DA                     MOV         DX,DS 
03BE    0E                        PUSH        CS 
03BF    E8 00 00                  CALL        bool far AppInterface::IsOverNode( Node far *, int, int ) 
03C2    84 C0                     TEST        AL,AL 
03C4    74 28                     JE          L$13 
03C6                          L$12:
03C6    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
03C9    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
03CC    8B 97 1C 02               MOV         DX,word ptr 0x21c[BX] 
03D0    8B 87 1E 02               MOV         AX,word ptr 0x21e[BX] 
03D4    85 C0                     TEST        AX,AX 
03D6    75 34                     JNE         L$14 
03D8    85 D2                     TEST        DX,DX 
03DA    75 30                     JNE         L$14 
03DC    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
03DF    3B 87 22 02               CMP         AX,word ptr 0x222[BX] 
03E3    75 09                     JNE         L$13 
03E5    8B 46 64                  MOV         AX,word ptr 0x64[BP] 
03E8    3B 87 24 02               CMP         AX,word ptr 0x224[BX] 
03EC    74 1E                     JE          L$14 
03EE                          L$13:
03EE    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
03F1    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
03F4    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
03F7    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
03FA    0E                        PUSH        CS 
03FB    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
03FE    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0401    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0404    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
0408    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
040C                          L$14:
040C    80 7E 7E 00               CMP         byte ptr 0x7e[BP],0x00 
0410    74 60                     JE          L$15 
0412    F6 46 38 02               TEST        byte ptr 0x38[BP],0x02 
0416    74 5A                     JE          L$15 
0418    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
041B    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
041E    F6 87 20 02 02            TEST        byte ptr 0x220[BX],0x02 
0423    75 4D                     JNE         L$15 
0425    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
0429    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
042C    8E 9C 56 02               MOV         DS,word ptr 0x256[SI] 
0430    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0433    03 47 09                  ADD         AX,word ptr 0x9[BX] 
0436    3B 46 64                  CMP         AX,word ptr 0x64[BP] 
0439    7F 37                     JG          L$15 
043B    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
043E    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0441    89 F3                     MOV         BX,SI 
0443    3B 87 04 02               CMP         AX,word ptr 0x204[BX] 
0447    7C 2B                     JL          L$16 
0449    8B 46 64                  MOV         AX,word ptr 0x64[BP] 
044C    3B 87 06 02               CMP         AX,word ptr 0x206[BX] 
0450    7C 22                     JL          L$16 
0452    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
0456    03 87 08 02               ADD         AX,word ptr 0x208[BX] 
045A    3B 46 50                  CMP         AX,word ptr 0x50[BP] 
045D    7E 15                     JLE         L$16 
045F    8B 87 06 02               MOV         AX,word ptr 0x206[BX] 
0463    03 87 0A 02               ADD         AX,word ptr 0x20a[BX] 
0467    3B 46 64                  CMP         AX,word ptr 0x64[BP] 
046A    7E 08                     JLE         L$16 
046C    C6 46 7C 01               MOV         byte ptr 0x7c[BP],0x01 
0470    EB 06                     JMP         L$17 
0472                          L$15:
0472    EB 4E                     JMP         L$19 
0474                          L$16:
0474    C6 46 7C 00               MOV         byte ptr 0x7c[BP],0x00 
0478                          L$17:
0478    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
047B    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
047E    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0481    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0484    0E                        PUSH        CS 
0485    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
0488    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
048B    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
048E    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
0492    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
0496    8A 46 7C                  MOV         AL,byte ptr 0x7c[BP] 
0499    84 C0                     TEST        AL,AL 
049B    74 02                     JE          L$18 
049D    B0 01                     MOV         AL,0x01 
049F                          L$18:
049F    30 E4                     XOR         AH,AH 
04A1    50                        PUSH        AX 
04A2    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
04A5    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
04A8    FF B7 1E 02               PUSH        word ptr 0x21e[BX] 
04AC    FF B7 1C 02               PUSH        word ptr 0x21c[BX] 
04B0    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
04B3    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
04B6    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
04B9    8C DA                     MOV         DX,DS 
04BB    0E                        PUSH        CS 
04BC    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
04BF    E9 BA FE                  JMP         L$9 
04C2                          L$19:
04C2    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
04C7    8B 04                     MOV         AX,word ptr [SI] 
04C9    89 46 5E                  MOV         word ptr 0x5e[BP],AX 
04CC    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
04CF    8D 56 48                  LEA         DX,0x48[BP] 
04D2    16                        PUSH        SS 
04D3    52                        PUSH        DX 
04D4    8C D1                     MOV         CX,SS 
04D6    8D 5E 68                  LEA         BX,0x68[BP] 
04D9    89 F0                     MOV         AX,SI 
04DB    8C DA                     MOV         DX,DS 
04DD    8B 76 5E                  MOV         SI,word ptr 0x5e[BP] 
04E0    26 FF 5C 20               CALL        dword ptr ES:0x20[SI] 
04E4    84 C0                     TEST        AL,AL 
04E6    74 2D                     JE          L$20 
04E8    8B 4E 48                  MOV         CX,word ptr 0x48[BP] 
04EB    8B 5E 68                  MOV         BX,word ptr 0x68[BP] 
04EE    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
04F1    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
04F4    0E                        PUSH        CS 
04F5    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
04F8    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
04FB    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
04FE    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
0502    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
0506    8B 4E 48                  MOV         CX,word ptr 0x48[BP] 
0509    8B 5E 68                  MOV         BX,word ptr 0x68[BP] 
050C    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
050F    8C DA                     MOV         DX,DS 
0511    0E                        PUSH        CS 
0512    E8 00 00                  CALL        void far AppInterface::HandleClick( int, int ) 
0515                          L$20:
0515    F6 46 38 01               TEST        byte ptr 0x38[BP],0x01 
0519    74 2F                     JE          L$22 
051B    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
051E    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0521    F6 87 20 02 01            TEST        byte ptr 0x220[BX],0x01 
0526    74 22                     JE          L$22 
0528    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
052B    3B 87 22 02               CMP         AX,word ptr 0x222[BX] 
052F    75 09                     JNE         L$21 
0531    8B 46 64                  MOV         AX,word ptr 0x64[BP] 
0534    3B 87 24 02               CMP         AX,word ptr 0x224[BX] 
0538    74 10                     JE          L$22 
053A                          L$21:
053A    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
053D    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
0540    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0543    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0546    0E                        PUSH        CS 
0547    E8 00 00                  CALL        void far AppInterface::HandleDrag( int, int ) 
054A                          L$22:
054A    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
054F    8B 04                     MOV         AX,word ptr [SI] 
0551    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
0554    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0557    8D 56 48                  LEA         DX,0x48[BP] 
055A    16                        PUSH        SS 
055B    52                        PUSH        DX 
055C    8C D1                     MOV         CX,SS 
055E    8D 5E 68                  LEA         BX,0x68[BP] 
0561    89 F0                     MOV         AX,SI 
0563    8C DA                     MOV         DX,DS 
0565    8B 76 6A                  MOV         SI,word ptr 0x6a[BP] 
0568    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
056C    84 C0                     TEST        AL,AL 
056E    74 10                     JE          L$23 
0570    8B 4E 48                  MOV         CX,word ptr 0x48[BP] 
0573    8B 5E 68                  MOV         BX,word ptr 0x68[BP] 
0576    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0579    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
057C    0E                        PUSH        CS 
057D    E8 00 00                  CALL        void far AppInterface::HandleRelease( int, int ) 
0580                          L$23:
0580    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
0583    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0586    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0589    89 87 22 02               MOV         word ptr 0x222[BX],AX 
058D    8B 46 64                  MOV         AX,word ptr 0x64[BP] 
0590    89 87 24 02               MOV         word ptr 0x224[BX],AX 
0594    8B 46 38                  MOV         AX,word ptr 0x38[BP] 
0597    89 87 20 02               MOV         word ptr 0x220[BX],AX 
059B    8B 87 1C 02               MOV         AX,word ptr 0x21c[BX] 
059F    8B 97 1E 02               MOV         DX,word ptr 0x21e[BX] 
05A3    3B 56 66                  CMP         DX,word ptr 0x66[BP] 
05A6    75 04                     JNE         L$24 
05A8    39 F8                     CMP         AX,DI 
05AA    74 15                     JE          L$25 
05AC                          L$24:
05AC    C6 46 7A 00               MOV         byte ptr 0x7a[BP],0x00 
05B0    89 C2                     MOV         DX,AX 
05B2    8B 87 1E 02               MOV         AX,word ptr 0x21e[BX] 
05B6    85 C0                     TEST        AX,AX 
05B8    75 0A                     JNE         L$26 
05BA    85 D2                     TEST        DX,DX 
05BC    75 06                     JNE         L$26 
05BE    E9 77 09                  JMP         L$159 
05C1                          L$25:
05C1    E9 98 09                  JMP         L$162 
05C4                          L$26:
05C4    89 D3                     MOV         BX,DX 
05C6    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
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
05E2    E9 48 09                  JMP         L$158 
05E5                          L$27:
05E5    E9 0A 09                  JMP         L$154 
05E8                          L$28:
05E8    E9 13 09                  JMP         L$155 
05EB                          L$29:
05EB    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
05F0    C4 3C                     LES         DI,dword ptr [SI] 
05F2    BB 01 00                  MOV         BX,0x0001 
05F5    89 F0                     MOV         AX,SI 
05F7    8C DA                     MOV         DX,DS 
05F9    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
05FD    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0600    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0603    8B BF 1C 02               MOV         DI,word ptr 0x21c[BX] 
0607    89 DE                     MOV         SI,BX 
0609    8B B4 1E 02               MOV         SI,word ptr 0x21e[SI] 
060D    83 C7 14                  ADD         DI,0x0014 
0610    B8 0E 00                  MOV         AX,0x000e 
0613    50                        PUSH        AX 
0614    BB AA 00                  MOV         BX,offset L$517 
0617    B9 00 00                  MOV         CX,Interface_DATA2 
061A    89 F8                     MOV         AX,DI 
061C    89 F2                     MOV         DX,SI 
061E    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0623    85 D2                     TEST        DX,DX 
0625    75 07                     JNE         L$30 
0627    85 C0                     TEST        AX,AX 
0629    75 03                     JNE         L$30 
062B    E9 1B 09                  JMP         L$161 
062E                          L$30:
062E    B8 01 00                  MOV         AX,0x0001 
0631    50                        PUSH        AX 
0632    B8 0E 00                  MOV         AX,0x000e 
0635    50                        PUSH        AX 
0636    BB AA 00                  MOV         BX,offset L$517 
0639    B9 00 00                  MOV         CX,Interface_DATA2 
063C    89 F8                     MOV         AX,DI 
063E    89 F2                     MOV         DX,SI 
0640    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0645    89 D3                     MOV         BX,DX 
0647    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
064A    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
064D    8B 94 14 02               MOV         DX,word ptr 0x214[SI] 
0651    89 F7                     MOV         DI,SI 
0653    8B BD 16 02               MOV         DI,word ptr 0x216[DI] 
0657    83 C2 42                  ADD         DX,0x0042 
065A    89 56 6C                  MOV         word ptr 0x6c[BP],DX 
065D    89 C6                     MOV         SI,AX 
065F    89 5E 52                  MOV         word ptr 0x52[BP],BX 
0662    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0668    75 0C                     JNE         L$31 
066A    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0670    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
0676                          L$31:
0676    BB C5 00                  MOV         BX,offset L$518 
0679    B9 00 00                  MOV         CX,Interface_DATA2 
067C    89 F0                     MOV         AX,SI 
067E    8B 56 52                  MOV         DX,word ptr 0x52[BP] 
0681    9A 00 00 00 00            CALL        strstr_ 
0686    89 C1                     MOV         CX,AX 
0688    85 D2                     TEST        DX,DX 
068A    75 04                     JNE         L$32 
068C    85 C0                     TEST        AX,AX 
068E    74 64                     JE          L$39 
0690                          L$32:
0690    BB 3F 00                  MOV         BX,0x003f 
0693    89 F0                     MOV         AX,SI 
0695    8B 56 52                  MOV         DX,word ptr 0x52[BP] 
0698    9A 00 00 00 00            CALL        strchr_ 
069D    85 D2                     TEST        DX,DX 
069F    75 04                     JNE         L$33 
06A1    85 C0                     TEST        AX,AX 
06A3    74 04                     JE          L$34 
06A5                          L$33:
06A5    39 C1                     CMP         CX,AX 
06A7    73 4B                     JAE         L$39 
06A9                          L$34:
06A9    89 F3                     MOV         BX,SI 
06AB    8B 4E 52                  MOV         CX,word ptr 0x52[BP] 
06AE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06B1    8C D2                     MOV         DX,SS 
06B3    9A 00 00 00 00            CALL        strcpy_ 
06B8    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06BB    16                        PUSH        SS 
06BC    1F                        POP         DS 
06BD    EB 01                     JMP         L$36 
06BF                          L$35:
06BF    43                        INC         BX 
06C0                          L$36:
06C0    8A 07                     MOV         AL,byte ptr [BX] 
06C2    84 C0                     TEST        AL,AL 
06C4    74 09                     JE          L$37 
06C6    3C 5C                     CMP         AL,0x5c 
06C8    75 F5                     JNE         L$35 
06CA    C6 07 2F                  MOV         byte ptr [BX],0x2f 
06CD    EB F0                     JMP         L$35 
06CF                          L$37:
06CF    BB C9 00                  MOV         BX,offset L$519 
06D2    B9 00 00                  MOV         CX,Interface_DATA2 
06D5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06D8    8C D2                     MOV         DX,SS 
06DA    9A 00 00 00 00            CALL        strstr_ 
06DF    85 D2                     TEST        DX,DX 
06E1    75 04                     JNE         L$38 
06E3    85 C0                     TEST        AX,AX 
06E5    74 10                     JE          L$40 
06E7                          L$38:
06E7    89 C3                     MOV         BX,AX 
06E9    43                        INC         BX 
06EA    43                        INC         BX 
06EB    89 D1                     MOV         CX,DX 
06ED    9A 00 00 00 00            CALL        strcpy_ 
06F2    EB DB                     JMP         L$37 
06F4                          L$39:
06F4    E9 54 01                  JMP         L$58 
06F7                          L$40:
06F7    BB CD 00                  MOV         BX,offset L$520 
06FA    B9 00 00                  MOV         CX,Interface_DATA2 
06FD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0700    8C D2                     MOV         DX,SS 
0702    9A 00 00 00 00            CALL        strstr_ 
0707    89 46 3C                  MOV         word ptr 0x3c[BP],AX 
070A    89 D7                     MOV         DI,DX 
070C    BB D2 00                  MOV         BX,offset L$521 
070F    B9 00 00                  MOV         CX,Interface_DATA2 
0712    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0715    8C D2                     MOV         DX,SS 
0717    9A 00 00 00 00            CALL        strstr_ 
071C    89 C6                     MOV         SI,AX 
071E    89 46 70                  MOV         word ptr 0x70[BP],AX 
0721    85 D2                     TEST        DX,DX 
0723    75 04                     JNE         L$41 
0725    85 C0                     TEST        AX,AX 
0727    74 06                     JE          L$42 
0729                          L$41:
0729    83 C6 03                  ADD         SI,0x0003 
072C    89 76 70                  MOV         word ptr 0x70[BP],SI 
072F                          L$42:
072F    85 FF                     TEST        DI,DI 
0731    75 06                     JNE         L$43 
0733    83 7E 3C 00               CMP         word ptr 0x3c[BP],0x0000 
0737    74 24                     JE          L$45 
0739                          L$43:
0739    8B 46 3C                  MOV         AX,word ptr 0x3c[BP] 
073C    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
073F    76 1C                     JBE         L$45 
0741    89 7E 54                  MOV         word ptr 0x54[BP],DI 
0744    89 C6                     MOV         SI,AX 
0746    4E                        DEC         SI 
0747    8E 5E 54                  MOV         DS,word ptr 0x54[BP] 
074A                          L$44:
074A    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
074E    76 0F                     JBE         L$46 
0750    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0753    74 0A                     JE          L$46 
0755    3B 76 70                  CMP         SI,word ptr 0x70[BP] 
0758    76 05                     JBE         L$46 
075A    4E                        DEC         SI 
075B    EB ED                     JMP         L$44 
075D                          L$45:
075D    EB 6A                     JMP         L$50 
075F                          L$46:
075F    8E 5E 54                  MOV         DS,word ptr 0x54[BP] 
0762    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0765    75 06                     JNE         L$47 
0767    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
076B    77 33                     JA          L$49 
076D                          L$47:
076D    85 FF                     TEST        DI,DI 
076F    75 06                     JNE         L$48 
0771    83 7E 3C 00               CMP         word ptr 0x3c[BP],0x0000 
0775    74 52                     JE          L$50 
0777                          L$48:
0777    8B 5E 3C                  MOV         BX,word ptr 0x3c[BP] 
077A    83 C3 03                  ADD         BX,0x0003 
077D    89 F9                     MOV         CX,DI 
077F    8B 46 3C                  MOV         AX,word ptr 0x3c[BP] 
0782    89 FA                     MOV         DX,DI 
0784    9A 00 00 00 00            CALL        strcpy_ 
0789    BB DB 00                  MOV         BX,offset L$523 
078C    B9 00 00                  MOV         CX,Interface_DATA2 
078F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0792    8C D2                     MOV         DX,SS 
0794    9A 00 00 00 00            CALL        strstr_ 
0799    89 46 3C                  MOV         word ptr 0x3c[BP],AX 
079C    89 D7                     MOV         DI,DX 
079E    EB CD                     JMP         L$47 
07A0                          L$49:
07A0    8B 5E 3C                  MOV         BX,word ptr 0x3c[BP] 
07A3    83 C3 03                  ADD         BX,0x0003 
07A6    89 F9                     MOV         CX,DI 
07A8    89 F0                     MOV         AX,SI 
07AA    8C DA                     MOV         DX,DS 
07AC    9A 00 00 00 00            CALL        strcpy_ 
07B1    BB D6 00                  MOV         BX,offset L$522 
07B4    B9 00 00                  MOV         CX,Interface_DATA2 
07B7    89 F0                     MOV         AX,SI 
07B9    8B 56 54                  MOV         DX,word ptr 0x54[BP] 
07BC    9A 00 00 00 00            CALL        strstr_ 
07C1    89 46 3C                  MOV         word ptr 0x3c[BP],AX 
07C4    89 D7                     MOV         DI,DX 
07C6    E9 66 FF                  JMP         L$42 
07C9                          L$50:
07C9    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07CC    8C 56 72                  MOV         word ptr 0x72[BP],SS 
07CF    16                        PUSH        SS 
07D0    07                        POP         ES 
07D1    EB 01                     JMP         L$52 
07D3                          L$51:
07D3    43                        INC         BX 
07D4                          L$52:
07D4    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
07D7    80 3F 00                  CMP         byte ptr [BX],0x00 
07DA    74 4B                     JE          L$56 
07DC    89 D9                     MOV         CX,BX 
07DE    8C D8                     MOV         AX,DS 
07E0    8C 5E 76                  MOV         word ptr 0x76[BP],DS 
07E3    8D 7E 2A                  LEA         DI,0x2a[BP] 
07E6    16                        PUSH        SS 
07E7    1F                        POP         DS 
07E8    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
07EB    A5                        MOVSW       
07EC    A5                        MOVSW       
07ED    A4                        MOVSB       
07EE    8E D8                     MOV         DS,AX 
07F0    80 3F 26                  CMP         byte ptr [BX],0x26 
07F3    75 DE                     JNE         L$51 
07F5    31 F6                     XOR         SI,SI 
07F7    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
07FA    EB 0F                     JMP         L$55 
07FC                          L$53:
07FC    30 E4                     XOR         AH,AH 
07FE    89 C2                     MOV         DX,AX 
0800                          L$54:
0800    3A 52 2A                  CMP         DL,byte ptr 0x2a[BP+SI] 
0803    75 CE                     JNE         L$51 
0805    46                        INC         SI 
0806    83 FE 04                  CMP         SI,0x0004 
0809    7D 1F                     JGE         L$57 
080B                          L$55:
080B    89 CF                     MOV         DI,CX 
080D    01 F7                     ADD         DI,SI 
080F    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0812    84 C0                     TEST        AL,AL 
0814    74 BD                     JE          L$51 
0816    3C 41                     CMP         AL,0x41 
0818    72 E2                     JB          L$53 
081A    3C 5A                     CMP         AL,0x5a 
081C    77 DE                     JA          L$53 
081E    30 E4                     XOR         AH,AH 
0820    89 C2                     MOV         DX,AX 
0822    83 C2 20                  ADD         DX,0x0020 
0825    EB D9                     JMP         L$54 
0827                          L$56:
0827    E9 B3 06                  JMP         L$153 
082A                          L$57:
082A    8D 77 05                  LEA         SI,0x5[BX] 
082D    89 F0                     MOV         AX,SI 
082F    8B 56 72                  MOV         DX,word ptr 0x72[BP] 
0832    9A 00 00 00 00            CALL        strlen_ 
0837    40                        INC         AX 
0838    50                        PUSH        AX 
0839    8D 47 01                  LEA         AX,0x1[BX] 
083C    89 F3                     MOV         BX,SI 
083E    8B 4E 72                  MOV         CX,word ptr 0x72[BP] 
0841    89 CA                     MOV         DX,CX 
0843    9A 00 00 00 00            CALL        memmove_ 
0848    E9 7E FF                  JMP         L$50 
084B                          L$58:
084B    BB E0 00                  MOV         BX,offset L$524 
084E    B9 00 00                  MOV         CX,Interface_DATA2 
0851    89 F0                     MOV         AX,SI 
0853    8B 56 52                  MOV         DX,word ptr 0x52[BP] 
0856    9A 00 00 00 00            CALL        strstr_ 
085B    3B 56 52                  CMP         DX,word ptr 0x52[BP] 
085E    75 5F                     JNE         L$63 
0860    39 F0                     CMP         AX,SI 
0862    75 5B                     JNE         L$63 
0864    BB E3 00                  MOV         BX,offset L$525 
0867    B9 00 00                  MOV         CX,Interface_DATA2 
086A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
086D    8C D2                     MOV         DX,SS 
086F    9A 00 00 00 00            CALL        strcpy_ 
0874    89 F3                     MOV         BX,SI 
0876    8B 4E 52                  MOV         CX,word ptr 0x52[BP] 
0879    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
087C    8C D2                     MOV         DX,SS 
087E    9A 00 00 00 00            CALL        strcpy_ 
0883    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0886    16                        PUSH        SS 
0887    1F                        POP         DS 
0888    EB 01                     JMP         L$60 
088A                          L$59:
088A    43                        INC         BX 
088B                          L$60:
088B    8A 07                     MOV         AL,byte ptr [BX] 
088D    84 C0                     TEST        AL,AL 
088F    74 09                     JE          L$61 
0891    3C 5C                     CMP         AL,0x5c 
0893    75 F5                     JNE         L$59 
0895    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0898    EB F0                     JMP         L$59 
089A                          L$61:
089A    BB C9 00                  MOV         BX,offset L$519 
089D    B9 00 00                  MOV         CX,Interface_DATA2 
08A0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08A3    8C D2                     MOV         DX,SS 
08A5    9A 00 00 00 00            CALL        strstr_ 
08AA    85 D2                     TEST        DX,DX 
08AC    75 04                     JNE         L$62 
08AE    85 C0                     TEST        AX,AX 
08B0    74 10                     JE          L$64 
08B2                          L$62:
08B2    89 C3                     MOV         BX,AX 
08B4    43                        INC         BX 
08B5    43                        INC         BX 
08B6    89 D1                     MOV         CX,DX 
08B8    9A 00 00 00 00            CALL        strcpy_ 
08BD    EB DB                     JMP         L$61 
08BF                          L$63:
08BF    E9 54 01                  JMP         L$82 
08C2                          L$64:
08C2    BB CD 00                  MOV         BX,offset L$520 
08C5    B9 00 00                  MOV         CX,Interface_DATA2 
08C8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08CB    8C D2                     MOV         DX,SS 
08CD    9A 00 00 00 00            CALL        strstr_ 
08D2    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
08D5    89 D7                     MOV         DI,DX 
08D7    BB D2 00                  MOV         BX,offset L$521 
08DA    B9 00 00                  MOV         CX,Interface_DATA2 
08DD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08E0    8C D2                     MOV         DX,SS 
08E2    9A 00 00 00 00            CALL        strstr_ 
08E7    89 C3                     MOV         BX,AX 
08E9    89 46 42                  MOV         word ptr 0x42[BP],AX 
08EC    85 D2                     TEST        DX,DX 
08EE    75 04                     JNE         L$65 
08F0    85 C0                     TEST        AX,AX 
08F2    74 06                     JE          L$66 
08F4                          L$65:
08F4    83 C3 03                  ADD         BX,0x0003 
08F7    89 5E 42                  MOV         word ptr 0x42[BP],BX 
08FA                          L$66:
08FA    85 FF                     TEST        DI,DI 
08FC    75 06                     JNE         L$67 
08FE    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
0902    74 24                     JE          L$69 
0904                          L$67:
0904    8B 46 3A                  MOV         AX,word ptr 0x3a[BP] 
0907    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
090A    76 1C                     JBE         L$69 
090C    89 7E 5A                  MOV         word ptr 0x5a[BP],DI 
090F    89 C6                     MOV         SI,AX 
0911    4E                        DEC         SI 
0912    8E 5E 5A                  MOV         DS,word ptr 0x5a[BP] 
0915                          L$68:
0915    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0919    76 0F                     JBE         L$70 
091B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
091E    74 0A                     JE          L$70 
0920    3B 76 42                  CMP         SI,word ptr 0x42[BP] 
0923    76 05                     JBE         L$70 
0925    4E                        DEC         SI 
0926    EB ED                     JMP         L$68 
0928                          L$69:
0928    EB 6A                     JMP         L$74 
092A                          L$70:
092A    8E 5E 5A                  MOV         DS,word ptr 0x5a[BP] 
092D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0930    75 06                     JNE         L$71 
0932    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0936    77 33                     JA          L$73 
0938                          L$71:
0938    85 FF                     TEST        DI,DI 
093A    75 06                     JNE         L$72 
093C    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
0940    74 52                     JE          L$74 
0942                          L$72:
0942    8B 5E 3A                  MOV         BX,word ptr 0x3a[BP] 
0945    83 C3 03                  ADD         BX,0x0003 
0948    89 F9                     MOV         CX,DI 
094A    8B 46 3A                  MOV         AX,word ptr 0x3a[BP] 
094D    89 FA                     MOV         DX,DI 
094F    9A 00 00 00 00            CALL        strcpy_ 
0954    BB DB 00                  MOV         BX,offset L$523 
0957    B9 00 00                  MOV         CX,Interface_DATA2 
095A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
095D    8C D2                     MOV         DX,SS 
095F    9A 00 00 00 00            CALL        strstr_ 
0964    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
0967    89 D7                     MOV         DI,DX 
0969    EB CD                     JMP         L$71 
096B                          L$73:
096B    8B 5E 3A                  MOV         BX,word ptr 0x3a[BP] 
096E    83 C3 03                  ADD         BX,0x0003 
0971    89 F9                     MOV         CX,DI 
0973    89 F0                     MOV         AX,SI 
0975    8C DA                     MOV         DX,DS 
0977    9A 00 00 00 00            CALL        strcpy_ 
097C    BB D6 00                  MOV         BX,offset L$522 
097F    B9 00 00                  MOV         CX,Interface_DATA2 
0982    89 F0                     MOV         AX,SI 
0984    8B 56 5A                  MOV         DX,word ptr 0x5a[BP] 
0987    9A 00 00 00 00            CALL        strstr_ 
098C    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
098F    89 D7                     MOV         DI,DX 
0991    E9 66 FF                  JMP         L$66 
0994                          L$74:
0994    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0997    8C 56 5C                  MOV         word ptr 0x5c[BP],SS 
099A    16                        PUSH        SS 
099B    07                        POP         ES 
099C    EB 01                     JMP         L$76 
099E                          L$75:
099E    43                        INC         BX 
099F                          L$76:
099F    8E 5E 5C                  MOV         DS,word ptr 0x5c[BP] 
09A2    80 3F 00                  CMP         byte ptr [BX],0x00 
09A5    74 4B                     JE          L$80 
09A7    89 D9                     MOV         CX,BX 
09A9    8C D8                     MOV         AX,DS 
09AB    8C 5E 78                  MOV         word ptr 0x78[BP],DS 
09AE    8D 7E 30                  LEA         DI,0x30[BP] 
09B1    16                        PUSH        SS 
09B2    1F                        POP         DS 
09B3    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
09B6    A5                        MOVSW       
09B7    A5                        MOVSW       
09B8    A4                        MOVSB       
09B9    8E D8                     MOV         DS,AX 
09BB    80 3F 26                  CMP         byte ptr [BX],0x26 
09BE    75 DE                     JNE         L$75 
09C0    31 F6                     XOR         SI,SI 
09C2    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
09C5    EB 0F                     JMP         L$79 
09C7                          L$77:
09C7    30 E4                     XOR         AH,AH 
09C9    89 C2                     MOV         DX,AX 
09CB                          L$78:
09CB    3A 52 30                  CMP         DL,byte ptr 0x30[BP+SI] 
09CE    75 CE                     JNE         L$75 
09D0    46                        INC         SI 
09D1    83 FE 04                  CMP         SI,0x0004 
09D4    7D 1F                     JGE         L$81 
09D6                          L$79:
09D6    89 CF                     MOV         DI,CX 
09D8    01 F7                     ADD         DI,SI 
09DA    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
09DD    84 C0                     TEST        AL,AL 
09DF    74 BD                     JE          L$75 
09E1    3C 41                     CMP         AL,0x41 
09E3    72 E2                     JB          L$77 
09E5    3C 5A                     CMP         AL,0x5a 
09E7    77 DE                     JA          L$77 
09E9    30 E4                     XOR         AH,AH 
09EB    89 C2                     MOV         DX,AX 
09ED    83 C2 20                  ADD         DX,0x0020 
09F0    EB D9                     JMP         L$78 
09F2                          L$80:
09F2    E9 E8 04                  JMP         L$153 
09F5                          L$81:
09F5    8D 77 05                  LEA         SI,0x5[BX] 
09F8    89 F0                     MOV         AX,SI 
09FA    8B 56 5C                  MOV         DX,word ptr 0x5c[BP] 
09FD    9A 00 00 00 00            CALL        strlen_ 
0A02    40                        INC         AX 
0A03    50                        PUSH        AX 
0A04    8D 47 01                  LEA         AX,0x1[BX] 
0A07    89 F3                     MOV         BX,SI 
0A09    8B 4E 5C                  MOV         CX,word ptr 0x5c[BP] 
0A0C    89 CA                     MOV         DX,CX 
0A0E    9A 00 00 00 00            CALL        memmove_ 
0A13    E9 7E FF                  JMP         L$74 
0A16                          L$82:
0A16    8E 5E 52                  MOV         DS,word ptr 0x52[BP] 
0A19    80 3C 23                  CMP         byte ptr [SI],0x23 
0A1C    75 5B                     JNE         L$87 
0A1E    8B 5E 6C                  MOV         BX,word ptr 0x6c[BP] 
0A21    89 F9                     MOV         CX,DI 
0A23    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A26    8C D2                     MOV         DX,SS 
0A28    9A 00 00 00 00            CALL        strcpy_ 
0A2D    BB 23 00                  MOV         BX,0x0023 
0A30    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A33    8C D2                     MOV         DX,SS 
0A35    9A 00 00 00 00            CALL        strchr_ 
0A3A    89 C3                     MOV         BX,AX 
0A3C    85 D2                     TEST        DX,DX 
0A3E    75 04                     JNE         L$83 
0A40    85 C0                     TEST        AX,AX 
0A42    74 05                     JE          L$84 
0A44                          L$83:
0A44    8E DA                     MOV         DS,DX 
0A46    C6 07 00                  MOV         byte ptr [BX],0x00 
0A49                          L$84:
0A49    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A4C    8C D2                     MOV         DX,SS 
0A4E    9A 00 00 00 00            CALL        strlen_ 
0A53    8C D2                     MOV         DX,SS 
0A55    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A58    89 F3                     MOV         BX,SI 
0A5A    8B 4E 52                  MOV         CX,word ptr 0x52[BP] 
0A5D    9A 00 00 00 00            CALL        strcpy_ 
0A62    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A65    16                        PUSH        SS 
0A66    1F                        POP         DS 
0A67    EB 01                     JMP         L$86 
0A69                          L$85:
0A69    43                        INC         BX 
0A6A                          L$86:
0A6A    8A 07                     MOV         AL,byte ptr [BX] 
0A6C    84 C0                     TEST        AL,AL 
0A6E    74 0C                     JE          L$88 
0A70    3C 5C                     CMP         AL,0x5c 
0A72    75 F5                     JNE         L$85 
0A74    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0A77    EB F0                     JMP         L$85 
0A79                          L$87:
0A79    E9 79 01                  JMP         L$108 
0A7C                          L$88:
0A7C    BB C9 00                  MOV         BX,offset L$519 
0A7F    B9 00 00                  MOV         CX,Interface_DATA2 
0A82    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A85    8C D2                     MOV         DX,SS 
0A87    9A 00 00 00 00            CALL        strstr_ 
0A8C    85 D2                     TEST        DX,DX 
0A8E    75 04                     JNE         L$89 
0A90    85 C0                     TEST        AX,AX 
0A92    74 0D                     JE          L$90 
0A94                          L$89:
0A94    89 C3                     MOV         BX,AX 
0A96    43                        INC         BX 
0A97    43                        INC         BX 
0A98    89 D1                     MOV         CX,DX 
0A9A    9A 00 00 00 00            CALL        strcpy_ 
0A9F    EB DB                     JMP         L$88 
0AA1                          L$90:
0AA1    BB CD 00                  MOV         BX,offset L$520 
0AA4    B9 00 00                  MOV         CX,Interface_DATA2 
0AA7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AAA    8C D2                     MOV         DX,SS 
0AAC    9A 00 00 00 00            CALL        strstr_ 
0AB1    89 46 40                  MOV         word ptr 0x40[BP],AX 
0AB4    89 D7                     MOV         DI,DX 
0AB6    BB D2 00                  MOV         BX,offset L$521 
0AB9    B9 00 00                  MOV         CX,Interface_DATA2 
0ABC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0ABF    8C D2                     MOV         DX,SS 
0AC1    9A 00 00 00 00            CALL        strstr_ 
0AC6    89 C3                     MOV         BX,AX 
0AC8    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
0ACB    85 D2                     TEST        DX,DX 
0ACD    75 04                     JNE         L$91 
0ACF    85 C0                     TEST        AX,AX 
0AD1    74 06                     JE          L$92 
0AD3                          L$91:
0AD3    83 C3 03                  ADD         BX,0x0003 
0AD6    89 5E 4C                  MOV         word ptr 0x4c[BP],BX 
0AD9                          L$92:
0AD9    85 FF                     TEST        DI,DI 
0ADB    75 06                     JNE         L$93 
0ADD    83 7E 40 00               CMP         word ptr 0x40[BP],0x0000 
0AE1    74 24                     JE          L$95 
0AE3                          L$93:
0AE3    8B 46 40                  MOV         AX,word ptr 0x40[BP] 
0AE6    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AE9    76 1C                     JBE         L$95 
0AEB    89 7E 3E                  MOV         word ptr 0x3e[BP],DI 
0AEE    89 C6                     MOV         SI,AX 
0AF0    4E                        DEC         SI 
0AF1    8E 5E 3E                  MOV         DS,word ptr 0x3e[BP] 
0AF4                          L$94:
0AF4    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AF8    76 0F                     JBE         L$96 
0AFA    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0AFD    74 0A                     JE          L$96 
0AFF    3B 76 4C                  CMP         SI,word ptr 0x4c[BP] 
0B02    76 05                     JBE         L$96 
0B04    4E                        DEC         SI 
0B05    EB ED                     JMP         L$94 
0B07                          L$95:
0B07    EB 6A                     JMP         L$100 
0B09                          L$96:
0B09    8E 5E 3E                  MOV         DS,word ptr 0x3e[BP] 
0B0C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0B0F    75 06                     JNE         L$97 
0B11    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B15    77 33                     JA          L$99 
0B17                          L$97:
0B17    85 FF                     TEST        DI,DI 
0B19    75 06                     JNE         L$98 
0B1B    83 7E 40 00               CMP         word ptr 0x40[BP],0x0000 
0B1F    74 52                     JE          L$100 
0B21                          L$98:
0B21    8B 5E 40                  MOV         BX,word ptr 0x40[BP] 
0B24    83 C3 03                  ADD         BX,0x0003 
0B27    89 F9                     MOV         CX,DI 
0B29    8B 46 40                  MOV         AX,word ptr 0x40[BP] 
0B2C    89 FA                     MOV         DX,DI 
0B2E    9A 00 00 00 00            CALL        strcpy_ 
0B33    BB DB 00                  MOV         BX,offset L$523 
0B36    B9 00 00                  MOV         CX,Interface_DATA2 
0B39    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B3C    8C D2                     MOV         DX,SS 
0B3E    9A 00 00 00 00            CALL        strstr_ 
0B43    89 46 40                  MOV         word ptr 0x40[BP],AX 
0B46    89 D7                     MOV         DI,DX 
0B48    EB CD                     JMP         L$97 
0B4A                          L$99:
0B4A    8B 5E 40                  MOV         BX,word ptr 0x40[BP] 
0B4D    83 C3 03                  ADD         BX,0x0003 
0B50    89 F9                     MOV         CX,DI 
0B52    89 F0                     MOV         AX,SI 
0B54    8C DA                     MOV         DX,DS 
0B56    9A 00 00 00 00            CALL        strcpy_ 
0B5B    BB D6 00                  MOV         BX,offset L$522 
0B5E    B9 00 00                  MOV         CX,Interface_DATA2 
0B61    89 F0                     MOV         AX,SI 
0B63    8B 56 3E                  MOV         DX,word ptr 0x3e[BP] 
0B66    9A 00 00 00 00            CALL        strstr_ 
0B6B    89 46 40                  MOV         word ptr 0x40[BP],AX 
0B6E    89 D7                     MOV         DI,DX 
0B70    E9 66 FF                  JMP         L$92 
0B73                          L$100:
0B73    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B76    8C 56 44                  MOV         word ptr 0x44[BP],SS 
0B79    16                        PUSH        SS 
0B7A    07                        POP         ES 
0B7B    EB 01                     JMP         L$102 
0B7D                          L$101:
0B7D    43                        INC         BX 
0B7E                          L$102:
0B7E    8E 5E 44                  MOV         DS,word ptr 0x44[BP] 
0B81    80 3F 00                  CMP         byte ptr [BX],0x00 
0B84    74 4B                     JE          L$106 
0B86    89 D9                     MOV         CX,BX 
0B88    8C D8                     MOV         AX,DS 
0B8A    8C 5E 74                  MOV         word ptr 0x74[BP],DS 
0B8D    8D 7E 1E                  LEA         DI,0x1e[BP] 
0B90    16                        PUSH        SS 
0B91    1F                        POP         DS 
0B92    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0B95    A5                        MOVSW       
0B96    A5                        MOVSW       
0B97    A4                        MOVSB       
0B98    8E D8                     MOV         DS,AX 
0B9A    80 3F 26                  CMP         byte ptr [BX],0x26 
0B9D    75 DE                     JNE         L$101 
0B9F    31 F6                     XOR         SI,SI 
0BA1    8E 5E 74                  MOV         DS,word ptr 0x74[BP] 
0BA4    EB 0F                     JMP         L$105 
0BA6                          L$103:
0BA6    30 E4                     XOR         AH,AH 
0BA8    89 C2                     MOV         DX,AX 
0BAA                          L$104:
0BAA    3A 52 1E                  CMP         DL,byte ptr 0x1e[BP+SI] 
0BAD    75 CE                     JNE         L$101 
0BAF    46                        INC         SI 
0BB0    83 FE 04                  CMP         SI,0x0004 
0BB3    7D 1F                     JGE         L$107 
0BB5                          L$105:
0BB5    89 CF                     MOV         DI,CX 
0BB7    01 F7                     ADD         DI,SI 
0BB9    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0BBC    84 C0                     TEST        AL,AL 
0BBE    74 BD                     JE          L$101 
0BC0    3C 41                     CMP         AL,0x41 
0BC2    72 E2                     JB          L$103 
0BC4    3C 5A                     CMP         AL,0x5a 
0BC6    77 DE                     JA          L$103 
0BC8    30 E4                     XOR         AH,AH 
0BCA    89 C2                     MOV         DX,AX 
0BCC    83 C2 20                  ADD         DX,0x0020 
0BCF    EB D9                     JMP         L$104 
0BD1                          L$106:
0BD1    E9 09 03                  JMP         L$153 
0BD4                          L$107:
0BD4    8D 77 05                  LEA         SI,0x5[BX] 
0BD7    89 F0                     MOV         AX,SI 
0BD9    8B 56 44                  MOV         DX,word ptr 0x44[BP] 
0BDC    9A 00 00 00 00            CALL        strlen_ 
0BE1    40                        INC         AX 
0BE2    50                        PUSH        AX 
0BE3    8D 47 01                  LEA         AX,0x1[BX] 
0BE6    89 F3                     MOV         BX,SI 
0BE8    8B 4E 44                  MOV         CX,word ptr 0x44[BP] 
0BEB    89 CA                     MOV         DX,CX 
0BED    9A 00 00 00 00            CALL        memmove_ 
0BF2    E9 7E FF                  JMP         L$100 
0BF5                          L$108:
0BF5    BB 3F 00                  MOV         BX,0x003f 
0BF8    8B 46 6C                  MOV         AX,word ptr 0x6c[BP] 
0BFB    89 FA                     MOV         DX,DI 
0BFD    9A 00 00 00 00            CALL        strchr_ 
0C02    89 C1                     MOV         CX,AX 
0C04    85 D2                     TEST        DX,DX 
0C06    75 04                     JNE         L$109 
0C08    85 C0                     TEST        AX,AX 
0C0A    74 3C                     JE          L$113 
0C0C                          L$109:
0C0C    BB 2F 00                  MOV         BX,0x002f 
0C0F    8B 46 6C                  MOV         AX,word ptr 0x6c[BP] 
0C12    89 FA                     MOV         DX,DI 
0C14    9A 00 00 00 00            CALL        strchr_ 
0C19                          L$110:
0C19    89 46 4A                  MOV         word ptr 0x4a[BP],AX 
0C1C    89 56 6E                  MOV         word ptr 0x6e[BP],DX 
0C1F    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
0C23    75 06                     JNE         L$111 
0C25    83 7E 4A 00               CMP         word ptr 0x4a[BP],0x0000 
0C29    74 3D                     JE          L$115 
0C2B                          L$111:
0C2B    8B 46 4A                  MOV         AX,word ptr 0x4a[BP] 
0C2E    40                        INC         AX 
0C2F    BB 2F 00                  MOV         BX,0x002f 
0C32    8B 56 6E                  MOV         DX,word ptr 0x6e[BP] 
0C35    9A 00 00 00 00            CALL        strchr_ 
0C3A    85 D2                     TEST        DX,DX 
0C3C    75 04                     JNE         L$112 
0C3E    85 C0                     TEST        AX,AX 
0C40    74 5C                     JE          L$118 
0C42                          L$112:
0C42    39 C8                     CMP         AX,CX 
0C44    73 58                     JAE         L$118 
0C46    EB D1                     JMP         L$110 
0C48                          L$113:
0C48    BB E9 00                  MOV         BX,offset L$526 
0C4B    B9 00 00                  MOV         CX,Interface_DATA2 
0C4E    8B 46 6C                  MOV         AX,word ptr 0x6c[BP] 
0C51    89 FA                     MOV         DX,DI 
0C53    9A 00 00 00 00            CALL        strstr_ 
0C58    85 D2                     TEST        DX,DX 
0C5A    75 04                     JNE         L$114 
0C5C    85 C0                     TEST        AX,AX 
0C5E    74 0A                     JE          L$116 
0C60                          L$114:
0C60    05 03 00                  ADD         AX,0x0003 
0C63    BB 2F 00                  MOV         BX,0x002f 
0C66    EB 0A                     JMP         L$117 
0C68                          L$115:
0C68    EB 34                     JMP         L$118 
0C6A                          L$116:
0C6A    BB 2F 00                  MOV         BX,0x002f 
0C6D    8B 46 6C                  MOV         AX,word ptr 0x6c[BP] 
0C70    89 FA                     MOV         DX,DI 
0C72                          L$117:
0C72    9A 00 00 00 00            CALL        strrchr_ 
0C77    89 46 4A                  MOV         word ptr 0x4a[BP],AX 
0C7A    89 56 6E                  MOV         word ptr 0x6e[BP],DX 
0C7D    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
0C81    75 1B                     JNE         L$118 
0C83    83 7E 4A 00               CMP         word ptr 0x4a[BP],0x0000 
0C87    75 15                     JNE         L$118 
0C89    8B 46 6C                  MOV         AX,word ptr 0x6c[BP] 
0C8C    89 FA                     MOV         DX,DI 
0C8E    9A 00 00 00 00            CALL        strlen_ 
0C93    89 7E 6E                  MOV         word ptr 0x6e[BP],DI 
0C96    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
0C99    01 C2                     ADD         DX,AX 
0C9B    89 56 4A                  MOV         word ptr 0x4a[BP],DX 
0C9E                          L$118:
0C9E    8E 5E 52                  MOV         DS,word ptr 0x52[BP] 
0CA1    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CA4    75 3C                     JNE         L$123 
0CA6    8E 5E 52                  MOV         DS,word ptr 0x52[BP] 
0CA9                          L$119:
0CA9    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CAC    75 03                     JNE         L$120 
0CAE    46                        INC         SI 
0CAF    EB F8                     JMP         L$119 
0CB1                          L$120:
0CB1    BB ED 00                  MOV         BX,offset L$527 
0CB4    B9 00 00                  MOV         CX,Interface_DATA2 
0CB7    8B 46 6C                  MOV         AX,word ptr 0x6c[BP] 
0CBA    89 FA                     MOV         DX,DI 
0CBC    9A 00 00 00 00            CALL        strstr_ 
0CC1    85 D2                     TEST        DX,DX 
0CC3    75 04                     JNE         L$121 
0CC5    85 C0                     TEST        AX,AX 
0CC7    74 19                     JE          L$123 
0CC9                          L$121:
0CC9    05 03 00                  ADD         AX,0x0003 
0CCC    BB 2F 00                  MOV         BX,0x002f 
0CCF    9A 00 00 00 00            CALL        strchr_ 
0CD4    85 D2                     TEST        DX,DX 
0CD6    75 04                     JNE         L$122 
0CD8    85 C0                     TEST        AX,AX 
0CDA    74 06                     JE          L$123 
0CDC                          L$122:
0CDC    89 46 4A                  MOV         word ptr 0x4a[BP],AX 
0CDF    89 56 6E                  MOV         word ptr 0x6e[BP],DX 
0CE2                          L$123:
0CE2    83 7E 6E 00               CMP         word ptr 0x6e[BP],0x0000 
0CE6    75 06                     JNE         L$124 
0CE8    83 7E 4A 00               CMP         word ptr 0x4a[BP],0x0000 
0CEC    74 44                     JE          L$129 
0CEE                          L$124:
0CEE    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CF1    16                        PUSH        SS 
0CF2    1F                        POP         DS 
0CF3    8B 4E 6C                  MOV         CX,word ptr 0x6c[BP] 
0CF6    89 7E 60                  MOV         word ptr 0x60[BP],DI 
0CF9    EB 0C                     JMP         L$126 
0CFB                          L$125:
0CFB    8E C2                     MOV         ES,DX 
0CFD    89 CF                     MOV         DI,CX 
0CFF    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0D02    88 17                     MOV         byte ptr [BX],DL 
0D04    89 C3                     MOV         BX,AX 
0D06    41                        INC         CX 
0D07                          L$126:
0D07    8D 47 01                  LEA         AX,0x1[BX] 
0D0A    8B 56 60                  MOV         DX,word ptr 0x60[BP] 
0D0D    3B 56 6E                  CMP         DX,word ptr 0x6e[BP] 
0D10    75 E9                     JNE         L$125 
0D12    3B 4E 4A                  CMP         CX,word ptr 0x4a[BP] 
0D15    75 E4                     JNE         L$125 
0D17    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D1A    8B 56 52                  MOV         DX,word ptr 0x52[BP] 
0D1D    89 C3                     MOV         BX,AX 
0D1F    8E C2                     MOV         ES,DX 
0D21    EB 04                     JMP         L$128 
0D23                          L$127:
0D23    88 07                     MOV         byte ptr [BX],AL 
0D25    43                        INC         BX 
0D26    46                        INC         SI 
0D27                          L$128:
0D27    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0D2A    84 C0                     TEST        AL,AL 
0D2C    75 F5                     JNE         L$127 
0D2E    88 07                     MOV         byte ptr [BX],AL 
0D30    EB 1F                     JMP         L$130 
0D32                          L$129:
0D32    BB F1 00                  MOV         BX,offset L$528 
0D35    B9 00 00                  MOV         CX,Interface_DATA2 
0D38    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D3B    8C D2                     MOV         DX,SS 
0D3D    9A 00 00 00 00            CALL        strcpy_ 
0D42    89 F3                     MOV         BX,SI 
0D44    8B 4E 52                  MOV         CX,word ptr 0x52[BP] 
0D47    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
0D4A    8C D2                     MOV         DX,SS 
0D4C    9A 00 00 00 00            CALL        strcpy_ 
0D51                          L$130:
0D51    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D54    16                        PUSH        SS 
0D55    1F                        POP         DS 
0D56    EB 01                     JMP         L$132 
0D58                          L$131:
0D58    43                        INC         BX 
0D59                          L$132:
0D59    8A 07                     MOV         AL,byte ptr [BX] 
0D5B    84 C0                     TEST        AL,AL 
0D5D    74 09                     JE          L$133 
0D5F    3C 5C                     CMP         AL,0x5c 
0D61    75 F5                     JNE         L$131 
0D63    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D66    EB F0                     JMP         L$131 
0D68                          L$133:
0D68    BB C9 00                  MOV         BX,offset L$519 
0D6B    B9 00 00                  MOV         CX,Interface_DATA2 
0D6E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D71    8C D2                     MOV         DX,SS 
0D73    9A 00 00 00 00            CALL        strstr_ 
0D78    85 D2                     TEST        DX,DX 
0D7A    75 04                     JNE         L$134 
0D7C    85 C0                     TEST        AX,AX 
0D7E    74 0D                     JE          L$135 
0D80                          L$134:
0D80    89 C3                     MOV         BX,AX 
0D82    43                        INC         BX 
0D83    43                        INC         BX 
0D84    89 D1                     MOV         CX,DX 
0D86    9A 00 00 00 00            CALL        strcpy_ 
0D8B    EB DB                     JMP         L$133 
0D8D                          L$135:
0D8D    BB CD 00                  MOV         BX,offset L$520 
0D90    B9 00 00                  MOV         CX,Interface_DATA2 
0D93    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D96    8C D2                     MOV         DX,SS 
0D98    9A 00 00 00 00            CALL        strstr_ 
0D9D    89 46 56                  MOV         word ptr 0x56[BP],AX 
0DA0    89 D7                     MOV         DI,DX 
0DA2    BB D2 00                  MOV         BX,offset L$521 
0DA5    B9 00 00                  MOV         CX,Interface_DATA2 
0DA8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DAB    8C D2                     MOV         DX,SS 
0DAD    9A 00 00 00 00            CALL        strstr_ 
0DB2    89 C3                     MOV         BX,AX 
0DB4    89 46 62                  MOV         word ptr 0x62[BP],AX 
0DB7    85 D2                     TEST        DX,DX 
0DB9    75 04                     JNE         L$136 
0DBB    85 C0                     TEST        AX,AX 
0DBD    74 06                     JE          L$137 
0DBF                          L$136:
0DBF    83 C3 03                  ADD         BX,0x0003 
0DC2    89 5E 62                  MOV         word ptr 0x62[BP],BX 
0DC5                          L$137:
0DC5    85 FF                     TEST        DI,DI 
0DC7    75 06                     JNE         L$138 
0DC9    83 7E 56 00               CMP         word ptr 0x56[BP],0x0000 
0DCD    74 24                     JE          L$140 
0DCF                          L$138:
0DCF    8B 46 56                  MOV         AX,word ptr 0x56[BP] 
0DD2    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DD5    76 1C                     JBE         L$140 
0DD7    89 7E 46                  MOV         word ptr 0x46[BP],DI 
0DDA    89 C6                     MOV         SI,AX 
0DDC    4E                        DEC         SI 
0DDD    8E 5E 46                  MOV         DS,word ptr 0x46[BP] 
0DE0                          L$139:
0DE0    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DE4    76 0F                     JBE         L$141 
0DE6    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0DE9    74 0A                     JE          L$141 
0DEB    3B 76 62                  CMP         SI,word ptr 0x62[BP] 
0DEE    76 05                     JBE         L$141 
0DF0    4E                        DEC         SI 
0DF1    EB ED                     JMP         L$139 
0DF3                          L$140:
0DF3    EB 6A                     JMP         L$145 
0DF5                          L$141:
0DF5    8E 5E 46                  MOV         DS,word ptr 0x46[BP] 
0DF8    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0DFB    75 06                     JNE         L$142 
0DFD    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E01    77 33                     JA          L$144 
0E03                          L$142:
0E03    85 FF                     TEST        DI,DI 
0E05    75 06                     JNE         L$143 
0E07    83 7E 56 00               CMP         word ptr 0x56[BP],0x0000 
0E0B    74 52                     JE          L$145 
0E0D                          L$143:
0E0D    8B 5E 56                  MOV         BX,word ptr 0x56[BP] 
0E10    83 C3 03                  ADD         BX,0x0003 
0E13    89 F9                     MOV         CX,DI 
0E15    8B 46 56                  MOV         AX,word ptr 0x56[BP] 
0E18    89 FA                     MOV         DX,DI 
0E1A    9A 00 00 00 00            CALL        strcpy_ 
0E1F    BB DB 00                  MOV         BX,offset L$523 
0E22    B9 00 00                  MOV         CX,Interface_DATA2 
0E25    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E28    8C D2                     MOV         DX,SS 
0E2A    9A 00 00 00 00            CALL        strstr_ 
0E2F    89 46 56                  MOV         word ptr 0x56[BP],AX 
0E32    89 D7                     MOV         DI,DX 
0E34    EB CD                     JMP         L$142 
0E36                          L$144:
0E36    8B 5E 56                  MOV         BX,word ptr 0x56[BP] 
0E39    83 C3 03                  ADD         BX,0x0003 
0E3C    89 F9                     MOV         CX,DI 
0E3E    89 F0                     MOV         AX,SI 
0E40    8C DA                     MOV         DX,DS 
0E42    9A 00 00 00 00            CALL        strcpy_ 
0E47    BB D6 00                  MOV         BX,offset L$522 
0E4A    B9 00 00                  MOV         CX,Interface_DATA2 
0E4D    89 F0                     MOV         AX,SI 
0E4F    8B 56 46                  MOV         DX,word ptr 0x46[BP] 
0E52    9A 00 00 00 00            CALL        strstr_ 
0E57    89 46 56                  MOV         word ptr 0x56[BP],AX 
0E5A    89 D7                     MOV         DI,DX 
0E5C    E9 66 FF                  JMP         L$137 
0E5F                          L$145:
0E5F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E62    8C 56 4E                  MOV         word ptr 0x4e[BP],SS 
0E65    16                        PUSH        SS 
0E66    07                        POP         ES 
0E67    EB 01                     JMP         L$147 
0E69                          L$146:
0E69    43                        INC         BX 
0E6A                          L$147:
0E6A    8E 5E 4E                  MOV         DS,word ptr 0x4e[BP] 
0E6D    80 3F 00                  CMP         byte ptr [BX],0x00 
0E70    74 49                     JE          L$151 
0E72    89 5E 58                  MOV         word ptr 0x58[BP],BX 
0E75    8C D9                     MOV         CX,DS 
0E77    8D 7E 24                  LEA         DI,0x24[BP] 
0E7A    16                        PUSH        SS 
0E7B    1F                        POP         DS 
0E7C    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0E7F    A5                        MOVSW       
0E80    A5                        MOVSW       
0E81    A4                        MOVSB       
0E82    8E D9                     MOV         DS,CX 
0E84    80 3F 26                  CMP         byte ptr [BX],0x26 
0E87    75 E0                     JNE         L$146 
0E89    31 F6                     XOR         SI,SI 
0E8B    8E D9                     MOV         DS,CX 
0E8D    EB 0F                     JMP         L$150 
0E8F                          L$148:
0E8F    30 E4                     XOR         AH,AH 
0E91    89 C2                     MOV         DX,AX 
0E93                          L$149:
0E93    3A 52 24                  CMP         DL,byte ptr 0x24[BP+SI] 
0E96    75 D1                     JNE         L$146 
0E98    46                        INC         SI 
0E99    83 FE 04                  CMP         SI,0x0004 
0E9C    7D 1F                     JGE         L$152 
0E9E                          L$150:
0E9E    8B 7E 58                  MOV         DI,word ptr 0x58[BP] 
0EA1    01 F7                     ADD         DI,SI 
0EA3    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0EA6    84 C0                     TEST        AL,AL 
0EA8    74 BF                     JE          L$146 
0EAA    3C 41                     CMP         AL,0x41 
0EAC    72 E1                     JB          L$148 
0EAE    3C 5A                     CMP         AL,0x5a 
0EB0    77 DD                     JA          L$148 
0EB2    30 E4                     XOR         AH,AH 
0EB4    89 C2                     MOV         DX,AX 
0EB6    83 C2 20                  ADD         DX,0x0020 
0EB9    EB D8                     JMP         L$149 
0EBB                          L$151:
0EBB    EB 20                     JMP         L$153 
0EBD                          L$152:
0EBD    8D 77 05                  LEA         SI,0x5[BX] 
0EC0    89 F0                     MOV         AX,SI 
0EC2    8B 56 4E                  MOV         DX,word ptr 0x4e[BP] 
0EC5    9A 00 00 00 00            CALL        strlen_ 
0ECA    40                        INC         AX 
0ECB    50                        PUSH        AX 
0ECC    8D 47 01                  LEA         AX,0x1[BX] 
0ECF    89 F3                     MOV         BX,SI 
0ED1    8B 4E 4E                  MOV         CX,word ptr 0x4e[BP] 
0ED4    89 CA                     MOV         DX,CX 
0ED6    9A 00 00 00 00            CALL        memmove_ 
0EDB    EB 82                     JMP         L$145 
0EDD                          L$153:
0EDD    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0EE0    8C D0                     MOV         AX,SS 
0EE2    89 F3                     MOV         BX,SI 
0EE4    89 C1                     MOV         CX,AX 
0EE6    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0EE9    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0EEC    0E                        PUSH        CS 
0EED    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0EF0    EB 6A                     JMP         L$162 
0EF2                          L$154:
0EF2    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0EF7    C4 3C                     LES         DI,dword ptr [SI] 
0EF9    BB 02 00                  MOV         BX,0x0002 
0EFC    EB 43                     JMP         L$160 
0EFE                          L$155:
0EFE    8B 57 2E                  MOV         DX,word ptr 0x2e[BX] 
0F01    8B 47 30                  MOV         AX,word ptr 0x30[BX] 
0F04    85 C0                     TEST        AX,AX 
0F06    75 04                     JNE         L$156 
0F08    85 D2                     TEST        DX,DX 
0F0A    74 16                     JE          L$157 
0F0C                          L$156:
0F0C    B8 01 00                  MOV         AX,0x0001 
0F0F    50                        PUSH        AX 
0F10    8B 4F 30                  MOV         CX,word ptr 0x30[BX] 
0F13    89 D3                     MOV         BX,DX 
0F15    89 F0                     MOV         AX,SI 
0F17    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0F1A    0E                        PUSH        CS 
0F1B    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F1E    C6 46 7A 01               MOV         byte ptr 0x7a[BP],0x01 
0F22                          L$157:
0F22    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F27    C4 3C                     LES         DI,dword ptr [SI] 
0F29    31 DB                     XOR         BX,BX 
0F2B    EB 14                     JMP         L$160 
0F2D                          L$158:
0F2D    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F32    C4 3C                     LES         DI,dword ptr [SI] 
0F34    31 D3                     XOR         BX,DX 
0F36    EB 09                     JMP         L$160 
0F38                          L$159:
0F38    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F3D    C4 3C                     LES         DI,dword ptr [SI] 
0F3F    31 DB                     XOR         BX,BX 
0F41                          L$160:
0F41    89 F0                     MOV         AX,SI 
0F43    8C DA                     MOV         DX,DS 
0F45    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0F49                          L$161:
0F49    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0F4D    75 0D                     JNE         L$162 
0F4F    BB 01 00                  MOV         BX,0x0001 
0F52    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0F55    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0F58    0E                        PUSH        CS 
0F59    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
0F5C                          L$162:
0F5C    31 F6                     XOR         SI,SI 
0F5E    E9 AB 01                  JMP         L$186 
0F61                          L$163:
0F61    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0F64    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0F67    8B 9F 18 02               MOV         BX,word ptr 0x218[BX] 
0F6B    8B 7E AC                  MOV         DI,word ptr -0x54[BP] 
0F6E    8B 85 1A 02               MOV         AX,word ptr 0x21a[DI] 
0F72    85 C0                     TEST        AX,AX 
0F74    75 04                     JNE         L$164 
0F76    85 DB                     TEST        BX,BX 
0F78    74 6F                     JE          L$165 
0F7A                          L$164:
0F7A    89 FB                     MOV         BX,DI 
0F7C    8B 9F 18 02               MOV         BX,word ptr 0x218[BX] 
0F80    8E D8                     MOV         DS,AX 
0F82    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0F85    24 7F                     AND         AL,0x7f 
0F87    34 C0                     XOR         AL,0xc0 
0F89    04 40                     ADD         AL,0x40 
0F8B    98                        CBW         
0F8C    89 C3                     MOV         BX,AX 
0F8E    D1 E3                     SHL         BX,0x01 
0F90    D1 E3                     SHL         BX,0x01 
0F92    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
0F97    8B 05                     MOV         AX,word ptr [DI] 
0F99    89 46 5E                  MOV         word ptr 0x5e[BP],AX 
0F9C    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0F9F    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
0FA2    8E 46 AA                  MOV         ES,word ptr -0x56[BP] 
0FA5    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0FA8    26 8B 8F 14 02            MOV         CX,word ptr ES:0x214[BX] 
0FAD    26 8B 87 16 02            MOV         AX,word ptr ES:0x216[BX] 
0FB2    89 4E 12                  MOV         word ptr 0x12[BP],CX 
0FB5    89 46 14                  MOV         word ptr 0x14[BP],AX 
0FB8    C6 46 16 03               MOV         byte ptr 0x16[BP],0x03 
0FBC    89 56 18                  MOV         word ptr 0x18[BP],DX 
0FBF    31 C0                     XOR         AX,AX 
0FC1    89 46 1A                  MOV         word ptr 0x1a[BP],AX 
0FC4    89 46 1C                  MOV         word ptr 0x1c[BP],AX 
0FC7    8D 56 12                  LEA         DX,0x12[BP] 
0FCA    16                        PUSH        SS 
0FCB    52                        PUSH        DX 
0FCC    26 8B 87 18 02            MOV         AX,word ptr ES:0x218[BX] 
0FD1    26 8B 8F 1A 02            MOV         CX,word ptr ES:0x21a[BX] 
0FD6    89 C3                     MOV         BX,AX 
0FD8    89 F8                     MOV         AX,DI 
0FDA    8C DA                     MOV         DX,DS 
0FDC    8E 5E 6A                  MOV         DS,word ptr 0x6a[BP] 
0FDF    8B 7E 5E                  MOV         DI,word ptr 0x5e[BP] 
0FE2    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
0FE5    84 C0                     TEST        AL,AL 
0FE7    75 6B                     JNE         L$174 
0FE9                          L$165:
0FE9    E9 75 01                  JMP         L$190 
0FEC                          L$166:
0FEC    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0FEF    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0FF2    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
0FF6    8B 7E AC                  MOV         DI,word ptr -0x54[BP] 
0FF9    8E 9D 16 02               MOV         DS,word ptr 0x216[DI] 
0FFD    C6 87 18 24 00            MOV         byte ptr 0x2418[BX],0x00 
1002    EB 50                     JMP         L$174 
1004                          L$167:
1004    83 EE 08                  SUB         SI,0x0008 
1007    EB 4B                     JMP         L$174 
1009                          L$168:
1009    83 C6 08                  ADD         SI,0x0008 
100C    EB 46                     JMP         L$174 
100E                          L$169:
100E    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1011    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1014    83 BF 68 02 08            CMP         word ptr 0x268[BX],0x0008 
1019    7C 05                     JL          L$170 
101B    83 AF 68 02 08            SUB         word ptr 0x268[BX],0x0008 
1020                          L$170:
1020    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1023    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1026                          L$171:
1026    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
102A    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
102E    05 E0 02                  ADD         AX,0x02e0 
1031    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
1036    EB 1C                     JMP         L$174 
1038                          L$172:
1038    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
103B    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
103E    83 87 68 02 08            ADD         word ptr 0x268[BX],0x0008 
1043    EB E1                     JMP         L$171 
1045                          L$173:
1045    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1048    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
104B    8B 87 0A 02               MOV         AX,word ptr 0x20a[BX] 
104F    2D 18 00                  SUB         AX,0x0018 
1052    29 C6                     SUB         SI,AX 
1054                          L$174:
1054    E9 B5 00                  JMP         L$186 
1057                          L$175:
1057    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
105A    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
105D    8B 87 0A 02               MOV         AX,word ptr 0x20a[BX] 
1061    2D 18 00                  SUB         AX,0x0018 
1064    01 C6                     ADD         SI,AX 
1066    EB EC                     JMP         L$174 
1068                          L$176:
1068    31 DB                     XOR         BX,BX 
106A    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
106D    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1070                          L$177:
1070    0E                        PUSH        CS 
1071    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
1074    EB DE                     JMP         L$174 
1076                          L$178:
1076    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1079    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
107C    C5 87 14 02               LDS         AX,dword ptr 0x214[BX] 
1080    89 C3                     MOV         BX,AX 
1082    81 C3 E0 02               ADD         BX,0x02e0 
1086    8B 87 0C 10               MOV         AX,word ptr 0x100c[BX] 
108A    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
108D    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1090    2B 87 0A 02               SUB         AX,word ptr 0x20a[BX] 
1094    85 C0                     TEST        AX,AX 
1096    7E 74                     JLE         L$186 
1098    89 C3                     MOV         BX,AX 
109A    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
109D    8C DA                     MOV         DX,DS 
109F    EB CF                     JMP         L$177 
10A1                          L$179:
10A1    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10A4    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10A7    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
10AB    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
10AF    9A 00 00 00 00            CALL        void far App::PreviousPage() 
10B4    EB 56                     JMP         L$186 
10B6                          L$180:
10B6    36 A1 00 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video 
10BA    36 8B 16 02 00            MOV         DX,word ptr SS:VideoDriver far * far Platform::video+0x2 
10BF    9A 00 00 00 00            CALL        void far VideoDriver::InvertVideoOutput() 
10C4    EB 46                     JMP         L$186 
10C6                          L$181:
10C6    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10C9    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10CC    8B 07                     MOV         AX,word ptr [BX] 
10CE    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
10D1    89 C3                     MOV         BX,AX 
10D3    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
10D6    8C DA                     MOV         DX,DS 
10D8    0E                        PUSH        CS 
10D9    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
10DC    EB 2E                     JMP         L$186 
10DE                          L$182:
10DE    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10E1    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10E4    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
10E8    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
10EC    9A 00 00 00 00            CALL        void far App::ReloadPage() 
10F1    EB 19                     JMP         L$186 
10F3                          L$183:
10F3    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
10F6    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
10F9    0E                        PUSH        CS 
10FA    E8 00 00                  CALL        void far AppInterface::ToggleStatusAndTitleBar() 
10FD    EB 0D                     JMP         L$186 
10FF                          L$184:
10FF    BB 01 00                  MOV         BX,0x0001 
1102                          L$185:
1102    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1105    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1108    0E                        PUSH        CS 
1109    E8 00 00                  CALL        void far AppInterface::CycleNodes( int ) 
110C                          L$186:
110C    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1111    C4 3F                     LES         DI,dword ptr [BX] 
1113    89 D8                     MOV         AX,BX 
1115    8C DA                     MOV         DX,DS 
1117    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
111B    89 C2                     MOV         DX,AX 
111D    89 46 36                  MOV         word ptr 0x36[BP],AX 
1120    85 C0                     TEST        AX,AX 
1122    74 50                     JE          L$191 
1124    3D 00 39                  CMP         AX,0x3900 
1127    74 03                     JE          L$187 
1129    E9 35 FE                  JMP         L$163 
112C                          L$187:
112C    80 7E 7E 00               CMP         byte ptr 0x7e[BP],0x00 
1130    74 DA                     JE          L$186 
1132    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1135    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1138    0E                        PUSH        CS 
1139    E8 00 00                  CALL        void far AppInterface::OpenContextMenuForKeyboard() 
113C    EB CE                     JMP         L$186 
113E                          L$188:
113E    BB FF FF                  MOV         BX,0xffff 
1141    EB BF                     JMP         L$185 
1143                          L$189:
1143    8C D2                     MOV         DX,SS 
1145    8D 46 AE                  LEA         AX,-0x52[BP] 
1148    9A 00 00 00 00            CALL        void far MemoryManager::GenerateMemoryReport( char far * ) 
114D    31 C0                     XOR         AX,AX 
114F    50                        PUSH        AX 
1150    8C D1                     MOV         CX,SS 
1152    8D 5E AE                  LEA         BX,-0x52[BP] 
1155    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1158    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
115B    0E                        PUSH        CS 
115C    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
115F    EB AB                     JMP         L$186 
1161                          L$190:
1161    8B 46 36                  MOV         AX,word ptr 0x36[BP] 
1164    0E                        PUSH        CS 
1165    07                        POP         ES 
1166    B9 15 00                  MOV         CX,0x0015 
1169    BF BB 02                  MOV         DI,offset L$6 
116C    F2 AF                     REPNE SCASW 
116E    26 8B 45 26               MOV         AX,word ptr ES:0x26[DI] 
1172    FF E0                     JMP         AX 
1174                          L$191:
1174    85 F6                     TEST        SI,SI 
1176    74 0C                     JE          L$192 
1178    89 F3                     MOV         BX,SI 
117A    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
117D    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1180    0E                        PUSH        CS 
1181    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
1184                          L$192:
1184    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1187    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
118A    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
118E    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
1192    85 C0                     TEST        AX,AX 
1194    75 04                     JNE         L$193 
1196    85 D2                     TEST        DX,DX 
1198    74 30                     JE          L$196 
119A                          L$193:
119A    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
119F    8B 9C 32 1F               MOV         BX,word ptr 0x1f32[SI] 
11A3    8B 94 34 1F               MOV         DX,word ptr 0x1f34[SI] 
11A7                          L$194:
11A7    85 D2                     TEST        DX,DX 
11A9    75 04                     JNE         L$195 
11AB    85 DB                     TEST        BX,BX 
11AD    74 1D                     JE          L$197 
11AF                          L$195:
11AF    8E DA                     MOV         DS,DX 
11B1    8D 77 07                  LEA         SI,0x7[BX] 
11B4    83 3C 00                  CMP         word ptr [SI],0x0000 
11B7    75 13                     JNE         L$197 
11B9    83 7C 02 00               CMP         word ptr 0x2[SI],0x0000 
11BD    75 0D                     JNE         L$197 
11BF    89 D8                     MOV         AX,BX 
11C1    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
11C6    89 C3                     MOV         BX,AX 
11C8    EB DD                     JMP         L$194 
11CA                          L$196:
11CA    EB 61                     JMP         L$200 
11CC                          L$197:
11CC    85 D2                     TEST        DX,DX 
11CE    75 04                     JNE         L$198 
11D0    85 DB                     TEST        BX,BX 
11D2    74 59                     JE          L$200 
11D4                          L$198:
11D4    8E DA                     MOV         DS,DX 
11D6    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
11D9    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
11DC    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
11DF    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
11E3    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
11E6    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
11EA    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
11EE    75 1F                     JNE         L$199 
11F0    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
11F3    89 F3                     MOV         BX,SI 
11F5    8B 8F 0A 02               MOV         CX,word ptr 0x20a[BX] 
11F9    01 C1                     ADD         CX,AX 
11FB    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
11FF    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
1203    81 C3 E0 02               ADD         BX,0x02e0 
1207    8B 97 0C 10               MOV         DX,word ptr 0x100c[BX] 
120B    39 D1                     CMP         CX,DX 
120D    7D 1E                     JGE         L$200 
120F                          L$199:
120F    89 C3                     MOV         BX,AX 
1211    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1214    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1217    0E                        PUSH        CS 
1218    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
121B    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
121E    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1221    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
1227    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
122D                          L$200:
122D    8D A6 80 00               LEA         SP,0x80[BP] 
1231    E9 21 2B                  JMP         L$508 

Routine Size: 3879 bytes,    Routine Base: Interface_TEXT + 030D

1234                          char const far * far AppInterface::GetContextName( Node far *, bool ):
1234    56                        PUSH        SI 
1235    55                        PUSH        BP 
1236    89 E5                     MOV         BP,SP 
1238    89 C6                     MOV         SI,AX 
123A    8E DA                     MOV         DS,DX 
123C    85 C9                     TEST        CX,CX 
123E    75 18                     JNE         L$203 
1240    85 DB                     TEST        BX,BX 
1242    75 14                     JNE         L$203 
1244    80 7E 08 00               CMP         byte ptr 0x8[BP],0x00 
1248    74 05                     JE          L$201 
124A    B8 F9 00                  MOV         AX,offset L$529 
124D    EB 03                     JMP         L$202 
124F                          L$201:
124F    B8 FE 00                  MOV         AX,offset L$530 
1252                          L$202:
1252    BA 00 00                  MOV         DX,Interface_DATA2 
1255    E9 E9 00                  JMP         L$222 
1258                          L$203:
1258    8B 04                     MOV         AX,word ptr [SI] 
125A    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
125D    39 D1                     CMP         CX,DX 
125F    75 09                     JNE         L$204 
1261    39 C3                     CMP         BX,AX 
1263    75 05                     JNE         L$204 
1265    B8 05 01                  MOV         AX,offset L$531 
1268    EB E8                     JMP         L$202 
126A                          L$204:
126A    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
126E    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
1272    39 D1                     CMP         CX,DX 
1274    75 09                     JNE         L$205 
1276    39 C3                     CMP         BX,AX 
1278    75 05                     JNE         L$205 
127A    B8 11 01                  MOV         AX,offset L$532 
127D    EB D3                     JMP         L$202 
127F                          L$205:
127F    8B 94 58 02               MOV         DX,word ptr 0x258[SI] 
1283    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
1287    39 C1                     CMP         CX,AX 
1289    75 09                     JNE         L$206 
128B    39 D3                     CMP         BX,DX 
128D    75 05                     JNE         L$206 
128F    B8 1C 01                  MOV         AX,offset L$533 
1292    EB BE                     JMP         L$202 
1294                          L$206:
1294    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
1298    8B 84 5E 02               MOV         AX,word ptr 0x25e[SI] 
129C    39 C1                     CMP         CX,AX 
129E    75 09                     JNE         L$207 
12A0    39 D3                     CMP         BX,DX 
12A2    75 05                     JNE         L$207 
12A4    B8 28 01                  MOV         AX,offset L$534 
12A7    EB A9                     JMP         L$202 
12A9                          L$207:
12A9    8B 94 64 02               MOV         DX,word ptr 0x264[SI] 
12AD    8B 84 66 02               MOV         AX,word ptr 0x266[SI] 
12B1    39 C1                     CMP         CX,AX 
12B3    75 41                     JNE         L$217 
12B5    39 D3                     CMP         BX,DX 
12B7    75 3D                     JNE         L$217 
12B9    B8 37 01                  MOV         AX,offset L$535 
12BC    EB 94                     JMP         L$202 
12BE                          L$208:
12BE    B8 42 01                  MOV         AX,offset L$536 
12C1    EB 8F                     JMP         L$202 
12C3                          L$209:
12C3    B8 47 01                  MOV         AX,offset L$537 
12C6    EB 8A                     JMP         L$202 
12C8                          L$210:
12C8    89 F0                     MOV         AX,SI 
12CA    8C DA                     MOV         DX,DS 
12CC    0E                        PUSH        CS 
12CD    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
12D0    84 C0                     TEST        AL,AL 
12D2    74 05                     JE          L$211 
12D4    B8 4D 01                  MOV         AX,offset L$538 
12D7    EB 03                     JMP         L$212 
12D9                          L$211:
12D9    B8 59 01                  MOV         AX,offset L$539 
12DC                          L$212:
12DC    BA 00 00                  MOV         DX,Interface_DATA2 
12DF    E9 5F 00                  JMP         L$222 
12E2                          L$213:
12E2    B8 64 01                  MOV         AX,offset L$540 
12E5    EB F5                     JMP         L$212 
12E7                          L$214:
12E7    B8 6B 01                  MOV         AX,offset L$541 
12EA    EB F0                     JMP         L$212 
12EC                          L$215:
12EC    B8 72 01                  MOV         AX,offset L$542 
12EF    EB EB                     JMP         L$212 
12F1                          L$216:
12F1    B8 7B 01                  MOV         AX,offset L$543 
12F4    EB E6                     JMP         L$212 
12F6                          L$217:
12F6    8E C1                     MOV         ES,CX 
12F8    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
12FC    24 7F                     AND         AL,0x7f 
12FE    34 C0                     XOR         AL,0xc0 
1300    04 40                     ADD         AL,0x40 
1302    3C 06                     CMP         AL,0x06 
1304    72 18                     JB          L$219 
1306    76 B6                     JBE         L$208 
1308    3C 09                     CMP         AL,0x09 
130A    72 0C                     JB          L$218 
130C    76 BA                     JBE         L$210 
130E    3C 14                     CMP         AL,0x14 
1310    74 DA                     JE          L$215 
1312    3C 10                     CMP         AL,0x10 
1314    74 D1                     JE          L$214 
1316    EB 12                     JMP         L$220 
1318                          L$218:
1318    3C 08                     CMP         AL,0x08 
131A    74 C6                     JE          L$213 
131C    EB 0C                     JMP         L$220 
131E                          L$219:
131E    3C 03                     CMP         AL,0x03 
1320    74 A1                     JE          L$209 
1322    3C 02                     CMP         AL,0x02 
1324    74 CB                     JE          L$216 
1326    3C 01                     CMP         AL,0x01 
1328    74 C7                     JE          L$216 
132A                          L$220:
132A    89 F0                     MOV         AX,SI 
132C    8C DA                     MOV         DX,DS 
132E    0E                        PUSH        CS 
132F    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
1332    84 C0                     TEST        AL,AL 
1334    74 05                     JE          L$221 
1336    B8 80 01                  MOV         AX,offset L$544 
1339    EB A1                     JMP         L$212 
133B                          L$221:
133B    B8 8A 01                  MOV         AX,offset L$545 
133E    BA 00 00                  MOV         DX,Interface_DATA2 
1341                          L$222:
1341    5D                        POP         BP 
1342                          L$223:
1342    5E                        POP         SI 
1343    CA 02 00                  RETF        0x0002 

Routine Size: 274 bytes,    Routine Base: Interface_TEXT + 1234

1346                          void far AppInterface::OpenContextMenu( int, int, Node far *, bool ):
1346    56                        PUSH        SI 
1347    57                        PUSH        DI 
1348    55                        PUSH        BP 
1349    89 E5                     MOV         BP,SP 
134B    83 EC 24                  SUB         SP,0x0024 
134E    50                        PUSH        AX 
134F    52                        PUSH        DX 
1350    53                        PUSH        BX 
1351    51                        PUSH        CX 
1352    8E DA                     MOV         DS,DX 
1354    89 C3                     MOV         BX,AX 
1356    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
135B    74 07                     JE          L$224 
135D    BB 01 00                  MOV         BX,0x0001 
1360    0E                        PUSH        CS 
1361    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1364                          L$224:
1364    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1367    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
136A    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
136E    8B 97 1A 02               MOV         DX,word ptr 0x21a[BX] 
1372    85 D2                     TEST        DX,DX 
1374    75 04                     JNE         L$225 
1376    85 C0                     TEST        AX,AX 
1378    74 23                     JE          L$226 
137A                          L$225:
137A    89 C3                     MOV         BX,AX 
137C    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
137F    8E 9C 1A 02               MOV         DS,word ptr 0x21a[SI] 
1383    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
1386    24 7F                     AND         AL,0x7f 
1388    34 C0                     XOR         AL,0xc0 
138A    04 40                     ADD         AL,0x40 
138C    3C 10                     CMP         AL,0x10 
138E    75 0D                     JNE         L$226 
1390    31 DB                     XOR         BX,BX 
1392    31 C9                     XOR         CX,CX 
1394    89 F0                     MOV         AX,SI 
1396    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
1399    0E                        PUSH        CS 
139A    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
139D                          L$226:
139D    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
13A0    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
13A3    C6 87 28 02 01            MOV         byte ptr 0x228[BX],0x01 
13A8    C7 87 32 02 00 00         MOV         word ptr 0x232[BX],0x0000 
13AE    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
13B1    89 87 34 02               MOV         word ptr 0x234[BX],AX 
13B5    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
13B8    89 87 36 02               MOV         word ptr 0x236[BX],AX 
13BC    B8 18 00                  MOV         AX,0x0018 
13BF    50                        PUSH        AX 
13C0    8A 46 0E                  MOV         AL,byte ptr 0xe[BP] 
13C3    84 C0                     TEST        AL,AL 
13C5    74 02                     JE          L$227 
13C7    B0 01                     MOV         AL,0x01 
13C9                          L$227:
13C9    30 E4                     XOR         AH,AH 
13CB    50                        PUSH        AX 
13CC    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
13CF    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
13D2    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
13D5    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
13D8    0E                        PUSH        CS 
13D9    E8 00 00                  CALL        char const far * far AppInterface::GetContextName( Node far *, bool ) 
13DC    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
13DF    81 C3 38 02               ADD         BX,0x0238 
13E3    89 5E F8                  MOV         word ptr -0x8[BP],BX 
13E6    89 C3                     MOV         BX,AX 
13E8    89 D1                     MOV         CX,DX 
13EA    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
13ED    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
13F0    9A 00 00 00 00            CALL        strncpy_ 
13F5    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
13F8    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
13FB    C6 87 4F 02 00            MOV         byte ptr 0x24f[BX],0x00 
1400    31 C9                     XOR         CX,CX 
1402    BB 01 00                  MOV         BX,0x0001 
1405    B8 00 00                  MOV         AX,offset DataPack far Assets 
1408    8C D2                     MOV         DX,SS 
140A    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
140F    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1412    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1415    B9 0E 00                  MOV         CX,0x000e 
1418    16                        PUSH        SS 
1419    07                        POP         ES 
141A    8D 7E DC                  LEA         DI,-0x24[BP] 
141D    16                        PUSH        SS 
141E    1F                        POP         DS 
141F    BE 00 00                  MOV         SI,offset char const far * const far AppInterface::void far OpenContextMenu( int, int, Node far *, bool )::.0::__staticinit[] 
1422    F3 A5                     REP MOVSW   
1424    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1427    89 46 F4                  MOV         word ptr -0xc[BP],AX 
142A    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
142D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1430    31 F6                     XOR         SI,SI 
1432    89 76 FE                  MOV         word ptr -0x2[BP],SI 
1435    EB 09                     JMP         L$229 
1437                          L$228:
1437    FF 46 FE                  INC         word ptr -0x2[BP] 
143A    83 7E FE 07               CMP         word ptr -0x2[BP],0x0007 
143E    7D 23                     JGE         L$230 
1440                          L$229:
1440    31 C0                     XOR         AX,AX 
1442    50                        PUSH        AX 
1443    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
1446    D1 E7                     SHL         DI,0x01 
1448    D1 E7                     SHL         DI,0x01 
144A    8B 5B DC                  MOV         BX,word ptr -0x24[BP+DI] 
144D    8B 4B DE                  MOV         CX,word ptr -0x22[BP+DI] 
1450    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1453    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1456    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
145B    39 F0                     CMP         AX,SI 
145D    7E D8                     JLE         L$228 
145F    89 C6                     MOV         SI,AX 
1461    EB D4                     JMP         L$228 
1463                          L$230:
1463    83 C6 08                  ADD         SI,0x0008 
1466    83 FE 50                  CMP         SI,0x0050 
1469    7D 03                     JGE         L$231 
146B    BE 50 00                  MOV         SI,0x0050 
146E                          L$231:
146E    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1471    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1474    89 B7 2E 02               MOV         word ptr 0x22e[BX],SI 
1478    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
147B    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
147F    30 E4                     XOR         AH,AH 
1481    BA 07 00                  MOV         DX,0x0007 
1484    F7 EA                     IMUL        DX 
1486    40                        INC         AX 
1487    40                        INC         AX 
1488    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
148B    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
148E    89 87 30 02               MOV         word ptr 0x230[BX],AX 
1492    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
1495    89 87 2A 02               MOV         word ptr 0x22a[BX],AX 
1499    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
149C    89 87 2C 02               MOV         word ptr 0x22c[BX],AX 
14A0    8B 87 2A 02               MOV         AX,word ptr 0x22a[BX] 
14A4    03 87 2E 02               ADD         AX,word ptr 0x22e[BX] 
14A8    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
14AD    3B 07                     CMP         AX,word ptr [BX] 
14AF    7E 10                     JLE         L$232 
14B1    8B 07                     MOV         AX,word ptr [BX] 
14B3    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
14B6    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
14B9    2B 87 2E 02               SUB         AX,word ptr 0x22e[BX] 
14BD    89 87 2A 02               MOV         word ptr 0x22a[BX],AX 
14C1                          L$232:
14C1    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
14C4    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
14C7    8B 87 2C 02               MOV         AX,word ptr 0x22c[BX] 
14CB    03 87 30 02               ADD         AX,word ptr 0x230[BX] 
14CF    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
14D4    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
14D7    7E 11                     JLE         L$233 
14D9    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
14DC    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
14DF    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
14E2    2B 87 30 02               SUB         AX,word ptr 0x230[BX] 
14E6    89 87 2C 02               MOV         word ptr 0x22c[BX],AX 
14EA                          L$233:
14EA    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
14ED    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
14F0    83 BF 2A 02 00            CMP         word ptr 0x22a[BX],0x0000 
14F5    7D 06                     JGE         L$234 
14F7    C7 87 2A 02 00 00         MOV         word ptr 0x22a[BX],0x0000 
14FD                          L$234:
14FD    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1500    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1503    83 BF 2C 02 00            CMP         word ptr 0x22c[BX],0x0000 
1508    7D 06                     JGE         L$235 
150A    C7 87 2C 02 00 00         MOV         word ptr 0x22c[BX],0x0000 
1510                          L$235:
1510    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1513    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1516    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
151A    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
151D    8E 9C 56 02               MOV         DS,word ptr 0x256[SI] 
1521    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
1524    03 47 09                  ADD         AX,word ptr 0x9[BX] 
1527    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
152A    89 F3                     MOV         BX,SI 
152C    3B 87 2C 02               CMP         AX,word ptr 0x22c[BX] 
1530    7E 04                     JLE         L$236 
1532    89 87 2C 02               MOV         word ptr 0x22c[BX],AX 
1536                          L$236:
1536    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1539    81 C3 38 02               ADD         BX,0x0238 
153D    FF 76 D8                  PUSH        word ptr -0x28[BP] 
1540    53                        PUSH        BX 
1541    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1544    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1547    FF 76 D4                  PUSH        word ptr -0x2c[BP] 
154A    FF 76 D6                  PUSH        word ptr -0x2a[BP] 
154D    B8 00 00                  MOV         AX,Interface_DATA2 
1550    50                        PUSH        AX 
1551    B8 8F 01                  MOV         AX,offset L$546 
1554    50                        PUSH        AX 
1555    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
155A    83 C4 10                  ADD         SP,0x0010 
155D    31 C0                     XOR         AX,AX 
155F    50                        PUSH        AX 
1560    8B 4E D8                  MOV         CX,word ptr -0x28[BP] 
1563    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1566    89 CA                     MOV         DX,CX 
1568    0E                        PUSH        CS 
1569    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
156C    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
156F    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
1572    0E                        PUSH        CS 
1573    E8 00 00                  CALL        void far AppInterface::DrawContextMenu() 
1576    89 EC                     MOV         SP,BP 
1578    5D                        POP         BP 
1579    5F                        POP         DI 
157A    5E                        POP         SI 
157B    CA 06 00                  RETF        0x0006 

Routine Size: 568 bytes,    Routine Base: Interface_TEXT + 1346

157E                          void far AppInterface::OpenContextMenuForKeyboard():
157E    53                        PUSH        BX 
157F    51                        PUSH        CX 
1580    56                        PUSH        SI 
1581    57                        PUSH        DI 
1582    55                        PUSH        BP 
1583    89 E5                     MOV         BP,SP 
1585    83 EC 10                  SUB         SP,0x0010 
1588    89 C6                     MOV         SI,AX 
158A    89 56 FA                  MOV         word ptr -0x6[BP],DX 
158D    8E DA                     MOV         DS,DX 
158F    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
1593    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
1597    85 D2                     TEST        DX,DX 
1599    75 04                     JNE         L$237 
159B    85 C0                     TEST        AX,AX 
159D    74 06                     JE          L$238 
159F                          L$237:
159F    89 C3                     MOV         BX,AX 
15A1    89 D1                     MOV         CX,DX 
15A3    EB 08                     JMP         L$239 
15A5                          L$238:
15A5    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
15A9    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
15AD                          L$239:
15AD    89 5E F8                  MOV         word ptr -0x8[BP],BX 
15B0    89 CF                     MOV         DI,CX 
15B2    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
15B6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
15B9    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
15BD    99                        CWD         
15BE    2B C2                     SUB         AX,DX 
15C0    D1 F8                     SAR         AX,0x01 
15C2    03 84 04 02               ADD         AX,word ptr 0x204[SI] 
15C6    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
15CA    83 C2 08                  ADD         DX,0x0008 
15CD    85 C9                     TEST        CX,CX 
15CF    75 04                     JNE         L$240 
15D1    85 DB                     TEST        BX,BX 
15D3    74 54                     JE          L$243 
15D5                          L$240:
15D5    89 F0                     MOV         AX,SI 
15D7    8C DA                     MOV         DX,DS 
15D9    0E                        PUSH        CS 
15DA    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
15DD    84 C0                     TEST        AL,AL 
15DF    75 06                     JNE         L$241 
15E1    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
15E5    EB 04                     JMP         L$242 
15E7                          L$241:
15E7    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
15EB                          L$242:
15EB    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
15EE    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
15F1    8C D1                     MOV         CX,SS 
15F3    8D 5E F0                  LEA         BX,-0x10[BP] 
15F6    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
15F9    89 FA                     MOV         DX,DI 
15FB    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
1600    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1603    40                        INC         AX 
1604    40                        INC         AX 
1605    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1608    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
160B    42                        INC         DX 
160C    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1610    74 17                     JE          L$243 
1612    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1615    8B 9C 04 02               MOV         BX,word ptr 0x204[SI] 
1619    2B 9C 68 02               SUB         BX,word ptr 0x268[SI] 
161D    01 D8                     ADD         AX,BX 
161F    8B 9C 06 02               MOV         BX,word ptr 0x206[SI] 
1623    2B 9C 6A 02               SUB         BX,word ptr 0x26a[SI] 
1627    01 DA                     ADD         DX,BX 
1629                          L$243:
1629    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
162D    74 04                     JE          L$244 
162F    B3 01                     MOV         BL,0x01 
1631    EB 02                     JMP         L$245 
1633                          L$244:
1633    30 DB                     XOR         BL,BL 
1635                          L$245:
1635    30 FF                     XOR         BH,BH 
1637    53                        PUSH        BX 
1638    57                        PUSH        DI 
1639    FF 76 F8                  PUSH        word ptr -0x8[BP] 
163C    89 D1                     MOV         CX,DX 
163E    89 C3                     MOV         BX,AX 
1640    89 F0                     MOV         AX,SI 
1642    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1645    0E                        PUSH        CS 
1646    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
1649    E9 07 27                  JMP         L$507 

Routine Size: 206 bytes,    Routine Base: Interface_TEXT + 157E

164C                          void far AppInterface::CloseContextMenu( bool ):
164C    56                        PUSH        SI 
164D    89 C6                     MOV         SI,AX 
164F    8E DA                     MOV         DS,DX 
1651    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1656    74 37                     JE          L$246 
1658    05 38 02                  ADD         AX,0x0238 
165B    52                        PUSH        DX 
165C    50                        PUSH        AX 
165D    88 D8                     MOV         AL,BL 
165F    30 E4                     XOR         AH,AH 
1661    50                        PUSH        AX 
1662    B8 00 00                  MOV         AX,Interface_DATA2 
1665    50                        PUSH        AX 
1666    B8 BA 01                  MOV         AX,offset L$547 
1669    50                        PUSH        AX 
166A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
166F    83 C4 0A                  ADD         SP,0x000a 
1672    8E DA                     MOV         DS,DX 
1674    C6 84 28 02 00            MOV         byte ptr 0x228[SI],0x00 
1679    C7 84 34 02 00 00         MOV         word ptr 0x234[SI],0x0000 
167F    C7 84 36 02 00 00         MOV         word ptr 0x236[SI],0x0000 
1685    84 DB                     TEST        BL,BL 
1687    74 06                     JE          L$246 
1689    89 F0                     MOV         AX,SI 
168B    0E                        PUSH        CS 
168C    E8 00 00                  CALL        void far AppInterface::RedrawAfterContextMenu() 
168F                          L$246:
168F    5E                        POP         SI 
1690    CB                        RETF        

Routine Size: 69 bytes,    Routine Base: Interface_TEXT + 164C

1691                          void far AppInterface::RedrawAfterContextMenu():
1691    53                        PUSH        BX 
1692    51                        PUSH        CX 
1693    56                        PUSH        SI 
1694    57                        PUSH        DI 
1695    55                        PUSH        BP 
1696    89 E5                     MOV         BP,SP 
1698    83 EC 12                  SUB         SP,0x0012 
169B    89 C6                     MOV         SI,AX 
169D    89 56 FC                  MOV         word ptr -0x4[BP],DX 
16A0    8E DA                     MOV         DS,DX 
16A2    8B BC 2A 02               MOV         DI,word ptr 0x22a[SI] 
16A6    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
16AA    89 46 F8                  MOV         word ptr -0x8[BP],AX 
16AD    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
16B1    01 F8                     ADD         AX,DI 
16B3    89 46 FA                  MOV         word ptr -0x6[BP],AX 
16B6    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
16B9    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
16BD    89 46 F6                  MOV         word ptr -0xa[BP],AX 
16C0    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
16C3    7C 03                     JL          L$248 
16C5                          L$247:
16C5    E9 8B 26                  JMP         L$507 
16C8                          L$248:
16C8    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
16CB    7E F8                     JLE         L$247 
16CD    85 FF                     TEST        DI,DI 
16CF    7D 02                     JGE         L$249 
16D1    31 FF                     XOR         DI,DI 
16D3                          L$249:
16D3    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
16D7    7D 05                     JGE         L$250 
16D9    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
16DE                          L$250:
16DE    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
16E3    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
16E6    3B 07                     CMP         AX,word ptr [BX] 
16E8    7E 05                     JLE         L$251 
16EA    8B 07                     MOV         AX,word ptr [BX] 
16EC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
16EF                          L$251:
16EF    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
16F4    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
16F7    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
16FA    7E 06                     JLE         L$252 
16FC    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
16FF    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1702                          L$252:
1702    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
1705    7D BE                     JGE         L$247 
1707    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
170A    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
170D    7E B6                     JLE         L$247 
170F    89 7E EE                  MOV         word ptr -0x12[BP],DI 
1712    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1715    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1718    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
171B    89 46 F0                  MOV         word ptr -0x10[BP],AX 
171E    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1721    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1724    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1727    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
172B    39 C7                     CMP         DI,AX 
172D    7D 03                     JGE         L$253 
172F    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1732                          L$253:
1732    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1735    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1738    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
173C    7D 07                     JGE         L$254 
173E    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
1742    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1745                          L$254:
1745    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1748    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
174C    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
1750    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
1753    7D 03                     JGE         L$255 
1755    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1758                          L$255:
1758    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
175B    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
175F    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
1763    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
1766    7D 03                     JGE         L$256 
1768    89 46 F4                  MOV         word ptr -0xc[BP],AX 
176B                          L$256:
176B    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
176E    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1771    7E 0C                     JLE         L$257 
1773    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1776    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
1779    7E 04                     JLE         L$257 
177B    B2 01                     MOV         DL,0x01 
177D    EB 02                     JMP         L$258 
177F                          L$257:
177F    30 D2                     XOR         DL,DL 
1781                          L$258:
1781    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
1784    88 D0                     MOV         AL,DL 
1786    30 E4                     XOR         AH,AH 
1788    50                        PUSH        AX 
1789    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
178C    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
178F    50                        PUSH        AX 
1790    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1793    29 F8                     SUB         AX,DI 
1795    50                        PUSH        AX 
1796    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1799    57                        PUSH        DI 
179A    B8 00 00                  MOV         AX,Interface_DATA2 
179D    50                        PUSH        AX 
179E    B8 DE 01                  MOV         AX,offset L$548 
17A1    50                        PUSH        AX 
17A2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
17A7    83 C4 0E                  ADD         SP,0x000e 
17AA    84 D2                     TEST        DL,DL 
17AC    74 1F                     JE          L$259 
17AE    FF 76 F4                  PUSH        word ptr -0xc[BP] 
17B1    FF 76 F0                  PUSH        word ptr -0x10[BP] 
17B4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17B7    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
17BB    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
17BF    05 E0 02                  ADD         AX,0x02e0 
17C2    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
17C5    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
17C8    9A 00 00 00 00            CALL        void far PageRenderer::MarkScreenRegionDirty( int, int, int, int ) 
17CD                          L$259:
17CD    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
17D1    75 0D                     JNE         L$260 
17D3    FF 76 F6                  PUSH        word ptr -0xa[BP] 
17D6    FF 76 FA                  PUSH        word ptr -0x6[BP] 
17D9    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
17DC    89 FB                     MOV         BX,DI 
17DE    EB 62                     JMP         L$264 
17E0                          L$260:
17E0    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
17E3    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
17E6    7D 13                     JGE         L$261 
17E8    FF 76 F2                  PUSH        word ptr -0xe[BP] 
17EB    FF 76 FA                  PUSH        word ptr -0x6[BP] 
17EE    89 C1                     MOV         CX,AX 
17F0    89 FB                     MOV         BX,DI 
17F2    89 F0                     MOV         AX,SI 
17F4    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
17F7    0E                        PUSH        CS 
17F8    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
17FB                          L$261:
17FB    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
17FE    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1801    7D 13                     JGE         L$262 
1803    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1806    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1809    89 C1                     MOV         CX,AX 
180B    89 FB                     MOV         BX,DI 
180D    89 F0                     MOV         AX,SI 
180F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1812    0E                        PUSH        CS 
1813    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
1816                          L$262:
1816    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1819    39 C7                     CMP         DI,AX 
181B    7D 12                     JGE         L$263 
181D    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1820    50                        PUSH        AX 
1821    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1824    89 FB                     MOV         BX,DI 
1826    89 F0                     MOV         AX,SI 
1828    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
182B    0E                        PUSH        CS 
182C    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
182F                          L$263:
182F    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1832    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
1835    7D 14                     JGE         L$265 
1837    FF 76 F4                  PUSH        word ptr -0xc[BP] 
183A    FF 76 FA                  PUSH        word ptr -0x6[BP] 
183D    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1840    89 C3                     MOV         BX,AX 
1842                          L$264:
1842    89 F0                     MOV         AX,SI 
1844    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1847    0E                        PUSH        CS 
1848    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
184B                          L$265:
184B    E9 05 25                  JMP         L$507 

Routine Size: 445 bytes,    Routine Base: Interface_TEXT + 1691

184E                          void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ):
184E    56                        PUSH        SI 
184F    57                        PUSH        DI 
1850    55                        PUSH        BP 
1851    89 E5                     MOV         BP,SP 
1853    83 EC 10                  SUB         SP,0x0010 
1856    50                        PUSH        AX 
1857    52                        PUSH        DX 
1858    89 DE                     MOV         SI,BX 
185A    3B 5E 0A                  CMP         BX,word ptr 0xa[BP] 
185D    7C 03                     JL          L$267 
185F                          L$266:
185F    E9 8D 00                  JMP         L$268 
1862                          L$267:
1862    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1865    39 C1                     CMP         CX,AX 
1867    7D F6                     JGE         L$266 
1869    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
186E    8B 7F 04                  MOV         DI,word ptr 0x4[BX] 
1871    8B 5F 06                  MOV         BX,word ptr 0x6[BX] 
1874    89 7E F0                  MOV         word ptr -0x10[BP],DI 
1877    89 5E F2                  MOV         word ptr -0xe[BP],BX 
187A    89 76 F4                  MOV         word ptr -0xc[BP],SI 
187D    89 4E F6                  MOV         word ptr -0xa[BP],CX 
1880    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1883    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1886    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1889    31 C0                     XOR         AX,AX 
188B    89 46 FC                  MOV         word ptr -0x4[BP],AX 
188E    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1891    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1896    C4 3F                     LES         DI,dword ptr [BX] 
1898    89 D8                     MOV         AX,BX 
189A    8C DA                     MOV         DX,DS 
189C    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
18A0    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
18A3    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
18A6    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
18AB    8A 5F 08                  MOV         BL,byte ptr 0x8[BX] 
18AE    30 FF                     XOR         BH,BH 
18B0    53                        PUSH        BX 
18B1    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
18B4    29 CB                     SUB         BX,CX 
18B6    53                        PUSH        BX 
18B7    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
18BA    29 F3                     SUB         BX,SI 
18BC    53                        PUSH        BX 
18BD    51                        PUSH        CX 
18BE    56                        PUSH        SI 
18BF    8C D1                     MOV         CX,SS 
18C1    8D 5E F0                  LEA         BX,-0x10[BP] 
18C4    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
18C7    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
18CA    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
18CE    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
18D3    C4 37                     LES         SI,dword ptr [BX] 
18D5    89 D8                     MOV         AX,BX 
18D7    8C DA                     MOV         DX,DS 
18D9    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
18DD    31 DB                     XOR         BX,BX 
18DF    53                        PUSH        BX 
18E0    8C D1                     MOV         CX,SS 
18E2    8D 5E F0                  LEA         BX,-0x10[BP] 
18E5    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
18E8    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
18EB    0E                        PUSH        CS 
18EC    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
18EF                          L$268:
18EF    89 EC                     MOV         SP,BP 
18F1                          L$269:
18F1    5D                        POP         BP 
18F2    5F                        POP         DI 
18F3    5E                        POP         SI 
18F4    CA 04 00                  RETF        0x0004 

Routine Size: 169 bytes,    Routine Base: Interface_TEXT + 184E

18F7                          void far AppInterface::DrawContextMenu():
18F7    53                        PUSH        BX 
18F8    51                        PUSH        CX 
18F9    56                        PUSH        SI 
18FA    57                        PUSH        DI 
18FB    55                        PUSH        BP 
18FC    89 E5                     MOV         BP,SP 
18FE    83 EC 38                  SUB         SP,0x0038 
1901    50                        PUSH        AX 
1902    52                        PUSH        DX 
1903    8E DA                     MOV         DS,DX 
1905    89 C3                     MOV         BX,AX 
1907    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
190C    75 03                     JNE         L$270 
190E    E9 42 24                  JMP         L$507 
1911                          L$270:
1911    31 C9                     XOR         CX,CX 
1913    BB 01 00                  MOV         BX,0x0001 
1916    B8 00 00                  MOV         AX,offset DataPack far Assets 
1919    8C D2                     MOV         DX,SS 
191B    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1920    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1923    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1926    B9 0E 00                  MOV         CX,0x000e 
1929    16                        PUSH        SS 
192A    07                        POP         ES 
192B    8D 7E C8                  LEA         DI,-0x38[BP] 
192E    16                        PUSH        SS 
192F    1F                        POP         DS 
1930    BE 00 00                  MOV         SI,offset char const far * const far AppInterface::void far DrawContextMenu()::.0::__staticinit[] 
1933    F3 A5                     REP MOVSW   
1935    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
1938    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
193B    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
193E    05 38 02                  ADD         AX,0x0238 
1941    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1944    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1949    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
194C    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
194F    8B 0F                     MOV         CX,word ptr [BX] 
1951    8B 77 02                  MOV         SI,word ptr 0x2[BX] 
1954    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1957    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
195A    31 C0                     XOR         AX,AX 
195C    89 46 E8                  MOV         word ptr -0x18[BP],AX 
195F    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1962    89 4E EC                  MOV         word ptr -0x14[BP],CX 
1965    89 76 EE                  MOV         word ptr -0x12[BP],SI 
1968    89 46 F0                  MOV         word ptr -0x10[BP],AX 
196B    89 46 F2                  MOV         word ptr -0xe[BP],AX 
196E    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1971    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1974    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
1977    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
197A    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
197F    C4 1C                     LES         BX,dword ptr [SI] 
1981    89 F0                     MOV         AX,SI 
1983    8C DA                     MOV         DX,DS 
1985    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
1989    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
198C    C4 77 0A                  LES         SI,dword ptr 0xa[BX] 
198F    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1992    30 E4                     XOR         AH,AH 
1994    50                        PUSH        AX 
1995    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
1998    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
199B    FF B7 30 02               PUSH        word ptr 0x230[BX] 
199F    FF B7 2E 02               PUSH        word ptr 0x22e[BX] 
19A3    FF B7 2C 02               PUSH        word ptr 0x22c[BX] 
19A7    FF B7 2A 02               PUSH        word ptr 0x22a[BX] 
19AB    8C D1                     MOV         CX,SS 
19AD    8D 5E E4                  LEA         BX,-0x1c[BP] 
19B0    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
19B3    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
19B6    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
19BA    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
19BD    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
19C0    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
19C3    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
19C6    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
19C9    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
19CC    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
19D0    FF 76 F4                  PUSH        word ptr -0xc[BP] 
19D3    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
19D6    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
19D9    26 FF B7 2E 02            PUSH        word ptr ES:0x22e[BX] 
19DE    26 FF B7 2C 02            PUSH        word ptr ES:0x22c[BX] 
19E3    26 FF B7 2A 02            PUSH        word ptr ES:0x22a[BX] 
19E8    8C D1                     MOV         CX,SS 
19EA    8D 5E E4                  LEA         BX,-0x1c[BP] 
19ED    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
19F0    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
19F3    FF 5C 04                  CALL        dword ptr 0x4[SI] 
19F6    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
19F9    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
19FC    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
19FF    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A02    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1A05    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1A08    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1A0B    26 FF B7 2E 02            PUSH        word ptr ES:0x22e[BX] 
1A10    26 8B 87 2C 02            MOV         AX,word ptr ES:0x22c[BX] 
1A15    26 03 87 30 02            ADD         AX,word ptr ES:0x230[BX] 
1A1A    48                        DEC         AX 
1A1B    50                        PUSH        AX 
1A1C    26 FF B7 2A 02            PUSH        word ptr ES:0x22a[BX] 
1A21    8C D1                     MOV         CX,SS 
1A23    8D 5E E4                  LEA         BX,-0x1c[BP] 
1A26    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1A29    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A2C    FF 5C 04                  CALL        dword ptr 0x4[SI] 
1A2F    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
1A32    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
1A35    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1A38    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A3B    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1A3E    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1A41    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1A44    26 8B 87 30 02            MOV         AX,word ptr ES:0x230[BX] 
1A49    48                        DEC         AX 
1A4A    48                        DEC         AX 
1A4B    50                        PUSH        AX 
1A4C    26 8B 87 2C 02            MOV         AX,word ptr ES:0x22c[BX] 
1A51    40                        INC         AX 
1A52    50                        PUSH        AX 
1A53    26 FF B7 2A 02            PUSH        word ptr ES:0x22a[BX] 
1A58    8C D1                     MOV         CX,SS 
1A5A    8D 5E E4                  LEA         BX,-0x1c[BP] 
1A5D    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1A60    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A63    FF 5C 08                  CALL        dword ptr 0x8[SI] 
1A66    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
1A69    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
1A6C    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1A6F    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A72    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1A75    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1A78    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1A7B    26 8B 87 30 02            MOV         AX,word ptr ES:0x230[BX] 
1A80    48                        DEC         AX 
1A81    48                        DEC         AX 
1A82    50                        PUSH        AX 
1A83    26 8B 87 2C 02            MOV         AX,word ptr ES:0x22c[BX] 
1A88    40                        INC         AX 
1A89    50                        PUSH        AX 
1A8A    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1A8F    26 03 87 2E 02            ADD         AX,word ptr ES:0x22e[BX] 
1A94    48                        DEC         AX 
1A95    50                        PUSH        AX 
1A96    8C D1                     MOV         CX,SS 
1A98    8D 5E E4                  LEA         BX,-0x1c[BP] 
1A9B    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1A9E    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1AA1    FF 5C 08                  CALL        dword ptr 0x8[SI] 
1AA4    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
1AA7    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1AAA    8B 87 2C 02               MOV         AX,word ptr 0x22c[BX] 
1AAE    40                        INC         AX 
1AAF    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1AB2    31 F6                     XOR         SI,SI 
1AB4    EB 1D                     JMP         L$274 
1AB6                          L$271:
1AB6    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
1AB9    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
1ABD    30 E4                     XOR         AH,AH 
1ABF    01 46 FA                  ADD         word ptr -0x6[BP],AX 
1AC2    46                        INC         SI 
1AC3    83 FE 07                  CMP         SI,0x0007 
1AC6    7C 03                     JL          L$272 
1AC8    E9 79 22                  JMP         L$506 
1ACB                          L$272:
1ACB    83 FE 04                  CMP         SI,0x0004 
1ACE    7C 03                     JL          L$274 
1AD0                          L$273:
1AD0    E9 98 00                  JMP         L$276 
1AD3                          L$274:
1AD3    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
1AD6    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1AD9    3B B7 32 02               CMP         SI,word ptr 0x232[BX] 
1ADD    75 F1                     JNE         L$273 
1ADF    C5 7E E4                  LDS         DI,dword ptr -0x1c[BP] 
1AE2    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1AE5    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1AE8    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1AEB    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1AEE    30 E4                     XOR         AH,AH 
1AF0    50                        PUSH        AX 
1AF1    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
1AF4    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1AF9    50                        PUSH        AX 
1AFA    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1AFD    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1B00    26 8B 87 2E 02            MOV         AX,word ptr ES:0x22e[BX] 
1B05    48                        DEC         AX 
1B06    48                        DEC         AX 
1B07    50                        PUSH        AX 
1B08    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1B0B    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1B10    40                        INC         AX 
1B11    50                        PUSH        AX 
1B12    8C D1                     MOV         CX,SS 
1B14    8D 5E E4                  LEA         BX,-0x1c[BP] 
1B17    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1B1A    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B1D    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1B20    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
1B23    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1B26    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1B29    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B2C    31 C0                     XOR         AX,AX 
1B2E    50                        PUSH        AX 
1B2F    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1B32                          L$275:
1B32    50                        PUSH        AX 
1B33    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1B36    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1B39    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1B3C    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1B41    05 03 00                  ADD         AX,0x0003 
1B44    50                        PUSH        AX 
1B45    89 F7                     MOV         DI,SI 
1B47    D1 E7                     SHL         DI,0x01 
1B49    D1 E7                     SHL         DI,0x01 
1B4B    FF 73 CA                  PUSH        word ptr -0x36[BP+DI] 
1B4E    FF 73 C8                  PUSH        word ptr -0x38[BP+DI] 
1B51    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1B54    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1B57    8C D1                     MOV         CX,SS 
1B59    8D 5E E4                  LEA         BX,-0x1c[BP] 
1B5C    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1B5F    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B62    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
1B65    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1B68    E9 4B FF                  JMP         L$271 
1B6B                          L$276:
1B6B    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
1B6E    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1B71    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1B74    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B77    31 C0                     XOR         AX,AX 
1B79    50                        PUSH        AX 
1B7A    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1B7D    EB B3                     JMP         L$275 

Routine Size: 648 bytes,    Routine Base: Interface_TEXT + 18F7

1B7F                          void far AppInterface::DrawContextMenuRow( int ):
1B7F    51                        PUSH        CX 
1B80    56                        PUSH        SI 
1B81    57                        PUSH        DI 
1B82    55                        PUSH        BP 
1B83    89 E5                     MOV         BP,SP 
1B85    83 EC 3A                  SUB         SP,0x003a 
1B88    50                        PUSH        AX 
1B89    52                        PUSH        DX 
1B8A    53                        PUSH        BX 
1B8B    8E DA                     MOV         DS,DX 
1B8D    89 C3                     MOV         BX,AX 
1B8F    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
1B94    75 03                     JNE         L$278 
1B96                          L$277:
1B96    E9 E8 01                  JMP         L$281 
1B99                          L$278:
1B99    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1B9C    85 C0                     TEST        AX,AX 
1B9E    7C F6                     JL          L$277 
1BA0    3D 07 00                  CMP         AX,0x0007 
1BA3    7D F1                     JGE         L$277 
1BA5    31 C9                     XOR         CX,CX 
1BA7    BB 01 00                  MOV         BX,0x0001 
1BAA    B8 00 00                  MOV         AX,offset DataPack far Assets 
1BAD    8C D2                     MOV         DX,SS 
1BAF    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1BB4    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1BB7    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1BBA    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1BBD    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1BC0    B9 0E 00                  MOV         CX,0x000e 
1BC3    16                        PUSH        SS 
1BC4    07                        POP         ES 
1BC5    8D 7E C6                  LEA         DI,-0x3a[BP] 
1BC8    16                        PUSH        SS 
1BC9    1F                        POP         DS 
1BCA    BE 00 00                  MOV         SI,offset char const far * const far AppInterface::void far DrawContextMenuRow( int )::.0::__staticinit[] 
1BCD    F3 A5                     REP MOVSW   
1BCF    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
1BD2    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1BD5    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1BD8    81 C3 38 02               ADD         BX,0x0238 
1BDC    89 5E DE                  MOV         word ptr -0x22[BP],BX 
1BDF    8E DA                     MOV         DS,DX 
1BE1    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1BE4    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1BE8    30 FF                     XOR         BH,BH 
1BEA    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1BED    40                        INC         AX 
1BEE    F7 EB                     IMUL        BX 
1BF0    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
1BF3    8B 76 C4                  MOV         SI,word ptr -0x3c[BP] 
1BF6    8B 8C 2C 02               MOV         CX,word ptr 0x22c[SI] 
1BFA    41                        INC         CX 
1BFB    89 CA                     MOV         DX,CX 
1BFD    01 C2                     ADD         DX,AX 
1BFF    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1C02    8B B4 2A 02               MOV         SI,word ptr 0x22a[SI] 
1C06    8B 7E C4                  MOV         DI,word ptr -0x3c[BP] 
1C09    03 B5 2E 02               ADD         SI,word ptr 0x22e[DI] 
1C0D    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1C10    F7 EB                     IMUL        BX 
1C12    89 CA                     MOV         DX,CX 
1C14    01 C2                     ADD         DX,AX 
1C16    89 FB                     MOV         BX,DI 
1C18    8B BF 2A 02               MOV         DI,word ptr 0x22a[BX] 
1C1C    47                        INC         DI 
1C1D    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1C22    4E                        DEC         SI 
1C23    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1C26    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
1C29    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1C2C    89 4E E4                  MOV         word ptr -0x1c[BP],CX 
1C2F    89 7E E6                  MOV         word ptr -0x1a[BP],DI 
1C32    89 56 E8                  MOV         word ptr -0x18[BP],DX 
1C35    89 76 EA                  MOV         word ptr -0x16[BP],SI 
1C38    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1C3B    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1C3E    31 C0                     XOR         AX,AX 
1C40    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1C43    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1C46    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1C49    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1C4C    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
1C4F    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1C52    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
1C55    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1C59    30 FF                     XOR         BH,BH 
1C5B    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1C5E    F7 EB                     IMUL        BX 
1C60    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
1C63    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1C66    8B B7 2C 02               MOV         SI,word ptr 0x22c[BX] 
1C6A    46                        INC         SI 
1C6B    01 C6                     ADD         SI,AX 
1C6D    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1C72    C4 3F                     LES         DI,dword ptr [BX] 
1C74    89 D8                     MOV         AX,BX 
1C76    8C DA                     MOV         DX,DS 
1C78    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1C7C    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1C7F    3D 04 00                  CMP         AX,0x0004 
1C82    7D 77                     JGE         L$279 
1C84    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
1C87    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1C8A    3B 87 32 02               CMP         AX,word ptr 0x232[BX] 
1C8E    75 6B                     JNE         L$279 
1C90    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1C93    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1C96    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1C99    30 E4                     XOR         AH,AH 
1C9B    50                        PUSH        AX 
1C9C    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
1C9F    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1CA4    50                        PUSH        AX 
1CA5    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1CA8    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1CAB    26 8B 87 2E 02            MOV         AX,word ptr ES:0x22e[BX] 
1CB0    48                        DEC         AX 
1CB1    48                        DEC         AX 
1CB2    50                        PUSH        AX 
1CB3    56                        PUSH        SI 
1CB4    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1CB9    40                        INC         AX 
1CBA    50                        PUSH        AX 
1CBB    8C D1                     MOV         CX,SS 
1CBD    8D 5E E2                  LEA         BX,-0x1e[BP] 
1CC0    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1CC3    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1CC6    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1CC9    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1CCC    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1CCF    31 C0                     XOR         AX,AX 
1CD1    50                        PUSH        AX 
1CD2    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1CD5    50                        PUSH        AX 
1CD6    56                        PUSH        SI 
1CD7    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1CDA    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1CDD    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1CE2    05 03 00                  ADD         AX,0x0003 
1CE5    50                        PUSH        AX 
1CE6    8B 76 C0                  MOV         SI,word ptr -0x40[BP] 
1CE9    D1 E6                     SHL         SI,0x01 
1CEB    D1 E6                     SHL         SI,0x01 
1CED    FF 72 C8                  PUSH        word ptr -0x38[BP+SI] 
1CF0    FF 72 C6                  PUSH        word ptr -0x3a[BP+SI] 
1CF3    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1CF6    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1CF9    EB 69                     JMP         L$280 
1CFB                          L$279:
1CFB    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1CFE    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D01    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1D04    30 E4                     XOR         AH,AH 
1D06    50                        PUSH        AX 
1D07    C4 5E F4                  LES         BX,dword ptr -0xc[BP] 
1D0A    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1D0F    50                        PUSH        AX 
1D10    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1D13    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1D16    26 8B 87 2E 02            MOV         AX,word ptr ES:0x22e[BX] 
1D1B    48                        DEC         AX 
1D1C    48                        DEC         AX 
1D1D    50                        PUSH        AX 
1D1E    56                        PUSH        SI 
1D1F    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1D24    40                        INC         AX 
1D25    50                        PUSH        AX 
1D26    8C D1                     MOV         CX,SS 
1D28    8D 5E E2                  LEA         BX,-0x1e[BP] 
1D2B    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1D2E    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D31    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1D34    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1D37    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D3A    31 C0                     XOR         AX,AX 
1D3C    50                        PUSH        AX 
1D3D    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1D40    50                        PUSH        AX 
1D41    56                        PUSH        SI 
1D42    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1D45    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1D48    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1D4D    05 03 00                  ADD         AX,0x0003 
1D50    50                        PUSH        AX 
1D51    8B 76 C0                  MOV         SI,word ptr -0x40[BP] 
1D54    D1 E6                     SHL         SI,0x01 
1D56    D1 E6                     SHL         SI,0x01 
1D58    FF 72 C8                  PUSH        word ptr -0x38[BP+SI] 
1D5B    FF 72 C6                  PUSH        word ptr -0x3a[BP+SI] 
1D5E    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1D61    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1D64                          L$280:
1D64    8C D1                     MOV         CX,SS 
1D66    8D 5E E2                  LEA         BX,-0x1e[BP] 
1D69    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1D6C    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D6F    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1D72    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1D77    C4 37                     LES         SI,dword ptr [BX] 
1D79    89 D8                     MOV         AX,BX 
1D7B    8C DA                     MOV         DX,DS 
1D7D    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
1D81                          L$281:
1D81    89 EC                     MOV         SP,BP 
1D83    5D                        POP         BP 
1D84    5F                        POP         DI 
1D85    5E                        POP         SI 
1D86    59                        POP         CX 
1D87    CB                        RETF        

Routine Size: 521 bytes,    Routine Base: Interface_TEXT + 1B7F

1D88                          int far AppInterface::PickContextMenuAction( int, int ):
1D88    56                        PUSH        SI 
1D89    57                        PUSH        DI 
1D8A    55                        PUSH        BP 
1D8B    89 E5                     MOV         BP,SP 
1D8D    50                        PUSH        AX 
1D8E    89 C6                     MOV         SI,AX 
1D90    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1D93    89 CF                     MOV         DI,CX 
1D95    8E DA                     MOV         DS,DX 
1D97    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1D9C    74 54                     JE          L$282 
1D9E    3B 9C 2A 02               CMP         BX,word ptr 0x22a[SI] 
1DA2    7C 4E                     JL          L$282 
1DA4    3B 8C 2C 02               CMP         CX,word ptr 0x22c[SI] 
1DA8    7C 48                     JL          L$282 
1DAA    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
1DAE    03 84 2E 02               ADD         AX,word ptr 0x22e[SI] 
1DB2    39 C3                     CMP         BX,AX 
1DB4    7D 3C                     JGE         L$282 
1DB6    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
1DBA    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
1DBE    39 C1                     CMP         CX,AX 
1DC0    7D 30                     JGE         L$282 
1DC2    31 C9                     XOR         CX,CX 
1DC4    BB 01 00                  MOV         BX,0x0001 
1DC7    B8 00 00                  MOV         AX,offset DataPack far Assets 
1DCA    8C D2                     MOV         DX,SS 
1DCC    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1DD1    89 C3                     MOV         BX,AX 
1DD3    8E DA                     MOV         DS,DX 
1DD5    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1DD8    89 F8                     MOV         AX,DI 
1DDA    26 2B 84 2C 02            SUB         AX,word ptr ES:0x22c[SI] 
1DDF    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1DE3    30 FF                     XOR         BH,BH 
1DE5    48                        DEC         AX 
1DE6    99                        CWD         
1DE7    F7 FB                     IDIV        BX 
1DE9    85 C0                     TEST        AX,AX 
1DEB    7C 05                     JL          L$282 
1DED    3D 04 00                  CMP         AX,0x0004 
1DF0    7C 03                     JL          L$283 
1DF2                          L$282:
1DF2    B8 FF FF                  MOV         AX,0xffff 
1DF5                          L$283:
1DF5    E9 0D 0F                  JMP         L$461 

Routine Size: 112 bytes,    Routine Base: Interface_TEXT + 1D88

1DF8                          bool far AppInterface::HandleContextMenuKey( short unsigned ):
1DF8    51                        PUSH        CX 
1DF9    56                        PUSH        SI 
1DFA    89 C6                     MOV         SI,AX 
1DFC    89 D1                     MOV         CX,DX 
1DFE    89 D8                     MOV         AX,BX 
1E00    83 FB 20                  CMP         BX,0x0020 
1E03    72 54                     JB          L$288 
1E05    76 54                     JBE         L$289 
1E07    81 FB 00 4B               CMP         BX,0x4b00 
1E0B    72 6A                     JB          L$291 
1E0D    76 18                     JBE         L$285 
1E0F    81 FB 00 50               CMP         BX,0x5000 
1E13    74 48                     JE          L$290 
1E15    81 FB 00 4D               CMP         BX,0x4d00 
1E19    E9 82 00                  JMP         L$295 
1E1C                          L$284:
1E1C    BB 01 00                  MOV         BX,0x0001 
1E1F    89 F0                     MOV         AX,SI 
1E21    0E                        PUSH        CS 
1E22    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1E25    EB 2D                     JMP         L$287 
1E27                          L$285:
1E27    8E D9                     MOV         DS,CX 
1E29    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1E2D    8D 47 FF                  LEA         AX,-0x1[BX] 
1E30    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1E34    85 C0                     TEST        AX,AX 
1E36    7D 06                     JGE         L$286 
1E38    C7 84 32 02 03 00         MOV         word ptr 0x232[SI],0x0003 
1E3E                          L$286:
1E3E    89 F0                     MOV         AX,SI 
1E40    89 CA                     MOV         DX,CX 
1E42    0E                        PUSH        CS 
1E43    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1E46    8E D9                     MOV         DS,CX 
1E48    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1E4C    89 F0                     MOV         AX,SI 
1E4E    89 CA                     MOV         DX,CX 
1E50    0E                        PUSH        CS 
1E51    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1E54                          L$287:
1E54    B0 01                     MOV         AL,0x01 
1E56    5E                        POP         SI 
1E57    59                        POP         CX 
1E58    CB                        RETF        
1E59                          L$288:
1E59    EB 36                     JMP         L$294 
1E5B                          L$289:
1E5B    EB 1C                     JMP         L$292 
1E5D                          L$290:
1E5D    8E D9                     MOV         DS,CX 
1E5F    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1E63    8D 47 01                  LEA         AX,0x1[BX] 
1E66    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1E6A    3D 04 00                  CMP         AX,0x0004 
1E6D    7C CF                     JL          L$286 
1E6F    C7 84 32 02 00 00         MOV         word ptr 0x232[SI],0x0000 
1E75    EB C7                     JMP         L$286 
1E77                          L$291:
1E77    EB 10                     JMP         L$293 
1E79                          L$292:
1E79    8E D9                     MOV         DS,CX 
1E7B    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1E7F    89 F0                     MOV         AX,SI 
1E81    89 CA                     MOV         DX,CX 
1E83    0E                        PUSH        CS 
1E84    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1E87    EB CB                     JMP         L$287 
1E89                          L$293:
1E89    81 FB 00 48               CMP         BX,0x4800 
1E8D    74 98                     JE          L$285 
1E8F    EB 0F                     JMP         L$296 
1E91                          L$294:
1E91    83 FB 1B                  CMP         BX,0x001b 
1E94    74 86                     JE          L$284 
1E96    83 FB 0D                  CMP         BX,0x000d 
1E99    74 DE                     JE          L$292 
1E9B    83 FB 09                  CMP         BX,0x0009 
1E9E                          L$295:
1E9E    74 BD                     JE          L$290 
1EA0                          L$296:
1EA0    30 C0                     XOR         AL,AL 
1EA2    5E                        POP         SI 
1EA3    59                        POP         CX 
1EA4    CB                        RETF        

Routine Size: 173 bytes,    Routine Base: Interface_TEXT + 1DF8

1EA5                          void far AppInterface::UpdateContextMenu( int, int, int ):
1EA5    56                        PUSH        SI 
1EA6    57                        PUSH        DI 
1EA7    55                        PUSH        BP 
1EA8    89 E5                     MOV         BP,SP 
1EAA    83 EC 08                  SUB         SP,0x0008 
1EAD    89 C6                     MOV         SI,AX 
1EAF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1EB2    F6 46 0A 02               TEST        byte ptr 0xa[BP],0x02 
1EB6    74 1D                     JE          L$297 
1EB8    8E DA                     MOV         DS,DX 
1EBA    F6 84 20 02 02            TEST        byte ptr 0x220[SI],0x02 
1EBF    75 14                     JNE         L$297 
1EC1    BB 01 00                  MOV         BX,0x0001 
1EC4    0E                        PUSH        CS 
1EC5    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1EC8    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1ECB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1ECE    89 84 20 02               MOV         word ptr 0x220[SI],AX 
1ED2    E9 B1 00                  JMP         L$301 
1ED5                          L$297:
1ED5    89 F0                     MOV         AX,SI 
1ED7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1EDA    0E                        PUSH        CS 
1EDB    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1EDE    85 C0                     TEST        AX,AX 
1EE0    7C 28                     JL          L$298 
1EE2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EE5    3B 84 32 02               CMP         AX,word ptr 0x232[SI] 
1EE9    74 1F                     JE          L$298 
1EEB    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1EEF    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1EF3    89 F0                     MOV         AX,SI 
1EF5    8C DA                     MOV         DX,DS 
1EF7    0E                        PUSH        CS 
1EF8    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1EFB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EFE    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1F02    89 F0                     MOV         AX,SI 
1F04    8C DA                     MOV         DX,DS 
1F06    0E                        PUSH        CS 
1F07    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1F0A                          L$298:
1F0A    36 C5 3E 00 00            LDS         DI,dword ptr SS:InputDriver far * far Platform::input 
1F0F    8B 1D                     MOV         BX,word ptr [DI] 
1F11    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1F14    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
1F17    8D 5E F8                  LEA         BX,-0x8[BP] 
1F1A    16                        PUSH        SS 
1F1B    53                        PUSH        BX 
1F1C    8C D1                     MOV         CX,SS 
1F1E    8D 5E FC                  LEA         BX,-0x4[BP] 
1F21    89 F8                     MOV         AX,DI 
1F23    8C DA                     MOV         DX,DS 
1F25    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
1F28    26 FF 5D 20               CALL        dword ptr ES:0x20[DI] 
1F2C    84 C0                     TEST        AL,AL 
1F2E    74 2E                     JE          L$300 
1F30    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1F33    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1F36    89 F0                     MOV         AX,SI 
1F38    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F3B    0E                        PUSH        CS 
1F3C    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1F3F    85 C0                     TEST        AX,AX 
1F41    7C 0D                     JL          L$299 
1F43    89 C3                     MOV         BX,AX 
1F45    89 F0                     MOV         AX,SI 
1F47    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F4A    0E                        PUSH        CS 
1F4B    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1F4E    EB 36                     JMP         L$301 
1F50                          L$299:
1F50    BB 01 00                  MOV         BX,0x0001 
1F53    89 F0                     MOV         AX,SI 
1F55    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F58    0E                        PUSH        CS 
1F59    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1F5C    EB 28                     JMP         L$301 
1F5E                          L$300:
1F5E    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1F63    C4 3F                     LES         DI,dword ptr [BX] 
1F65    89 D8                     MOV         AX,BX 
1F67    8C DA                     MOV         DX,DS 
1F69    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
1F6D    89 C3                     MOV         BX,AX 
1F6F    85 C0                     TEST        AX,AX 
1F71    74 13                     JE          L$301 
1F73    89 F0                     MOV         AX,SI 
1F75    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F78    0E                        PUSH        CS 
1F79    E8 00 00                  CALL        bool far AppInterface::HandleContextMenuKey( short unsigned ) 
1F7C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F7F    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1F84    75 D8                     JNE         L$300 
1F86                          L$301:
1F86    89 EC                     MOV         SP,BP 
1F88    5D                        POP         BP 
1F89    5F                        POP         DI 
1F8A    E9 B5 F3                  JMP         L$223 

Routine Size: 232 bytes,    Routine Base: Interface_TEXT + 1EA5

1F8D                          void far AppInterface::ExecuteContextMenuAction( int ):
1F8D    51                        PUSH        CX 
1F8E    56                        PUSH        SI 
1F8F    57                        PUSH        DI 
1F90    55                        PUSH        BP 
1F91    89 E5                     MOV         BP,SP 
1F93    83 EC 62                  SUB         SP,0x0062 
1F96    50                        PUSH        AX 
1F97    52                        PUSH        DX 
1F98    89 DE                     MOV         SI,BX 
1F9A    8E DA                     MOV         DS,DX 
1F9C    89 C3                     MOV         BX,AX 
1F9E    8B BF 34 02               MOV         DI,word ptr 0x234[BX] 
1FA2    8B 87 36 02               MOV         AX,word ptr 0x236[BX] 
1FA6    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1FA9    B8 18 00                  MOV         AX,0x0018 
1FAC    50                        PUSH        AX 
1FAD    81 C3 38 02               ADD         BX,0x0238 
1FB1    89 D1                     MOV         CX,DX 
1FB3    8C D2                     MOV         DX,SS 
1FB5    8D 46 9E                  LEA         AX,-0x62[BP] 
1FB8    9A 00 00 00 00            CALL        strncpy_ 
1FBD    C6 46 B5 00               MOV         byte ptr -0x4b[BP],0x00 
1FC1    8D 56 9E                  LEA         DX,-0x62[BP] 
1FC4    16                        PUSH        SS 
1FC5    52                        PUSH        DX 
1FC6    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1FC9    57                        PUSH        DI 
1FCA    56                        PUSH        SI 
1FCB    B8 00 00                  MOV         AX,Interface_DATA2 
1FCE    50                        PUSH        AX 
1FCF    B8 0A 02                  MOV         AX,offset L$549 
1FD2    50                        PUSH        AX 
1FD3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1FD8    83 C4 0E                  ADD         SP,0x000e 
1FDB    BB 01 00                  MOV         BX,0x0001 
1FDE    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
1FE1    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
1FE4    0E                        PUSH        CS 
1FE5    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1FE8    83 FE 01                  CMP         SI,0x0001 
1FEB    72 3B                     JB          L$304 
1FED    76 23                     JBE         L$303 
1FEF    83 FE 03                  CMP         SI,0x0003 
1FF2    74 37                     JE          L$305 
1FF4    83 FE 02                  CMP         SI,0x0002 
1FF7    74 35                     JE          L$306 
1FF9    E9 85 FD                  JMP         L$281 
1FFC                          L$302:
1FFC    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1FFF    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2002    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
2006    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
200A    9A 00 00 00 00            CALL        void far App::PreviousPage() 
200F    E9 6F FD                  JMP         L$281 
2012                          L$303:
2012    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2015    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2018    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
201C    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
2020    9A 00 00 00 00            CALL        void far App::NextPage() 
2025    E9 59 FD                  JMP         L$281 
2028                          L$304:
2028    E9 86 09                  JMP         L$438 
202B                          L$305:
202B    E9 75 09                  JMP         L$437 
202E                          L$306:
202E    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
2031    85 C0                     TEST        AX,AX 
2033    75 07                     JNE         L$308 
2035    85 FF                     TEST        DI,DI 
2037    75 03                     JNE         L$308 
2039                          L$307:
2039    E9 00 09                  JMP         L$434 
203C                          L$308:
203C    8E D8                     MOV         DS,AX 
203E    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
2041    24 7F                     AND         AL,0x7f 
2043    34 C0                     XOR         AL,0xc0 
2045    04 40                     ADD         AL,0x40 
2047    3C 06                     CMP         AL,0x06 
2049    75 EE                     JNE         L$307 
204B    83 C7 14                  ADD         DI,0x0014 
204E    B8 0E 00                  MOV         AX,0x000e 
2051    50                        PUSH        AX 
2052    BB AA 00                  MOV         BX,offset L$517 
2055    B9 00 00                  MOV         CX,Interface_DATA2 
2058    89 F8                     MOV         AX,DI 
205A    8C DA                     MOV         DX,DS 
205C    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2061    85 D2                     TEST        DX,DX 
2063    75 04                     JNE         L$309 
2065    85 C0                     TEST        AX,AX 
2067    74 D0                     JE          L$307 
2069                          L$309:
2069    B8 0E 00                  MOV         AX,0x000e 
206C    50                        PUSH        AX 
206D    BB AA 00                  MOV         BX,offset L$517 
2070    B9 00 00                  MOV         CX,Interface_DATA2 
2073    89 F8                     MOV         AX,DI 
2075    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
2078    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
207D    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2080    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2083    8B BF 14 02               MOV         DI,word ptr 0x214[BX] 
2087    8B 9F 16 02               MOV         BX,word ptr 0x216[BX] 
208B    83 C7 42                  ADD         DI,0x0042 
208E    89 5E E4                  MOV         word ptr -0x1c[BP],BX 
2091    89 C6                     MOV         SI,AX 
2093    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2096    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
209C    75 0C                     JNE         L$310 
209E    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
20A4    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
20AA                          L$310:
20AA    BB C5 00                  MOV         BX,offset L$518 
20AD    B9 00 00                  MOV         CX,Interface_DATA2 
20B0    89 F0                     MOV         AX,SI 
20B2    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
20B5    9A 00 00 00 00            CALL        strstr_ 
20BA    89 C1                     MOV         CX,AX 
20BC    85 D2                     TEST        DX,DX 
20BE    75 04                     JNE         L$311 
20C0    85 C0                     TEST        AX,AX 
20C2    74 64                     JE          L$318 
20C4                          L$311:
20C4    BB 3F 00                  MOV         BX,0x003f 
20C7    89 F0                     MOV         AX,SI 
20C9    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
20CC    9A 00 00 00 00            CALL        strchr_ 
20D1    85 D2                     TEST        DX,DX 
20D3    75 04                     JNE         L$312 
20D5    85 C0                     TEST        AX,AX 
20D7    74 04                     JE          L$313 
20D9                          L$312:
20D9    39 C1                     CMP         CX,AX 
20DB    73 4B                     JAE         L$318 
20DD                          L$313:
20DD    89 F3                     MOV         BX,SI 
20DF    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
20E2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20E5    8C D2                     MOV         DX,SS 
20E7    9A 00 00 00 00            CALL        strcpy_ 
20EC    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20EF    16                        PUSH        SS 
20F0    1F                        POP         DS 
20F1    EB 01                     JMP         L$315 
20F3                          L$314:
20F3    43                        INC         BX 
20F4                          L$315:
20F4    8A 07                     MOV         AL,byte ptr [BX] 
20F6    84 C0                     TEST        AL,AL 
20F8    74 09                     JE          L$316 
20FA    3C 5C                     CMP         AL,0x5c 
20FC    75 F5                     JNE         L$314 
20FE    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2101    EB F0                     JMP         L$314 
2103                          L$316:
2103    BB C9 00                  MOV         BX,offset L$519 
2106    B9 00 00                  MOV         CX,Interface_DATA2 
2109    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
210C    8C D2                     MOV         DX,SS 
210E    9A 00 00 00 00            CALL        strstr_ 
2113    85 D2                     TEST        DX,DX 
2115    75 04                     JNE         L$317 
2117    85 C0                     TEST        AX,AX 
2119    74 10                     JE          L$319 
211B                          L$317:
211B    89 C3                     MOV         BX,AX 
211D    43                        INC         BX 
211E    43                        INC         BX 
211F    89 D1                     MOV         CX,DX 
2121    9A 00 00 00 00            CALL        strcpy_ 
2126    EB DB                     JMP         L$316 
2128                          L$318:
2128    E9 54 01                  JMP         L$337 
212B                          L$319:
212B    BB CD 00                  MOV         BX,offset L$520 
212E    B9 00 00                  MOV         CX,Interface_DATA2 
2131    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2134    8C D2                     MOV         DX,SS 
2136    9A 00 00 00 00            CALL        strstr_ 
213B    89 46 F8                  MOV         word ptr -0x8[BP],AX 
213E    89 D7                     MOV         DI,DX 
2140    BB D2 00                  MOV         BX,offset L$521 
2143    B9 00 00                  MOV         CX,Interface_DATA2 
2146    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2149    8C D2                     MOV         DX,SS 
214B    9A 00 00 00 00            CALL        strstr_ 
2150    89 C6                     MOV         SI,AX 
2152    89 46 DA                  MOV         word ptr -0x26[BP],AX 
2155    85 D2                     TEST        DX,DX 
2157    75 04                     JNE         L$320 
2159    85 C0                     TEST        AX,AX 
215B    74 06                     JE          L$321 
215D                          L$320:
215D    83 C6 03                  ADD         SI,0x0003 
2160    89 76 DA                  MOV         word ptr -0x26[BP],SI 
2163                          L$321:
2163    85 FF                     TEST        DI,DI 
2165    75 06                     JNE         L$322 
2167    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
216B    74 24                     JE          L$324 
216D                          L$322:
216D    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2170    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2173    76 1C                     JBE         L$324 
2175    89 7E EA                  MOV         word ptr -0x16[BP],DI 
2178    89 C6                     MOV         SI,AX 
217A    4E                        DEC         SI 
217B    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
217E                          L$323:
217E    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2182    76 0F                     JBE         L$325 
2184    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2187    74 0A                     JE          L$325 
2189    3B 76 DA                  CMP         SI,word ptr -0x26[BP] 
218C    76 05                     JBE         L$325 
218E    4E                        DEC         SI 
218F    EB ED                     JMP         L$323 
2191                          L$324:
2191    EB 6A                     JMP         L$329 
2193                          L$325:
2193    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
2196    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2199    75 06                     JNE         L$326 
219B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
219F    77 33                     JA          L$328 
21A1                          L$326:
21A1    85 FF                     TEST        DI,DI 
21A3    75 06                     JNE         L$327 
21A5    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
21A9    74 52                     JE          L$329 
21AB                          L$327:
21AB    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
21AE    83 C3 03                  ADD         BX,0x0003 
21B1    89 F9                     MOV         CX,DI 
21B3    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
21B6    89 FA                     MOV         DX,DI 
21B8    9A 00 00 00 00            CALL        strcpy_ 
21BD    BB DB 00                  MOV         BX,offset L$523 
21C0    B9 00 00                  MOV         CX,Interface_DATA2 
21C3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21C6    8C D2                     MOV         DX,SS 
21C8    9A 00 00 00 00            CALL        strstr_ 
21CD    89 46 F8                  MOV         word ptr -0x8[BP],AX 
21D0    89 D7                     MOV         DI,DX 
21D2    EB CD                     JMP         L$326 
21D4                          L$328:
21D4    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
21D7    83 C3 03                  ADD         BX,0x0003 
21DA    89 F9                     MOV         CX,DI 
21DC    89 F0                     MOV         AX,SI 
21DE    8C DA                     MOV         DX,DS 
21E0    9A 00 00 00 00            CALL        strcpy_ 
21E5    BB D6 00                  MOV         BX,offset L$522 
21E8    B9 00 00                  MOV         CX,Interface_DATA2 
21EB    89 F0                     MOV         AX,SI 
21ED    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
21F0    9A 00 00 00 00            CALL        strstr_ 
21F5    89 46 F8                  MOV         word ptr -0x8[BP],AX 
21F8    89 D7                     MOV         DI,DX 
21FA    E9 66 FF                  JMP         L$321 
21FD                          L$329:
21FD    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2200    8C 56 EE                  MOV         word ptr -0x12[BP],SS 
2203    16                        PUSH        SS 
2204    07                        POP         ES 
2205    EB 01                     JMP         L$331 
2207                          L$330:
2207    43                        INC         BX 
2208                          L$331:
2208    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
220B    80 3F 00                  CMP         byte ptr [BX],0x00 
220E    74 4B                     JE          L$335 
2210    89 D9                     MOV         CX,BX 
2212    8C D8                     MOV         AX,DS 
2214    8C 5E D6                  MOV         word ptr -0x2a[BP],DS 
2217    8D 7E BC                  LEA         DI,-0x44[BP] 
221A    16                        PUSH        SS 
221B    1F                        POP         DS 
221C    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
221F    A5                        MOVSW       
2220    A5                        MOVSW       
2221    A4                        MOVSB       
2222    8E D8                     MOV         DS,AX 
2224    80 3F 26                  CMP         byte ptr [BX],0x26 
2227    75 DE                     JNE         L$330 
2229    31 F6                     XOR         SI,SI 
222B    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
222E    EB 0F                     JMP         L$334 
2230                          L$332:
2230    30 E4                     XOR         AH,AH 
2232    89 C2                     MOV         DX,AX 
2234                          L$333:
2234    3A 52 BC                  CMP         DL,byte ptr -0x44[BP+SI] 
2237    75 CE                     JNE         L$330 
2239    46                        INC         SI 
223A    83 FE 04                  CMP         SI,0x0004 
223D    7D 1F                     JGE         L$336 
223F                          L$334:
223F    89 CF                     MOV         DI,CX 
2241    01 F7                     ADD         DI,SI 
2243    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2246    84 C0                     TEST        AL,AL 
2248    74 BD                     JE          L$330 
224A    3C 41                     CMP         AL,0x41 
224C    72 E2                     JB          L$332 
224E    3C 5A                     CMP         AL,0x5a 
2250    77 DE                     JA          L$332 
2252    30 E4                     XOR         AH,AH 
2254    89 C2                     MOV         DX,AX 
2256    83 C2 20                  ADD         DX,0x0020 
2259    EB D9                     JMP         L$333 
225B                          L$335:
225B    E9 AD 06                  JMP         L$432 
225E                          L$336:
225E    8D 4F 05                  LEA         CX,0x5[BX] 
2261    89 C8                     MOV         AX,CX 
2263    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
2266    9A 00 00 00 00            CALL        strlen_ 
226B    40                        INC         AX 
226C    50                        PUSH        AX 
226D    8D 47 01                  LEA         AX,0x1[BX] 
2270    89 CB                     MOV         BX,CX 
2272    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
2275    89 CA                     MOV         DX,CX 
2277    9A 00 00 00 00            CALL        memmove_ 
227C    E9 7E FF                  JMP         L$329 
227F                          L$337:
227F    BB E0 00                  MOV         BX,offset L$524 
2282    B9 00 00                  MOV         CX,Interface_DATA2 
2285    89 F0                     MOV         AX,SI 
2287    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
228A    9A 00 00 00 00            CALL        strstr_ 
228F    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
2292    75 5F                     JNE         L$342 
2294    39 F0                     CMP         AX,SI 
2296    75 5B                     JNE         L$342 
2298    BB E3 00                  MOV         BX,offset L$525 
229B    B9 00 00                  MOV         CX,Interface_DATA2 
229E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
22A1    8C D2                     MOV         DX,SS 
22A3    9A 00 00 00 00            CALL        strcpy_ 
22A8    89 F3                     MOV         BX,SI 
22AA    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
22AD    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
22B0    8C D2                     MOV         DX,SS 
22B2    9A 00 00 00 00            CALL        strcpy_ 
22B7    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
22BA    16                        PUSH        SS 
22BB    1F                        POP         DS 
22BC    EB 01                     JMP         L$339 
22BE                          L$338:
22BE    43                        INC         BX 
22BF                          L$339:
22BF    8A 07                     MOV         AL,byte ptr [BX] 
22C1    84 C0                     TEST        AL,AL 
22C3    74 09                     JE          L$340 
22C5    3C 5C                     CMP         AL,0x5c 
22C7    75 F5                     JNE         L$338 
22C9    C6 07 2F                  MOV         byte ptr [BX],0x2f 
22CC    EB F0                     JMP         L$338 
22CE                          L$340:
22CE    BB C9 00                  MOV         BX,offset L$519 
22D1    B9 00 00                  MOV         CX,Interface_DATA2 
22D4    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
22D7    8C D2                     MOV         DX,SS 
22D9    9A 00 00 00 00            CALL        strstr_ 
22DE    85 D2                     TEST        DX,DX 
22E0    75 04                     JNE         L$341 
22E2    85 C0                     TEST        AX,AX 
22E4    74 10                     JE          L$343 
22E6                          L$341:
22E6    89 C3                     MOV         BX,AX 
22E8    43                        INC         BX 
22E9    43                        INC         BX 
22EA    89 D1                     MOV         CX,DX 
22EC    9A 00 00 00 00            CALL        strcpy_ 
22F1    EB DB                     JMP         L$340 
22F3                          L$342:
22F3    E9 54 01                  JMP         L$361 
22F6                          L$343:
22F6    BB CD 00                  MOV         BX,offset L$520 
22F9    B9 00 00                  MOV         CX,Interface_DATA2 
22FC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
22FF    8C D2                     MOV         DX,SS 
2301    9A 00 00 00 00            CALL        strstr_ 
2306    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2309    89 D7                     MOV         DI,DX 
230B    BB D2 00                  MOV         BX,offset L$521 
230E    B9 00 00                  MOV         CX,Interface_DATA2 
2311    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2314    8C D2                     MOV         DX,SS 
2316    9A 00 00 00 00            CALL        strstr_ 
231B    89 C1                     MOV         CX,AX 
231D    89 46 DC                  MOV         word ptr -0x24[BP],AX 
2320    85 D2                     TEST        DX,DX 
2322    75 04                     JNE         L$344 
2324    85 C0                     TEST        AX,AX 
2326    74 06                     JE          L$345 
2328                          L$344:
2328    83 C1 03                  ADD         CX,0x0003 
232B    89 4E DC                  MOV         word ptr -0x24[BP],CX 
232E                          L$345:
232E    85 FF                     TEST        DI,DI 
2330    75 06                     JNE         L$346 
2332    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
2336    74 24                     JE          L$348 
2338                          L$346:
2338    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
233B    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
233E    76 1C                     JBE         L$348 
2340    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
2343    89 C6                     MOV         SI,AX 
2345    4E                        DEC         SI 
2346    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2349                          L$347:
2349    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
234D    76 0F                     JBE         L$349 
234F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2352    74 0A                     JE          L$349 
2354    3B 76 DC                  CMP         SI,word ptr -0x24[BP] 
2357    76 05                     JBE         L$349 
2359    4E                        DEC         SI 
235A    EB ED                     JMP         L$347 
235C                          L$348:
235C    EB 6A                     JMP         L$353 
235E                          L$349:
235E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2361    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2364    75 06                     JNE         L$350 
2366    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
236A    77 33                     JA          L$352 
236C                          L$350:
236C    85 FF                     TEST        DI,DI 
236E    75 06                     JNE         L$351 
2370    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
2374    74 52                     JE          L$353 
2376                          L$351:
2376    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2379    83 C3 03                  ADD         BX,0x0003 
237C    89 F9                     MOV         CX,DI 
237E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2381    89 FA                     MOV         DX,DI 
2383    9A 00 00 00 00            CALL        strcpy_ 
2388    BB DB 00                  MOV         BX,offset L$523 
238B    B9 00 00                  MOV         CX,Interface_DATA2 
238E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2391    8C D2                     MOV         DX,SS 
2393    9A 00 00 00 00            CALL        strstr_ 
2398    89 46 FA                  MOV         word ptr -0x6[BP],AX 
239B    89 D7                     MOV         DI,DX 
239D    EB CD                     JMP         L$350 
239F                          L$352:
239F    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
23A2    83 C3 03                  ADD         BX,0x0003 
23A5    89 F9                     MOV         CX,DI 
23A7    89 F0                     MOV         AX,SI 
23A9    8C DA                     MOV         DX,DS 
23AB    9A 00 00 00 00            CALL        strcpy_ 
23B0    BB D6 00                  MOV         BX,offset L$522 
23B3    B9 00 00                  MOV         CX,Interface_DATA2 
23B6    89 F0                     MOV         AX,SI 
23B8    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
23BB    9A 00 00 00 00            CALL        strstr_ 
23C0    89 46 FA                  MOV         word ptr -0x6[BP],AX 
23C3    89 D7                     MOV         DI,DX 
23C5    E9 66 FF                  JMP         L$345 
23C8                          L$353:
23C8    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23CB    8C 56 F0                  MOV         word ptr -0x10[BP],SS 
23CE    16                        PUSH        SS 
23CF    07                        POP         ES 
23D0    EB 01                     JMP         L$355 
23D2                          L$354:
23D2    43                        INC         BX 
23D3                          L$355:
23D3    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
23D6    80 3F 00                  CMP         byte ptr [BX],0x00 
23D9    74 4B                     JE          L$359 
23DB    89 D9                     MOV         CX,BX 
23DD    8C D8                     MOV         AX,DS 
23DF    8C 5E D2                  MOV         word ptr -0x2e[BP],DS 
23E2    8D 7E C2                  LEA         DI,-0x3e[BP] 
23E5    16                        PUSH        SS 
23E6    1F                        POP         DS 
23E7    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
23EA    A5                        MOVSW       
23EB    A5                        MOVSW       
23EC    A4                        MOVSB       
23ED    8E D8                     MOV         DS,AX 
23EF    80 3F 26                  CMP         byte ptr [BX],0x26 
23F2    75 DE                     JNE         L$354 
23F4    31 F6                     XOR         SI,SI 
23F6    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
23F9    EB 0F                     JMP         L$358 
23FB                          L$356:
23FB    30 E4                     XOR         AH,AH 
23FD    89 C2                     MOV         DX,AX 
23FF                          L$357:
23FF    3A 52 C2                  CMP         DL,byte ptr -0x3e[BP+SI] 
2402    75 CE                     JNE         L$354 
2404    46                        INC         SI 
2405    83 FE 04                  CMP         SI,0x0004 
2408    7D 1F                     JGE         L$360 
240A                          L$358:
240A    89 CF                     MOV         DI,CX 
240C    01 F7                     ADD         DI,SI 
240E    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2411    84 C0                     TEST        AL,AL 
2413    74 BD                     JE          L$354 
2415    3C 41                     CMP         AL,0x41 
2417    72 E2                     JB          L$356 
2419    3C 5A                     CMP         AL,0x5a 
241B    77 DE                     JA          L$356 
241D    30 E4                     XOR         AH,AH 
241F    89 C2                     MOV         DX,AX 
2421    83 C2 20                  ADD         DX,0x0020 
2424    EB D9                     JMP         L$357 
2426                          L$359:
2426    E9 E2 04                  JMP         L$432 
2429                          L$360:
2429    8D 4F 05                  LEA         CX,0x5[BX] 
242C    89 C8                     MOV         AX,CX 
242E    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
2431    9A 00 00 00 00            CALL        strlen_ 
2436    40                        INC         AX 
2437    50                        PUSH        AX 
2438    8D 47 01                  LEA         AX,0x1[BX] 
243B    89 CB                     MOV         BX,CX 
243D    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
2440    89 CA                     MOV         DX,CX 
2442    9A 00 00 00 00            CALL        memmove_ 
2447    E9 7E FF                  JMP         L$353 
244A                          L$361:
244A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
244D    80 3C 23                  CMP         byte ptr [SI],0x23 
2450    75 5B                     JNE         L$366 
2452    89 FB                     MOV         BX,DI 
2454    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
2457    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
245A    8C D2                     MOV         DX,SS 
245C    9A 00 00 00 00            CALL        strcpy_ 
2461    BB 23 00                  MOV         BX,0x0023 
2464    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2467    8C D2                     MOV         DX,SS 
2469    9A 00 00 00 00            CALL        strchr_ 
246E    89 C3                     MOV         BX,AX 
2470    85 D2                     TEST        DX,DX 
2472    75 04                     JNE         L$362 
2474    85 C0                     TEST        AX,AX 
2476    74 05                     JE          L$363 
2478                          L$362:
2478    8E DA                     MOV         DS,DX 
247A    C6 07 00                  MOV         byte ptr [BX],0x00 
247D                          L$363:
247D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2480    8C D2                     MOV         DX,SS 
2482    9A 00 00 00 00            CALL        strlen_ 
2487    8C D2                     MOV         DX,SS 
2489    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
248C    89 F3                     MOV         BX,SI 
248E    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2491    9A 00 00 00 00            CALL        strcpy_ 
2496    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2499    16                        PUSH        SS 
249A    1F                        POP         DS 
249B    EB 01                     JMP         L$365 
249D                          L$364:
249D    43                        INC         BX 
249E                          L$365:
249E    8A 07                     MOV         AL,byte ptr [BX] 
24A0    84 C0                     TEST        AL,AL 
24A2    74 0C                     JE          L$367 
24A4    3C 5C                     CMP         AL,0x5c 
24A6    75 F5                     JNE         L$364 
24A8    C6 07 2F                  MOV         byte ptr [BX],0x2f 
24AB    EB F0                     JMP         L$364 
24AD                          L$366:
24AD    E9 79 01                  JMP         L$387 
24B0                          L$367:
24B0    BB C9 00                  MOV         BX,offset L$519 
24B3    B9 00 00                  MOV         CX,Interface_DATA2 
24B6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24B9    8C D2                     MOV         DX,SS 
24BB    9A 00 00 00 00            CALL        strstr_ 
24C0    85 D2                     TEST        DX,DX 
24C2    75 04                     JNE         L$368 
24C4    85 C0                     TEST        AX,AX 
24C6    74 0D                     JE          L$369 
24C8                          L$368:
24C8    89 C3                     MOV         BX,AX 
24CA    43                        INC         BX 
24CB    43                        INC         BX 
24CC    89 D1                     MOV         CX,DX 
24CE    9A 00 00 00 00            CALL        strcpy_ 
24D3    EB DB                     JMP         L$367 
24D5                          L$369:
24D5    BB CD 00                  MOV         BX,offset L$520 
24D8    B9 00 00                  MOV         CX,Interface_DATA2 
24DB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24DE    8C D2                     MOV         DX,SS 
24E0    9A 00 00 00 00            CALL        strstr_ 
24E5    89 46 D0                  MOV         word ptr -0x30[BP],AX 
24E8    89 D7                     MOV         DI,DX 
24EA    BB D2 00                  MOV         BX,offset L$521 
24ED    B9 00 00                  MOV         CX,Interface_DATA2 
24F0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24F3    8C D2                     MOV         DX,SS 
24F5    9A 00 00 00 00            CALL        strstr_ 
24FA    89 C1                     MOV         CX,AX 
24FC    89 46 DE                  MOV         word ptr -0x22[BP],AX 
24FF    85 D2                     TEST        DX,DX 
2501    75 04                     JNE         L$370 
2503    85 C0                     TEST        AX,AX 
2505    74 06                     JE          L$371 
2507                          L$370:
2507    83 C1 03                  ADD         CX,0x0003 
250A    89 4E DE                  MOV         word ptr -0x22[BP],CX 
250D                          L$371:
250D    85 FF                     TEST        DI,DI 
250F    75 06                     JNE         L$372 
2511    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
2515    74 24                     JE          L$374 
2517                          L$372:
2517    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
251A    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
251D    76 1C                     JBE         L$374 
251F    89 7E E0                  MOV         word ptr -0x20[BP],DI 
2522    89 C6                     MOV         SI,AX 
2524    4E                        DEC         SI 
2525    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
2528                          L$373:
2528    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
252C    76 0F                     JBE         L$375 
252E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2531    74 0A                     JE          L$375 
2533    3B 76 DE                  CMP         SI,word ptr -0x22[BP] 
2536    76 05                     JBE         L$375 
2538    4E                        DEC         SI 
2539    EB ED                     JMP         L$373 
253B                          L$374:
253B    EB 6A                     JMP         L$379 
253D                          L$375:
253D    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
2540    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2543    75 06                     JNE         L$376 
2545    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2549    77 33                     JA          L$378 
254B                          L$376:
254B    85 FF                     TEST        DI,DI 
254D    75 06                     JNE         L$377 
254F    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
2553    74 52                     JE          L$379 
2555                          L$377:
2555    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
2558    83 C3 03                  ADD         BX,0x0003 
255B    89 F9                     MOV         CX,DI 
255D    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
2560    89 FA                     MOV         DX,DI 
2562    9A 00 00 00 00            CALL        strcpy_ 
2567    BB DB 00                  MOV         BX,offset L$523 
256A    B9 00 00                  MOV         CX,Interface_DATA2 
256D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2570    8C D2                     MOV         DX,SS 
2572    9A 00 00 00 00            CALL        strstr_ 
2577    89 46 D0                  MOV         word ptr -0x30[BP],AX 
257A    89 D7                     MOV         DI,DX 
257C    EB CD                     JMP         L$376 
257E                          L$378:
257E    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
2581    83 C3 03                  ADD         BX,0x0003 
2584    89 F9                     MOV         CX,DI 
2586    89 F0                     MOV         AX,SI 
2588    8C DA                     MOV         DX,DS 
258A    9A 00 00 00 00            CALL        strcpy_ 
258F    BB D6 00                  MOV         BX,offset L$522 
2592    B9 00 00                  MOV         CX,Interface_DATA2 
2595    89 F0                     MOV         AX,SI 
2597    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
259A    9A 00 00 00 00            CALL        strstr_ 
259F    89 46 D0                  MOV         word ptr -0x30[BP],AX 
25A2    89 D7                     MOV         DI,DX 
25A4    E9 66 FF                  JMP         L$371 
25A7                          L$379:
25A7    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25AA    8C 56 F2                  MOV         word ptr -0xe[BP],SS 
25AD    16                        PUSH        SS 
25AE    07                        POP         ES 
25AF    EB 01                     JMP         L$381 
25B1                          L$380:
25B1    43                        INC         BX 
25B2                          L$381:
25B2    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
25B5    80 3F 00                  CMP         byte ptr [BX],0x00 
25B8    74 4B                     JE          L$385 
25BA    89 D9                     MOV         CX,BX 
25BC    8C D8                     MOV         AX,DS 
25BE    8C 5E D8                  MOV         word ptr -0x28[BP],DS 
25C1    8D 7E B6                  LEA         DI,-0x4a[BP] 
25C4    16                        PUSH        SS 
25C5    1F                        POP         DS 
25C6    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
25C9    A5                        MOVSW       
25CA    A5                        MOVSW       
25CB    A4                        MOVSB       
25CC    8E D8                     MOV         DS,AX 
25CE    80 3F 26                  CMP         byte ptr [BX],0x26 
25D1    75 DE                     JNE         L$380 
25D3    31 F6                     XOR         SI,SI 
25D5    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
25D8    EB 0F                     JMP         L$384 
25DA                          L$382:
25DA    30 E4                     XOR         AH,AH 
25DC    89 C2                     MOV         DX,AX 
25DE                          L$383:
25DE    3A 52 B6                  CMP         DL,byte ptr -0x4a[BP+SI] 
25E1    75 CE                     JNE         L$380 
25E3    46                        INC         SI 
25E4    83 FE 04                  CMP         SI,0x0004 
25E7    7D 1F                     JGE         L$386 
25E9                          L$384:
25E9    89 CF                     MOV         DI,CX 
25EB    01 F7                     ADD         DI,SI 
25ED    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
25F0    84 C0                     TEST        AL,AL 
25F2    74 BD                     JE          L$380 
25F4    3C 41                     CMP         AL,0x41 
25F6    72 E2                     JB          L$382 
25F8    3C 5A                     CMP         AL,0x5a 
25FA    77 DE                     JA          L$382 
25FC    30 E4                     XOR         AH,AH 
25FE    89 C2                     MOV         DX,AX 
2600    83 C2 20                  ADD         DX,0x0020 
2603    EB D9                     JMP         L$383 
2605                          L$385:
2605    E9 03 03                  JMP         L$432 
2608                          L$386:
2608    8D 4F 05                  LEA         CX,0x5[BX] 
260B    89 C8                     MOV         AX,CX 
260D    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2610    9A 00 00 00 00            CALL        strlen_ 
2615    40                        INC         AX 
2616    50                        PUSH        AX 
2617    8D 47 01                  LEA         AX,0x1[BX] 
261A    89 CB                     MOV         BX,CX 
261C    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
261F    89 CA                     MOV         DX,CX 
2621    9A 00 00 00 00            CALL        memmove_ 
2626    E9 7E FF                  JMP         L$379 
2629                          L$387:
2629    BB 3F 00                  MOV         BX,0x003f 
262C    89 F8                     MOV         AX,DI 
262E    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2631    9A 00 00 00 00            CALL        strchr_ 
2636    89 C1                     MOV         CX,AX 
2638    85 D2                     TEST        DX,DX 
263A    75 04                     JNE         L$388 
263C    85 C0                     TEST        AX,AX 
263E    74 3C                     JE          L$392 
2640                          L$388:
2640    BB 2F 00                  MOV         BX,0x002f 
2643    89 F8                     MOV         AX,DI 
2645    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2648    9A 00 00 00 00            CALL        strchr_ 
264D                          L$389:
264D    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2650    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2653    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
2657    75 06                     JNE         L$390 
2659    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
265D    74 3D                     JE          L$394 
265F                          L$390:
265F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2662    40                        INC         AX 
2663    BB 2F 00                  MOV         BX,0x002f 
2666    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
2669    9A 00 00 00 00            CALL        strchr_ 
266E    85 D2                     TEST        DX,DX 
2670    75 04                     JNE         L$391 
2672    85 C0                     TEST        AX,AX 
2674    74 5E                     JE          L$397 
2676                          L$391:
2676    39 C8                     CMP         AX,CX 
2678    73 5A                     JAE         L$397 
267A    EB D1                     JMP         L$389 
267C                          L$392:
267C    BB E9 00                  MOV         BX,offset L$526 
267F    B9 00 00                  MOV         CX,Interface_DATA2 
2682    89 F8                     MOV         AX,DI 
2684    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2687    9A 00 00 00 00            CALL        strstr_ 
268C    85 D2                     TEST        DX,DX 
268E    75 04                     JNE         L$393 
2690    85 C0                     TEST        AX,AX 
2692    74 0A                     JE          L$395 
2694                          L$393:
2694    05 03 00                  ADD         AX,0x0003 
2697    BB 2F 00                  MOV         BX,0x002f 
269A    EB 0A                     JMP         L$396 
269C                          L$394:
269C    EB 36                     JMP         L$397 
269E                          L$395:
269E    BB 2F 00                  MOV         BX,0x002f 
26A1    89 F8                     MOV         AX,DI 
26A3    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
26A6                          L$396:
26A6    9A 00 00 00 00            CALL        strrchr_ 
26AB    89 46 FC                  MOV         word ptr -0x4[BP],AX 
26AE    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
26B1    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
26B5    75 1D                     JNE         L$397 
26B7    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
26BB    75 17                     JNE         L$397 
26BD    89 F8                     MOV         AX,DI 
26BF    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
26C2    9A 00 00 00 00            CALL        strlen_ 
26C7    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
26CA    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
26CD    89 FA                     MOV         DX,DI 
26CF    01 C2                     ADD         DX,AX 
26D1    89 56 FC                  MOV         word ptr -0x4[BP],DX 
26D4                          L$397:
26D4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
26D7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
26DA    75 3C                     JNE         L$402 
26DC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
26DF                          L$398:
26DF    80 3C 2F                  CMP         byte ptr [SI],0x2f 
26E2    75 03                     JNE         L$399 
26E4    46                        INC         SI 
26E5    EB F8                     JMP         L$398 
26E7                          L$399:
26E7    BB ED 00                  MOV         BX,offset L$527 
26EA    B9 00 00                  MOV         CX,Interface_DATA2 
26ED    89 F8                     MOV         AX,DI 
26EF    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
26F2    9A 00 00 00 00            CALL        strstr_ 
26F7    85 D2                     TEST        DX,DX 
26F9    75 04                     JNE         L$400 
26FB    85 C0                     TEST        AX,AX 
26FD    74 19                     JE          L$402 
26FF                          L$400:
26FF    05 03 00                  ADD         AX,0x0003 
2702    BB 2F 00                  MOV         BX,0x002f 
2705    9A 00 00 00 00            CALL        strchr_ 
270A    85 D2                     TEST        DX,DX 
270C    75 04                     JNE         L$401 
270E    85 C0                     TEST        AX,AX 
2710    74 06                     JE          L$402 
2712                          L$401:
2712    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2715    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2718                          L$402:
2718    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
271C    75 06                     JNE         L$403 
271E    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
2722    74 3C                     JE          L$408 
2724                          L$403:
2724    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2727    16                        PUSH        SS 
2728    1F                        POP         DS 
2729    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
272C    8E C1                     MOV         ES,CX 
272E    EB 08                     JMP         L$405 
2730                          L$404:
2730    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
2733    88 17                     MOV         byte ptr [BX],DL 
2735    89 C3                     MOV         BX,AX 
2737    47                        INC         DI 
2738                          L$405:
2738    8D 47 01                  LEA         AX,0x1[BX] 
273B    3B 4E E6                  CMP         CX,word ptr -0x1a[BP] 
273E    75 F0                     JNE         L$404 
2740    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
2743    75 EB                     JNE         L$404 
2745    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2748    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
274B    89 C3                     MOV         BX,AX 
274D    8E C2                     MOV         ES,DX 
274F    EB 04                     JMP         L$407 
2751                          L$406:
2751    88 07                     MOV         byte ptr [BX],AL 
2753    43                        INC         BX 
2754    46                        INC         SI 
2755                          L$407:
2755    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
2758    84 C0                     TEST        AL,AL 
275A    75 F5                     JNE         L$406 
275C    88 07                     MOV         byte ptr [BX],AL 
275E    EB 1F                     JMP         L$409 
2760                          L$408:
2760    BB F1 00                  MOV         BX,offset L$528 
2763    B9 00 00                  MOV         CX,Interface_DATA2 
2766    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2769    8C D2                     MOV         DX,SS 
276B    9A 00 00 00 00            CALL        strcpy_ 
2770    89 F3                     MOV         BX,SI 
2772    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2775    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
2778    8C D2                     MOV         DX,SS 
277A    9A 00 00 00 00            CALL        strcpy_ 
277F                          L$409:
277F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2782    16                        PUSH        SS 
2783    1F                        POP         DS 
2784    EB 01                     JMP         L$411 
2786                          L$410:
2786    43                        INC         BX 
2787                          L$411:
2787    8A 07                     MOV         AL,byte ptr [BX] 
2789    84 C0                     TEST        AL,AL 
278B    74 09                     JE          L$412 
278D    3C 5C                     CMP         AL,0x5c 
278F    75 F5                     JNE         L$410 
2791    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2794    EB F0                     JMP         L$410 
2796                          L$412:
2796    BB C9 00                  MOV         BX,offset L$519 
2799    B9 00 00                  MOV         CX,Interface_DATA2 
279C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
279F    8C D2                     MOV         DX,SS 
27A1    9A 00 00 00 00            CALL        strstr_ 
27A6    85 D2                     TEST        DX,DX 
27A8    75 04                     JNE         L$413 
27AA    85 C0                     TEST        AX,AX 
27AC    74 0D                     JE          L$414 
27AE                          L$413:
27AE    89 C3                     MOV         BX,AX 
27B0    43                        INC         BX 
27B1    43                        INC         BX 
27B2    89 D1                     MOV         CX,DX 
27B4    9A 00 00 00 00            CALL        strcpy_ 
27B9    EB DB                     JMP         L$412 
27BB                          L$414:
27BB    BB CD 00                  MOV         BX,offset L$520 
27BE    B9 00 00                  MOV         CX,Interface_DATA2 
27C1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27C4    8C D2                     MOV         DX,SS 
27C6    9A 00 00 00 00            CALL        strstr_ 
27CB    89 46 F6                  MOV         word ptr -0xa[BP],AX 
27CE    89 D7                     MOV         DI,DX 
27D0    BB D2 00                  MOV         BX,offset L$521 
27D3    B9 00 00                  MOV         CX,Interface_DATA2 
27D6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27D9    8C D2                     MOV         DX,SS 
27DB    9A 00 00 00 00            CALL        strstr_ 
27E0    89 C1                     MOV         CX,AX 
27E2    89 46 CE                  MOV         word ptr -0x32[BP],AX 
27E5    85 D2                     TEST        DX,DX 
27E7    75 04                     JNE         L$415 
27E9    85 C0                     TEST        AX,AX 
27EB    74 06                     JE          L$416 
27ED                          L$415:
27ED    83 C1 03                  ADD         CX,0x0003 
27F0    89 4E CE                  MOV         word ptr -0x32[BP],CX 
27F3                          L$416:
27F3    85 FF                     TEST        DI,DI 
27F5    75 06                     JNE         L$417 
27F7    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
27FB    74 24                     JE          L$419 
27FD                          L$417:
27FD    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2800    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2803    76 1C                     JBE         L$419 
2805    89 7E E8                  MOV         word ptr -0x18[BP],DI 
2808    89 C6                     MOV         SI,AX 
280A    4E                        DEC         SI 
280B    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
280E                          L$418:
280E    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2812    76 0F                     JBE         L$420 
2814    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2817    74 0A                     JE          L$420 
2819    3B 76 CE                  CMP         SI,word ptr -0x32[BP] 
281C    76 05                     JBE         L$420 
281E    4E                        DEC         SI 
281F    EB ED                     JMP         L$418 
2821                          L$419:
2821    EB 6A                     JMP         L$424 
2823                          L$420:
2823    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
2826    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2829    75 06                     JNE         L$421 
282B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
282F    77 33                     JA          L$423 
2831                          L$421:
2831    85 FF                     TEST        DI,DI 
2833    75 06                     JNE         L$422 
2835    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
2839    74 52                     JE          L$424 
283B                          L$422:
283B    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
283E    83 C3 03                  ADD         BX,0x0003 
2841    89 F9                     MOV         CX,DI 
2843    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2846    89 FA                     MOV         DX,DI 
2848    9A 00 00 00 00            CALL        strcpy_ 
284D    BB DB 00                  MOV         BX,offset L$523 
2850    B9 00 00                  MOV         CX,Interface_DATA2 
2853    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2856    8C D2                     MOV         DX,SS 
2858    9A 00 00 00 00            CALL        strstr_ 
285D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2860    89 D7                     MOV         DI,DX 
2862    EB CD                     JMP         L$421 
2864                          L$423:
2864    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
2867    83 C3 03                  ADD         BX,0x0003 
286A    89 F9                     MOV         CX,DI 
286C    89 F0                     MOV         AX,SI 
286E    8C DA                     MOV         DX,DS 
2870    9A 00 00 00 00            CALL        strcpy_ 
2875    BB D6 00                  MOV         BX,offset L$522 
2878    B9 00 00                  MOV         CX,Interface_DATA2 
287B    89 F0                     MOV         AX,SI 
287D    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
2880    9A 00 00 00 00            CALL        strstr_ 
2885    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2888    89 D7                     MOV         DI,DX 
288A    E9 66 FF                  JMP         L$416 
288D                          L$424:
288D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2890    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
2893    16                        PUSH        SS 
2894    07                        POP         ES 
2895    EB 01                     JMP         L$426 
2897                          L$425:
2897    43                        INC         BX 
2898                          L$426:
2898    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
289B    80 3F 00                  CMP         byte ptr [BX],0x00 
289E    74 49                     JE          L$430 
28A0    89 5E D4                  MOV         word ptr -0x2c[BP],BX 
28A3    8C D9                     MOV         CX,DS 
28A5    8D 7E C8                  LEA         DI,-0x38[BP] 
28A8    16                        PUSH        SS 
28A9    1F                        POP         DS 
28AA    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
28AD    A5                        MOVSW       
28AE    A5                        MOVSW       
28AF    A4                        MOVSB       
28B0    8E D9                     MOV         DS,CX 
28B2    80 3F 26                  CMP         byte ptr [BX],0x26 
28B5    75 E0                     JNE         L$425 
28B7    31 F6                     XOR         SI,SI 
28B9    8E D9                     MOV         DS,CX 
28BB    EB 0F                     JMP         L$429 
28BD                          L$427:
28BD    30 E4                     XOR         AH,AH 
28BF    89 C2                     MOV         DX,AX 
28C1                          L$428:
28C1    3A 52 C8                  CMP         DL,byte ptr -0x38[BP+SI] 
28C4    75 D1                     JNE         L$425 
28C6    46                        INC         SI 
28C7    83 FE 04                  CMP         SI,0x0004 
28CA    7D 1F                     JGE         L$431 
28CC                          L$429:
28CC    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
28CF    01 F7                     ADD         DI,SI 
28D1    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
28D4    84 C0                     TEST        AL,AL 
28D6    74 BF                     JE          L$425 
28D8    3C 41                     CMP         AL,0x41 
28DA    72 E1                     JB          L$427 
28DC    3C 5A                     CMP         AL,0x5a 
28DE    77 DD                     JA          L$427 
28E0    30 E4                     XOR         AH,AH 
28E2    89 C2                     MOV         DX,AX 
28E4    83 C2 20                  ADD         DX,0x0020 
28E7    EB D8                     JMP         L$428 
28E9                          L$430:
28E9    EB 20                     JMP         L$432 
28EB                          L$431:
28EB    8D 4F 05                  LEA         CX,0x5[BX] 
28EE    89 C8                     MOV         AX,CX 
28F0    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
28F3    9A 00 00 00 00            CALL        strlen_ 
28F8    40                        INC         AX 
28F9    50                        PUSH        AX 
28FA    8D 47 01                  LEA         AX,0x1[BX] 
28FD    89 CB                     MOV         BX,CX 
28FF    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
2902    89 CA                     MOV         DX,CX 
2904    9A 00 00 00 00            CALL        memmove_ 
2909    EB 82                     JMP         L$424 
290B                          L$432:
290B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
290E    8C D2                     MOV         DX,SS 
2910    52                        PUSH        DX 
2911    53                        PUSH        BX 
2912    B8 00 00                  MOV         AX,Interface_DATA2 
2915    50                        PUSH        AX 
2916    B8 2B 02                  MOV         AX,offset L$550 
2919    50                        PUSH        AX 
291A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
291F    83 C4 08                  ADD         SP,0x0008 
2922    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2925    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
2928    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
292C    8B B4 16 02               MOV         SI,word ptr 0x216[SI] 
2930    89 D1                     MOV         CX,DX 
2932    89 F2                     MOV         DX,SI 
2934                          L$433:
2934    9A 00 00 00 00            CALL        void far App::DownloadURL( char const far * ) 
2939    E9 45 F4                  JMP         L$281 
293C                          L$434:
293C    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
293F    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2942    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
2946    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
2949    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
294D    80 7F 42 00               CMP         byte ptr 0x42[BX],0x00 
2951    74 2B                     JE          L$435 
2953    83 C3 42                  ADD         BX,0x0042 
2956    1E                        PUSH        DS 
2957    53                        PUSH        BX 
2958    B8 00 00                  MOV         AX,Interface_DATA2 
295B    50                        PUSH        AX 
295C    B8 44 02                  MOV         AX,offset L$551 
295F    50                        PUSH        AX 
2960    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2965    83 C4 08                  ADD         SP,0x0008 
2968    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
296B    89 F3                     MOV         BX,SI 
296D    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
2971    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
2975    89 C3                     MOV         BX,AX 
2977    83 C3 42                  ADD         BX,0x0042 
297A    89 D1                     MOV         CX,DX 
297C    EB B6                     JMP         L$433 
297E                          L$435:
297E    B8 00 00                  MOV         AX,Interface_DATA2 
2981    50                        PUSH        AX 
2982    B8 60 02                  MOV         AX,offset L$552 
2985    50                        PUSH        AX 
2986    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
298B    83 C4 04                  ADD         SP,0x0004 
298E    31 C0                     XOR         AX,AX 
2990    50                        PUSH        AX 
2991    BB 8B 02                  MOV         BX,offset L$553 
2994    B9 00 00                  MOV         CX,Interface_DATA2 
2997    89 F0                     MOV         AX,SI 
2999                          L$436:
2999    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
299C    0E                        PUSH        CS 
299D    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
29A0    E9 DE F3                  JMP         L$281 
29A3                          L$437:
29A3    31 C0                     XOR         AX,AX 
29A5    50                        PUSH        AX 
29A6    BB A7 02                  MOV         BX,offset L$554 
29A9    B9 00 00                  MOV         CX,Interface_DATA2 
29AC    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
29AF    EB E8                     JMP         L$436 
29B1                          L$438:
29B1    85 F6                     TEST        SI,SI 
29B3    75 03                     JNE         L$439 
29B5    E9 44 F6                  JMP         L$302 
29B8                          L$439:
29B8    E9 C6 F3                  JMP         L$281 

Routine Size: 2606 bytes,    Routine Base: Interface_TEXT + 1F8D

29BB                          bool far AppInterface::IsOverNode( Node far *, int, int ):
29BB    56                        PUSH        SI 
29BC    57                        PUSH        DI 
29BD    55                        PUSH        BP 
29BE    89 E5                     MOV         BP,SP 
29C0    50                        PUSH        AX 
29C1    50                        PUSH        AX 
29C2    89 C6                     MOV         SI,AX 
29C4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
29C7    89 DF                     MOV         DI,BX 
29C9    89 4E FC                  MOV         word ptr -0x4[BP],CX 
29CC    85 C9                     TEST        CX,CX 
29CE    75 04                     JNE         L$440 
29D0    85 DB                     TEST        BX,BX 
29D2    74 23                     JE          L$443 
29D4                          L$440:
29D4    0E                        PUSH        CS 
29D5    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
29D8    84 C0                     TEST        AL,AL 
29DA    74 1D                     JE          L$444 
29DC    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
29DF    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
29E2    89 F8                     MOV         AX,DI 
29E4    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
29E7    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
29EC    84 C0                     TEST        AL,AL 
29EE    75 03                     JNE         L$442 
29F0                          L$441:
29F0    E9 FC EE                  JMP         L$268 
29F3                          L$442:
29F3    B0 01                     MOV         AL,0x01 
29F5    EB F9                     JMP         L$441 
29F7                          L$443:
29F7    EB 59                     JMP         L$445 
29F9                          L$444:
29F9    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
29FC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
29FF    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2A03    7C 4D                     JL          L$445 
2A05    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
2A08    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2A0C    7C 44                     JL          L$445 
2A0E    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2A12    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2A16    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
2A19    7E 37                     JLE         L$445 
2A1B    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2A1F    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2A23    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
2A26    7E 2A                     JLE         L$445 
2A28    8D 5E 0C                  LEA         BX,0xc[BP] 
2A2B    16                        PUSH        SS 
2A2C    53                        PUSH        BX 
2A2D    8C D1                     MOV         CX,SS 
2A2F    8D 5E 0A                  LEA         BX,0xa[BP] 
2A32    89 F0                     MOV         AX,SI 
2A34    8C DA                     MOV         DX,DS 
2A36    0E                        PUSH        CS 
2A37    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2A3A    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2A3D    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2A40    89 F8                     MOV         AX,DI 
2A42    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2A45    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2A4A    84 C0                     TEST        AL,AL 
2A4C    74 A2                     JE          L$441 
2A4E    B0 01                     MOV         AL,0x01 
2A50    EB 9E                     JMP         L$441 
2A52                          L$445:
2A52    30 C0                     XOR         AL,AL 
2A54    EB 9A                     JMP         L$441 

Routine Size: 155 bytes,    Routine Base: Interface_TEXT + 29BB

2A56                          Node far * far AppInterface::PickNode( int, int ):
2A56    56                        PUSH        SI 
2A57    57                        PUSH        DI 
2A58    55                        PUSH        BP 
2A59    89 E5                     MOV         BP,SP 
2A5B    83 EC 0A                  SUB         SP,0x000a 
2A5E    89 C6                     MOV         SI,AX 
2A60    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2A63    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2A66    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2A69    8E DA                     MOV         DS,DX 
2A6B    C4 8C 50 02               LES         CX,dword ptr 0x250[SI] 
2A6F    89 CB                     MOV         BX,CX 
2A71    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
2A75    24 7F                     AND         AL,0x7f 
2A77    34 C0                     XOR         AL,0xc0 
2A79    04 40                     ADD         AL,0x40 
2A7B    98                        CBW         
2A7C    89 C3                     MOV         BX,AX 
2A7E    D1 E3                     SHL         BX,0x01 
2A80    D1 E3                     SHL         BX,0x01 
2A82    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2A87    8B 1D                     MOV         BX,word ptr [DI] 
2A89    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2A8C    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2A8F    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2A92    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2A95    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2A98    89 CB                     MOV         BX,CX 
2A9A    8C C1                     MOV         CX,ES 
2A9C    89 F8                     MOV         AX,DI 
2A9E    8C DA                     MOV         DX,DS 
2AA0    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2AA3    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
2AA6    FF 5D 14                  CALL        dword ptr 0x14[DI] 
2AA9    89 D3                     MOV         BX,DX 
2AAB    85 D2                     TEST        DX,DX 
2AAD    74 03                     JE          L$447 
2AAF                          L$446:
2AAF    E9 A3 00                  JMP         L$451 
2AB2                          L$447:
2AB2    85 C0                     TEST        AX,AX 
2AB4    75 F9                     JNE         L$446 
2AB6    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2AB9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2ABC    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2AC0    7D 03                     JGE         L$449 
2AC2                          L$448:
2AC2    E9 8C 00                  JMP         L$450 
2AC5                          L$449:
2AC5    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2AC8    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2ACC    7C F4                     JL          L$448 
2ACE    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2AD2    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2AD6    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
2AD9    7E E7                     JLE         L$448 
2ADB    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2ADF    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2AE3    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
2AE6    7E 69                     JLE         L$450 
2AE8    8D 5E F6                  LEA         BX,-0xa[BP] 
2AEB    16                        PUSH        SS 
2AEC    53                        PUSH        BX 
2AED    8C D1                     MOV         CX,SS 
2AEF    8D 5E FA                  LEA         BX,-0x6[BP] 
2AF2    89 F0                     MOV         AX,SI 
2AF4    8C DA                     MOV         DX,DS 
2AF6    0E                        PUSH        CS 
2AF7    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2AFA    9A 00 00 00 00            CALL        Node far * far SelectNode::GetActiveDropDownNode() 
2AFF    89 D3                     MOV         BX,DX 
2B01    85 D2                     TEST        DX,DX 
2B03    75 50                     JNE         L$451 
2B05    85 C0                     TEST        AX,AX 
2B07    75 4C                     JNE         L$451 
2B09    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2B0C    C4 9C 14 02               LES         BX,dword ptr 0x214[SI] 
2B10    26 C4 BF 5A 02            LES         DI,dword ptr ES:0x25a[BX] 
2B15    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
2B19    24 7F                     AND         AL,0x7f 
2B1B    34 C0                     XOR         AL,0xc0 
2B1D    04 40                     ADD         AL,0x40 
2B1F    98                        CBW         
2B20    89 C3                     MOV         BX,AX 
2B22    D1 E3                     SHL         BX,0x01 
2B24    D1 E3                     SHL         BX,0x01 
2B26    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2B2B    8B 1C                     MOV         BX,word ptr [SI] 
2B2D    89 5E F8                  MOV         word ptr -0x8[BP],BX 
2B30    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2B33    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2B36    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2B39    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2B3C    89 FB                     MOV         BX,DI 
2B3E    8C C1                     MOV         CX,ES 
2B40    89 F0                     MOV         AX,SI 
2B42    8C DA                     MOV         DX,DS 
2B44    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2B47    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
2B4A    FF 5C 14                  CALL        dword ptr 0x14[SI] 
2B4D    89 D3                     MOV         BX,DX 
2B4F    EB 04                     JMP         L$451 
2B51                          L$450:
2B51    31 C0                     XOR         AX,AX 
2B53    31 DB                     XOR         BX,BX 
2B55                          L$451:
2B55    89 DA                     MOV         DX,BX 
2B57    E9 AB 01                  JMP         L$461 

Routine Size: 260 bytes,    Routine Base: Interface_TEXT + 2A56

2B5A                          void far AppInterface::TransformScreenToPage( int far &, int far & ):
2B5A    56                        PUSH        SI 
2B5B    57                        PUSH        DI 
2B5C    55                        PUSH        BP 
2B5D    89 E5                     MOV         BP,SP 
2B5F    89 C6                     MOV         SI,AX 
2B61    8E DA                     MOV         DS,DX 
2B63    8E C1                     MOV         ES,CX 
2B65    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2B68    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2B6C    2B 84 68 02               SUB         AX,word ptr 0x268[SI] 
2B70    26 29 07                  SUB         word ptr ES:[BX],AX 
2B73    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2B77    2B 84 6A 02               SUB         AX,word ptr 0x26a[SI] 
2B7B    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2B7E    29 05                     SUB         word ptr [DI],AX 
2B80    E9 6E ED                  JMP         L$269 

Routine Size: 41 bytes,    Routine Base: Interface_TEXT + 2B5A

2B83                          void far AppInterface::HandleClick( int, int ):
2B83    56                        PUSH        SI 
2B84    57                        PUSH        DI 
2B85    55                        PUSH        BP 
2B86    89 E5                     MOV         BP,SP 
2B88    83 EC 16                  SUB         SP,0x0016 
2B8B    89 C6                     MOV         SI,AX 
2B8D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2B90    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2B93    89 4E F8                  MOV         word ptr -0x8[BP],CX 
2B96    8E DA                     MOV         DS,DX 
2B98    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2B9C    8B 84 1E 02               MOV         AX,word ptr 0x21e[SI] 
2BA0    85 C0                     TEST        AX,AX 
2BA2    75 07                     JNE         L$452 
2BA4    85 DB                     TEST        BX,BX 
2BA6    75 03                     JNE         L$452 
2BA8    E9 88 00                  JMP         L$454 
2BAB                          L$452:
2BAB    89 C1                     MOV         CX,AX 
2BAD    89 F0                     MOV         AX,SI 
2BAF    0E                        PUSH        CS 
2BB0    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2BB3    84 C0                     TEST        AL,AL 
2BB5    75 13                     JNE         L$453 
2BB7    8D 5E F8                  LEA         BX,-0x8[BP] 
2BBA    16                        PUSH        SS 
2BBB    53                        PUSH        BX 
2BBC    8C D1                     MOV         CX,SS 
2BBE    8D 5E F6                  LEA         BX,-0xa[BP] 
2BC1    89 F0                     MOV         AX,SI 
2BC3    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2BC6    0E                        PUSH        CS 
2BC7    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2BCA                          L$453:
2BCA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2BCD    C5 9C 1C 02               LDS         BX,dword ptr 0x21c[SI] 
2BD1    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2BD4    24 7F                     AND         AL,0x7f 
2BD6    34 C0                     XOR         AL,0xc0 
2BD8    04 40                     ADD         AL,0x40 
2BDA    98                        CBW         
2BDB    89 C3                     MOV         BX,AX 
2BDD    D1 E3                     SHL         BX,0x01 
2BDF    D1 E3                     SHL         BX,0x01 
2BE1    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2BE6    8B 1D                     MOV         BX,word ptr [DI] 
2BE8    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2BEB    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2BEE    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2BF1    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2BF4    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2BF9    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2BFE    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2C01    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2C04    30 C0                     XOR         AL,AL 
2C06    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
2C09    30 E4                     XOR         AH,AH 
2C0B    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2C0E    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2C11    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2C14    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2C17    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2C1A    8D 5E EA                  LEA         BX,-0x16[BP] 
2C1D    16                        PUSH        SS 
2C1E    53                        PUSH        BX 
2C1F    26 8B 9C 1C 02            MOV         BX,word ptr ES:0x21c[SI] 
2C24    26 8B 8C 1E 02            MOV         CX,word ptr ES:0x21e[SI] 
2C29    89 F8                     MOV         AX,DI 
2C2B    8C DA                     MOV         DX,DS 
2C2D    C5 76 FA                  LDS         SI,dword ptr -0x6[BP] 
2C30    E9 CF 00                  JMP         L$460 
2C33                          L$454:
2C33    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
2C37    8B 9C 1A 02               MOV         BX,word ptr 0x21a[SI] 
2C3B    85 DB                     TEST        BX,BX 
2C3D    75 04                     JNE         L$455 
2C3F    85 C0                     TEST        AX,AX 
2C41    74 0A                     JE          L$456 
2C43                          L$455:
2C43    31 DB                     XOR         BX,BX 
2C45    31 C9                     XOR         CX,CX 
2C47    89 F0                     MOV         AX,SI 
2C49    0E                        PUSH        CS 
2C4A    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
2C4D                          L$456:
2C4D    E9 B5 00                  JMP         L$461 

Routine Size: 205 bytes,    Routine Base: Interface_TEXT + 2B83

2C50                          void far AppInterface::HandleDrag( int, int ):
2C50    56                        PUSH        SI 
2C51    57                        PUSH        DI 
2C52    55                        PUSH        BP 
2C53    89 E5                     MOV         BP,SP 
2C55    83 EC 16                  SUB         SP,0x0016 
2C58    89 C6                     MOV         SI,AX 
2C5A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2C5D    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2C60    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2C63    8E DA                     MOV         DS,DX 
2C65    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2C69    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2C6D    85 C0                     TEST        AX,AX 
2C6F    75 04                     JNE         L$457 
2C71    85 DB                     TEST        BX,BX 
2C73    74 D8                     JE          L$456 
2C75                          L$457:
2C75    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2C79    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2C7D    89 F0                     MOV         AX,SI 
2C7F    0E                        PUSH        CS 
2C80    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2C83    84 C0                     TEST        AL,AL 
2C85    75 13                     JNE         L$458 
2C87    8D 5E F6                  LEA         BX,-0xa[BP] 
2C8A    16                        PUSH        SS 
2C8B    53                        PUSH        BX 
2C8C    8C D1                     MOV         CX,SS 
2C8E    8D 5E FA                  LEA         BX,-0x6[BP] 
2C91    89 F0                     MOV         AX,SI 
2C93    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2C96    0E                        PUSH        CS 
2C97    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2C9A                          L$458:
2C9A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2C9D    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2CA1    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2CA4    24 7F                     AND         AL,0x7f 
2CA6    34 C0                     XOR         AL,0xc0 
2CA8    04 40                     ADD         AL,0x40 
2CAA    98                        CBW         
2CAB    89 C3                     MOV         BX,AX 
2CAD    D1 E3                     SHL         BX,0x01 
2CAF    D1 E3                     SHL         BX,0x01 
2CB1    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2CB6    8B 1D                     MOV         BX,word ptr [DI] 
2CB8    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2CBB    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2CBE    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2CC1    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2CC4    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2CC9    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2CCE    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2CD1    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2CD4    C6 46 EE 02               MOV         byte ptr -0x12[BP],0x02 
2CD8                          L$459:
2CD8    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
2CDD    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2CE0    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2CE3    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2CE6    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2CE9    8D 5E EA                  LEA         BX,-0x16[BP] 
2CEC    16                        PUSH        SS 
2CED    53                        PUSH        BX 
2CEE    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
2CF3    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
2CF8    89 F8                     MOV         AX,DI 
2CFA    8C DA                     MOV         DX,DS 
2CFC    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2CFF    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
2D02                          L$460:
2D02    FF 5C 1C                  CALL        dword ptr 0x1c[SI] 
2D05                          L$461:
2D05    89 EC                     MOV         SP,BP 
2D07    5D                        POP         BP 
2D08    5F                        POP         DI 
2D09    5E                        POP         SI 
2D0A    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: Interface_TEXT + 2C50

2D0B                          void far AppInterface::HandleRelease( int, int ):
2D0B    56                        PUSH        SI 
2D0C    57                        PUSH        DI 
2D0D    55                        PUSH        BP 
2D0E    89 E5                     MOV         BP,SP 
2D10    83 EC 16                  SUB         SP,0x0016 
2D13    89 C6                     MOV         SI,AX 
2D15    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2D18    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2D1B    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2D1E    8E DA                     MOV         DS,DX 
2D20    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2D24    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2D28    85 C0                     TEST        AX,AX 
2D2A    75 04                     JNE         L$462 
2D2C    85 DB                     TEST        BX,BX 
2D2E    74 D5                     JE          L$461 
2D30                          L$462:
2D30    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2D34    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2D38    89 F0                     MOV         AX,SI 
2D3A    0E                        PUSH        CS 
2D3B    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2D3E    84 C0                     TEST        AL,AL 
2D40    75 13                     JNE         L$463 
2D42    8D 5E F6                  LEA         BX,-0xa[BP] 
2D45    16                        PUSH        SS 
2D46    53                        PUSH        BX 
2D47    8C D1                     MOV         CX,SS 
2D49    8D 5E FA                  LEA         BX,-0x6[BP] 
2D4C    89 F0                     MOV         AX,SI 
2D4E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2D51    0E                        PUSH        CS 
2D52    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2D55                          L$463:
2D55    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2D58    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2D5C    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2D5F    24 7F                     AND         AL,0x7f 
2D61    34 C0                     XOR         AL,0xc0 
2D63    04 40                     ADD         AL,0x40 
2D65    98                        CBW         
2D66    89 C3                     MOV         BX,AX 
2D68    D1 E3                     SHL         BX,0x01 
2D6A    D1 E3                     SHL         BX,0x01 
2D6C    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2D71    8B 1D                     MOV         BX,word ptr [DI] 
2D73    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2D76    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2D79    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2D7C    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2D7F    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2D84    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2D89    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2D8C    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2D8F    C6 46 EE 01               MOV         byte ptr -0x12[BP],0x01 
2D93    E9 42 FF                  JMP         L$459 

Routine Size: 139 bytes,    Routine Base: Interface_TEXT + 2D0B

2D96                          void far AppInterface::UpdateAddressBar( URL const far & ):
2D96    56                        PUSH        SI 
2D97    57                        PUSH        DI 
2D98    55                        PUSH        BP 
2D99    89 E5                     MOV         BP,SP 
2D9B    50                        PUSH        AX 
2D9C    50                        PUSH        AX 
2D9D    89 C6                     MOV         SI,AX 
2D9F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2DA2    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2DA5    89 CF                     MOV         DI,CX 
2DA7    05 04 00                  ADD         AX,0x0004 
2DAA    9A 00 00 00 00            CALL        strcpy_ 
2DAF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2DB2    8B 04                     MOV         AX,word ptr [SI] 
2DB4    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
2DB7    9A 00 00 00 00            CALL        void far Node::Redraw() 
2DBC    BB BA 02                  MOV         BX,offset L$555 
2DBF    B9 00 00                  MOV         CX,Interface_DATA2 
2DC2    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2DC5    89 FA                     MOV         DX,DI 
2DC7    9A 00 00 00 00            CALL        strstr_ 
2DCC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2DCF    89 84 0C 02               MOV         word ptr 0x20c[SI],AX 
2DD3    89 94 0E 02               MOV         word ptr 0x20e[SI],DX 
2DD7    E9 2B FF                  JMP         L$461 

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2D96

2DDA                          void far AppInterface::UpdatePageScrollBar():
2DDA    53                        PUSH        BX 
2DDB    56                        PUSH        SI 
2DDC    57                        PUSH        DI 
2DDD    89 C3                     MOV         BX,AX 
2DDF    8E DA                     MOV         DS,DX 
2DE1    C4 B7 14 02               LES         SI,dword ptr 0x214[BX] 
2DE5    8D BC E0 02               LEA         DI,0x2e0[SI] 
2DE9    26 8B 85 0C 10            MOV         AX,word ptr ES:0x100c[DI] 
2DEE    26 2B 84 2C 1F            SUB         AX,word ptr ES:0x1f2c[SI] 
2DF3    85 C0                     TEST        AX,AX 
2DF5    7D 02                     JGE         L$464 
2DF7    31 C0                     XOR         AX,AX 
2DF9                          L$464:
2DF9    C4 B7 64 02               LES         SI,dword ptr 0x264[BX] 
2DFD    8B 97 6A 02               MOV         DX,word ptr 0x26a[BX] 
2E01    26 89 54 14               MOV         word ptr ES:0x14[SI],DX 
2E05    C4 B7 64 02               LES         SI,dword ptr 0x264[BX] 
2E09    26 89 44 16               MOV         word ptr ES:0x16[SI],AX 
2E0D    8B 87 64 02               MOV         AX,word ptr 0x264[BX] 
2E11    8B 97 66 02               MOV         DX,word ptr 0x266[BX] 
2E15    9A 00 00 00 00            CALL        void far Node::Redraw() 
2E1A    5F                        POP         DI 
2E1B    5E                        POP         SI 
2E1C    5B                        POP         BX 
2E1D    CB                        RETF        

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2DDA

2E1E                          void far AppInterface::GenerateInterfaceNodes():
2E1E    53                        PUSH        BX 
2E1F    51                        PUSH        CX 
2E20    56                        PUSH        SI 
2E21    57                        PUSH        DI 
2E22    55                        PUSH        BP 
2E23    89 E5                     MOV         BP,SP 
2E25    83 EC 1A                  SUB         SP,0x001a 
2E28    50                        PUSH        AX 
2E29    52                        PUSH        DX 
2E2A    B8 00 00                  MOV         AX,Interface_DATA2 
2E2D    50                        PUSH        AX 
2E2E    B8 BC 02                  MOV         AX,offset L$556 
2E31    50                        PUSH        AX 
2E32    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2E37    83 C4 04                  ADD         SP,0x0004 
2E3A    80 66 F1 00               AND         byte ptr -0xf[BP],0x00 
2E3E    C6 46 EF 01               MOV         byte ptr -0x11[BP],0x01 
2E42    80 66 EE 00               AND         byte ptr -0x12[BP],0x00 
2E46    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
2E4B    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
2E4E    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
2E51    BB 07 00                  MOV         BX,0x0007 
2E54    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2E57    8C D2                     MOV         DX,SS 
2E59    9A 00 00 00 00            CALL        SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type ) 
2E5E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2E61    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2E64    89 87 50 02               MOV         word ptr 0x250[BX],AX 
2E68    89 97 52 02               MOV         word ptr 0x252[BX],DX 
2E6C    8B 87 50 02               MOV         AX,word ptr 0x250[BX] 
2E70    89 DE                     MOV         SI,BX 
2E72    8B B4 52 02               MOV         SI,word ptr 0x252[SI] 
2E76    8C D1                     MOV         CX,SS 
2E78    8D 5E EE                  LEA         BX,-0x12[BP] 
2E7B    89 F2                     MOV         DX,SI 
2E7D    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
2E82    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2E85    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2E88    FF B7 52 02               PUSH        word ptr 0x252[BX] 
2E8C    FF B7 50 02               PUSH        word ptr 0x250[BX] 
2E90    B8 00 00                  MOV         AX,Interface_DATA2 
2E93    50                        PUSH        AX 
2E94    B8 D5 02                  MOV         AX,offset L$557 
2E97    50                        PUSH        AX 
2E98    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2E9D    83 C4 08                  ADD         SP,0x0008 
2EA0    31 C9                     XOR         CX,CX 
2EA2    BB 01 00                  MOV         BX,0x0001 
2EA5    B8 00 00                  MOV         AX,offset DataPack far Assets 
2EA8    8C D2                     MOV         DX,SS 
2EAA    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
2EAF    89 C7                     MOV         DI,AX 
2EB1    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2EB4    31 C9                     XOR         CX,CX 
2EB6    31 DB                     XOR         BX,BX 
2EB8    B8 00 00                  MOV         AX,offset DataPack far Assets 
2EBB    8C D2                     MOV         DX,SS 
2EBD    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
2EC2    89 C6                     MOV         SI,AX 
2EC4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2EC7    52                        PUSH        DX 
2EC8    50                        PUSH        AX 
2EC9    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2ECC    57                        PUSH        DI 
2ECD    B8 00 00                  MOV         AX,Interface_DATA2 
2ED0    50                        PUSH        AX 
2ED1    B8 F5 02                  MOV         AX,offset L$558 
2ED4    50                        PUSH        AX 
2ED5    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2EDA    83 C4 0C                  ADD         SP,0x000c 
2EDD    B8 00 00                  MOV         AX,Interface_DATA2 
2EE0    50                        PUSH        AX 
2EE1    B8 1F 03                  MOV         AX,offset L$559 
2EE4    50                        PUSH        AX 
2EE5    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2EEA    83 C4 04                  ADD         SP,0x0004 
2EED    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2EF0    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2EF3    C6 87 6E 02 00            MOV         byte ptr 0x26e[BX],0x00 
2EF8    8D 87 6E 02               LEA         AX,0x26e[BX] 
2EFC    C6 46 E6 01               MOV         byte ptr -0x1a[BP],0x01 
2F00    89 46 E7                  MOV         word ptr -0x19[BP],AX 
2F03    8C 5E E9                  MOV         word ptr -0x17[BP],DS 
2F06    FF 76 EC                  PUSH        word ptr -0x14[BP] 
2F09    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2F0C    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2F0F    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
2F12    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2F15    8C D2                     MOV         DX,SS 
2F17    9A 00 00 00 00            CALL        TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ) 
2F1C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F1F    89 87 54 02               MOV         word ptr 0x254[BX],AX 
2F23    89 97 56 02               MOV         word ptr 0x256[BX],DX 
2F27    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
2F2B    8E DA                     MOV         DS,DX 
2F2D    83 C3 03                  ADD         BX,0x0003 
2F30    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
2F35    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2F38    89 07                     MOV         word ptr [BX],AX 
2F3A    36 C4 16 00 00            LES         DX,dword ptr SS:VideoDriver far * far Platform::video 
2F3F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F42    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2F45    C5 87 54 02               LDS         AX,dword ptr 0x254[BX] 
2F49    89 D3                     MOV         BX,DX 
2F4B    26 8B 17                  MOV         DX,word ptr ES:[BX] 
2F4E    89 C3                     MOV         BX,AX 
2F50    89 57 07                  MOV         word ptr 0x7[BX],DX 
2F53    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2F56    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
2F5A    30 E4                     XOR         AH,AH 
2F5C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F5F    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2F62    C5 BF 54 02               LDS         DI,dword ptr 0x254[BX] 
2F66    89 45 09                  MOV         word ptr 0x9[DI],AX 
2F69    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F6C    C4 BF 50 02               LES         DI,dword ptr 0x250[BX] 
2F70    C5 97 54 02               LDS         DX,dword ptr 0x254[BX] 
2F74    26 8B 05                  MOV         AX,word ptr ES:[DI] 
2F77    89 D3                     MOV         BX,DX 
2F79    89 07                     MOV         word ptr [BX],AX 
2F7B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F7E    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2F81    8B 8F 54 02               MOV         CX,word ptr 0x254[BX] 
2F85    8B 87 56 02               MOV         AX,word ptr 0x256[BX] 
2F89    8B BF 50 02               MOV         DI,word ptr 0x250[BX] 
2F8D    8B 97 52 02               MOV         DX,word ptr 0x252[BX] 
2F91    89 CB                     MOV         BX,CX 
2F93    89 C1                     MOV         CX,AX 
2F95    89 F8                     MOV         AX,DI 
2F97    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
2F9C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F9F    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2FA2    FF B7 56 02               PUSH        word ptr 0x256[BX] 
2FA6    FF B7 54 02               PUSH        word ptr 0x254[BX] 
2FAA    B8 00 00                  MOV         AX,Interface_DATA2 
2FAD    50                        PUSH        AX 
2FAE    B8 39 03                  MOV         AX,offset L$560 
2FB1    50                        PUSH        AX 
2FB2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2FB7    83 C4 08                  ADD         SP,0x0008 
2FBA    B8 00 00                  MOV         AX,Interface_DATA2 
2FBD    50                        PUSH        AX 
2FBE    B8 5A 03                  MOV         AX,offset L$561 
2FC1    50                        PUSH        AX 
2FC2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2FC7    83 C4 04                  ADD         SP,0x0004 
2FCA    B8 00 00                  MOV         AX,seg void far AppInterface::OnBackButtonPressed( Node far * ) 
2FCD    50                        PUSH        AX 
2FCE    B8 00 00                  MOV         AX,offset void far AppInterface::OnBackButtonPressed( Node far * ) 
2FD1    50                        PUSH        AX 
2FD2    BB 76 03                  MOV         BX,offset L$562 
2FD5    B9 00 00                  MOV         CX,Interface_DATA2 
2FD8    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2FDB    8C D2                     MOV         DX,SS 
2FDD    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
2FE2    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2FE5    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2FE8    89 87 58 02               MOV         word ptr 0x258[BX],AX 
2FEC    89 97 5A 02               MOV         word ptr 0x25a[BX],DX 
2FF0    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
2FF4    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
2FF8    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
2FFB    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
2FFF    89 C7                     MOV         DI,AX 
3001    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3004    89 07                     MOV         word ptr [BX],AX 
3006    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3009    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
300C    8B 87 58 02               MOV         AX,word ptr 0x258[BX] 
3010    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
3014    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
3019    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
301C    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3020    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3023    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
3027    89 47 07                  MOV         word ptr 0x7[BX],AX 
302A    89 57 09                  MOV         word ptr 0x9[BX],DX 
302D    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3030    89 FB                     MOV         BX,DI 
3032    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3036    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
303A    C7 47 03 01 00            MOV         word ptr 0x3[BX],0x0001 
303F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3042    89 FB                     MOV         BX,DI 
3044    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
3048    8E 9D 56 02               MOV         DS,word ptr 0x256[DI] 
304C    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
304F    26 8B 95 58 02            MOV         DX,word ptr ES:0x258[DI] 
3054    26 8B 8D 5A 02            MOV         CX,word ptr ES:0x25a[DI] 
3059    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
305C    8E D9                     MOV         DS,CX 
305E    89 D3                     MOV         BX,DX 
3060    89 47 05                  MOV         word ptr 0x5[BX],AX 
3063    06                        PUSH        ES 
3064    1F                        POP         DS 
3065    89 FB                     MOV         BX,DI 
3067    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
306B    8B 85 5A 02               MOV         AX,word ptr 0x25a[DI] 
306F    8B 95 50 02               MOV         DX,word ptr 0x250[DI] 
3073    8B 8D 52 02               MOV         CX,word ptr 0x252[DI] 
3077    89 4E FA                  MOV         word ptr -0x6[BP],CX 
307A    89 C1                     MOV         CX,AX 
307C    89 D0                     MOV         AX,DX 
307E    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
3081    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3086    B8 00 00                  MOV         AX,seg void far AppInterface::OnForwardButtonPressed( Node far * ) 
3089    50                        PUSH        AX 
308A    B8 00 00                  MOV         AX,offset void far AppInterface::OnForwardButtonPressed( Node far * ) 
308D    50                        PUSH        AX 
308E    BB 7A 03                  MOV         BX,offset L$563 
3091    B9 00 00                  MOV         CX,Interface_DATA2 
3094    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3097    8C D2                     MOV         DX,SS 
3099    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
309E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30A1    89 FB                     MOV         BX,DI 
30A3    89 87 5C 02               MOV         word ptr 0x25c[BX],AX 
30A7    89 97 5E 02               MOV         word ptr 0x25e[BX],DX 
30AB    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
30AF    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
30B3    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
30B7    89 C7                     MOV         DI,AX 
30B9    26 8B 05                  MOV         AX,word ptr ES:[DI] 
30BC    89 07                     MOV         word ptr [BX],AX 
30BE    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30C1    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
30C4    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
30C8    8B 97 5E 02               MOV         DX,word ptr 0x25e[BX] 
30CC    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
30D1    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30D4    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
30D8    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
30DB    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
30DF    89 47 07                  MOV         word ptr 0x7[BX],AX 
30E2    89 57 09                  MOV         word ptr 0x9[BX],DX 
30E5    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30E8    89 FB                     MOV         BX,DI 
30EA    C5 BF 58 02               LDS         DI,dword ptr 0x258[BX] 
30EE    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
30F1    03 45 07                  ADD         AX,word ptr 0x7[DI] 
30F4    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30F7    C5 BF 5C 02               LDS         DI,dword ptr 0x25c[BX] 
30FB    40                        INC         AX 
30FC    40                        INC         AX 
30FD    89 45 03                  MOV         word ptr 0x3[DI],AX 
3100    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3103    C4 87 54 02               LES         AX,dword ptr 0x254[BX] 
3107    C5 BF 5C 02               LDS         DI,dword ptr 0x25c[BX] 
310B    89 C3                     MOV         BX,AX 
310D    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
3111    89 45 05                  MOV         word ptr 0x5[DI],AX 
3114    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3117    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
311A    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
311E    8B 8F 5E 02               MOV         CX,word ptr 0x25e[BX] 
3122    8B BF 50 02               MOV         DI,word ptr 0x250[BX] 
3126    8B 97 52 02               MOV         DX,word ptr 0x252[BX] 
312A    89 C3                     MOV         BX,AX 
312C    89 F8                     MOV         AX,DI 
312E    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3133    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3136    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3139    FF B7 5E 02               PUSH        word ptr 0x25e[BX] 
313D    FF B7 5C 02               PUSH        word ptr 0x25c[BX] 
3141    FF B7 5A 02               PUSH        word ptr 0x25a[BX] 
3145    FF B7 58 02               PUSH        word ptr 0x258[BX] 
3149    B8 00 00                  MOV         AX,Interface_DATA2 
314C    50                        PUSH        AX 
314D    B8 7E 03                  MOV         AX,offset L$564 
3150    50                        PUSH        AX 
3151    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3156    83 C4 0C                  ADD         SP,0x000c 
3159    B8 00 00                  MOV         AX,Interface_DATA2 
315C    50                        PUSH        AX 
315D    B8 AC 03                  MOV         AX,offset L$565 
3160    50                        PUSH        AX 
3161    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3166    83 C4 04                  ADD         SP,0x0004 
3169    B8 00 00                  MOV         AX,seg void far AppInterface::OnAddressBarSubmit( Node far * ) 
316C    50                        PUSH        AX 
316D    B8 00 00                  MOV         AX,offset void far AppInterface::OnAddressBarSubmit( Node far * ) 
3170    50                        PUSH        AX 
3171    B8 FF 01                  MOV         AX,0x01ff 
3174    50                        PUSH        AX 
3175    83 C3 04                  ADD         BX,0x0004 
3178    8B 4E E2                  MOV         CX,word ptr -0x1e[BP] 
317B    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
317E    8C D2                     MOV         DX,SS 
3180    9A 00 00 00 00            CALL        TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( )) 
3185    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3188    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
318B    89 07                     MOV         word ptr [BX],AX 
318D    89 57 02                  MOV         word ptr 0x2[BX],DX 
3190    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
3194    8B 1F                     MOV         BX,word ptr [BX] 
3196    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3199    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
319C    89 C7                     MOV         DI,AX 
319E    26 8B 05                  MOV         AX,word ptr ES:[DI] 
31A1    89 07                     MOV         word ptr [BX],AX 
31A3    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31A6    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
31A9    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
31AD    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
31B0    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
31B4    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
31B7    03 47 07                  ADD         AX,word ptr 0x7[BX] 
31BA    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31BD    89 FB                     MOV         BX,DI 
31BF    8B 1F                     MOV         BX,word ptr [BX] 
31C1    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
31C4    40                        INC         AX 
31C5    40                        INC         AX 
31C6    89 47 03                  MOV         word ptr 0x3[BX],AX 
31C9    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31CC    89 FB                     MOV         BX,DI 
31CE    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
31D2    8E 85 56 02               MOV         ES,word ptr 0x256[DI] 
31D6    C5 15                     LDS         DX,dword ptr [DI] 
31D8    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
31DC    89 D3                     MOV         BX,DX 
31DE    89 47 05                  MOV         word ptr 0x5[BX],AX 
31E1    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31E4    89 FB                     MOV         BX,DI 
31E6    8B 1F                     MOV         BX,word ptr [BX] 
31E8    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
31EB    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
31F0    26 8B 05                  MOV         AX,word ptr ES:[DI] 
31F3    2B 47 03                  SUB         AX,word ptr 0x3[BX] 
31F6    48                        DEC         AX 
31F7    89 47 07                  MOV         word ptr 0x7[BX],AX 
31FA    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31FD    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3200    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3204    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3207    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
320B    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
320E    26 8B 15                  MOV         DX,word ptr ES:[DI] 
3211    26 8B 4D 02               MOV         CX,word ptr ES:0x2[DI] 
3215    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3218    8E D9                     MOV         DS,CX 
321A    89 D3                     MOV         BX,DX 
321C    89 47 09                  MOV         word ptr 0x9[BX],AX 
321F    06                        PUSH        ES 
3220    1F                        POP         DS 
3221    89 FB                     MOV         BX,DI 
3223    8B 07                     MOV         AX,word ptr [BX] 
3225    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3228    8B BD 50 02               MOV         DI,word ptr 0x250[DI] 
322C    8B 8F 52 02               MOV         CX,word ptr 0x252[BX] 
3230    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3233    89 C3                     MOV         BX,AX 
3235    89 D1                     MOV         CX,DX 
3237    89 F8                     MOV         AX,DI 
3239    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
323C    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3241    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3244    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3247    FF 77 02                  PUSH        word ptr 0x2[BX] 
324A    FF 37                     PUSH        word ptr [BX] 
324C    B8 00 00                  MOV         AX,Interface_DATA2 
324F    50                        PUSH        AX 
3250    B8 C8 03                  MOV         AX,offset L$566 
3253    50                        PUSH        AX 
3254    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3259    83 C4 08                  ADD         SP,0x0008 
325C    B8 00 00                  MOV         AX,Interface_DATA2 
325F    50                        PUSH        AX 
3260    B8 EB 03                  MOV         AX,offset L$567 
3263    50                        PUSH        AX 
3264    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3269    83 C4 04                  ADD         SP,0x0004 
326C    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
326F    8C D2                     MOV         DX,SS 
3271    9A 00 00 00 00            CALL        StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & ) 
3276    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3279    89 87 60 02               MOV         word ptr 0x260[BX],AX 
327D    89 97 62 02               MOV         word ptr 0x262[BX],DX 
3281    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
3286    C5 97 60 02               LDS         DX,dword ptr 0x260[BX] 
328A    26 8B 05                  MOV         AX,word ptr ES:[DI] 
328D    89 D3                     MOV         BX,DX 
328F    89 47 07                  MOV         word ptr 0x7[BX],AX 
3292    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3295    8A 84 60 04               MOV         AL,byte ptr 0x460[SI] 
3299    30 E4                     XOR         AH,AH 
329B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
329E    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
32A1    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
32A5    40                        INC         AX 
32A6    40                        INC         AX 
32A7    89 44 09                  MOV         word ptr 0x9[SI],AX 
32AA    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32AD    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
32B1    C7 44 03 00 00            MOV         word ptr 0x3[SI],0x0000 
32B6    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32B9    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
32BD    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
32C2    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
32C6    2B 44 09                  SUB         AX,word ptr 0x9[SI] 
32C9    89 44 05                  MOV         word ptr 0x5[SI],AX 
32CC    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32CF    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
32D2    8B 97 60 02               MOV         DX,word ptr 0x260[BX] 
32D6    8B 8F 62 02               MOV         CX,word ptr 0x262[BX] 
32DA    8B 87 50 02               MOV         AX,word ptr 0x250[BX] 
32DE    8B B7 52 02               MOV         SI,word ptr 0x252[BX] 
32E2    89 D3                     MOV         BX,DX 
32E4    89 F2                     MOV         DX,SI 
32E6    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
32EB    16                        PUSH        SS 
32EC    07                        POP         ES 
32ED    8D 7E F4                  LEA         DI,-0xc[BP] 
32F0    16                        PUSH        SS 
32F1    1F                        POP         DS 
32F2    8D 76 EE                  LEA         SI,-0x12[BP] 
32F5    A5                        MOVSW       
32F6    A5                        MOVSW       
32F7    A4                        MOVSB       
32F8    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
32FC    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32FF    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3302    8B 87 60 02               MOV         AX,word ptr 0x260[BX] 
3306    8B 97 62 02               MOV         DX,word ptr 0x262[BX] 
330A    8C D1                     MOV         CX,SS 
330C    8D 5E F4                  LEA         BX,-0xc[BP] 
330F    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
3314    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3317    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
331A    FF B7 62 02               PUSH        word ptr 0x262[BX] 
331E    FF B7 60 02               PUSH        word ptr 0x260[BX] 
3322    B8 00 00                  MOV         AX,Interface_DATA2 
3325    50                        PUSH        AX 
3326    B8 06 04                  MOV         AX,offset L$568 
3329    50                        PUSH        AX 
332A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
332F    83 C4 08                  ADD         SP,0x0008 
3332    B8 00 00                  MOV         AX,Interface_DATA2 
3335    50                        PUSH        AX 
3336    B8 28 04                  MOV         AX,offset L$569 
3339    50                        PUSH        AX 
333A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
333F    83 C4 04                  ADD         SP,0x0004 
3342    B8 00 00                  MOV         AX,seg void far AppInterface::OnScrollBarMoved( Node far * ) 
3345    50                        PUSH        AX 
3346    B8 00 00                  MOV         AX,offset void far AppInterface::OnScrollBarMoved( Node far * ) 
3349    50                        PUSH        AX 
334A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
334D    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
3351    8B 76 E4                  MOV         SI,word ptr -0x1c[BP] 
3354    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
3358    8B 8F 50 02               MOV         CX,word ptr 0x250[BX] 
335C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
335F    89 F3                     MOV         BX,SI 
3361    8B 9F 6A 02               MOV         BX,word ptr 0x26a[BX] 
3365    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3368    8C D2                     MOV         DX,SS 
336A    9A 00 00 00 00            CALL        ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( )) 
336F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3372    89 F3                     MOV         BX,SI 
3374    89 87 64 02               MOV         word ptr 0x264[BX],AX 
3378    89 97 66 02               MOV         word ptr 0x266[BX],DX 
337C    8B 9F 50 02               MOV         BX,word ptr 0x250[BX] 
3380    8E 84 52 02               MOV         ES,word ptr 0x252[SI] 
3384    8B B4 64 02               MOV         SI,word ptr 0x264[SI] 
3388    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
338B    8E 9D 66 02               MOV         DS,word ptr 0x266[DI] 
338F    26 8B 07                  MOV         AX,word ptr ES:[BX] 
3392    89 04                     MOV         word ptr [SI],AX 
3394    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3397    89 FB                     MOV         BX,DI 
3399    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
339D    89 FE                     MOV         SI,DI 
339F    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
33A3    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
33A6    03 47 09                  ADD         AX,word ptr 0x9[BX] 
33A9    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33AC    89 FB                     MOV         BX,DI 
33AE    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
33B2    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
33B6    40                        INC         AX 
33B7    40                        INC         AX 
33B8    89 47 05                  MOV         word ptr 0x5[BX],AX 
33BB    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33BE    89 FB                     MOV         BX,DI 
33C0    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
33C4    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
33C8    C7 47 07 10 00            MOV         word ptr 0x7[BX],0x0010 
33CD    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33D0    89 FB                     MOV         BX,DI 
33D2    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
33D6    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
33DA    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
33DF    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
33E3    2B 47 05                  SUB         AX,word ptr 0x5[BX] 
33E6    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
33E9    89 FE                     MOV         SI,DI 
33EB    26 8B B4 60 02            MOV         SI,word ptr ES:0x260[SI] 
33F0    26 8E 85 62 02            MOV         ES,word ptr ES:0x262[DI] 
33F5    26 2B 44 09               SUB         AX,word ptr ES:0x9[SI] 
33F9    89 47 09                  MOV         word ptr 0x9[BX],AX 
33FC    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33FF    89 FB                     MOV         BX,DI 
3401    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3405    89 FE                     MOV         SI,DI 
3407    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
340B    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
3410    26 8B 04                  MOV         AX,word ptr ES:[SI] 
3413    2B 47 07                  SUB         AX,word ptr 0x7[BX] 
3416    89 47 03                  MOV         word ptr 0x3[BX],AX 
3419    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
341C    89 FB                     MOV         BX,DI 
341E    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3422    89 FE                     MOV         SI,DI 
3424    8B 8C 66 02               MOV         CX,word ptr 0x266[SI] 
3428    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
342C    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
3430    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3435    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3438    89 FB                     MOV         BX,DI 
343A    FF B7 66 02               PUSH        word ptr 0x266[BX] 
343E    FF B7 64 02               PUSH        word ptr 0x264[BX] 
3442    B8 00 00                  MOV         AX,Interface_DATA2 
3445    50                        PUSH        AX 
3446    B8 46 04                  MOV         AX,offset L$570 
3449    50                        PUSH        AX 
344A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
344F    83 C4 08                  ADD         SP,0x0008 
3452    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3455    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
345B    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
345F    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
3463    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
3466    03 47 09                  ADD         AX,word ptr 0x9[BX] 
3469    40                        INC         AX 
346A    40                        INC         AX 
346B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
346E    89 FB                     MOV         BX,DI 
3470    89 87 06 02               MOV         word ptr 0x206[BX],AX 
3474    8B B4 64 02               MOV         SI,word ptr 0x264[SI] 
3478    8E 87 66 02               MOV         ES,word ptr 0x266[BX] 
347C    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3481    8B 07                     MOV         AX,word ptr [BX] 
3483    26 2B 44 07               SUB         AX,word ptr ES:0x7[SI] 
3487    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
348A    89 FB                     MOV         BX,DI 
348C    89 87 08 02               MOV         word ptr 0x208[BX],AX 
3490    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3495    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
3498    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
349B    89 FB                     MOV         BX,DI 
349D    2B 87 06 02               SUB         AX,word ptr 0x206[BX] 
34A1    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
34A5    89 FE                     MOV         SI,DI 
34A7    8E 9C 62 02               MOV         DS,word ptr 0x262[SI] 
34AB    8B 57 09                  MOV         DX,word ptr 0x9[BX] 
34AE    29 D0                     SUB         AX,DX 
34B0    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34B3    89 FB                     MOV         BX,DI 
34B5    89 87 0A 02               MOV         word ptr 0x20a[BX],AX 
34B9    89 87 6C 02               MOV         word ptr 0x26c[BX],AX 
34BD    B8 00 00                  MOV         AX,Interface_DATA2 
34C0    50                        PUSH        AX 
34C1    B8 6B 04                  MOV         AX,offset L$571 
34C4    50                        PUSH        AX 
34C5    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
34CA    83 C4 04                  ADD         SP,0x0004 
34CD    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
34D2    89 C3                     MOV         BX,AX 
34D4    8E DA                     MOV         DS,DX 
34D6    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
34D9    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
34DC    B8 00 00                  MOV         AX,Interface_DATA2 
34DF    50                        PUSH        AX 
34E0    B8 8B 04                  MOV         AX,offset L$572 
34E3    50                        PUSH        AX 
34E4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
34E9    83 C4 04                  ADD         SP,0x0004 
34EC    B8 00 00                  MOV         AX,Interface_DATA2 
34EF    50                        PUSH        AX 
34F0    B8 AA 04                  MOV         AX,offset L$573 
34F3    50                        PUSH        AX 
34F4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
34F9    83 C4 04                  ADD         SP,0x0004 
34FC    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34FF    89 FB                     MOV         BX,DI 
3501    8B 9F 50 02               MOV         BX,word ptr 0x250[BX] 
3505    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
3509    EB 0F                     JMP         L$466 
350B                          L$465:
350B    8E DA                     MOV         DS,DX 
350D    80 4F 02 80               OR          byte ptr 0x2[BX],0x80 
3511    89 D8                     MOV         AX,BX 
3513    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
3518    89 C3                     MOV         BX,AX 
351A                          L$466:
351A    85 D2                     TEST        DX,DX 
351C    75 ED                     JNE         L$465 
351E    85 DB                     TEST        BX,BX 
3520    75 E9                     JNE         L$465 
3522    B8 00 00                  MOV         AX,Interface_DATA2 
3525    50                        PUSH        AX 
3526    B8 CA 04                  MOV         AX,offset L$574 
3529    E9 9E CC                  JMP         L$1 

Routine Size: 1806 bytes,    Routine Base: Interface_TEXT + 2E1E

352C                          void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ):
352C    56                        PUSH        SI 
352D    57                        PUSH        DI 
352E    55                        PUSH        BP 
352F    89 E5                     MOV         BP,SP 
3531    83 EC 0A                  SUB         SP,0x000a 
3534    89 C6                     MOV         SI,AX 
3536    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3539    89 DF                     MOV         DI,BX 
353B    89 4E FC                  MOV         word ptr -0x4[BP],CX 
353E    B8 00 00                  MOV         AX,Interface_DATA2 
3541    50                        PUSH        AX 
3542    B8 E9 04                  MOV         AX,offset L$575 
3545    50                        PUSH        AX 
3546    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
354B    83 C4 04                  ADD         SP,0x0004 
354E    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3553    C4 0F                     LES         CX,dword ptr [BX] 
3555    89 D8                     MOV         AX,BX 
3557    8C DA                     MOV         DX,DS 
3559    89 CB                     MOV         BX,CX 
355B    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
355F    80 7E 0A 00               CMP         byte ptr 0xa[BP],0x00 
3563    74 24                     JE          L$467 
3565    B8 00 00                  MOV         AX,Interface_DATA2 
3568    50                        PUSH        AX 
3569    B8 07 05                  MOV         AX,offset L$576 
356C    50                        PUSH        AX 
356D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3572    83 C4 04                  ADD         SP,0x0004 
3575    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
357A    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
357D    89 C3                     MOV         BX,AX 
357F    C4 4F 0A                  LES         CX,dword ptr 0xa[BX] 
3582    8C DA                     MOV         DX,DS 
3584    89 CB                     MOV         BX,CX 
3586    26 FF 1F                  CALL        dword ptr ES:[BX] 
3589                          L$467:
3589    B8 00 00                  MOV         AX,Interface_DATA2 
358C    50                        PUSH        AX 
358D    B8 20 05                  MOV         AX,offset L$577 
3590    50                        PUSH        AX 
3591    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3596    83 C4 04                  ADD         SP,0x0004 
3599    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
359C    FF B4 52 02               PUSH        word ptr 0x252[SI] 
35A0    FF B4 50 02               PUSH        word ptr 0x250[SI] 
35A4    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
35A8    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
35AC    05 E0 02                  ADD         AX,0x02e0 
35AF    89 FB                     MOV         BX,DI 
35B1    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
35B4    9A 00 00 00 00            CALL        void far PageRenderer::DrawAll( DrawContext far &, Node far * ) 
35B9    B8 00 00                  MOV         AX,Interface_DATA2 
35BC    50                        PUSH        AX 
35BD    B8 39 05                  MOV         AX,offset L$578 
35C0    50                        PUSH        AX 
35C1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
35C6    83 C4 04                  ADD         SP,0x0004 
35C9    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
35CE    8A 57 09                  MOV         DL,byte ptr 0x9[BX] 
35D1    B8 00 00                  MOV         AX,Interface_DATA2 
35D4    50                        PUSH        AX 
35D5    B8 51 05                  MOV         AX,offset L$579 
35D8    50                        PUSH        AX 
35D9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
35DE    83 C4 04                  ADD         SP,0x0004 
35E1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
35E4    8B 1D                     MOV         BX,word ptr [DI] 
35E6    89 5E F6                  MOV         word ptr -0xa[BP],BX 
35E9    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
35EC    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
35EF    89 5E F8                  MOV         word ptr -0x8[BP],BX 
35F2    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
35F5    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
35F8    89 46 FA                  MOV         word ptr -0x6[BP],AX 
35FB    88 D3                     MOV         BL,DL 
35FD    30 FF                     XOR         BH,BH 
35FF    53                        PUSH        BX 
3600    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
3605    26 FF 37                  PUSH        word ptr ES:[BX] 
3608    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
360B    26 8B 84 06 02            MOV         AX,word ptr ES:0x206[SI] 
3610    48                        DEC         AX 
3611    50                        PUSH        AX 
3612    31 C0                     XOR         AX,AX 
3614    50                        PUSH        AX 
3615    89 FB                     MOV         BX,DI 
3617    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
361A    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
361D    8C DA                     MOV         DX,DS 
361F    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
3622    FF 5C 04                  CALL        dword ptr 0x4[SI] 
3625    B8 00 00                  MOV         AX,Interface_DATA2 
3628    50                        PUSH        AX 
3629    B8 6C 05                  MOV         AX,offset L$580 
362C    50                        PUSH        AX 
362D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3632    83 C4 04                  ADD         SP,0x0004 
3635    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
363A    C4 37                     LES         SI,dword ptr [BX] 
363C    89 D8                     MOV         AX,BX 
363E    8C DA                     MOV         DX,DS 
3640    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3644    B8 00 00                  MOV         AX,Interface_DATA2 
3647    50                        PUSH        AX 
3648    B8 8A 05                  MOV         AX,offset L$581 
364B    50                        PUSH        AX 
364C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3651    83 C4 04                  ADD         SP,0x0004 
3654    E9 2F E9                  JMP         L$301 

Routine Size: 299 bytes,    Routine Base: Interface_TEXT + 352C

3657                          void far AppInterface::SetTitle( char const far * ):
3657    56                        PUSH        SI 
3658    57                        PUSH        DI 
3659    55                        PUSH        BP 
365A    89 E5                     MOV         BP,SP 
365C    83 EC 16                  SUB         SP,0x0016 
365F    89 C6                     MOV         SI,AX 
3661    89 56 FA                  MOV         word ptr -0x6[BP],DX 
3664    B8 50 00                  MOV         AX,0x0050 
3667    50                        PUSH        AX 
3668    8D BC 6E 02               LEA         DI,0x26e[SI] 
366C    89 F8                     MOV         AX,DI 
366E    9A 00 00 00 00            CALL        strncpy_ 
3673    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3676    C6 84 BD 02 00            MOV         byte ptr 0x2bd[SI],0x00 
367B    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
367F    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
3683    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
3688    89 46 FC                  MOV         word ptr -0x4[BP],AX 
368B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
368E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3691    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
3695    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
3699    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
369E    89 C3                     MOV         BX,AX 
36A0    8E DA                     MOV         DS,DX 
36A2    8A 07                     MOV         AL,byte ptr [BX] 
36A4    34 80                     XOR         AL,0x80 
36A6    04 80                     ADD         AL,0x80 
36A8    98                        CBW         
36A9    50                        PUSH        AX 
36AA    89 FB                     MOV         BX,DI 
36AC    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
36AF    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
36B2    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
36B5    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
36BA    89 C3                     MOV         BX,AX 
36BC    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
36C1    8B 05                     MOV         AX,word ptr [DI] 
36C3    99                        CWD         
36C4    2B C2                     SUB         AX,DX 
36C6    D1 F8                     SAR         AX,0x01 
36C8    89 C1                     MOV         CX,AX 
36CA    89 D8                     MOV         AX,BX 
36CC    99                        CWD         
36CD    2B C2                     SUB         AX,DX 
36CF    D1 F8                     SAR         AX,0x01 
36D1    29 C1                     SUB         CX,AX 
36D3    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
36D6    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
36DA    89 4F 03                  MOV         word ptr 0x3[BX],CX 
36DD    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
36E0    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
36E4    83 7F 03 00               CMP         word ptr 0x3[BX],0x0000 
36E8    7D 05                     JGE         L$468 
36EA    C7 47 03 00 00            MOV         word ptr 0x3[BX],0x0000 
36EF                          L$468:
36EF    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
36F4    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
36F7    8B 7F 06                  MOV         DI,word ptr 0x6[BX] 
36FA    8B 07                     MOV         AX,word ptr [BX] 
36FC    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
36FF    89 4E EA                  MOV         word ptr -0x16[BP],CX 
3702    89 7E EC                  MOV         word ptr -0x14[BP],DI 
3705    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
370A    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
370F    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3712    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3715    31 C0                     XOR         AX,AX 
3717    89 46 F6                  MOV         word ptr -0xa[BP],AX 
371A    89 46 F8                  MOV         word ptr -0x8[BP],AX 
371D    36 C4 3E 00 00            LES         DI,dword ptr SS:InputDriver far * far Platform::input 
3722    26 C5 1D                  LDS         BX,dword ptr ES:[DI] 
3725    89 F8                     MOV         AX,DI 
3727    8C C2                     MOV         DX,ES 
3729    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
372C    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
3731    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
3734    C4 5E EA                  LES         BX,dword ptr -0x16[BP] 
3737    26 8B 57 0A               MOV         DX,word ptr ES:0xa[BX] 
373B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
373E    26 8B 57 0C               MOV         DX,word ptr ES:0xc[BX] 
3742    89 56 FC                  MOV         word ptr -0x4[BP],DX 
3745    30 E4                     XOR         AH,AH 
3747    50                        PUSH        AX 
3748    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
374B    26 8B 9C 54 02            MOV         BX,word ptr ES:0x254[SI] 
3750    26 8B 84 56 02            MOV         AX,word ptr ES:0x256[SI] 
3755    8E C0                     MOV         ES,AX 
3757    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
375B    FF 35                     PUSH        word ptr [DI] 
375D    8E D8                     MOV         DS,AX 
375F    FF 77 05                  PUSH        word ptr 0x5[BX] 
3762    31 C0                     XOR         AX,AX 
3764    50                        PUSH        AX 
3765    8C D1                     MOV         CX,SS 
3767    8D 5E EA                  LEA         BX,-0x16[BP] 
376A    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
376D    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
3770    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
3773    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
3776    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
3779    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
377C    C4 BC 54 02               LES         DI,dword ptr 0x254[SI] 
3780    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
3784    24 7F                     AND         AL,0x7f 
3786    34 C0                     XOR         AL,0xc0 
3788    04 40                     ADD         AL,0x40 
378A    98                        CBW         
378B    89 C3                     MOV         BX,AX 
378D    D1 E3                     SHL         BX,0x01 
378F    D1 E3                     SHL         BX,0x01 
3791    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3796    8B 1C                     MOV         BX,word ptr [SI] 
3798    89 5E FE                  MOV         word ptr -0x2[BP],BX 
379B    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
379E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
37A1    06                        PUSH        ES 
37A2    57                        PUSH        DI 
37A3    8C D1                     MOV         CX,SS 
37A5    8D 5E EA                  LEA         BX,-0x16[BP] 
37A8    89 F0                     MOV         AX,SI 
37AA    8C DA                     MOV         DX,DS 
37AC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
37AF    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
37B2    FF 1C                     CALL        dword ptr [SI] 
37B4    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
37B9    C4 37                     LES         SI,dword ptr [BX] 
37BB    89 D8                     MOV         AX,BX 
37BD    8C DA                     MOV         DX,DS 
37BF    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
37C3    E9 3F F5                  JMP         L$461 

Routine Size: 367 bytes,    Routine Base: Interface_TEXT + 3657

37C6                          bool far AppInterface::IsInterfaceNode( Node far * ):
37C6    56                        PUSH        SI 
37C7    89 C6                     MOV         SI,AX 
37C9    8E DA                     MOV         DS,DX 
37CB    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
37CF    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
37D3    39 D1                     CMP         CX,DX 
37D5    75 04                     JNE         L$469 
37D7    39 C3                     CMP         BX,AX 
37D9    74 24                     JE          L$471 
37DB                          L$469:
37DB    85 C9                     TEST        CX,CX 
37DD    75 04                     JNE         L$470 
37DF    85 DB                     TEST        BX,BX 
37E1    74 20                     JE          L$472 
37E3                          L$470:
37E3    8E C1                     MOV         ES,CX 
37E5    83 C3 0B                  ADD         BX,0x000b 
37E8    89 C2                     MOV         DX,AX 
37EA    8B 84 52 02               MOV         AX,word ptr 0x252[SI] 
37EE    26 8A 4F 02               MOV         CL,byte ptr ES:0x2[BX] 
37F2    30 ED                     XOR         CH,CH 
37F4    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
37F7    39 C3                     CMP         BX,AX 
37F9    75 08                     JNE         L$472 
37FB    39 D1                     CMP         CX,DX 
37FD    75 04                     JNE         L$472 
37FF                          L$471:
37FF    B0 01                     MOV         AL,0x01 
3801    5E                        POP         SI 
3802    CB                        RETF        
3803                          L$472:
3803    30 C0                     XOR         AL,AL 
3805    5E                        POP         SI 
3806    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: Interface_TEXT + 37C6

3807                          bool far AppInterface::FocusNode( Node far * ):
3807    56                        PUSH        SI 
3808    57                        PUSH        DI 
3809    55                        PUSH        BP 
380A    89 E5                     MOV         BP,SP 
380C    83 EC 22                  SUB         SP,0x0022 
380F    89 C6                     MOV         SI,AX 
3811    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3814    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3817    89 4E FC                  MOV         word ptr -0x4[BP],CX 
381A    8E DA                     MOV         DS,DX 
381C    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3820    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3824    39 C8                     CMP         AX,CX 
3826    75 08                     JNE         L$473 
3828    3B 5E FA                  CMP         BX,word ptr -0x6[BP] 
382B    75 03                     JNE         L$473 
382D    E9 F4 00                  JMP         L$477 
3830                          L$473:
3830    85 C0                     TEST        AX,AX 
3832    75 04                     JNE         L$474 
3834    85 DB                     TEST        BX,BX 
3836    74 5C                     JE          L$475 
3838                          L$474:
3838    8E D8                     MOV         DS,AX 
383A    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
383D    24 7F                     AND         AL,0x7f 
383F    34 C0                     XOR         AL,0xc0 
3841    04 40                     ADD         AL,0x40 
3843    98                        CBW         
3844    89 C3                     MOV         BX,AX 
3846    D1 E3                     SHL         BX,0x01 
3848    D1 E3                     SHL         BX,0x01 
384A    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
384F    8B 1D                     MOV         BX,word ptr [DI] 
3851    89 5E F6                  MOV         word ptr -0xa[BP],BX 
3854    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
3857    89 46 F8                  MOV         word ptr -0x8[BP],AX 
385A    8E C2                     MOV         ES,DX 
385C    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
3861    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
3866    89 46 DE                  MOV         word ptr -0x22[BP],AX 
3869    89 5E E0                  MOV         word ptr -0x20[BP],BX 
386C    C6 46 E2 05               MOV         byte ptr -0x1e[BP],0x05 
3870    31 C0                     XOR         AX,AX 
3872    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
3875    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
3878    89 46 E8                  MOV         word ptr -0x18[BP],AX 
387B    8D 5E DE                  LEA         BX,-0x22[BP] 
387E    16                        PUSH        SS 
387F    53                        PUSH        BX 
3880    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
3885    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
388A    89 F8                     MOV         AX,DI 
388C    8C DA                     MOV         DX,DS 
388E    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
3891    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
3894                          L$475:
3894    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3897    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
389A    89 84 18 02               MOV         word ptr 0x218[SI],AX 
389E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
38A1    89 84 1A 02               MOV         word ptr 0x21a[SI],AX 
38A5    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
38A9    85 C0                     TEST        AX,AX 
38AB    75 04                     JNE         L$476 
38AD    85 DB                     TEST        BX,BX 
38AF    74 73                     JE          L$477 
38B1                          L$476:
38B1    8E D8                     MOV         DS,AX 
38B3    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
38B6    24 7F                     AND         AL,0x7f 
38B8    34 C0                     XOR         AL,0xc0 
38BA    04 40                     ADD         AL,0x40 
38BC    98                        CBW         
38BD    89 C3                     MOV         BX,AX 
38BF    D1 E3                     SHL         BX,0x01 
38C1    D1 E3                     SHL         BX,0x01 
38C3    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
38C8    8B 1D                     MOV         BX,word ptr [DI] 
38CA    89 5E F6                  MOV         word ptr -0xa[BP],BX 
38CD    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
38D0    89 46 F8                  MOV         word ptr -0x8[BP],AX 
38D3    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
38D6    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
38DB    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
38E0    89 46 EA                  MOV         word ptr -0x16[BP],AX 
38E3    89 5E EC                  MOV         word ptr -0x14[BP],BX 
38E6    C6 46 EE 04               MOV         byte ptr -0x12[BP],0x04 
38EA    31 C0                     XOR         AX,AX 
38EC    89 46 F0                  MOV         word ptr -0x10[BP],AX 
38EF    89 46 F2                  MOV         word ptr -0xe[BP],AX 
38F2    89 46 F4                  MOV         word ptr -0xc[BP],AX 
38F5    8D 5E EA                  LEA         BX,-0x16[BP] 
38F8    16                        PUSH        SS 
38F9    53                        PUSH        BX 
38FA    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
38FF    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
3904    89 F8                     MOV         AX,DI 
3906    8C DA                     MOV         DX,DS 
3908    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
390B    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
390E    84 C0                     TEST        AL,AL 
3910    75 12                     JNE         L$477 
3912    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3915    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
391B    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
3921    E9 E1 F3                  JMP         L$461 
3924                          L$477:
3924    B0 01                     MOV         AL,0x01 
3926    E9 DC F3                  JMP         L$461 

Routine Size: 290 bytes,    Routine Base: Interface_TEXT + 3807

3929                          void far AppInterface::OnBackButtonPressed( Node far * ):
3929    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
392D    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3932    EA 00 00 00 00            JMP         void far App::PreviousPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 3929

3937                          void far AppInterface::OnForwardButtonPressed( Node far * ):
3937    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
393B    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3940    EA 00 00 00 00            JMP         void far App::NextPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 3937

3945                          void far AppInterface::OnAddressBarSubmit( Node far * ):
3945    53                        PUSH        BX 
3946    51                        PUSH        CX 
3947    56                        PUSH        SI 
3948    89 C3                     MOV         BX,AX 
394A    8E DA                     MOV         DS,DX 
394C    36 8B 0E 00 00            MOV         CX,word ptr SS:App far * far App::app 
3951    36 8B 36 02 00            MOV         SI,word ptr SS:App far * far App::app+0x2 
3956    31 C0                     XOR         AX,AX 
3958    50                        PUSH        AX 
3959    50                        PUSH        AX 
395A    FF 77 16                  PUSH        word ptr 0x16[BX] 
395D    FF 77 14                  PUSH        word ptr 0x14[BX] 
3960    31 DB                     XOR         BX,BX 
3962    89 C8                     MOV         AX,CX 
3964    89 F2                     MOV         DX,SI 
3966    9A 00 00 00 00            CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
396B    89 C8                     MOV         AX,CX 
396D    05 22 1D                  ADD         AX,0x1d22 
3970    31 DB                     XOR         BX,BX 
3972    31 C9                     XOR         CX,CX 
3974    89 F2                     MOV         DX,SI 
3976    0E                        PUSH        CS 
3977    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
397A    E9 DA 03                  JMP         L$509 

Routine Size: 56 bytes,    Routine Base: Interface_TEXT + 3945

397D                          void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ):
397D    56                        PUSH        SI 
397E    55                        PUSH        BP 
397F    89 E5                     MOV         BP,SP 
3981    89 C6                     MOV         SI,AX 
3983    8E DA                     MOV         DS,DX 
3985    8A 46 08                  MOV         AL,byte ptr 0x8[BP] 
3988    85 C9                     TEST        CX,CX 
398A    75 04                     JNE         L$478 
398C    85 DB                     TEST        BX,BX 
398E    74 12                     JE          L$479 
3990                          L$478:
3990    98                        CBW         
3991    50                        PUSH        AX 
3992    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
3996    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
399A    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
399F    E9 9F D9                  JMP         L$222 
39A2                          L$479:
39A2    98                        CBW         
39A3    89 C3                     MOV         BX,AX 
39A5    89 F0                     MOV         AX,SI 
39A7    0E                        PUSH        CS 
39A8    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
39AB    E9 93 D9                  JMP         L$222 

Routine Size: 49 bytes,    Routine Base: Interface_TEXT + 397D

39AE                          void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ):
39AE    51                        PUSH        CX 
39AF    56                        PUSH        SI 
39B0    89 C6                     MOV         SI,AX 
39B2    8E DA                     MOV         DS,DX 
39B4    88 D8                     MOV         AL,BL 
39B6    98                        CBW         
39B7    50                        PUSH        AX 
39B8    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
39BC    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
39C0    BB 9C 05                  MOV         BX,offset L$582 
39C3    B9 00 00                  MOV         CX,Interface_DATA2 
39C6    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
39CB    5E                        POP         SI 
39CC    59                        POP         CX 
39CD    CB                        RETF        

Routine Size: 32 bytes,    Routine Base: Interface_TEXT + 39AE

39CE                          void far AppInterface::ScrollRelative( int ):
39CE    51                        PUSH        CX 
39CF    56                        PUSH        SI 
39D0    89 C6                     MOV         SI,AX 
39D2    89 D1                     MOV         CX,DX 
39D4    8E DA                     MOV         DS,DX 
39D6    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
39DA    89 C2                     MOV         DX,AX 
39DC    01 DA                     ADD         DX,BX 
39DE    89 94 6A 02               MOV         word ptr 0x26a[SI],DX 
39E2    85 D2                     TEST        DX,DX 
39E4    7D 06                     JGE         L$480 
39E6    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
39EC                          L$480:
39EC    8E D9                     MOV         DS,CX 
39EE    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
39F2    81 C3 E0 02               ADD         BX,0x02e0 
39F6    8B 9F 0C 10               MOV         BX,word ptr 0x100c[BX] 
39FA    8E D9                     MOV         DS,CX 
39FC    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3A00    85 DB                     TEST        BX,BX 
3A02    7D 02                     JGE         L$481 
3A04    31 DB                     XOR         BX,BX 
3A06                          L$481:
3A06    8E D9                     MOV         DS,CX 
3A08    3B 9C 6A 02               CMP         BX,word ptr 0x26a[SI] 
3A0C    7D 04                     JGE         L$482 
3A0E    89 9C 6A 02               MOV         word ptr 0x26a[SI],BX 
3A12                          L$482:
3A12    8E D9                     MOV         DS,CX 
3A14    8B 9C 6A 02               MOV         BX,word ptr 0x26a[SI] 
3A18    29 C3                     SUB         BX,AX 
3A1A    89 F0                     MOV         AX,SI 
3A1C    89 CA                     MOV         DX,CX 
3A1E    0E                        PUSH        CS 
3A1F    E8 00 00                  CALL        void far AppInterface::UpdatePageScrollBar() 
3A22    8E D9                     MOV         DS,CX 
3A24    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3A28    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3A2C    05 E0 02                  ADD         AX,0x02e0 
3A2F    9A 00 00 00 00            CALL        void far PageRenderer::OnPageScroll( int ) 
3A34    5E                        POP         SI 
3A35    59                        POP         CX 
3A36    CB                        RETF        

Routine Size: 105 bytes,    Routine Base: Interface_TEXT + 39CE

3A37                          void far AppInterface::ScrollAbsolute( int ):
3A37    56                        PUSH        SI 
3A38    89 C6                     MOV         SI,AX 
3A3A    8E DA                     MOV         DS,DX 
3A3C    2B 9C 6A 02               SUB         BX,word ptr 0x26a[SI] 
3A40    74 04                     JE          L$483 
3A42    0E                        PUSH        CS 
3A43    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3A46                          L$483:
3A46    5E                        POP         SI 
3A47    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Interface_TEXT + 3A37

3A48                          void far AppInterface::CycleNodes( int ):
3A48    51                        PUSH        CX 
3A49    56                        PUSH        SI 
3A4A    57                        PUSH        DI 
3A4B    55                        PUSH        BP 
3A4C    89 E5                     MOV         BP,SP 
3A4E    83 EC 1C                  SUB         SP,0x001c 
3A51    89 C6                     MOV         SI,AX 
3A53    89 56 F6                  MOV         word ptr -0xa[BP],DX 
3A56    89 5E FC                  MOV         word ptr -0x4[BP],BX 
3A59    8E DA                     MOV         DS,DX 
3A5B    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3A5F    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3A62    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3A66    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3A69    85 C0                     TEST        AX,AX 
3A6B    75 16                     JNE         L$484 
3A6D    85 DB                     TEST        BX,BX 
3A6F    75 12                     JNE         L$484 
3A71    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3A75    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3A79    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3A7D    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3A80    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3A83                          L$484:
3A83    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
3A87    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3A8A    8B 94 18 02               MOV         DX,word ptr 0x218[SI] 
3A8E    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3A92    85 C0                     TEST        AX,AX 
3A94    75 04                     JNE         L$485 
3A96    85 D2                     TEST        DX,DX 
3A98    74 4E                     JE          L$488 
3A9A                          L$485:
3A9A    8C D1                     MOV         CX,SS 
3A9C    8D 5E EC                  LEA         BX,-0x14[BP] 
3A9F    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3AA2    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3AA5    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3AAA    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
3AAD    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
3AB0    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3AB3    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3AB7    7C 11                     JL          L$486 
3AB9    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3ABD    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3AC1    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
3AC4    7C 04                     JL          L$486 
3AC6    B0 01                     MOV         AL,0x01 
3AC8    EB 02                     JMP         L$487 
3ACA                          L$486:
3ACA    30 C0                     XOR         AL,AL 
3ACC                          L$487:
3ACC    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
3ACF    84 C0                     TEST        AL,AL 
3AD1    75 15                     JNE         L$488 
3AD3    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3AD6    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3ADA    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3ADE    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3AE2    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3AE5    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3AE8                          L$488:
3AE8    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3AEC    75 06                     JNE         L$489 
3AEE    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3AF2    74 32                     JE          L$492 
3AF4                          L$489:
3AF4    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3AF7    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3AFA    89 F0                     MOV         AX,SI 
3AFC    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3AFF    0E                        PUSH        CS 
3B00    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
3B03    84 C0                     TEST        AL,AL 
3B05    75 1F                     JNE         L$492 
3B07                          L$490:
3B07    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3B0B    75 06                     JNE         L$491 
3B0D    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3B11    74 13                     JE          L$492 
3B13                          L$491:
3B13    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
3B17    7E 10                     JLE         L$493 
3B19    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3B1C    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3B1F    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
3B24    EB 0E                     JMP         L$494 
3B26                          L$492:
3B26    E9 D0 00                  JMP         L$504 
3B29                          L$493:
3B29    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3B2C    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3B2F    9A 00 00 00 00            CALL        Node far * far Node::GetPreviousInTree() 
3B34                          L$494:
3B34    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3B37    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3B3A    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3B3E    75 06                     JNE         L$495 
3B40    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3B44    74 C1                     JE          L$490 
3B46                          L$495:
3B46    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
3B49    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3B4C    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3B4F    24 7F                     AND         AL,0x7f 
3B51    34 C0                     XOR         AL,0xc0 
3B53    04 40                     ADD         AL,0x40 
3B55    98                        CBW         
3B56    89 C3                     MOV         BX,AX 
3B58    D1 E3                     SHL         BX,0x01 
3B5A    D1 E3                     SHL         BX,0x01 
3B5C    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3B61    8B 1D                     MOV         BX,word ptr [DI] 
3B63    89 5E F8                  MOV         word ptr -0x8[BP],BX 
3B66    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
3B69    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3B6C    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3B6F    89 F8                     MOV         AX,DI 
3B71    8C DA                     MOV         DX,DS 
3B73    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
3B76    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
3B7A    84 C0                     TEST        AL,AL 
3B7C    74 89                     JE          L$490 
3B7E    8C D1                     MOV         CX,SS 
3B80    8D 5E E4                  LEA         BX,-0x1c[BP] 
3B83    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3B86    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3B89    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3B8E    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
3B92    75 1F                     JNE         L$498 
3B94    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3B97    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
3B9A    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3B9D    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3BA1    7D 03                     JGE         L$497 
3BA3                          L$496:
3BA3    E9 61 FF                  JMP         L$490 
3BA6                          L$497:
3BA6    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3BAA    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3BAE    3B 46 E6                  CMP         AX,word ptr -0x1a[BP] 
3BB1    7C F0                     JL          L$496 
3BB3                          L$498:
3BB3    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3BB6    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3BB9    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3BBD    7D 04                     JGE         L$499 
3BBF    89 C3                     MOV         BX,AX 
3BC1    EB 16                     JMP         L$500 
3BC3                          L$499:
3BC3    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3BC7    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3BCB    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3BCE    03 5E EA                  ADD         BX,word ptr -0x16[BP] 
3BD1    39 C3                     CMP         BX,AX 
3BD3    7E 0C                     JLE         L$501 
3BD5    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3BD9                          L$500:
3BD9    89 F0                     MOV         AX,SI 
3BDB    8C DA                     MOV         DX,DS 
3BDD    0E                        PUSH        CS 
3BDE    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
3BE1                          L$501:
3BE1    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3BE4    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3BE7    89 F0                     MOV         AX,SI 
3BE9    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3BEC    0E                        PUSH        CS 
3BED    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3BF0    84 C0                     TEST        AL,AL 
3BF2    74 03                     JE          L$503 
3BF4                          L$502:
3BF4    E9 8A E1                  JMP         L$281 
3BF7                          L$503:
3BF7    EB AA                     JMP         L$496 
3BF9                          L$504:
3BF9    31 DB                     XOR         BX,BX 
3BFB    31 C9                     XOR         CX,CX 
3BFD    89 F0                     MOV         AX,SI 
3BFF    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3C02    0E                        PUSH        CS 
3C03    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3C06    EB EC                     JMP         L$502 

Routine Size: 448 bytes,    Routine Base: Interface_TEXT + 3A48

3C08                          void far AppInterface::OnScrollBarMoved( Node far * ):
3C08    53                        PUSH        BX 
3C09    56                        PUSH        SI 
3C0A    89 C3                     MOV         BX,AX 
3C0C    8E DA                     MOV         DS,DX 
3C0E    36 8B 36 00 00            MOV         SI,word ptr SS:App far * far App::app 
3C13    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3C18    8E C2                     MOV         ES,DX 
3C1A    81 C6 22 1D               ADD         SI,0x1d22 
3C1E    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
3C21    26 2B 9C 6A 02            SUB         BX,word ptr ES:0x26a[SI] 
3C26    89 F0                     MOV         AX,SI 
3C28    0E                        PUSH        CS 
3C29    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3C2C    5E                        POP         SI 
3C2D    5B                        POP         BX 
3C2E    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Interface_TEXT + 3C08

3C2F                          void far AppInterface::ToggleStatusAndTitleBar():
3C2F    53                        PUSH        BX 
3C30    51                        PUSH        CX 
3C31    56                        PUSH        SI 
3C32    57                        PUSH        DI 
3C33    55                        PUSH        BP 
3C34    89 E5                     MOV         BP,SP 
3C36    83 EC 16                  SUB         SP,0x0016 
3C39    89 C6                     MOV         SI,AX 
3C3B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3C3E    8E DA                     MOV         DS,DX 
3C40    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3C44    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3C47    8E C2                     MOV         ES,DX 
3C49    26 C4 BC 60 02            LES         DI,dword ptr ES:0x260[SI] 
3C4E    26 8B 55 09               MOV         DX,word ptr ES:0x9[DI] 
3C52    83 7F 05 00               CMP         word ptr 0x5[BX],0x0000 
3C56    7D 04                     JGE         L$505 
3C58    F7 D8                     NEG         AX 
3C5A    F7 DA                     NEG         DX 
3C5C                          L$505:
3C5C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3C5F    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3C63    29 47 05                  SUB         word ptr 0x5[BX],AX 
3C66    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3C69    29 84 06 02               SUB         word ptr 0x206[SI],AX 
3C6D    01 84 0A 02               ADD         word ptr 0x20a[SI],AX 
3C71    C5 9C 58 02               LDS         BX,dword ptr 0x258[SI] 
3C75    29 47 05                  SUB         word ptr 0x5[BX],AX 
3C78    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3C7B    C5 9C 5C 02               LDS         BX,dword ptr 0x25c[SI] 
3C7F    29 47 05                  SUB         word ptr 0x5[BX],AX 
3C82    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3C85    C5 1C                     LDS         BX,dword ptr [SI] 
3C87    29 47 05                  SUB         word ptr 0x5[BX],AX 
3C8A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3C8D    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3C91    29 47 05                  SUB         word ptr 0x5[BX],AX 
3C94    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3C97    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3C9B    01 47 09                  ADD         word ptr 0x9[BX],AX 
3C9E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CA1    C5 9C 60 02               LDS         BX,dword ptr 0x260[SI] 
3CA5    01 57 05                  ADD         word ptr 0x5[BX],DX 
3CA8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CAB    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3CAF    01 57 09                  ADD         word ptr 0x9[BX],DX 
3CB2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CB5    01 94 0A 02               ADD         word ptr 0x20a[SI],DX 
3CB9    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3CBE    C4 3F                     LES         DI,dword ptr [BX] 
3CC0    89 D8                     MOV         AX,BX 
3CC2    8C DA                     MOV         DX,DS 
3CC4    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
3CC8    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3CCD    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
3CD0    8B 07                     MOV         AX,word ptr [BX] 
3CD2    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3CD5    89 7E EA                  MOV         word ptr -0x16[BP],DI 
3CD8    8C 46 EC                  MOV         word ptr -0x14[BP],ES 
3CDB    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
3CE0    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
3CE5    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3CE8    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3CEB    31 C0                     XOR         AX,AX 
3CED    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3CF0    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3CF3    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
3CF7    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3CFA    26 8B 45 0C               MOV         AX,word ptr ES:0xc[DI] 
3CFE    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3D01    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
3D04    30 E4                     XOR         AH,AH 
3D06    50                        PUSH        AX 
3D07    FF 77 02                  PUSH        word ptr 0x2[BX] 
3D0A    FF 37                     PUSH        word ptr [BX] 
3D0C    30 C0                     XOR         AL,AL 
3D0E    50                        PUSH        AX 
3D0F    50                        PUSH        AX 
3D10    8C D1                     MOV         CX,SS 
3D12    8D 5E EA                  LEA         BX,-0x16[BP] 
3D15    89 F8                     MOV         AX,DI 
3D17    8C C2                     MOV         DX,ES 
3D19    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
3D1C    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
3D1F    B8 01 00                  MOV         AX,0x0001 
3D22    50                        PUSH        AX 
3D23    8C D1                     MOV         CX,SS 
3D25    8D 5E EA                  LEA         BX,-0x16[BP] 
3D28    89 F0                     MOV         AX,SI 
3D2A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3D2D    0E                        PUSH        CS 
3D2E    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
3D31    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D34    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3D38    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3D3C    05 E0 02                  ADD         AX,0x02e0 
3D3F    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
3D44                          L$506:
3D44    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3D49    C4 37                     LES         SI,dword ptr [BX] 
3D4B    89 D8                     MOV         AX,BX 
3D4D    8C DA                     MOV         DX,DS 
3D4F    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3D53                          L$507:
3D53    89 EC                     MOV         SP,BP 
3D55                          L$508:
3D55    5D                        POP         BP 
3D56    5F                        POP         DI 
3D57                          L$509:
3D57    5E                        POP         SI 
3D58    59                        POP         CX 
3D59    5B                        POP         BX 
3D5A    CB                        RETF        

Routine Size: 300 bytes,    Routine Base: Interface_TEXT + 3C2F

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	119D 392B 3930 3939 393E 394F 3954 3C11 3C16 
bool far AppInterface::FocusNode( Node far * )
			10DA 139B 2C4B 3978 3BEE 3C04 
bool far AppInterface::HandleContextMenuKey( short unsigned )
			1F7A 
bool far AppInterface::IsInterfaceNode( Node far * )
			0218 0256 12CE 1330 15DB 29D6 2BB1 2C81 2D3C 3B01 
bool far AppInterface::IsOverNode( Node far *, int, int )
			03C0 
bool far Node::IsPointInsideChildren( int, int )
			29E8 2A46 
ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( ))
			2FDE 309A 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			07E9 09B4 0B93 0E7D 221D 23E8 25C7 28AB 
char const far * const far AppInterface::void far DrawContextMenu()::.0::__staticinit[]
			1931 
char const far * const far AppInterface::void far DrawContextMenuRow( int )::.0::__staticinit[]
			1BCB 
char const far * const far AppInterface::void far OpenContextMenu( int, int, Node far *, bool )::.0::__staticinit[]
			1420 
char const far * far AppInterface::GetContextName( Node far *, bool )
			13DA 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			0665 066D 2099 20A1 
Coord far ButtonNode::CalculateSize( Node far * )
			3015 30CD 
DataPack far Assets	1406 1917 1BAB 1DC8 2EA6 2EB9 
ElementStyle const far & far Node::GetStyle()
			369A 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			140B 191C 1BB0 1DCD 2EAB 2EBE 
Font far * far Node::GetStyleFont()
			3684 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			0673 06AF 06B9 06D6 06FE 0713 073D 074C 0769 0790 07CA 086B 087A 0884 08A1 08C9 08DE 0908 0917 0934 095B 0995 0A24 0A31 0A4A 0A56 0A63 0A83 0AA8 0ABD 0AE7 0AF6 0B13 0B3A 0B74 0CEF 0D39 0D48 0D52 0D6F 0D94 0DA9 0DD3 0DE2 0DFF 0E26 0E60 0EDE 20A7 20E3 20ED 210A 2132 2147 2171 2180 219D 21C4 21FE 229F 22AE 22B8 22D5 22FD 2312 233C 234B 2368 238F 23C9 2458 2465 247E 248A 2497 24B7 24DC 24F1 251B 252A 2547 256E 25A8 2725 2767 2776 2780 279D 27C2 27D7 2801 2810 282D 2854 288E 290C 
InputDriver far * far Platform::input
			026E 0321 04C5 054D 05EE 0EF5 0F25 0F30 0F3B 110F 1894 18D1 197D 1C70 1D75 1F0D 1F61 3551 3638 3720 37B7 3CBC 3D47 
int far AppInterface::PickContextMenuAction( int, int )
			1EDC 1F3D 
int far Font::CalculateWidth( char const far *, FontStyle::Type )
			1457 36B6 
MallocWrapper far MemoryManager::interfaceAllocator
			2E55 2F13 2FD9 3095 317C 326D 3366 
memmove_		0844 0A0F 0BEE 0ED7 2278 2443 2622 2905 
Node far * far AppInterface::PickNode( int, int )
			03FC 0486 04F6 
Node far * far Node::GetNextInTree()
			11C2 3514 3B20 
Node far * far Node::GetPreviousInTree()
			3B30 
Node far * far SelectNode::GetActiveDropDownNode()
			2AFB 
NodeHandler far * far Node::nodeHandlers[]
			0F95 2A85 2B29 2BE4 2CB4 2D6F 3794 384D 38C6 3B5F 
ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( ))
			336B 
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			2E5A 
StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & )
			3272 
strchr_			0699 0A36 0BFE 0C15 0C36 0CD0 20CD 246A 2632 2649 266A 2706 
strcpy_			06B4 06EE 0785 07AD 0870 087F 08B9 0950 0978 0A29 0A5E 0A9B 0B2F 0B57 0D3E 0D4D 0D87 0E1B 0E43 20E8 2122 21B9 21E1 22A4 22B3 22ED 2384 23AC 245D 2492 24CF 2563 258B 276C 277B 27B5 2849 2871 2DAB 
strlen_			0833 09FE 0A4F 0BDD 0C8F 0EC6 2267 2432 2483 2611 26C3 28F4 
strncpy_		13F1 1FB9 366F 
strrchr_		0C73 26A7 
strstr_			0682 06DB 0703 0718 0795 07BD 0857 08A6 08CE 08E3 0960 0988 0A88 0AAD 0AC2 0B3F 0B67 0C54 0CBD 0D74 0D99 0DAE 0E2B 0E53 20B6 210F 2137 214C 21C9 21F1 228B 22DA 2302 2317 2394 23BC 24BC 24E1 24F6 2573 259B 2688 26F3 27A2 27C7 27DC 2859 2881 2DC8 
StylePool far & far StylePool::Get()
			34CE 
TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle )
			2F18 
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( ))
			3181 
VideoDriver far * far Platform::video
			0175 10B8 10BD 14AB 14D2 16E1 16F2 186C 18A9 1947 1C20 2E49 2F3D 31EE 3284 32C0 33DD 340E 347F 3493 3578 35CC 3603 36BF 36F2 372F 3CCB 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			061F 0641 205D 2079 
void far App::DownloadURL( char const far * )
			2935 
void far App::NextPage()2021 3941 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			3967 
void far App::PreviousPage()
			10B0 200B 3933 
void far App::ReloadPage()
			10ED 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			02A2 02AD 0F5A 39A9 
void far AppInterface::CloseContextMenu( bool )
			01E7 1362 1E23 1EC6 1F5A 1FE6 
void far AppInterface::CycleNodes( int )
			110A 
void far AppInterface::DrawContextMenu()
			1574 
void far AppInterface::DrawContextMenuRow( int )
			1E44 1E52 1EF9 1F08 
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			01C1 18ED 3D2F 
void far AppInterface::ExecuteContextMenuAction( int )
			1E85 1F4C 
void far AppInterface::GenerateInterfaceNodes()
			0132 
void far AppInterface::HandleClick( int, int )
			0513 
void far AppInterface::HandleDrag( int, int )
			0548 
void far AppInterface::HandleRelease( int, int )
			057E 
void far AppInterface::OnAddressBarSubmit( Node far * )
			316A 316E 
void far AppInterface::OnBackButtonPressed( Node far * )
			2FCB 2FCF 
void far AppInterface::OnForwardButtonPressed( Node far * )
			3087 308B 
void far AppInterface::OnScrollBarMoved( Node far * )
			3343 3347 
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			04BD 1647 
void far AppInterface::OpenContextMenuForKeyboard()
			113A 
void far AppInterface::RedrawAfterContextMenu()
			168D 
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			17F9 1814 182D 1849 
void far AppInterface::ScrollAbsolute( int )
			1072 1219 3BDF 
void far AppInterface::ScrollRelative( int )
			1182 3A44 3C2A 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0EEE 0F1C 115D 156A 299E 
void far AppInterface::SetTitle( char const far * )
			0160 
void far AppInterface::ToggleStatusAndTitleBar()
			10FB 
void far AppInterface::TransformScreenToPage( int far &, int far & )
			2A38 2AF8 2BC8 2C98 2D53 
void far AppInterface::UpdateContextMenu( int, int, int )
			037A 
void far AppInterface::UpdatePageScrollBar()
			02B6 3A20 
void far MemoryDebugLog( char const far *, ... )
			0127 013D 014D 016B 01AB 01CC 1556 166B 17A3 1FD4 291B 2961 2987 2E33 2E99 2ED6 2EE6 2FB3 2FC3 3152 3162 3255 3265 332B 333B 344B 34C6 34E5 34F5 3547 356E 3592 35C2 35DA 362E 364D 
void far MemoryManager::GenerateMemoryReport( char far * )
			1149 
void far Node::AddChild( Node far * )
			2F98 3082 312F 323D 32E7 3431 
void far Node::CalculateEncapsulatingRect( Rect far & )
			15FC 3AA6 3B8A 
void far Node::Redraw()	2DB8 2E16 
void far Node::SetStyle( ElementStyle const far & )
			2E7E 3310 
void far PageRenderer::DrawAll( DrawContext far &, Node far * )
			35B5 
void far PageRenderer::MarkScreenRegionDirty( int, int, int, int )
			17C9 
void far PageRenderer::OnPageScroll( int )
			3A30 
void far PageRenderer::RefreshAll()
			1032 3D40 
void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType )
			399B 39C7 
void far VideoDriver::InvertVideoOutput()
			10C0 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000054 bytes
0000                          char const far * const far AppInterface::void far OpenContextMenu( int, int, Node far *, bool )::.0::__staticinit[]:
0000    9D 05 00 00                                     DD	L$583
0004    A5 05 00 00                                     DD	L$584
0008    B0 05 00 00                                     DD	L$585
000C    B9 05 00 00                                     DD	L$586
0010    C3 05 00 00                                     DD	L$587
0014    C7 05 00 00                                     DD	L$588
0018    00 00 00 00                                     ....
001C                          char const far * const far AppInterface::void far DrawContextMenu()::.0::__staticinit[]:
001C    D0 05 00 00                                     DD	L$589
0020    D8 05 00 00                                     DD	L$590
0024    E3 05 00 00                                     DD	L$591
0028    EC 05 00 00                                     DD	L$592
002C    F6 05 00 00                                     DD	L$593
0030    FA 05 00 00                                     DD	L$594
0034    00 00 00 00                                     ....
0038                          char const far * const far AppInterface::void far DrawContextMenuRow( int )::.0::__staticinit[]:
0038    03 06 00 00                                     DD	L$595
003C    0B 06 00 00                                     DD	L$596
0040    16 06 00 00                                     DD	L$597
0044    1F 06 00 00                                     DD	L$598
0048    29 06 00 00                                     DD	L$599
004C    2D 06 00 00                                     DD	L$600
0050    00 00 00 00                                     ....

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: Interface_DATA1 PARA USE16 00000000 bytes

Segment: Interface_DATA2 BYTE USE16 00000636 bytes
0000                          L$510:
0000    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
0010    20 6E 6F 64 65 73 20 62 65 67 69 6E 00           nodes begin.
001D                          L$511:
001D    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
002D    20 6E 6F 64 65 73 20 64 6F 6E 65 00              nodes done.
0039                          L$512:
0039    42 4F 4F 54 20 75 69 20 73 65 74 20 74 69 74 6C BOOT ui set titl
0049    65 20 62 65 67 69 6E 00                         e begin.
0051                          L$513:
0051    4D 69 63 72 6F 57 65 62 00                      MicroWeb.
005A                          L$514:
005A    42 4F 4F 54 20 75 69 20 73 65 74 20 74 69 74 6C BOOT ui set titl
006A    65 20 64 6F 6E 65 00                            e done.
0071                          L$515:
0071    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
0081    65 72 66 61 63 65 20 62 65 67 69 6E 00          erface begin.
008E                          L$516:
008E    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
009E    65 72 66 61 63 65 20 64 6F 6E 65 00             erface done.
00AA                          L$517:
00AA    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
00BA    4C 69 6E 6B 4E 6F 64 65 2E 68 00                LinkNode.h.
00C5                          L$518:
00C5    3A 2F 2F 00                                     ://.
00C9                          L$519:
00C9    2F 2E 2F 00                                     /./.
00CD                          L$520:
00CD    2F 2E 2E 2F 00                                  /../.
00D2                          L$521:
00D2    3A 2F 2F 00                                     ://.
00D6                          L$522:
00D6    2F 2E 2E 2F 00                                  /../.
00DB                          L$523:
00DB    2F 2E 2E 2F 00                                  /../.
00E0                          L$524:
00E0    2F 2F 00                                        //.
00E3                          L$525:
00E3    68 74 74 70 3A 00                               http:.
00E9                          L$526:
00E9    3A 2F 2F 00                                     ://.
00ED                          L$527:
00ED    3A 2F 2F 00                                     ://.
00F1                          L$528:
00F1    68 74 74 70 3A 2F 2F 00                         http://.
00F9                          L$529:
00F9    70 61 67 65 00                                  page.
00FE                          L$530:
00FE    73 63 72 65 65 6E 00                            screen.
0105                          L$531:
0105    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
0111                          L$532:
0111    73 74 61 74 75 73 20 62 61 72 00                status bar.
011C                          L$533:
011C    62 61 63 6B 20 62 75 74 74 6F 6E 00             back button.
0128                          L$534:
0128    66 6F 72 77 61 72 64 20 62 75 74 74 6F 6E 00    forward button.
0137                          L$535:
0137    73 63 72 6F 6C 6C 20 62 61 72 00                scroll bar.
0142                          L$536:
0142    6C 69 6E 6B 00                                  link.
0147                          L$537:
0147    69 6D 61 67 65 00                               image.
014D                          L$538:
014D    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
0159                          L$539:
0159    74 65 78 74 20 66 69 65 6C 64 00                text field.
0164                          L$540:
0164    62 75 74 74 6F 6E 00                            button.
016B                          L$541:
016B    73 65 6C 65 63 74 00                            select.
0172                          L$542:
0172    63 68 65 63 6B 62 6F 78 00                      checkbox.
017B                          L$543:
017B    74 65 78 74 00                                  text.
0180                          L$544:
0180    69 6E 74 65 72 66 61 63 65 00                   interface.
018A                          L$545:
018A    70 61 67 65 00                                  page.
018F                          L$546:
018F    43 54 58 20 6D 65 6E 75 20 6F 70 65 6E 20 78 3D CTX menu open x=
019F    25 64 20 79 3D 25 64 20 6E 6F 64 65 3D 25 70 20 %d y=%d node=%p 
01AF    63 6F 6E 74 65 78 74 3D 25 73 00                context=%s.
01BA                          L$547:
01BA    43 54 58 20 6D 65 6E 75 20 63 6C 6F 73 65 20 72 CTX menu close r
01CA    65 64 72 61 77 3D 25 64 20 63 6F 6E 74 65 78 74 edraw=%d context
01DA    3D 25 73 00                                     =%s.
01DE                          L$548:
01DE    43 54 58 20 72 65 64 72 61 77 20 72 65 63 74 20 CTX redraw rect 
01EE    78 3D 25 64 20 79 3D 25 64 20 77 3D 25 64 20 68 x=%d y=%d w=%d h
01FE    3D 25 64 20 70 61 67 65 3D 25 64 00             =%d page=%d.
020A                          L$549:
020A    43 54 58 20 61 63 74 69 6F 6E 3D 25 64 20 6E 6F CTX action=%d no
021A    64 65 3D 25 70 20 63 6F 6E 74 65 78 74 3D 25 73 de=%p context=%s
022A    00                                              .
022B                          L$550:
022B    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 6C 69 6E CTX download lin
023B    6B 20 75 72 6C 3D 25 73 00                      k url=%s.
0244                          L$551:
0244    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 63 75 72 CTX download cur
0254    72 65 6E 74 20 75 72 6C 3D 25 73 00             rent url=%s.
0260                          L$552:
0260    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 75 6E 61 CTX download una
0270    76 61 69 6C 61 62 6C 65 20 63 75 72 72 65 6E 74 vailable current
0280    20 55 52 4C 20 65 6D 70 74 79 00                 URL empty.
028B                          L$553:
028B    4E 6F 20 63 75 72 72 65 6E 74 20 70 61 67 65 20 No current page 
029B    74 6F 20 64 6F 77 6E 6C 6F 61 64 00             to download.
02A7                          L$554:
02A7    53 68 6F 77 20 48 54 4D 4C 20 73 65 6C 65 63 74 Show HTML select
02B7    65 64 00                                        ed.
02BA                          L$555:
02BA    23 00                                           #.
02BC                          L$556:
02BC    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 72 6F BOOT ui nodes ro
02CC    6F 74 20 62 65 67 69 6E 00                      ot begin.
02D5                          L$557:
02D5    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 72 6F BOOT ui nodes ro
02E5    6F 74 20 64 6F 6E 65 20 72 6F 6F 74 3D 25 70 00 ot done root=%p.
02F5                          L$558:
02F5    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 66 6F BOOT ui nodes fo
0305    6E 74 73 20 64 6F 6E 65 20 66 6F 6E 74 3D 25 70 nts done font=%p
0315    20 73 6D 61 6C 6C 3D 25 70 00                    small=%p.
031F                          L$559:
031F    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 BOOT ui nodes ti
032F    74 6C 65 20 62 65 67 69 6E 00                   tle begin.
0339                          L$560:
0339    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 BOOT ui nodes ti
0349    74 6C 65 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 70 tle done node=%p
0359    00                                              .
035A                          L$561:
035A    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
036A    74 74 6F 6E 73 20 62 65 67 69 6E 00             ttons begin.
0376                          L$562:
0376    20 3C 20 00                                      < .
037A                          L$563:
037A    20 3E 20 00                                      > .
037E                          L$564:
037E    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
038E    74 74 6F 6E 73 20 64 6F 6E 65 20 62 61 63 6B 3D ttons done back=
039E    25 70 20 66 6F 72 77 61 72 64 3D 25 70 00       %p forward=%p.
03AC                          L$565:
03AC    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 BOOT ui nodes ad
03BC    64 72 65 73 73 20 62 65 67 69 6E 00             dress begin.
03C8                          L$566:
03C8    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 BOOT ui nodes ad
03D8    64 72 65 73 73 20 64 6F 6E 65 20 6E 6F 64 65 3D dress done node=
03E8    25 70 00                                        %p.
03EB                          L$567:
03EB    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 74 BOOT ui nodes st
03FB    61 74 75 73 20 62 65 67 69 6E 00                atus begin.
0406                          L$568:
0406    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 74 BOOT ui nodes st
0416    61 74 75 73 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 atus done node=%
0426    70 00                                           p.
0428                          L$569:
0428    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 BOOT ui nodes sc
0438    72 6F 6C 6C 62 61 72 20 62 65 67 69 6E 00       rollbar begin.
0446                          L$570:
0446    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 BOOT ui nodes sc
0456    72 6F 6C 6C 62 61 72 20 64 6F 6E 65 20 6E 6F 64 rollbar done nod
0466    65 3D 25 70 00                                  e=%p.
046B                          L$571:
046B    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
047B    72 6B 20 73 74 79 6C 65 73 20 62 65 67 69 6E 00 rk styles begin.
048B                          L$572:
048B    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
049B    72 6B 20 73 74 79 6C 65 73 20 64 6F 6E 65 00    rk styles done.
04AA                          L$573:
04AA    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
04BA    72 6B 20 6C 61 79 6F 75 74 20 62 65 67 69 6E 00 rk layout begin.
04CA                          L$574:
04CA    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
04DA    72 6B 20 6C 61 79 6F 75 74 20 64 6F 6E 65 00    rk layout done.
04E9                          L$575:
04E9    42 4F 4F 54 20 75 69 20 64 72 61 77 20 68 69 64 BOOT ui draw hid
04F9    65 20 6D 6F 75 73 65 20 62 65 67 69 6E 00       e mouse begin.
0507                          L$576:
0507    42 4F 4F 54 20 75 69 20 64 72 61 77 20 63 6C 65 BOOT ui draw cle
0517    61 72 20 62 65 67 69 6E 00                      ar begin.
0520                          L$577:
0520    42 4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 BOOT ui draw nod
0530    65 73 20 62 65 67 69 6E 00                      es begin.
0539                          L$578:
0539    42 4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 BOOT ui draw nod
0549    65 73 20 64 6F 6E 65 00                         es done.
0551                          L$579:
0551    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 69 76 BOOT ui draw div
0561    69 64 65 72 20 62 65 67 69 6E 00                ider begin.
056C                          L$580:
056C    42 4F 4F 54 20 75 69 20 64 72 61 77 20 73 68 6F BOOT ui draw sho
057C    77 20 6D 6F 75 73 65 20 62 65 67 69 6E 00       w mouse begin.
058A                          L$581:
058A    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 6F 6E BOOT ui draw don
059A    65 00                                           e.
059C                          L$582:
059C    00                                              .
059D                          L$583:
059D    47 6F 20 42 61 63 6B 00                         Go Back.
05A5                          L$584:
05A5    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
05B0                          L$585:
05B0    44 6F 77 6E 6C 6F 61 64 00                      Download.
05B9                          L$586:
05B9    53 68 6F 77 20 48 54 4D 4C 00                   Show HTML.
05C3                          L$587:
05C3    2A 2A 2A 00                                     ***.
05C7                          L$588:
05C7    43 6F 6E 74 65 78 74 3A 00                      Context:.
05D0                          L$589:
05D0    47 6F 20 42 61 63 6B 00                         Go Back.
05D8                          L$590:
05D8    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
05E3                          L$591:
05E3    44 6F 77 6E 6C 6F 61 64 00                      Download.
05EC                          L$592:
05EC    53 68 6F 77 20 48 54 4D 4C 00                   Show HTML.
05F6                          L$593:
05F6    2A 2A 2A 00                                     ***.
05FA                          L$594:
05FA    43 6F 6E 74 65 78 74 3A 00                      Context:.
0603                          L$595:
0603    47 6F 20 42 61 63 6B 00                         Go Back.
060B                          L$596:
060B    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
0616                          L$597:
0616    44 6F 77 6E 6C 6F 61 64 00                      Download.
061F                          L$598:
061F    53 68 6F 77 20 48 54 4D 4C 00                   Show HTML.
0629                          L$599:
0629    2A 2A 2A 00                                     ***.
062D                          L$600:
062D    43 6F 6E 74 65 78 74 3A 00                      Context:.

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Interface_TEXT' 00000018 bytes
0000                          L$601:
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
0015    75 04                     JNE         L$602 
0017    85 C0                     TEST        AX,AX 
0019    74 39                     JE          L$604 
001B                          L$602:
001B    89 C3                     MOV         BX,AX 
001D    89 D1                     MOV         CX,DX 
001F    B8 1E 00                  MOV         AX,0x001e 
0022    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0027    85 D2                     TEST        DX,DX 
0029    75 04                     JNE         L$603 
002B    85 C0                     TEST        AX,AX 
002D    74 29                     JE          L$605 
002F                          L$603:
002F    BB 01 00                  MOV         BX,0x0001 
0032    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0037    05 14 00                  ADD         AX,0x0014 
003A    8C D1                     MOV         CX,SS 
003C    8D 5E 0E                  LEA         BX,0xe[BP] 
003F    9A 00 00 00 00            CALL        L$601 
0044    8E DA                     MOV         DS,DX 
0046    89 C3                     MOV         BX,AX 
0048    83 EB 14                  SUB         BX,0x0014 
004B    C7 47 1C FF FF            MOV         word ptr 0x1c[BX],0xffff 
0050    89 D8                     MOV         AX,BX 
0052    EB 04                     JMP         L$605 
0054                          L$604:
0054    31 C0                     XOR         AX,AX 
0056    31 D2                     XOR         DX,DX 
0058                          L$605:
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
0012    75 04                     JNE         L$606 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$607 
0018                          L$606:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$608 
0026                          L$607:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$608:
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
0012    75 04                     JNE         L$609 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$610 
0018                          L$609:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$611 
0026                          L$610:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$611:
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
			Interface_TEXT		00003807
bool far AppInterface::HandleContextMenuKey( short unsigned )
			Interface_TEXT		00001DF8
bool far AppInterface::IsInterfaceNode( Node far * )
			Interface_TEXT		000037C6
bool far AppInterface::IsOverNode( Node far *, int, int )
			Interface_TEXT		000029BB
char const far * far AppInterface::GetContextName( Node far *, bool )
			Interface_TEXT		00001234
far AppInterface::AppInterface( App far & )
			Interface_TEXT		00000000
int far AppInterface::PickContextMenuAction( int, int )
			Interface_TEXT		00001D88
Node far * far AppInterface::PickNode( int, int )
			Interface_TEXT		00002A56
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			Interface_TEXT		000039AE
void far AppInterface::CloseContextMenu( bool )
			Interface_TEXT		0000164C
void far AppInterface::CycleNodes( int )
			Interface_TEXT		00003A48
void far AppInterface::DrawContextMenu()
			Interface_TEXT		000018F7
void far AppInterface::DrawContextMenuRow( int )
			Interface_TEXT		00001B7F
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			Interface_TEXT		0000352C
void far AppInterface::ExecuteContextMenuAction( int )
			Interface_TEXT		00001F8D
void far AppInterface::GenerateInterfaceNodes()
			Interface_TEXT		00002E1E
void far AppInterface::HandleClick( int, int )
			Interface_TEXT		00002B83
void far AppInterface::HandleDrag( int, int )
			Interface_TEXT		00002C50
void far AppInterface::HandleRelease( int, int )
			Interface_TEXT		00002D0B
void far AppInterface::Init()
			Interface_TEXT		00000110
void far AppInterface::OnAddressBarSubmit( Node far * )
			Interface_TEXT		00003945
void far AppInterface::OnBackButtonPressed( Node far * )
			Interface_TEXT		00003929
void far AppInterface::OnForwardButtonPressed( Node far * )
			Interface_TEXT		00003937
void far AppInterface::OnScrollBarMoved( Node far * )
			Interface_TEXT		00003C08
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			Interface_TEXT		00001346
void far AppInterface::OpenContextMenuForKeyboard()
			Interface_TEXT		0000157E
void far AppInterface::RedrawAfterContextMenu()
			Interface_TEXT		00001691
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			Interface_TEXT		0000184E
void far AppInterface::Reset()
			Interface_TEXT		000001D6
void far AppInterface::ScrollAbsolute( int )
			Interface_TEXT		00003A37
void far AppInterface::ScrollRelative( int )
			Interface_TEXT		000039CE
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			Interface_TEXT		0000397D
void far AppInterface::SetTitle( char const far * )
			Interface_TEXT		00003657
void far AppInterface::ToggleStatusAndTitleBar()
			Interface_TEXT		00003C2F
void far AppInterface::TransformScreenToPage( int far &, int far & )
			Interface_TEXT		00002B5A
void far AppInterface::Update()
			Interface_TEXT		0000030D
void far AppInterface::UpdateAddressBar( URL const far & )
			Interface_TEXT		00002D96
void far AppInterface::UpdateContextMenu( int, int, int )
			Interface_TEXT		00001EA5
void far AppInterface::UpdatePageScrollBar()
			Interface_TEXT		00002DDA
