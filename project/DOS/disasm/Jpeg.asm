Module: F:\DOS\MICROWEB\dev\src\Image\Jpeg.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Jpeg_TEXT BYTE USE16 00001B0E bytes
0000                          long far TicksToMs( long unsigned ):
0000    C3                        RET         

Routine Size: 1 bytes,    Routine Base: Jpeg_TEXT + 0000

0001                          far JpegDecoder::JpegDecoder():
0001    53                        PUSH        BX 
0002    56                        PUSH        SI 
0003    89 C3                     MOV         BX,AX 
0005    8E DA                     MOV         DS,DX 
0007    C7 07 00 00               MOV         word ptr [BX],0x0000 
000B    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0010    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0015    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
001A    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
001E    C7 47 0A 04 00            MOV         word ptr 0xa[BX],offset void (far * const far __vftbl[])()+0x4 
0023    C7 47 0C 00 00            MOV         word ptr 0xc[BX],seg void (far * const far __vftbl[])() 
0028    B8 00 00                  MOV         AX,seg char unsigned const far __typesig[] 
002B    50                        PUSH        AX 
002C    B8 00 00                  MOV         AX,offset char unsigned const far __typesig[] 
002F    50                        PUSH        AX 
0030    8D 47 0E                  LEA         AX,0xe[BX] 
0033    BB 00 02                  MOV         BX,0x0200 
0036    9A 00 00 00 00            CALL        __wcpp_4_ctor_array__ 
003B    8E DA                     MOV         DS,DX 
003D    89 C3                     MOV         BX,AX 
003F    83 EB 0E                  SUB         BX,0x000e 
0042    C7 87 0E 12 00 00         MOV         word ptr 0x120e[BX],0x0000 
0048    C7 87 10 12 00 00         MOV         word ptr 0x1210[BX],0x0000 
004E    C7 87 12 12 00 00         MOV         word ptr 0x1212[BX],0x0000 
0054    C7 87 14 12 00 00         MOV         word ptr 0x1214[BX],0x0000 
005A    C7 87 16 12 00 00         MOV         word ptr 0x1216[BX],0x0000 
0060    C7 87 18 12 00 00         MOV         word ptr 0x1218[BX],0x0000 
0066    C7 87 1A 12 00 00         MOV         word ptr 0x121a[BX],0x0000 
006C    C6 87 1C 12 00            MOV         byte ptr 0x121c[BX],0x00 
0071    C7 87 1E 12 00 00         MOV         word ptr 0x121e[BX],0x0000 
0077    C7 87 20 12 00 00         MOV         word ptr 0x1220[BX],0x0000 
007D    C7 87 22 12 00 00         MOV         word ptr 0x1222[BX],0x0000 
0083    C7 87 24 12 00 00         MOV         word ptr 0x1224[BX],0x0000 
0089    C7 87 26 12 00 03         MOV         word ptr 0x1226[BX],0x0300 
008F    C6 87 28 12 00            MOV         byte ptr 0x1228[BX],0x00 
0094    C7 47 0A 04 00            MOV         word ptr 0xa[BX],offset void (far * const far __vftbl[])()+0x4 
0099    C7 47 0C 00 00            MOV         word ptr 0xc[BX],seg void (far * const far __vftbl[])() 
009E    31 C0                     XOR         AX,AX 
00A0                          L$1:
00A0    89 C2                     MOV         DX,AX 
00A2    D1 E2                     SHL         DX,0x01 
00A4    89 DE                     MOV         SI,BX 
00A6    01 D6                     ADD         SI,DX 
00A8    C7 84 0E 0E 00 00         MOV         word ptr 0xe0e[SI],0x0000 
00AE    40                        INC         AX 
00AF    3D 00 02                  CMP         AX,0x0200 
00B2    7C EC                     JL          L$1 
00B4    89 D8                     MOV         AX,BX 
00B6    8C DA                     MOV         DX,DS 
00B8    5E                        POP         SI 
00B9    5B                        POP         BX 
00BA    CB                        RETF        

Routine Size: 186 bytes,    Routine Base: Jpeg_TEXT + 0001

00BB                          void far JpegDecoder::Process( char unsigned far *, int unsigned ):
00BB    56                        PUSH        SI 
00BC    57                        PUSH        DI 
00BD    55                        PUSH        BP 
00BE    89 E5                     MOV         BP,SP 
00C0    89 C6                     MOV         SI,AX 
00C2    89 D7                     MOV         DI,DX 
00C4    8E DA                     MOV         DS,DX 
00C6    80 7C 08 01               CMP         byte ptr 0x8[SI],0x01 
00CA    75 2F                     JNE         L$3 
00CC    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
00CF    85 C0                     TEST        AX,AX 
00D1    74 18                     JE          L$2 
00D3    50                        PUSH        AX 
00D4    89 F0                     MOV         AX,SI 
00D6    0E                        PUSH        CS 
00D7    E8 00 00                  CALL        bool far JpegDecoder::AppendInput( char unsigned far *, int unsigned ) 
00DA    84 C0                     TEST        AL,AL 
00DC    75 0D                     JNE         L$2 
00DE    BB 03 00                  MOV         BX,0x0003 
00E1    89 F0                     MOV         AX,SI 
00E3    89 FA                     MOV         DX,DI 
00E5    0E                        PUSH        CS 
00E6    E8 00 00                  CALL        void far JpegDecoder::SetError( __anonymous_enum ) 
00E9    EB 10                     JMP         L$3 
00EB                          L$2:
00EB    8E DF                     MOV         DS,DI 
00ED    80 7C 09 00               CMP         byte ptr 0x9[SI],0x00 
00F1    74 0B                     JE          L$4 
00F3    89 F0                     MOV         AX,SI 
00F5    89 FA                     MOV         DX,DI 
00F7    0E                        PUSH        CS 
00F8    E8 00 00                  CALL        bool far JpegDecoder::TryReadDimensions() 
00FB                          L$3:
00FB    E9 F5 01                  JMP         L$26 
00FE                          L$4:
00FE    80 BC 1A 12 00            CMP         byte ptr 0x121a[SI],0x00 
0103    75 0C                     JNE         L$5 
0105    89 F0                     MOV         AX,SI 
0107    89 FA                     MOV         DX,DI 
0109    0E                        PUSH        CS 
010A    E8 00 00                  CALL        bool far JpegDecoder::TryPrepare() 
010D    84 C0                     TEST        AL,AL 
010F    74 1E                     JE          L$6 
0111                          L$5:
0111    8E DF                     MOV         DS,DI 
0113    80 7C 09 00               CMP         byte ptr 0x9[SI],0x00 
0117    75 16                     JNE         L$6 
0119    80 BC 1B 12 00            CMP         byte ptr 0x121b[SI],0x00 
011E    75 0F                     JNE         L$6 
0120    80 BC 19 12 00            CMP         byte ptr 0x1219[SI],0x00 
0125    74 08                     JE          L$6 
0127    89 F0                     MOV         AX,SI 
0129    89 FA                     MOV         DX,DI 
012B    0E                        PUSH        CS 
012C    E8 00 00                  CALL        bool far JpegDecoder::DecodeImage() 
012F                          L$6:
012F    E9 C1 01                  JMP         L$26 

Routine Size: 119 bytes,    Routine Base: Jpeg_TEXT + 00BB

0132                          bool far JpegDecoder::AppendInput( char unsigned far *, int unsigned ):
0132    56                        PUSH        SI 
0133    57                        PUSH        DI 
0134    55                        PUSH        BP 
0135    89 E5                     MOV         BP,SP 
0137    83 EC 0C                  SUB         SP,0x000c 
013A    50                        PUSH        AX 
013B    52                        PUSH        DX 
013C    53                        PUSH        BX 
013D    51                        PUSH        CX 
013E                          L$7:
013E    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0142    76 4A                     JBE         L$11 
0144    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0147    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
014A    8B 87 0E 12               MOV         AX,word ptr 0x120e[BX] 
014E    85 C0                     TEST        AX,AX 
0150    74 0F                     JE          L$8 
0152    89 C3                     MOV         BX,AX 
0154    D1 E3                     SHL         BX,0x01 
0156    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
0159    81 BF 0C 0E 00 04         CMP         word ptr 0xe0c[BX],0x0400 
015F    72 30                     JB          L$12 
0161                          L$8:
0161    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0164    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0167    8B 87 0E 12               MOV         AX,word ptr 0x120e[BX] 
016B    3D 00 02                  CMP         AX,0x0200 
016E    72 24                     JB          L$13 
0170    50                        PUSH        AX 
0171    FF B7 12 12               PUSH        word ptr 0x1212[BX] 
0175    FF B7 10 12               PUSH        word ptr 0x1210[BX] 
0179    B8 00 00                  MOV         AX,Jpeg_DATA2 
017C    50                        PUSH        AX 
017D    B8 00 00                  MOV         AX,offset L$260 
0180                          L$9:
0180    50                        PUSH        AX 
0181    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0186    83 C4 0A                  ADD         SP,0x000a 
0189                          L$10:
0189    30 C0                     XOR         AL,AL 
018B    E9 63 01                  JMP         L$25 
018E                          L$11:
018E    E9 5E 01                  JMP         L$24 
0191                          L$12:
0191    E9 80 00                  JMP         L$16 
0194                          L$13:
0194    BB 00 04                  MOV         BX,0x0400 
0197    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
019A    8C D2                     MOV         DX,SS 
019C    8D 76 F4                  LEA         SI,-0xc[BP] 
019F    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
01A4    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
01A7    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
01AA    8B 87 0E 12               MOV         AX,word ptr 0x120e[BX] 
01AE    BA 07 00                  MOV         DX,0x0007 
01B1    F7 EA                     IMUL        DX 
01B3    01 C3                     ADD         BX,AX 
01B5    1E                        PUSH        DS 
01B6    07                        POP         ES 
01B7    8D 7F 0E                  LEA         DI,0xe[BX] 
01BA    16                        PUSH        SS 
01BB    1F                        POP         DS 
01BC    8D 76 F4                  LEA         SI,-0xc[BP] 
01BF    A5                        MOVSW       
01C0    A5                        MOVSW       
01C1    A5                        MOVSW       
01C2    A4                        MOVSB       
01C3    06                        PUSH        ES 
01C4    1F                        POP         DS 
01C5    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
01C8    8B 87 0E 12               MOV         AX,word ptr 0x120e[BX] 
01CC    BA 07 00                  MOV         DX,0x0007 
01CF    F7 EA                     IMUL        DX 
01D1    83 C3 0E                  ADD         BX,0x000e 
01D4    01 C3                     ADD         BX,AX 
01D6    8A 07                     MOV         AL,byte ptr [BX] 
01D8    84 C0                     TEST        AL,AL 
01DA    76 04                     JBE         L$14 
01DC    3C 04                     CMP         AL,0x04 
01DE    76 1B                     JBE         L$15 
01E0                          L$14:
01E0    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
01E3    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
01E6    FF B7 12 12               PUSH        word ptr 0x1212[BX] 
01EA    FF B7 10 12               PUSH        word ptr 0x1210[BX] 
01EE    FF B7 0E 12               PUSH        word ptr 0x120e[BX] 
01F2    B8 00 00                  MOV         AX,Jpeg_DATA2 
01F5    50                        PUSH        AX 
01F6    B8 2A 00                  MOV         AX,offset L$261 
01F9    EB 85                     JMP         L$9 
01FB                          L$15:
01FB    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
01FE    8B 9F 0E 12               MOV         BX,word ptr 0x120e[BX] 
0202    D1 E3                     SHL         BX,0x01 
0204    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
0207    C7 87 0E 0E 00 00         MOV         word ptr 0xe0e[BX],0x0000 
020D    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0210    FF 87 0E 12               INC         word ptr 0x120e[BX] 
0214                          L$16:
0214    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0217    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
021A    8B 87 0E 12               MOV         AX,word ptr 0x120e[BX] 
021E    48                        DEC         AX 
021F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0222    89 C3                     MOV         BX,AX 
0224    D1 E3                     SHL         BX,0x01 
0226    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
0229    8B 87 0E 0E               MOV         AX,word ptr 0xe0e[BX] 
022D    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0230    BE 00 04                  MOV         SI,0x0400 
0233    29 C6                     SUB         SI,AX 
0235    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0238    39 C6                     CMP         SI,AX 
023A    76 02                     JBE         L$17 
023C    89 C6                     MOV         SI,AX 
023E                          L$17:
023E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0241    BA 07 00                  MOV         DX,0x0007 
0244    F7 EA                     IMUL        DX 
0246    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
0249    83 C7 0E                  ADD         DI,0x000e 
024C    01 C7                     ADD         DI,AX 
024E    B8 90 00                  MOV         AX,0x0090 
0251    50                        PUSH        AX 
0252    BB 5C 00                  MOV         BX,offset L$262 
0255    B9 00 00                  MOV         CX,Jpeg_DATA2 
0258    89 F8                     MOV         AX,DI 
025A    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
025D    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0262    85 D2                     TEST        DX,DX 
0264    75 07                     JNE         L$18 
0266    85 C0                     TEST        AX,AX 
0268    75 03                     JNE         L$18 
026A    E9 1C FF                  JMP         L$10 
026D                          L$18:
026D    56                        PUSH        SI 
026E    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
0271    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0274    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
0277    9A 00 00 00 00            CALL        memcpy_ 
027C    89 F8                     MOV         AX,DI 
027E    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0281    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
0286    31 C0                     XOR         AX,AX 
0288    EB 0D                     JMP         L$21 
028A                          L$19:
028A    30 D2                     XOR         DL,DL 
028C                          L$20:
028C    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
028F    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0292    88 97 18 12               MOV         byte ptr 0x1218[BX],DL 
0296    40                        INC         AX 
0297                          L$21:
0297    39 F0                     CMP         AX,SI 
0299    73 2A                     JAE         L$23 
029B    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
029E    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
02A1    01 C3                     ADD         BX,AX 
02A3    8A 17                     MOV         DL,byte ptr [BX] 
02A5    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
02A8    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
02AB    80 BF 18 12 00            CMP         byte ptr 0x1218[BX],0x00 
02B0    74 0A                     JE          L$22 
02B2    80 FA D9                  CMP         DL,0xd9 
02B5    75 05                     JNE         L$22 
02B7    C6 87 19 12 01            MOV         byte ptr 0x1219[BX],0x01 
02BC                          L$22:
02BC    80 FA FF                  CMP         DL,0xff 
02BF    75 C9                     JNE         L$19 
02C1    B2 01                     MOV         DL,0x01 
02C3    EB C7                     JMP         L$20 
02C5                          L$23:
02C5    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
02C8    01 F0                     ADD         AX,SI 
02CA    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
02CD    D1 E3                     SHL         BX,0x01 
02CF    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
02D2    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
02D5    89 87 0E 0E               MOV         word ptr 0xe0e[BX],AX 
02D9    31 C0                     XOR         AX,AX 
02DB    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
02DE    01 B7 10 12               ADD         word ptr 0x1210[BX],SI 
02E2    11 87 12 12               ADC         word ptr 0x1212[BX],AX 
02E6    01 76 EE                  ADD         word ptr -0x12[BP],SI 
02E9    29 76 0A                  SUB         word ptr 0xa[BP],SI 
02EC    E9 4F FE                  JMP         L$7 
02EF                          L$24:
02EF    B0 01                     MOV         AL,0x01 
02F1                          L$25:
02F1    89 EC                     MOV         SP,BP 
02F3                          L$26:
02F3    5D                        POP         BP 
02F4    5F                        POP         DI 
02F5                          L$27:
02F5    5E                        POP         SI 
02F6    CA 02 00                  RETF        0x0002 

Routine Size: 455 bytes,    Routine Base: Jpeg_TEXT + 0132

02F9                          bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ):
02F9    56                        PUSH        SI 
02FA    57                        PUSH        DI 
02FB    55                        PUSH        BP 
02FC    89 E5                     MOV         BP,SP 
02FE    89 C6                     MOV         SI,AX 
0300    8E DA                     MOV         DS,DX 
0302    89 CA                     MOV         DX,CX 
0304    8B 84 12 12               MOV         AX,word ptr 0x1212[SI] 
0308    39 C1                     CMP         CX,AX 
030A    77 08                     JA          L$28 
030C    75 0A                     JNE         L$29 
030E    3B 9C 10 12               CMP         BX,word ptr 0x1210[SI] 
0312    72 04                     JB          L$29 
0314                          L$28:
0314    30 C0                     XOR         AL,AL 
0316    EB 54                     JMP         L$32 
0318                          L$29:
0318    89 D8                     MOV         AX,BX 
031A    B9 0A 00                  MOV         CX,0x000a 
031D                          L$30:
031D    D1 EA                     SHR         DX,0x01 
031F    D1 D8                     RCR         AX,0x01 
0321    E2 FA                     LOOP        L$30 
0323    80 E7 03                  AND         BH,0x03 
0326    89 DF                     MOV         DI,BX 
0328    3B 84 0E 12               CMP         AX,word ptr 0x120e[SI] 
032C    73 E6                     JAE         L$28 
032E    89 C3                     MOV         BX,AX 
0330    D1 E3                     SHL         BX,0x01 
0332    01 F3                     ADD         BX,SI 
0334    3B BF 0E 0E               CMP         DI,word ptr 0xe0e[BX] 
0338    73 DA                     JAE         L$28 
033A    BA 07 00                  MOV         DX,0x0007 
033D    F7 EA                     IMUL        DX 
033F    8D 54 0E                  LEA         DX,0xe[SI] 
0342    01 D0                     ADD         AX,DX 
0344    BA BD 00                  MOV         DX,0x00bd 
0347    52                        PUSH        DX 
0348    BB 75 00                  MOV         BX,offset L$263 
034B    B9 00 00                  MOV         CX,Jpeg_DATA2 
034E    8C DA                     MOV         DX,DS 
0350    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0355    85 D2                     TEST        DX,DX 
0357    75 04                     JNE         L$31 
0359    85 C0                     TEST        AX,AX 
035B    74 B7                     JE          L$28 
035D                          L$31:
035D    8E DA                     MOV         DS,DX 
035F    89 C3                     MOV         BX,AX 
0361    01 FB                     ADD         BX,DI 
0363    8A 07                     MOV         AL,byte ptr [BX] 
0365    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0368    88 07                     MOV         byte ptr [BX],AL 
036A    B0 01                     MOV         AL,0x01 
036C                          L$32:
036C    5D                        POP         BP 
036D    5F                        POP         DI 
036E    5E                        POP         SI 
036F    CA 04 00                  RETF        0x0004 
0372                          bool far IsJpegStartOfFrame( char unsigned ):
0372    3C C0                     CMP         AL,0xc0 
0374    72 04                     JB          L$33 
0376    3C C3                     CMP         AL,0xc3 
0378    76 18                     JBE         L$36 
037A                          L$33:
037A    3C C5                     CMP         AL,0xc5 
037C    72 04                     JB          L$34 
037E    3C C7                     CMP         AL,0xc7 
0380    76 10                     JBE         L$36 
0382                          L$34:
0382    3C C9                     CMP         AL,0xc9 
0384    72 04                     JB          L$35 
0386    3C CB                     CMP         AL,0xcb 
0388    76 08                     JBE         L$36 
038A                          L$35:
038A    3C CD                     CMP         AL,0xcd 
038C    72 07                     JB          L$37 
038E    3C CF                     CMP         AL,0xcf 
0390    77 03                     JA          L$37 
0392                          L$36:
0392    B0 01                     MOV         AL,0x01 
0394    C3                        RET         
0395                          L$37:
0395    30 C0                     XOR         AL,AL 
0397    C3                        RET         

Routine Size: 159 bytes,    Routine Base: Jpeg_TEXT + 02F9

0398                          bool far JpegDecoder::TryReadDimensions():
0398    53                        PUSH        BX 
0399    51                        PUSH        CX 
039A    56                        PUSH        SI 
039B    57                        PUSH        DI 
039C    55                        PUSH        BP 
039D    89 E5                     MOV         BP,SP 
039F    83 EC 1A                  SUB         SP,0x001a 
03A2    89 C6                     MOV         SI,AX 
03A4    89 56 EC                  MOV         word ptr -0x14[BP],DX 
03A7    C7 46 EA 02 00            MOV         word ptr -0x16[BP],0x0002 
03AC    31 FF                     XOR         DI,DI 
03AE    8E DA                     MOV         DS,DX 
03B0    83 BC 12 12 00            CMP         word ptr 0x1212[SI],0x0000 
03B5    75 07                     JNE         L$38 
03B7    83 BC 10 12 02            CMP         word ptr 0x1210[SI],0x0002 
03BC    72 42                     JB          L$40 
03BE                          L$38:
03BE    8D 56 F2                  LEA         DX,-0xe[BP] 
03C1    16                        PUSH        SS 
03C2    52                        PUSH        DX 
03C3    31 DB                     XOR         BX,BX 
03C5    31 C9                     XOR         CX,CX 
03C7    8C DA                     MOV         DX,DS 
03C9    0E                        PUSH        CS 
03CA    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
03CD    84 C0                     TEST        AL,AL 
03CF    74 23                     JE          L$39 
03D1    8D 56 F4                  LEA         DX,-0xc[BP] 
03D4    16                        PUSH        SS 
03D5    52                        PUSH        DX 
03D6    BB 01 00                  MOV         BX,0x0001 
03D9    31 C9                     XOR         CX,CX 
03DB    89 F0                     MOV         AX,SI 
03DD    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
03E0    0E                        PUSH        CS 
03E1    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
03E4    84 C0                     TEST        AL,AL 
03E6    74 0C                     JE          L$39 
03E8    80 7E F2 FF               CMP         byte ptr -0xe[BP],0xff 
03EC    75 06                     JNE         L$39 
03EE    80 7E F4 D8               CMP         byte ptr -0xc[BP],0xd8 
03F2    74 0F                     JE          L$41 
03F4                          L$39:
03F4    BB 06 00                  MOV         BX,0x0006 
03F7    89 F0                     MOV         AX,SI 
03F9    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
03FC    0E                        PUSH        CS 
03FD    E8 00 00                  CALL        void far JpegDecoder::SetError( __anonymous_enum ) 
0400                          L$40:
0400    E9 68 02                  JMP         L$68 
0403                          L$41:
0403    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0406    83 C2 01                  ADD         DX,0x0001 
0409    89 F8                     MOV         AX,DI 
040B    15 00 00                  ADC         AX,0x0000 
040E    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0411    3B 84 12 12               CMP         AX,word ptr 0x1212[SI] 
0415    72 0B                     JB          L$44 
0417    74 03                     JE          L$43 
0419                          L$42:
0419    E9 3A 02                  JMP         L$67 
041C                          L$43:
041C    3B 94 10 12               CMP         DX,word ptr 0x1210[SI] 
0420    73 F7                     JAE         L$42 
0422                          L$44:
0422    8D 56 F2                  LEA         DX,-0xe[BP] 
0425    16                        PUSH        SS 
0426    52                        PUSH        DX 
0427    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
042A    89 F9                     MOV         CX,DI 
042C    89 F0                     MOV         AX,SI 
042E    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0431    0E                        PUSH        CS 
0432    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
0435    84 C0                     TEST        AL,AL 
0437    75 03                     JNE         L$46 
0439                          L$45:
0439    E9 31 02                  JMP         L$69 
043C                          L$46:
043C    83 46 EA 01               ADD         word ptr -0x16[BP],0x0001 
0440    83 D7 00                  ADC         DI,0x0000 
0443    80 7E F2 FF               CMP         byte ptr -0xe[BP],0xff 
0447    74 16                     JE          L$47 
0449    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
044C    8B 84 12 12               MOV         AX,word ptr 0x1212[SI] 
0450    39 C7                     CMP         DI,AX 
0452    72 CE                     JB          L$44 
0454    75 09                     JNE         L$47 
0456    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0459    3B 84 10 12               CMP         AX,word ptr 0x1210[SI] 
045D    72 C3                     JB          L$44 
045F                          L$47:
045F    80 7E F2 FF               CMP         byte ptr -0xe[BP],0xff 
0463    75 B4                     JNE         L$42 
0465                          L$48:
0465    8D 56 FA                  LEA         DX,-0x6[BP] 
0468    16                        PUSH        SS 
0469    52                        PUSH        DX 
046A    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
046D    89 F9                     MOV         CX,DI 
046F    89 F0                     MOV         AX,SI 
0471    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0474    0E                        PUSH        CS 
0475    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
0478    84 C0                     TEST        AL,AL 
047A    74 BD                     JE          L$45 
047C    83 46 EA 01               ADD         word ptr -0x16[BP],0x0001 
0480    83 D7 00                  ADC         DI,0x0000 
0483    80 7E FA FF               CMP         byte ptr -0x6[BP],0xff 
0487    75 16                     JNE         L$49 
0489    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
048C    8B 84 12 12               MOV         AX,word ptr 0x1212[SI] 
0490    39 C7                     CMP         DI,AX 
0492    72 D1                     JB          L$48 
0494    75 09                     JNE         L$49 
0496    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0499    3B 84 10 12               CMP         AX,word ptr 0x1210[SI] 
049D    72 C6                     JB          L$48 
049F                          L$49:
049F    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
04A2    3C FF                     CMP         AL,0xff 
04A4    75 03                     JNE         L$51 
04A6                          L$50:
04A6    E9 C2 01                  JMP         L$68 
04A9                          L$51:
04A9    84 C0                     TEST        AL,AL 
04AB    75 03                     JNE         L$53 
04AD                          L$52:
04AD    E9 53 FF                  JMP         L$41 
04B0                          L$53:
04B0    3C D9                     CMP         AL,0xd9 
04B2    75 03                     JNE         L$55 
04B4                          L$54:
04B4    E9 3D FF                  JMP         L$39 
04B7                          L$55:
04B7    3C D8                     CMP         AL,0xd8 
04B9    74 F2                     JE          L$52 
04BB    3C 01                     CMP         AL,0x01 
04BD    74 EE                     JE          L$52 
04BF    3C D0                     CMP         AL,0xd0 
04C1    72 04                     JB          L$56 
04C3    3C D7                     CMP         AL,0xd7 
04C5    76 E6                     JBE         L$52 
04C7                          L$56:
04C7    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
04CA    05 01 00                  ADD         AX,0x0001 
04CD    89 46 E8                  MOV         word ptr -0x18[BP],AX 
04D0    89 F8                     MOV         AX,DI 
04D2    15 00 00                  ADC         AX,0x0000 
04D5    89 46 F0                  MOV         word ptr -0x10[BP],AX 
04D8    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
04DB    3B 84 12 12               CMP         AX,word ptr 0x1212[SI] 
04DF    77 C5                     JA          L$50 
04E1    75 09                     JNE         L$57 
04E3    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
04E6    3B 84 10 12               CMP         AX,word ptr 0x1210[SI] 
04EA    73 BA                     JAE         L$50 
04EC                          L$57:
04EC    8D 56 F2                  LEA         DX,-0xe[BP] 
04EF    16                        PUSH        SS 
04F0    52                        PUSH        DX 
04F1    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
04F4    89 F9                     MOV         CX,DI 
04F6    89 F0                     MOV         AX,SI 
04F8    8C DA                     MOV         DX,DS 
04FA    0E                        PUSH        CS 
04FB    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
04FE    84 C0                     TEST        AL,AL 
0500    74 A4                     JE          L$50 
0502    8D 56 F4                  LEA         DX,-0xc[BP] 
0505    16                        PUSH        SS 
0506    52                        PUSH        DX 
0507    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
050A    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
050D    89 F0                     MOV         AX,SI 
050F    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0512    0E                        PUSH        CS 
0513    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
0516    84 C0                     TEST        AL,AL 
0518    74 8C                     JE          L$50 
051A    8A 76 F2                  MOV         DH,byte ptr -0xe[BP] 
051D    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
0520    83 FA 02                  CMP         DX,0x0002 
0523    72 8F                     JB          L$54 
0525    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0528    30 E4                     XOR         AH,AH 
052A    E8 00 00                  CALL        bool far IsJpegStartOfFrame( char unsigned ) 
052D    84 C0                     TEST        AL,AL 
052F    75 03                     JNE         L$58 
0531    E9 18 01                  JMP         L$66 
0534                          L$58:
0534    83 FA 07                  CMP         DX,0x0007 
0537    73 03                     JAE         L$59 
0539    E9 B8 FE                  JMP         L$39 
053C                          L$59:
053C    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
053F    05 06 00                  ADD         AX,0x0006 
0542    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0545    89 F8                     MOV         AX,DI 
0547    15 00 00                  ADC         AX,0x0000 
054A    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
054D    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0550    3B 84 12 12               CMP         AX,word ptr 0x1212[SI] 
0554    76 03                     JBE         L$61 
0556                          L$60:
0556    E9 12 01                  JMP         L$68 
0559                          L$61:
0559    75 09                     JNE         L$62 
055B    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
055E    3B 84 10 12               CMP         AX,word ptr 0x1210[SI] 
0562    73 F2                     JAE         L$60 
0564                          L$62:
0564    8D 56 F8                  LEA         DX,-0x8[BP] 
0567    16                        PUSH        SS 
0568    52                        PUSH        DX 
0569    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
056C    83 C3 03                  ADD         BX,0x0003 
056F    89 F9                     MOV         CX,DI 
0571    83 D1 00                  ADC         CX,0x0000 
0574    89 F0                     MOV         AX,SI 
0576    8C DA                     MOV         DX,DS 
0578    0E                        PUSH        CS 
0579    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
057C    84 C0                     TEST        AL,AL 
057E    74 D6                     JE          L$60 
0580    8D 56 FC                  LEA         DX,-0x4[BP] 
0583    16                        PUSH        SS 
0584    52                        PUSH        DX 
0585    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0588    83 C3 04                  ADD         BX,0x0004 
058B    89 F9                     MOV         CX,DI 
058D    83 D1 00                  ADC         CX,0x0000 
0590    89 F0                     MOV         AX,SI 
0592    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0595    0E                        PUSH        CS 
0596    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
0599    84 C0                     TEST        AL,AL 
059B    74 B9                     JE          L$60 
059D    8D 56 F6                  LEA         DX,-0xa[BP] 
05A0    16                        PUSH        SS 
05A1    52                        PUSH        DX 
05A2    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
05A5    83 C3 05                  ADD         BX,0x0005 
05A8    89 F9                     MOV         CX,DI 
05AA    83 D1 00                  ADC         CX,0x0000 
05AD    89 F0                     MOV         AX,SI 
05AF    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
05B2    0E                        PUSH        CS 
05B3    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
05B6    84 C0                     TEST        AL,AL 
05B8    74 9C                     JE          L$60 
05BA    8D 56 FE                  LEA         DX,-0x2[BP] 
05BD    16                        PUSH        SS 
05BE    52                        PUSH        DX 
05BF    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
05C2    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
05C5    89 F0                     MOV         AX,SI 
05C7    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
05CA    0E                        PUSH        CS 
05CB    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
05CE    84 C0                     TEST        AL,AL 
05D0    74 84                     JE          L$60 
05D2    8A 76 F8                  MOV         DH,byte ptr -0x8[BP] 
05D5    30 D2                     XOR         DL,DL 
05D7    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
05DA    30 E4                     XOR         AH,AH 
05DC    89 D7                     MOV         DI,DX 
05DE    09 C7                     OR          DI,AX 
05E0    8A 66 F6                  MOV         AH,byte ptr -0xa[BP] 
05E3    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
05E6    85 C0                     TEST        AX,AX 
05E8    75 03                     JNE         L$64 
05EA                          L$63:
05EA    E9 07 FE                  JMP         L$39 
05ED                          L$64:
05ED    85 FF                     TEST        DI,DI 
05EF    74 F9                     JE          L$63 
05F1    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
05F4    89 84 1E 12               MOV         word ptr 0x121e[SI],AX 
05F8    89 BC 20 12               MOV         word ptr 0x1220[SI],DI 
05FC    89 F9                     MOV         CX,DI 
05FE    8B 9C 1E 12               MOV         BX,word ptr 0x121e[SI] 
0602    89 F0                     MOV         AX,SI 
0604    8C DA                     MOV         DX,DS 
0606    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( int, int ) 
060B    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
060E    C6 84 1A 12 01            MOV         byte ptr 0x121a[SI],0x01 
0613    C6 44 08 02               MOV         byte ptr 0x8[SI],0x02 
0617    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
061A    30 E4                     XOR         AH,AH 
061C    50                        PUSH        AX 
061D    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
0621    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
0625    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0628    FF 75 02                  PUSH        word ptr 0x2[DI] 
062B    FF 35                     PUSH        word ptr [DI] 
062D    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0630    FF B4 20 12               PUSH        word ptr 0x1220[SI] 
0634    FF B4 1E 12               PUSH        word ptr 0x121e[SI] 
0638    B8 00 00                  MOV         AX,Jpeg_DATA2 
063B    50                        PUSH        AX 
063C    B8 8E 00                  MOV         AX,offset L$264 
063F    50                        PUSH        AX 
0640    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0645    83 C4 12                  ADD         SP,0x0012 
0648                          L$65:
0648    B0 01                     MOV         AL,0x01 
064A    EB 21                     JMP         L$69 
064C                          L$66:
064C    30 E4                     XOR         AH,AH 
064E    01 56 EA                  ADD         word ptr -0x16[BP],DX 
0651    11 C7                     ADC         DI,AX 
0653    E9 AD FD                  JMP         L$41 
0656                          L$67:
0656    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0659    80 BC 19 12 00            CMP         byte ptr 0x1219[SI],0x00 
065E    74 0B                     JE          L$68 
0660    BB 06 00                  MOV         BX,0x0006 
0663    89 F0                     MOV         AX,SI 
0665    8C DA                     MOV         DX,DS 
0667    0E                        PUSH        CS 
0668    E8 00 00                  CALL        void far JpegDecoder::SetError( __anonymous_enum ) 
066B                          L$68:
066B    30 C0                     XOR         AL,AL 
066D                          L$69:
066D    89 EC                     MOV         SP,BP 
066F                          L$70:
066F    5D                        POP         BP 
0670                          L$71:
0670    5F                        POP         DI 
0671    5E                        POP         SI 
0672    59                        POP         CX 
0673    5B                        POP         BX 
0674    CB                        RETF        

Routine Size: 733 bytes,    Routine Base: Jpeg_TEXT + 0398

0675                          int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned ):
0675    56                        PUSH        SI 
0676    57                        PUSH        DI 
0677    55                        PUSH        BP 
0678    89 E5                     MOV         BP,SP 
067A    83 EC 0A                  SUB         SP,0x000a 
067D    89 C6                     MOV         SI,AX 
067F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0682    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0685    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0688    8E DA                     MOV         DS,DX 
068A    8B 94 14 12               MOV         DX,word ptr 0x1214[SI] 
068E    8B 84 16 12               MOV         AX,word ptr 0x1216[SI] 
0692    3B 84 12 12               CMP         AX,word ptr 0x1212[SI] 
0696    77 08                     JA          L$72 
0698    75 0B                     JNE         L$73 
069A    3B 94 10 12               CMP         DX,word ptr 0x1210[SI] 
069E    72 05                     JB          L$73 
06A0                          L$72:
06A0    31 C0                     XOR         AX,AX 
06A2    E9 4C FC                  JMP         L$25 
06A5                          L$73:
06A5    8B 94 10 12               MOV         DX,word ptr 0x1210[SI] 
06A9    8B 84 12 12               MOV         AX,word ptr 0x1212[SI] 
06AD    2B 94 14 12               SUB         DX,word ptr 0x1214[SI] 
06B1    1B 84 16 12               SBB         AX,word ptr 0x1216[SI] 
06B5    75 08                     JNE         L$74 
06B7    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
06BA    73 03                     JAE         L$74 
06BC    89 56 0A                  MOV         word ptr 0xa[BP],DX 
06BF                          L$74:
06BF    31 FF                     XOR         DI,DI 
06C1                          L$75:
06C1    3B 7E 0A                  CMP         DI,word ptr 0xa[BP] 
06C4    72 03                     JB          L$76 
06C6    E9 97 00                  JMP         L$82 
06C9                          L$76:
06C9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06CC    8B 84 14 12               MOV         AX,word ptr 0x1214[SI] 
06D0    8B 94 16 12               MOV         DX,word ptr 0x1216[SI] 
06D4    B9 0A 00                  MOV         CX,0x000a 
06D7                          L$77:
06D7    D1 EA                     SHR         DX,0x01 
06D9    D1 D8                     RCR         AX,0x01 
06DB    E2 FA                     LOOP        L$77 
06DD    89 C2                     MOV         DX,AX 
06DF    8B 9C 14 12               MOV         BX,word ptr 0x1214[SI] 
06E3    80 E7 03                  AND         BH,0x03 
06E6    89 5E F6                  MOV         word ptr -0xa[BP],BX 
06E9    D1 E0                     SHL         AX,0x01 
06EB    89 F3                     MOV         BX,SI 
06ED    01 C3                     ADD         BX,AX 
06EF    8B 87 0E 0E               MOV         AX,word ptr 0xe0e[BX] 
06F3    2B 46 F6                  SUB         AX,word ptr -0xa[BP] 
06F6    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
06F9    29 FB                     SUB         BX,DI 
06FB    89 5E FC                  MOV         word ptr -0x4[BP],BX 
06FE    39 D8                     CMP         AX,BX 
0700    73 03                     JAE         L$78 
0702    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0705                          L$78:
0705    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0709    75 06                     JNE         L$79 
070B    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
070F    74 3D                     JE          L$81 
0711                          L$79:
0711    89 D0                     MOV         AX,DX 
0713    BA 07 00                  MOV         DX,0x0007 
0716    F7 EA                     IMUL        DX 
0718    8D 54 0E                  LEA         DX,0xe[SI] 
071B    01 D0                     ADD         AX,DX 
071D    BA 6B 01                  MOV         DX,0x016b 
0720    52                        PUSH        DX 
0721    BB CB 00                  MOV         BX,offset L$265 
0724    B9 00 00                  MOV         CX,Jpeg_DATA2 
0727    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
072A    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
072F    85 D2                     TEST        DX,DX 
0731    75 04                     JNE         L$80 
0733    85 C0                     TEST        AX,AX 
0735    74 29                     JE          L$82 
0737                          L$80:
0737    FF 76 FC                  PUSH        word ptr -0x4[BP] 
073A    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
073D    01 C3                     ADD         BX,AX 
073F    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0742    01 F8                     ADD         AX,DI 
0744    89 D1                     MOV         CX,DX 
0746    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0749    9A 00 00 00 00            CALL        memcpy_ 
074E                          L$81:
074E    31 C0                     XOR         AX,AX 
0750    C5 56 FC                  LDS         DX,dword ptr -0x4[BP] 
0753    01 94 14 12               ADD         word ptr 0x1214[SI],DX 
0757    11 84 16 12               ADC         word ptr 0x1216[SI],AX 
075B    01 D7                     ADD         DI,DX 
075D    E9 61 FF                  JMP         L$75 
0760                          L$82:
0760    89 F8                     MOV         AX,DI 
0762    E9 8C FB                  JMP         L$25 

Routine Size: 240 bytes,    Routine Base: Jpeg_TEXT + 0675

0765                          bool far JpegDecoder::TryPrepare():
0765    53                        PUSH        BX 
0766    51                        PUSH        CX 
0767    56                        PUSH        SI 
0768    57                        PUSH        DI 
0769    55                        PUSH        BP 
076A    89 E5                     MOV         BP,SP 
076C    83 EC 76                  SUB         SP,0x0076 
076F    89 C6                     MOV         SI,AX 
0771    89 D7                     MOV         DI,DX 
0773    B9 76 00                  MOV         CX,0x0076 
0776    31 DB                     XOR         BX,BX 
0778    8C D2                     MOV         DX,SS 
077A    8D 46 8A                  LEA         AX,-0x76[BP] 
077D    9A 00 00 00 00            CALL        memset_ 
0782    8E DF                     MOV         DS,DI 
0784    C7 84 14 12 00 00         MOV         word ptr 0x1214[SI],0x0000 
078A    C7 84 16 12 00 00         MOV         word ptr 0x1216[SI],0x0000 
0790    57                        PUSH        DI 
0791    56                        PUSH        SI 
0792    B8 00 10                  MOV         AX,0x1000 
0795    50                        PUSH        AX 
0796    8D 84 2A 1A               LEA         AX,0x1a2a[SI] 
079A    57                        PUSH        DI 
079B    50                        PUSH        AX 
079C    BB 00 00                  MOV         BX,offset int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ) 
079F    B9 00 00                  MOV         CX,seg int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ) 
07A2    8C D2                     MOV         DX,SS 
07A4    8D 46 8A                  LEA         AX,-0x76[BP] 
07A7    9A 00 00 00 00            CALL        jd_prepare_ 
07AC    88 C4                     MOV         AH,AL 
07AE    84 C0                     TEST        AL,AL 
07B0    74 27                     JE          L$86 
07B2    8E DF                     MOV         DS,DI 
07B4    80 BC 19 12 00            CMP         byte ptr 0x1219[SI],0x00 
07B9    75 0C                     JNE         L$83 
07BB    3C 03                     CMP         AL,0x03 
07BD    74 08                     JE          L$83 
07BF    3C 04                     CMP         AL,0x04 
07C1    74 04                     JE          L$83 
07C3    3C 05                     CMP         AL,0x05 
07C5    75 0D                     JNE         L$85 
07C7                          L$83:
07C7    88 E0                     MOV         AL,AH 
07C9    98                        CBW         
07CA    89 C3                     MOV         BX,AX 
07CC                          L$84:
07CC    89 F0                     MOV         AX,SI 
07CE    89 FA                     MOV         DX,DI 
07D0    0E                        PUSH        CS 
07D1    E8 00 00                  CALL        void far JpegDecoder::SetError( __anonymous_enum ) 
07D4                          L$85:
07D4    30 C0                     XOR         AL,AL 
07D6    E9 94 FE                  JMP         L$69 
07D9                          L$86:
07D9    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
07DC    8E DF                     MOV         DS,DI 
07DE    89 84 1E 12               MOV         word ptr 0x121e[SI],AX 
07E2    8B 46 A8                  MOV         AX,word ptr -0x58[BP] 
07E5    89 84 20 12               MOV         word ptr 0x1220[SI],AX 
07E9    89 C1                     MOV         CX,AX 
07EB    8B 9C 1E 12               MOV         BX,word ptr 0x121e[SI] 
07EF    89 F0                     MOV         AX,SI 
07F1    89 FA                     MOV         DX,DI 
07F3    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( int, int ) 
07F8    8E DF                     MOV         DS,DI 
07FA    C6 84 1A 12 01            MOV         byte ptr 0x121a[SI],0x01 
07FF    8A 44 09                  MOV         AL,byte ptr 0x9[SI] 
0802    30 E4                     XOR         AH,AH 
0804    50                        PUSH        AX 
0805    B8 00 10                  MOV         AX,0x1000 
0808    50                        PUSH        AX 
0809    FF 76 F6                  PUSH        word ptr -0xa[BP] 
080C    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
0810    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
0814    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0817    FF 77 02                  PUSH        word ptr 0x2[BX] 
081A    FF 37                     PUSH        word ptr [BX] 
081C    8E DF                     MOV         DS,DI 
081E    FF B4 20 12               PUSH        word ptr 0x1220[SI] 
0822    FF B4 1E 12               PUSH        word ptr 0x121e[SI] 
0826    B8 00 00                  MOV         AX,Jpeg_DATA2 
0829    50                        PUSH        AX 
082A    B8 E4 00                  MOV         AX,offset L$266 
082D    50                        PUSH        AX 
082E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0833    83 C4 16                  ADD         SP,0x0016 
0836    8E DF                     MOV         DS,DI 
0838    80 7C 09 00               CMP         byte ptr 0x9[SI],0x00 
083C    74 07                     JE          L$87 
083E    C6 44 08 02               MOV         byte ptr 0x8[SI],0x02 
0842    E9 03 FE                  JMP         L$65 
0845                          L$87:
0845    89 F0                     MOV         AX,SI 
0847    89 FA                     MOV         DX,DI 
0849    0E                        PUSH        CS 
084A    E8 00 00                  CALL        bool far JpegDecoder::AllocateOutputImage() 
084D    84 C0                     TEST        AL,AL 
084F    74 03                     JE          L$88 
0851    E9 F4 FD                  JMP         L$65 
0854                          L$88:
0854    BB 03 00                  MOV         BX,0x0003 
0857    E9 72 FF                  JMP         L$84 

Routine Size: 245 bytes,    Routine Base: Jpeg_TEXT + 0765

085A                          bool far JpegDecoder::AllocateOutputImage():
085A    53                        PUSH        BX 
085B    51                        PUSH        CX 
085C    56                        PUSH        SI 
085D    57                        PUSH        DI 
085E    55                        PUSH        BP 
085F    89 E5                     MOV         BP,SP 
0861    83 EC 20                  SUB         SP,0x0020 
0864    50                        PUSH        AX 
0865    52                        PUSH        DX 
0866    8E DA                     MOV         DS,DX 
0868    89 C3                     MOV         BX,AX 
086A    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
086D    89 C6                     MOV         SI,AX 
086F    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0872    83 3F 00                  CMP         word ptr [BX],0x0000 
0875    74 06                     JE          L$89 
0877    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
087B    75 05                     JNE         L$90 
087D                          L$89:
087D    30 C0                     XOR         AL,AL 
087F    E9 EB FD                  JMP         L$69 
0882                          L$90:
0882    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0886    75 0B                     JNE         L$91 
0888    8B 07                     MOV         AX,word ptr [BX] 
088A    05 07 00                  ADD         AX,0x0007 
088D    B1 03                     MOV         CL,0x03 
088F    D3 E8                     SHR         AX,CL 
0891    EB 02                     JMP         L$92 
0893                          L$91:
0893    8B 07                     MOV         AX,word ptr [BX] 
0895                          L$92:
0895    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0898    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
089B    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
089E    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
08A1    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
08A4    89 47 04                  MOV         word ptr 0x4[BX],AX 
08A7    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
08AA    89 F3                     MOV         BX,SI 
08AC    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
08AF    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
08B2    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
08B5    31 D2                     XOR         DX,DX 
08B7    BB 07 00                  MOV         BX,0x0007 
08BA    31 C9                     XOR         CX,CX 
08BC    9A 00 00 00 00            CALL        __U4M 
08C1    85 D2                     TEST        DX,DX 
08C3    75 B8                     JNE         L$89 
08C5    89 C3                     MOV         BX,AX 
08C7    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
08CA    8C D2                     MOV         DX,SS 
08CC    8D 76 E0                  LEA         SI,-0x20[BP] 
08CF    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
08D4    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
08D7    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
08DA    8B 7D 04                  MOV         DI,word ptr 0x4[DI] 
08DD    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
08E0    8E 47 06                  MOV         ES,word ptr 0x6[BX] 
08E3    8D 7D 08                  LEA         DI,0x8[DI] 
08E6    16                        PUSH        SS 
08E7    1F                        POP         DS 
08E8    8D 76 E0                  LEA         SI,-0x20[BP] 
08EB    A5                        MOVSW       
08EC    A5                        MOVSW       
08ED    A5                        MOVSW       
08EE    A4                        MOVSB       
08EF    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
08F2    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
08F5    89 C3                     MOV         BX,AX 
08F7    83 C3 08                  ADD         BX,0x0008 
08FA    8A 07                     MOV         AL,byte ptr [BX] 
08FC    84 C0                     TEST        AL,AL 
08FE    77 03                     JA          L$94 
0900                          L$93:
0900    E9 7A FF                  JMP         L$89 
0903                          L$94:
0903    3C 04                     CMP         AL,0x04 
0905    77 F9                     JA          L$93 
0907    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
090A    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
090D    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0910    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0913    05 08 00                  ADD         AX,0x0008 
0916    BB BD 01                  MOV         BX,0x01bd 
0919    53                        PUSH        BX 
091A    BB 2E 01                  MOV         BX,offset L$267 
091D    B9 00 00                  MOV         CX,Jpeg_DATA2 
0920    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0925    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0928    89 56 FC                  MOV         word ptr -0x4[BP],DX 
092B    31 C9                     XOR         CX,CX 
092D    EB 01                     JMP         L$96 
092F                          L$95:
092F    41                        INC         CX 
0930                          L$96:
0930    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0933    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0936    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0939    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
093C    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
093F    3B 4F 02                  CMP         CX,word ptr 0x2[BX] 
0942    73 4E                     JAE         L$98 
0944    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0947    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
094A    8C D2                     MOV         DX,SS 
094C    8D 76 E8                  LEA         SI,-0x18[BP] 
094F    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
0954    89 C8                     MOV         AX,CX 
0956    BA 07 00                  MOV         DX,0x0007 
0959    F7 EA                     IMUL        DX 
095B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
095E    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0961    01 C3                     ADD         BX,AX 
0963    8E C2                     MOV         ES,DX 
0965    89 DF                     MOV         DI,BX 
0967    16                        PUSH        SS 
0968    1F                        POP         DS 
0969    8D 76 E8                  LEA         SI,-0x18[BP] 
096C    A5                        MOVSW       
096D    A5                        MOVSW       
096E    A5                        MOVSW       
096F    A4                        MOVSB       
0970    8E DA                     MOV         DS,DX 
0972    8A 07                     MOV         AL,byte ptr [BX] 
0974    84 C0                     TEST        AL,AL 
0976    76 04                     JBE         L$97 
0978    3C 04                     CMP         AL,0x04 
097A    76 B3                     JBE         L$95 
097C                          L$97:
097C    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
097F    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0982    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0985    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
0988    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
098B    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
098F    E9 EB FE                  JMP         L$89 
0992                          L$98:
0992    8D 47 08                  LEA         AX,0x8[BX] 
0995    8C DA                     MOV         DX,DS 
0997    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
099C    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
09A1    EB 1D                     JMP         L$102 
09A3                          L$99:
09A3    31 C0                     XOR         AX,AX 
09A5                          L$100:
09A5    89 D1                     MOV         CX,DX 
09A7    89 C3                     MOV         BX,AX 
09A9    89 F0                     MOV         AX,SI 
09AB    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
09AE    9A 00 00 00 00            CALL        memset_ 
09B3    8C D2                     MOV         DX,SS 
09B5    8D 46 F0                  LEA         AX,-0x10[BP] 
09B8    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
09BD                          L$101:
09BD    FF 46 FE                  INC         word ptr -0x2[BP] 
09C0                          L$102:
09C0    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
09C3    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
09C6    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
09C9    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
09CC    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
09CF    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
09D2    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
09D5    72 03                     JB          L$103 
09D7    E9 6E FC                  JMP         L$65 
09DA                          L$103:
09DA    8D 47 08                  LEA         AX,0x8[BX] 
09DD    BA CB 01                  MOV         DX,0x01cb 
09E0    52                        PUSH        DX 
09E1    BB 47 01                  MOV         BX,offset L$268 
09E4    B9 00 00                  MOV         CX,Jpeg_DATA2 
09E7    8C DA                     MOV         DX,DS 
09E9    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
09EE    89 C1                     MOV         CX,AX 
09F0    8E DA                     MOV         DS,DX 
09F2    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
09F5    BA 07 00                  MOV         DX,0x0007 
09F8    F7 EA                     IMUL        DX 
09FA    89 C6                     MOV         SI,AX 
09FC    01 CE                     ADD         SI,CX 
09FE    16                        PUSH        SS 
09FF    07                        POP         ES 
0A00    8D 7E F0                  LEA         DI,-0x10[BP] 
0A03    A5                        MOVSW       
0A04    A5                        MOVSW       
0A05    A5                        MOVSW       
0A06    A4                        MOVSB       
0A07    B8 CD 01                  MOV         AX,0x01cd 
0A0A    50                        PUSH        AX 
0A0B    BB 60 01                  MOV         BX,offset L$269 
0A0E    B9 00 00                  MOV         CX,Jpeg_DATA2 
0A11    8C D2                     MOV         DX,SS 
0A13    8D 46 F0                  LEA         AX,-0x10[BP] 
0A16    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0A1B    89 C6                     MOV         SI,AX 
0A1D    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0A20    85 D2                     TEST        DX,DX 
0A22    75 04                     JNE         L$104 
0A24    85 C0                     TEST        AX,AX 
0A26    74 95                     JE          L$101 
0A28                          L$104:
0A28    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0A2B    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0A2E    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0A31    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0A34    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
0A37    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0A3A    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0A3E    74 03                     JE          L$105 
0A40    E9 60 FF                  JMP         L$99 
0A43                          L$105:
0A43    B8 FF 00                  MOV         AX,0x00ff 
0A46    E9 5C FF                  JMP         L$100 

Routine Size: 495 bytes,    Routine Base: Jpeg_TEXT + 085A

0A49                          bool far JpegDecoder::DecodeImage():
0A49    53                        PUSH        BX 
0A4A    51                        PUSH        CX 
0A4B    56                        PUSH        SI 
0A4C    57                        PUSH        DI 
0A4D    55                        PUSH        BP 
0A4E    89 E5                     MOV         BP,SP 
0A50    81 EC 86 00               SUB         SP,0x0086 
0A54    81 ED 80 00               SUB         BP,0x0080 
0A58    89 C6                     MOV         SI,AX 
0A5A    89 56 76                  MOV         word ptr 0x76[BP],DX 
0A5D    9A 00 00 00 00            CALL        clock_ 
0A62    89 C7                     MOV         DI,AX 
0A64    89 56 70                  MOV         word ptr 0x70[BP],DX 
0A67    89 46 74                  MOV         word ptr 0x74[BP],AX 
0A6A    89 56 72                  MOV         word ptr 0x72[BP],DX 
0A6D    B9 76 00                  MOV         CX,0x0076 
0A70    31 DB                     XOR         BX,BX 
0A72    8C D2                     MOV         DX,SS 
0A74    8D 46 FA                  LEA         AX,-0x6[BP] 
0A77    9A 00 00 00 00            CALL        memset_ 
0A7C    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0A7F    C7 84 14 12 00 00         MOV         word ptr 0x1214[SI],0x0000 
0A85    C7 84 16 12 00 00         MOV         word ptr 0x1216[SI],0x0000 
0A8B    1E                        PUSH        DS 
0A8C    56                        PUSH        SI 
0A8D    B8 00 10                  MOV         AX,0x1000 
0A90    50                        PUSH        AX 
0A91    8D 84 2A 1A               LEA         AX,0x1a2a[SI] 
0A95    1E                        PUSH        DS 
0A96    50                        PUSH        AX 
0A97    BB 00 00                  MOV         BX,offset int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ) 
0A9A    B9 00 00                  MOV         CX,seg int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ) 
0A9D    8C D2                     MOV         DX,SS 
0A9F    8D 46 FA                  LEA         AX,-0x6[BP] 
0AA2    9A 00 00 00 00            CALL        jd_prepare_ 
0AA7    88 C3                     MOV         BL,AL 
0AA9    9A 00 00 00 00            CALL        clock_ 
0AAE    29 F8                     SUB         AX,DI 
0AB0    89 46 78                  MOV         word ptr 0x78[BP],AX 
0AB3    89 D7                     MOV         DI,DX 
0AB5    1B 7E 70                  SBB         DI,word ptr 0x70[BP] 
0AB8    84 DB                     TEST        BL,BL 
0ABA    74 13                     JE          L$108 
0ABC    88 D8                     MOV         AL,BL 
0ABE                          L$106:
0ABE    98                        CBW         
0ABF    89 C3                     MOV         BX,AX 
0AC1    89 F0                     MOV         AX,SI 
0AC3    8B 56 76                  MOV         DX,word ptr 0x76[BP] 
0AC6    0E                        PUSH        CS 
0AC7    E8 00 00                  CALL        void far JpegDecoder::SetError( __anonymous_enum ) 
0ACA                          L$107:
0ACA    30 C0                     XOR         AL,AL 
0ACC    E9 97 02                  JMP         L$122 
0ACF                          L$108:
0ACF    89 F0                     MOV         AX,SI 
0AD1    8B 56 76                  MOV         DX,word ptr 0x76[BP] 
0AD4    0E                        PUSH        CS 
0AD5    E8 00 00                  CALL        char unsigned far JpegDecoder::ChooseScale() 
0AD8    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0ADB    88 84 26 12               MOV         byte ptr 0x1226[SI],AL 
0ADF    88 C1                     MOV         CL,AL 
0AE1    8B 94 1E 12               MOV         DX,word ptr 0x121e[SI] 
0AE5    D3 EA                     SHR         DX,CL 
0AE7    89 94 22 12               MOV         word ptr 0x1222[SI],DX 
0AEB    8A 8C 26 12               MOV         CL,byte ptr 0x1226[SI] 
0AEF    8B 94 20 12               MOV         DX,word ptr 0x1220[SI] 
0AF3    D3 EA                     SHR         DX,CL 
0AF5    89 94 24 12               MOV         word ptr 0x1224[SI],DX 
0AF9    83 BC 22 12 00            CMP         word ptr 0x1222[SI],0x0000 
0AFE    75 06                     JNE         L$109 
0B00    C7 84 22 12 01 00         MOV         word ptr 0x1222[SI],0x0001 
0B06                          L$109:
0B06    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B09    83 BC 24 12 00            CMP         word ptr 0x1224[SI],0x0000 
0B0E    75 06                     JNE         L$110 
0B10    C7 84 24 12 01 00         MOV         word ptr 0x1224[SI],0x0001 
0B16                          L$110:
0B16    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B19    C6 84 28 12 00            MOV         byte ptr 0x1228[SI],0x00 
0B1E    89 F0                     MOV         AX,SI 
0B20    8C DA                     MOV         DX,DS 
0B22    0E                        PUSH        CS 
0B23    E8 00 00                  CALL        void far JpegDecoder::BuildXScaleBuffer() 
0B26    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B29    C6 84 27 12 03            MOV         byte ptr 0x1227[SI],0x03 
0B2E    C6 46 06 00               MOV         byte ptr 0x6[BP],0x00 
0B32    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0B35    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0B39    75 0E                     JNE         L$111 
0B3B    C6 46 06 02               MOV         byte ptr 0x6[BP],0x02 
0B3F    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B42    C6 84 27 12 01            MOV         byte ptr 0x1227[SI],0x01 
0B47    EB 27                     JMP         L$113 
0B49                          L$111:
0B49    B1 04                     MOV         CL,0x04 
0B4B    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0B4F    D2 E8                     SHR         AL,CL 
0B51    24 01                     AND         AL,0x01 
0B53    74 1B                     JE          L$113 
0B55    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B58    8A 84 26 12               MOV         AL,byte ptr 0x1226[SI] 
0B5C    84 C0                     TEST        AL,AL 
0B5E    74 04                     JE          L$112 
0B60    3C 03                     CMP         AL,0x03 
0B62    75 0C                     JNE         L$113 
0B64                          L$112:
0B64    B0 01                     MOV         AL,0x01 
0B66    88 46 06                  MOV         byte ptr 0x6[BP],AL 
0B69    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B6C    88 84 27 12               MOV         byte ptr 0x1227[SI],AL 
0B70                          L$113:
0B70    8B 46 78                  MOV         AX,word ptr 0x78[BP] 
0B73    89 FA                     MOV         DX,DI 
0B75    52                        PUSH        DX 
0B76    50                        PUSH        AX 
0B77    8A 46 06                  MOV         AL,byte ptr 0x6[BP] 
0B7A    30 E4                     XOR         AH,AH 
0B7C    50                        PUSH        AX 
0B7D    B1 04                     MOV         CL,0x04 
0B7F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0B83    D2 E8                     SHR         AL,CL 
0B85    24 01                     AND         AL,0x01 
0B87    50                        PUSH        AX 
0B88    B8 01 00                  MOV         AX,0x0001 
0B8B    50                        PUSH        AX 
0B8C    30 C0                     XOR         AL,AL 
0B8E    50                        PUSH        AX 
0B8F    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0B92    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
0B96    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
0B9A    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0B9D    FF 77 02                  PUSH        word ptr 0x2[BX] 
0BA0    FF 37                     PUSH        word ptr [BX] 
0BA2    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BA5    FF B4 24 12               PUSH        word ptr 0x1224[SI] 
0BA9    FF B4 22 12               PUSH        word ptr 0x1222[SI] 
0BAD    8A 84 26 12               MOV         AL,byte ptr 0x1226[SI] 
0BB1    50                        PUSH        AX 
0BB2    B8 00 00                  MOV         AX,Jpeg_DATA2 
0BB5    50                        PUSH        AX 
0BB6    B8 79 01                  MOV         AX,offset L$270 
0BB9    50                        PUSH        AX 
0BBA    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0BBF    83 C4 1E                  ADD         SP,0x001e 
0BC2    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0BC5    8A 84 26 12               MOV         AL,byte ptr 0x1226[SI] 
0BC9    30 E4                     XOR         AH,AH 
0BCB    50                        PUSH        AX 
0BCC    BB 00 00                  MOV         BX,offset int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * ) 
0BCF    B9 00 00                  MOV         CX,seg int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * ) 
0BD2    8C D2                     MOV         DX,SS 
0BD4    8D 46 FA                  LEA         AX,-0x6[BP] 
0BD7    9A 00 00 00 00            CALL        jd_decomp_ 
0BDC    88 C1                     MOV         CL,AL 
0BDE    88 C5                     MOV         CH,AL 
0BE0    9A 00 00 00 00            CALL        clock_ 
0BE5    2B 46 74                  SUB         AX,word ptr 0x74[BP] 
0BE8    89 46 7E                  MOV         word ptr 0x7e[BP],AX 
0BEB    89 D3                     MOV         BX,DX 
0BED    1B 5E 72                  SBB         BX,word ptr 0x72[BP] 
0BF0    2B 46 78                  SUB         AX,word ptr 0x78[BP] 
0BF3    89 46 7A                  MOV         word ptr 0x7a[BP],AX 
0BF6    89 D8                     MOV         AX,BX 
0BF8    19 F8                     SBB         AX,DI 
0BFA    89 46 7C                  MOV         word ptr 0x7c[BP],AX 
0BFD    84 C9                     TEST        CL,CL 
0BFF    75 03                     JNE         L$114 
0C01    E9 B8 00                  JMP         L$120 
0C04                          L$114:
0C04    80 F9 01                  CMP         CL,0x01 
0C07    74 03                     JE          L$116 
0C09                          L$115:
0C09    E9 AB 00                  JMP         L$119 
0C0C                          L$116:
0C0C    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C0F    80 BC 1C 12 00            CMP         byte ptr 0x121c[SI],0x00 
0C14    74 F3                     JE          L$115 
0C16    C6 44 08 04               MOV         byte ptr 0x8[SI],0x04 
0C1A    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
0C1D    89 DA                     MOV         DX,BX 
0C1F    52                        PUSH        DX 
0C20    50                        PUSH        AX 
0C21    8B 46 7A                  MOV         AX,word ptr 0x7a[BP] 
0C24    8B 56 7C                  MOV         DX,word ptr 0x7c[BP] 
0C27    52                        PUSH        DX 
0C28    50                        PUSH        AX 
0C29    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C2C    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
0C30    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
0C34    FF 74 02                  PUSH        word ptr 0x2[SI] 
0C37    B8 00 00                  MOV         AX,Jpeg_DATA2 
0C3A    50                        PUSH        AX 
0C3B    B8 EC 01                  MOV         AX,offset L$271 
0C3E    50                        PUSH        AX 
0C3F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0C44    83 C4 12                  ADD         SP,0x0012 
0C47    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0C4B    D2 E8                     SHR         AL,CL 
0C4D    D2 E8                     SHR         AL,CL 
0C4F    20 C8                     AND         AL,CL 
0C51    75 03                     JNE         L$118 
0C53                          L$117:
0C53    E9 74 FE                  JMP         L$107 
0C56                          L$118:
0C56    8A 46 06                  MOV         AL,byte ptr 0x6[BP] 
0C59    30 E4                     XOR         AH,AH 
0C5B    50                        PUSH        AX 
0C5C    B1 04                     MOV         CL,0x04 
0C5E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0C62    D2 E8                     SHR         AL,CL 
0C64    20 E8                     AND         AL,CH 
0C66    50                        PUSH        AX 
0C67    B8 01 00                  MOV         AX,0x0001 
0C6A    50                        PUSH        AX 
0C6B    30 C0                     XOR         AL,AL 
0C6D    50                        PUSH        AX 
0C6E    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
0C71    89 DA                     MOV         DX,BX 
0C73    52                        PUSH        DX 
0C74    50                        PUSH        AX 
0C75    8B 46 7A                  MOV         AX,word ptr 0x7a[BP] 
0C78    8B 56 7C                  MOV         DX,word ptr 0x7c[BP] 
0C7B    52                        PUSH        DX 
0C7C    50                        PUSH        AX 
0C7D    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C80    FF 74 02                  PUSH        word ptr 0x2[SI] 
0C83    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
0C87    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
0C8B    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0C8E    FF 77 02                  PUSH        word ptr 0x2[BX] 
0C91    FF 37                     PUSH        word ptr [BX] 
0C93    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0C96    FF B4 20 12               PUSH        word ptr 0x1220[SI] 
0C9A    FF B4 1E 12               PUSH        word ptr 0x121e[SI] 
0C9E    8A 84 26 12               MOV         AL,byte ptr 0x1226[SI] 
0CA2    30 E4                     XOR         AH,AH 
0CA4    50                        PUSH        AX 
0CA5    B8 00 00                  MOV         AX,Jpeg_DATA2 
0CA8    50                        PUSH        AX 
0CA9    B8 2E 02                  MOV         AX,offset L$272 
0CAC    50                        PUSH        AX 
0CAD    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0CB2    83 C4 24                  ADD         SP,0x0024 
0CB5    EB 9C                     JMP         L$117 
0CB7                          L$119:
0CB7    88 E8                     MOV         AL,CH 
0CB9    E9 02 FE                  JMP         L$106 
0CBC                          L$120:
0CBC    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CBF    C6 84 1B 12 01            MOV         byte ptr 0x121b[SI],0x01 
0CC4    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0CC7    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0CCA    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CCD    89 44 02                  MOV         word ptr 0x2[SI],AX 
0CD0    C6 44 08 02               MOV         byte ptr 0x8[SI],0x02 
0CD4    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
0CD7    89 DA                     MOV         DX,BX 
0CD9    52                        PUSH        DX 
0CDA    50                        PUSH        AX 
0CDB    8B 46 7A                  MOV         AX,word ptr 0x7a[BP] 
0CDE    8B 56 7C                  MOV         DX,word ptr 0x7c[BP] 
0CE1    52                        PUSH        DX 
0CE2    50                        PUSH        AX 
0CE3    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0CE6    FF 74 02                  PUSH        word ptr 0x2[SI] 
0CE9    B8 00 00                  MOV         AX,Jpeg_DATA2 
0CEC    50                        PUSH        AX 
0CED    B8 BD 02                  MOV         AX,offset L$273 
0CF0    50                        PUSH        AX 
0CF1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0CF6    83 C4 0E                  ADD         SP,0x000e 
0CF9    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0CFD    D0 E8                     SHR         AL,0x01 
0CFF    D0 E8                     SHR         AL,0x01 
0D01    24 01                     AND         AL,0x01 
0D03    74 5F                     JE          L$121 
0D05    8A 46 06                  MOV         AL,byte ptr 0x6[BP] 
0D08    30 E4                     XOR         AH,AH 
0D0A    50                        PUSH        AX 
0D0B    B1 04                     MOV         CL,0x04 
0D0D    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0D11    D2 E8                     SHR         AL,CL 
0D13    24 01                     AND         AL,0x01 
0D15    50                        PUSH        AX 
0D16    B8 01 00                  MOV         AX,0x0001 
0D19    50                        PUSH        AX 
0D1A    30 C0                     XOR         AL,AL 
0D1C    50                        PUSH        AX 
0D1D    8B 46 7E                  MOV         AX,word ptr 0x7e[BP] 
0D20    89 DA                     MOV         DX,BX 
0D22    52                        PUSH        DX 
0D23    50                        PUSH        AX 
0D24    8B 46 7A                  MOV         AX,word ptr 0x7a[BP] 
0D27    8B 56 7C                  MOV         DX,word ptr 0x7c[BP] 
0D2A    52                        PUSH        DX 
0D2B    50                        PUSH        AX 
0D2C    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D2F    FF 74 02                  PUSH        word ptr 0x2[SI] 
0D32    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
0D36    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
0D3A    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0D3D    FF 77 02                  PUSH        word ptr 0x2[BX] 
0D40    FF 37                     PUSH        word ptr [BX] 
0D42    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0D45    FF B4 20 12               PUSH        word ptr 0x1220[SI] 
0D49    FF B4 1E 12               PUSH        word ptr 0x121e[SI] 
0D4D    8A 84 26 12               MOV         AL,byte ptr 0x1226[SI] 
0D51    30 E4                     XOR         AH,AH 
0D53    50                        PUSH        AX 
0D54    B8 00 00                  MOV         AX,Jpeg_DATA2 
0D57    50                        PUSH        AX 
0D58    B8 EE 02                  MOV         AX,offset L$274 
0D5B    50                        PUSH        AX 
0D5C    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0D61    83 C4 24                  ADD         SP,0x0024 
0D64                          L$121:
0D64    B0 01                     MOV         AL,0x01 
0D66                          L$122:
0D66    8D A6 80 00               LEA         SP,0x80[BP] 
0D6A    E9 02 F9                  JMP         L$70 

Routine Size: 804 bytes,    Routine Base: Jpeg_TEXT + 0A49

0D6D                          char unsigned far JpegDecoder::ChooseScale():
0D6D    53                        PUSH        BX 
0D6E    51                        PUSH        CX 
0D6F    56                        PUSH        SI 
0D70    57                        PUSH        DI 
0D71    89 C3                     MOV         BX,AX 
0D73    8E DA                     MOV         DS,DX 
0D75    30 E4                     XOR         AH,AH 
0D77    B0 01                     MOV         AL,0x01 
0D79    EB 06                     JMP         L$124 
0D7B                          L$123:
0D7B    FE C0                     INC         AL 
0D7D    3C 03                     CMP         AL,0x03 
0D7F    77 20                     JA          L$125 
0D81                          L$124:
0D81    88 C1                     MOV         CL,AL 
0D83    8B BF 1E 12               MOV         DI,word ptr 0x121e[BX] 
0D87    D3 EF                     SHR         DI,CL 
0D89    8B 97 20 12               MOV         DX,word ptr 0x1220[BX] 
0D8D    D3 EA                     SHR         DX,CL 
0D8F    C4 77 04                  LES         SI,dword ptr 0x4[BX] 
0D92    26 3B 3C                  CMP         DI,word ptr ES:[SI] 
0D95    72 E4                     JB          L$123 
0D97    26 3B 54 02               CMP         DX,word ptr ES:0x2[SI] 
0D9B    72 DE                     JB          L$123 
0D9D    88 C4                     MOV         AH,AL 
0D9F    EB DA                     JMP         L$123 
0DA1                          L$125:
0DA1    88 E0                     MOV         AL,AH 
0DA3    E9 CA F8                  JMP         L$71 

Routine Size: 57 bytes,    Routine Base: Jpeg_TEXT + 0D6D

0DA6                          void far JpegDecoder::BuildXScaleBuffer():
0DA6    53                        PUSH        BX 
0DA7    51                        PUSH        CX 
0DA8    56                        PUSH        SI 
0DA9    57                        PUSH        DI 
0DAA    55                        PUSH        BP 
0DAB    89 E5                     MOV         BP,SP 
0DAD    50                        PUSH        AX 
0DAE    89 C6                     MOV         SI,AX 
0DB0    8E DA                     MOV         DS,DX 
0DB2    C4 5C 04                  LES         BX,dword ptr 0x4[SI] 
0DB5    26 81 3F 00 04            CMP         word ptr ES:[BX],0x0400 
0DBA    76 03                     JBE         L$127 
0DBC                          L$126:
0DBC    E9 AE F8                  JMP         L$69 
0DBF                          L$127:
0DBF    31 FF                     XOR         DI,DI 
0DC1    EB 29                     JMP         L$129 
0DC3                          L$128:
0DC3    8B 9C 22 12               MOV         BX,word ptr 0x1222[SI] 
0DC7    89 F8                     MOV         AX,DI 
0DC9    31 D2                     XOR         DX,DX 
0DCB    31 C9                     XOR         CX,CX 
0DCD    9A 00 00 00 00            CALL        __U4M 
0DD2    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0DD5    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
0DD8    31 C9                     XOR         CX,CX 
0DDA    9A 00 00 00 00            CALL        __U4D 
0DDF    89 FA                     MOV         DX,DI 
0DE1    D1 E2                     SHL         DX,0x01 
0DE3    89 F3                     MOV         BX,SI 
0DE5    01 D3                     ADD         BX,DX 
0DE7    89 87 2A 12               MOV         word ptr 0x122a[BX],AX 
0DEB    47                        INC         DI 
0DEC                          L$129:
0DEC    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0DEF    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0DF2    8E 44 06                  MOV         ES,word ptr 0x6[SI] 
0DF5    89 C3                     MOV         BX,AX 
0DF7    26 3B 3F                  CMP         DI,word ptr ES:[BX] 
0DFA    72 C7                     JB          L$128 
0DFC    C6 84 28 12 01            MOV         byte ptr 0x1228[SI],0x01 
0E01    EB B9                     JMP         L$126 

Routine Size: 93 bytes,    Routine Base: Jpeg_TEXT + 0DA6

0E03                          void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * ):
0E03    56                        PUSH        SI 
0E04    57                        PUSH        DI 
0E05    55                        PUSH        BP 
0E06    89 E5                     MOV         BP,SP 
0E08    83 EC 58                  SUB         SP,0x0058 
0E0B    50                        PUSH        AX 
0E0C    52                        PUSH        DX 
0E0D    89 DE                     MOV         SI,BX 
0E0F    8E D9                     MOV         DS,CX 
0E11    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0E14    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0E18    26 2B 07                  SUB         AX,word ptr ES:[BX] 
0E1B    40                        INC         AX 
0E1C    8E C2                     MOV         ES,DX 
0E1E    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0E21    26 8B 5F 04               MOV         BX,word ptr ES:0x4[BX] 
0E25    8B 7E A6                  MOV         DI,word ptr -0x5a[BP] 
0E28    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
0E2C    26 8B 17                  MOV         DX,word ptr ES:[BX] 
0E2F    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0E32    26 8B 57 02               MOV         DX,word ptr ES:0x2[BX] 
0E36    89 56 BE                  MOV         word ptr -0x42[BP],DX 
0E39    26 8A 57 06               MOV         DL,byte ptr ES:0x6[BX] 
0E3D    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
0E40    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
0E45    26 8B 57 0C               MOV         DX,word ptr ES:0xc[BX] 
0E49    89 56 C0                  MOV         word ptr -0x40[BP],DX 
0E4C    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
0E50    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0E53    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0E56    89 FB                     MOV         BX,DI 
0E58    26 8A 97 27 12            MOV         DL,byte ptr ES:0x1227[BX] 
0E5D    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0E60    30 F6                     XOR         DH,DH 
0E62    F7 E2                     MUL         DX 
0E64    89 46 BA                  MOV         word ptr -0x46[BP],AX 
0E67    89 76 B2                  MOV         word ptr -0x4e[BP],SI 
0E6A    89 4E CA                  MOV         word ptr -0x36[BP],CX 
0E6D    B1 04                     MOV         CL,0x04 
0E6F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0E73    D2 E8                     SHR         AL,CL 
0E75    24 01                     AND         AL,0x01 
0E77    74 02                     JE          L$130 
0E79    B0 01                     MOV         AL,0x01 
0E7B                          L$130:
0E7B    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0E7E    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0E81    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0E84    26 8B 87 22 12            MOV         AX,word ptr ES:0x1222[BX] 
0E89    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
0E8C    75 20                     JNE         L$131 
0E8E    26 8B 87 24 12            MOV         AX,word ptr ES:0x1224[BX] 
0E93    3B 46 BE                  CMP         AX,word ptr -0x42[BP] 
0E96    75 16                     JNE         L$131 
0E98    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0E9B    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0E9E    89 F3                     MOV         BX,SI 
0EA0    8C D9                     MOV         CX,DS 
0EA2    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
0EA5    8C C2                     MOV         DX,ES 
0EA7    0E                        PUSH        CS 
0EA8    E8 00 00                  CALL        void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * ) 
0EAB    E9 D9 07                  JMP         L$218 
0EAE                          L$131:
0EAE    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0EB1    8B 07                     MOV         AX,word ptr [BX] 
0EB3    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0EB6    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0EB9    8B B7 22 12               MOV         SI,word ptr 0x1222[BX] 
0EBD    31 D2                     XOR         DX,DX 
0EBF    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0EC2    31 C9                     XOR         CX,CX 
0EC4    9A 00 00 00 00            CALL        __U4M 
0EC9    31 FF                     XOR         DI,DI 
0ECB    01 F0                     ADD         AX,SI 
0ECD    11 FA                     ADC         DX,DI 
0ECF    05 FF FF                  ADD         AX,0xffff 
0ED2    83 D2 FF                  ADC         DX,0xffff 
0ED5    89 F3                     MOV         BX,SI 
0ED7    31 C9                     XOR         CX,CX 
0ED9    9A 00 00 00 00            CALL        __U4D 
0EDE    89 46 C4                  MOV         word ptr -0x3c[BP],AX 
0EE1    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0EE4    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0EE7    31 D2                     XOR         DX,DX 
0EE9    05 01 00                  ADD         AX,0x0001 
0EEC    11 FA                     ADC         DX,DI 
0EEE    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0EF1    31 C9                     XOR         CX,CX 
0EF3    9A 00 00 00 00            CALL        __U4M 
0EF8    01 F0                     ADD         AX,SI 
0EFA    11 FA                     ADC         DX,DI 
0EFC    05 FF FF                  ADD         AX,0xffff 
0EFF    83 D2 FF                  ADC         DX,0xffff 
0F02    89 F3                     MOV         BX,SI 
0F04    31 C9                     XOR         CX,CX 
0F06    9A 00 00 00 00            CALL        __U4D 
0F0B    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0F0E    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
0F11    76 06                     JBE         L$132 
0F13    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0F16    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0F19                          L$132:
0F19    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
0F1C    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
0F1F    73 0B                     JAE         L$133 
0F21    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0F24    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0F27    89 46 B4                  MOV         word ptr -0x4c[BP],AX 
0F2A    EB 06                     JMP         L$135 
0F2C                          L$133:
0F2C    E9 58 07                  JMP         L$218 
0F2F                          L$134:
0F2F    FF 46 B4                  INC         word ptr -0x4c[BP] 
0F32                          L$135:
0F32    8B 46 B4                  MOV         AX,word ptr -0x4c[BP] 
0F35    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0F38    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0F3B    77 EF                     JA          L$133 
0F3D    C7 46 B8 00 00            MOV         word ptr -0x48[BP],0x0000 
0F42    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0F45    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0F48    8B B7 24 12               MOV         SI,word ptr 0x1224[BX] 
0F4C    31 D2                     XOR         DX,DX 
0F4E    8B 5E BE                  MOV         BX,word ptr -0x42[BP] 
0F51    31 C9                     XOR         CX,CX 
0F53    9A 00 00 00 00            CALL        __U4M 
0F58    31 FF                     XOR         DI,DI 
0F5A    01 F0                     ADD         AX,SI 
0F5C    11 FA                     ADC         DX,DI 
0F5E    05 FF FF                  ADD         AX,0xffff 
0F61    83 D2 FF                  ADC         DX,0xffff 
0F64    89 F3                     MOV         BX,SI 
0F66    31 C9                     XOR         CX,CX 
0F68    9A 00 00 00 00            CALL        __U4D 
0F6D    89 46 CC                  MOV         word ptr -0x34[BP],AX 
0F70    8B 46 B4                  MOV         AX,word ptr -0x4c[BP] 
0F73    05 01 00                  ADD         AX,0x0001 
0F76    8B 56 B8                  MOV         DX,word ptr -0x48[BP] 
0F79    11 FA                     ADC         DX,DI 
0F7B    8B 5E BE                  MOV         BX,word ptr -0x42[BP] 
0F7E    31 C9                     XOR         CX,CX 
0F80    9A 00 00 00 00            CALL        __U4M 
0F85    01 F0                     ADD         AX,SI 
0F87    11 FA                     ADC         DX,DI 
0F89    05 FF FF                  ADD         AX,0xffff 
0F8C    83 D2 FF                  ADC         DX,0xffff 
0F8F    89 F3                     MOV         BX,SI 
0F91    31 C9                     XOR         CX,CX 
0F93    9A 00 00 00 00            CALL        __U4D 
0F98    89 C6                     MOV         SI,AX 
0F9A    89 46 DA                  MOV         word ptr -0x26[BP],AX 
0F9D    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
0FA0    89 46 C2                  MOV         word ptr -0x3e[BP],AX 
0FA3    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0FA6    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0FA9    8B 46 BA                  MOV         AX,word ptr -0x46[BP] 
0FAC    01 46 B2                  ADD         word ptr -0x4e[BP],AX 
0FAF    8B 46 BE                  MOV         AX,word ptr -0x42[BP] 
0FB2    39 C6                     CMP         SI,AX 
0FB4    76 03                     JBE         L$136 
0FB6    89 46 DA                  MOV         word ptr -0x26[BP],AX 
0FB9                          L$136:
0FB9    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
0FBC    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0FBF    E9 64 00                  JMP         L$141 
0FC2                          L$137:
0FC2    40                        INC         AX 
0FC3                          L$138:
0FC3    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
0FC6    73 3F                     JAE         L$139 
0FC8    89 C3                     MOV         BX,AX 
0FCA    D1 E3                     SHL         BX,0x01 
0FCC    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0FCF    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
0FD2    26 8B 97 2A 12            MOV         DX,word ptr ES:0x122a[BX] 
0FD7    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0FDA    26 3B 17                  CMP         DX,word ptr ES:[BX] 
0FDD    72 E3                     JB          L$137 
0FDF    26 3B 57 02               CMP         DX,word ptr ES:0x2[BX] 
0FE3    77 DD                     JA          L$137 
0FE5    26 2B 17                  SUB         DX,word ptr ES:[BX] 
0FE8    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
0FEB    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0FEE    01 D3                     ADD         BX,DX 
0FF0    26 8A 1F                  MOV         BL,byte ptr ES:[BX] 
0FF3    30 FF                     XOR         BH,BH 
0FF5    8E 46 EA                  MOV         ES,word ptr -0x16[BP] 
0FF8    03 5E C0                  ADD         BX,word ptr -0x40[BP] 
0FFB    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
0FFE    01 C6                     ADD         SI,AX 
1000    26 8A 17                  MOV         DL,byte ptr ES:[BX] 
1003    88 14                     MOV         byte ptr [SI],DL 
1005    EB BB                     JMP         L$137 
1007                          L$139:
1007    8C D2                     MOV         DX,SS 
1009    8D 46 A8                  LEA         AX,-0x58[BP] 
100C    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
1011    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1014    40                        INC         AX 
1015    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
1018    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
101B    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
101E    76 03                     JBE         L$140 
1020    89 47 02                  MOV         word ptr 0x2[BX],AX 
1023                          L$140:
1023    FF 46 EC                  INC         word ptr -0x14[BP] 
1026                          L$141:
1026    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1029    3B 46 DA                  CMP         AX,word ptr -0x26[BP] 
102C    72 03                     JB          L$142 
102E    E9 FE FE                  JMP         L$134 
1031                          L$142:
1031    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
1034    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
1037    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
103A    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
103D    05 08 00                  ADD         AX,0x0008 
1040    BB 8D 02                  MOV         BX,0x028d 
1043    53                        PUSH        BX 
1044    BB 79 03                  MOV         BX,offset L$275 
1047    B9 00 00                  MOV         CX,Jpeg_DATA2 
104A    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
104F    89 C1                     MOV         CX,AX 
1051    8E DA                     MOV         DS,DX 
1053    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1056    BA 07 00                  MOV         DX,0x0007 
1059    F7 EA                     IMUL        DX 
105B    89 C6                     MOV         SI,AX 
105D    01 CE                     ADD         SI,CX 
105F    16                        PUSH        SS 
1060    07                        POP         ES 
1061    8D 7E A8                  LEA         DI,-0x58[BP] 
1064    A5                        MOVSW       
1065    A5                        MOVSW       
1066    A5                        MOVSW       
1067    A4                        MOVSB       
1068    B8 8F 02                  MOV         AX,0x028f 
106B    50                        PUSH        AX 
106C    BB 92 03                  MOV         BX,offset L$276 
106F    B9 00 00                  MOV         CX,Jpeg_DATA2 
1072    8C D2                     MOV         DX,SS 
1074    8D 46 A8                  LEA         AX,-0x58[BP] 
1077    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
107C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
107F    8E DA                     MOV         DS,DX 
1081    85 D2                     TEST        DX,DX 
1083    75 04                     JNE         L$143 
1085    85 C0                     TEST        AX,AX 
1087    74 9A                     JE          L$140 
1089                          L$143:
1089    80 7E FE 08               CMP         byte ptr -0x2[BP],0x08 
108D    75 56                     JNE         L$145 
108F    80 7E FA 01               CMP         byte ptr -0x6[BP],0x01 
1093    75 53                     JNE         L$146 
1095    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1098    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
109B    26 80 BF 28 12 00         CMP         byte ptr ES:0x1228[BX],0x00 
10A1    74 06                     JE          L$144 
10A3    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
10A6    E9 1A FF                  JMP         L$138 
10A9                          L$144:
10A9    26 8B 9F 22 12            MOV         BX,word ptr ES:0x1222[BX] 
10AE    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
10B1    31 D2                     XOR         DX,DX 
10B3    31 C9                     XOR         CX,CX 
10B5    9A 00 00 00 00            CALL        __U4M 
10BA    89 46 B0                  MOV         word ptr -0x50[BP],AX 
10BD    89 D7                     MOV         DI,DX 
10BF    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
10C2    31 C9                     XOR         CX,CX 
10C4    9A 00 00 00 00            CALL        __U4D 
10C9    89 C6                     MOV         SI,AX 
10CB    31 D2                     XOR         DX,DX 
10CD    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
10D0    31 C9                     XOR         CX,CX 
10D2    9A 00 00 00 00            CALL        __U4M 
10D7    8B 4E B0                  MOV         CX,word ptr -0x50[BP] 
10DA    29 C1                     SUB         CX,AX 
10DC    89 F8                     MOV         AX,DI 
10DE    19 D0                     SBB         AX,DX 
10E0    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
10E3    EB 06                     JMP         L$148 
10E5                          L$145:
10E5    E9 D1 03                  JMP         L$195 
10E8                          L$146:
10E8    EB 6D                     JMP         L$153 
10EA                          L$147:
10EA    43                        INC         BX 
10EB                          L$148:
10EB    3B 5E F2                  CMP         BX,word ptr -0xe[BP] 
10EE    72 03                     JB          L$149 
10F0    E9 14 FF                  JMP         L$139 
10F3                          L$149:
10F3    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
10F6    26 3B 35                  CMP         SI,word ptr ES:[DI] 
10F9    72 36                     JB          L$150 
10FB    26 3B 75 02               CMP         SI,word ptr ES:0x2[DI] 
10FF    77 30                     JA          L$150 
1101    89 F2                     MOV         DX,SI 
1103    26 2B 15                  SUB         DX,word ptr ES:[DI] 
1106    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
1109    8B 7E C2                  MOV         DI,word ptr -0x3e[BP] 
110C    01 D7                     ADD         DI,DX 
110E    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1111    88 56 C6                  MOV         byte ptr -0x3a[BP],DL 
1114    C6 46 C7 00               MOV         byte ptr -0x39[BP],0x00 
1118    8E 46 EA                  MOV         ES,word ptr -0x16[BP] 
111B    8B 7E C0                  MOV         DI,word ptr -0x40[BP] 
111E    03 7E C6                  ADD         DI,word ptr -0x3a[BP] 
1121    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1124    01 DA                     ADD         DX,BX 
1126    89 56 C6                  MOV         word ptr -0x3a[BP],DX 
1129    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
112C    8B 7E C6                  MOV         DI,word ptr -0x3a[BP] 
112F    88 15                     MOV         byte ptr [DI],DL 
1131                          L$150:
1131    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1134    8B 7E A6                  MOV         DI,word ptr -0x5a[BP] 
1137    26 8B 95 22 12            MOV         DX,word ptr ES:0x1222[DI] 
113C    31 FF                     XOR         DI,DI 
113E    01 D1                     ADD         CX,DX 
1140    11 F8                     ADC         AX,DI 
1142                          L$151:
1142    31 D2                     XOR         DX,DX 
1144    85 C0                     TEST        AX,AX 
1146    77 07                     JA          L$152 
1148    75 A0                     JNE         L$147 
114A    3B 4E F6                  CMP         CX,word ptr -0xa[BP] 
114D    72 9B                     JB          L$147 
114F                          L$152:
114F    2B 4E F6                  SUB         CX,word ptr -0xa[BP] 
1152    19 D0                     SBB         AX,DX 
1154    46                        INC         SI 
1155    EB EB                     JMP         L$151 
1157                          L$153:
1157    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
115A    25 03 00                  AND         AX,0x0003 
115D    D1 E0                     SHL         AX,0x01 
115F    D1 E0                     SHL         AX,0x01 
1161    8C 56 DE                  MOV         word ptr -0x22[BP],SS 
1164    BA 00 00                  MOV         DX,offset char signed const far ImageDecoder::colourDitherMatrix[] 
1167    01 C2                     ADD         DX,AX 
1169    89 56 DC                  MOV         word ptr -0x24[BP],DX 
116C    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
116F    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
1172    26 80 BF 28 12 00         CMP         byte ptr ES:0x1228[BX],0x00 
1178    74 0B                     JE          L$154 
117A    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
117E    74 75                     JE          L$159 
1180    8B 76 C4                  MOV         SI,word ptr -0x3c[BP] 
1183    EB 04                     JMP         L$156 
1185                          L$154:
1185    E9 45 01                  JMP         L$168 
1188                          L$155:
1188    46                        INC         SI 
1189                          L$156:
1189    3B 76 F2                  CMP         SI,word ptr -0xe[BP] 
118C    72 03                     JB          L$158 
118E                          L$157:
118E    E9 76 FE                  JMP         L$139 
1191                          L$158:
1191    89 F3                     MOV         BX,SI 
1193    D1 E3                     SHL         BX,0x01 
1195    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1198    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
119B    26 8B 87 2A 12            MOV         AX,word ptr ES:0x122a[BX] 
11A0    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
11A3    26 3B 07                  CMP         AX,word ptr ES:[BX] 
11A6    72 E0                     JB          L$155 
11A8    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
11AC    77 DA                     JA          L$155 
11AE    26 2B 07                  SUB         AX,word ptr ES:[BX] 
11B1    BA 03 00                  MOV         DX,0x0003 
11B4    F7 E2                     MUL         DX 
11B6    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
11B9    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
11BC    01 C3                     ADD         BX,AX 
11BE    26 8A 17                  MOV         DL,byte ptr ES:[BX] 
11C1    26 8A 47 01               MOV         AL,byte ptr ES:0x1[BX] 
11C5    26 8A 77 02               MOV         DH,byte ptr ES:0x2[BX] 
11C9    24 E0                     AND         AL,0xe0 
11CB    30 E4                     XOR         AH,AH 
11CD    B1 03                     MOV         CL,0x03 
11CF    89 C3                     MOV         BX,AX 
11D1    D3 FB                     SAR         BX,CL 
11D3    88 D0                     MOV         AL,DL 
11D5    24 E0                     AND         AL,0xe0 
11D7    09 C3                     OR          BX,AX 
11D9    88 F0                     MOV         AL,DH 
11DB    24 C0                     AND         AL,0xc0 
11DD    B1 06                     MOV         CL,0x06 
11DF    D3 F8                     SAR         AX,CL 
11E1    09 C3                     OR          BX,AX 
11E3    8E 46 EA                  MOV         ES,word ptr -0x16[BP] 
11E6    03 5E C0                  ADD         BX,word ptr -0x40[BP] 
11E9    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
11EC    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
11EF    01 F3                     ADD         BX,SI 
11F1    88 07                     MOV         byte ptr [BX],AL 
11F3    EB 93                     JMP         L$155 
11F5                          L$159:
11F5    89 56 D0                  MOV         word ptr -0x30[BP],DX 
11F8    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
11FB    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
11FE    8B 76 C4                  MOV         SI,word ptr -0x3c[BP] 
1201    EB 01                     JMP         L$161 
1203                          L$160:
1203    46                        INC         SI 
1204                          L$161:
1204    3B 76 F2                  CMP         SI,word ptr -0xe[BP] 
1207    73 85                     JAE         L$157 
1209    89 F3                     MOV         BX,SI 
120B    D1 E3                     SHL         BX,0x01 
120D    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1210    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
1213    26 8B 87 2A 12            MOV         AX,word ptr ES:0x122a[BX] 
1218    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
121B    26 3B 07                  CMP         AX,word ptr ES:[BX] 
121E    72 E3                     JB          L$160 
1220    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
1224    77 DD                     JA          L$160 
1226    26 2B 07                  SUB         AX,word ptr ES:[BX] 
1229    BA 03 00                  MOV         DX,0x0003 
122C    F7 E2                     MUL         DX 
122E    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1231    89 56 B6                  MOV         word ptr -0x4a[BP],DX 
1234    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
1237    01 C3                     ADD         BX,AX 
1239    89 F0                     MOV         AX,SI 
123B    30 E4                     XOR         AH,AH 
123D    24 03                     AND         AL,0x03 
123F    8E 46 D4                  MOV         ES,word ptr -0x2c[BP] 
1242    8B 7E D0                  MOV         DI,word ptr -0x30[BP] 
1245    01 C7                     ADD         DI,AX 
1247    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
124A    98                        CBW         
124B    89 C2                     MOV         DX,AX 
124D    8E 46 B6                  MOV         ES,word ptr -0x4a[BP] 
1250    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
1253    26 8A 4F 01               MOV         CL,byte ptr ES:0x1[BX] 
1257    26 8A 6F 02               MOV         CH,byte ptr ES:0x2[BX] 
125B    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
125E    89 5E C8                  MOV         word ptr -0x38[BP],BX 
1261    8E 46 EA                  MOV         ES,word ptr -0x16[BP] 
1264    30 E4                     XOR         AH,AH 
1266    01 D0                     ADD         AX,DX 
1268    88 CB                     MOV         BL,CL 
126A    30 FF                     XOR         BH,BH 
126C    01 D3                     ADD         BX,DX 
126E    88 6E C6                  MOV         byte ptr -0x3a[BP],CH 
1271    C6 46 C7 00               MOV         byte ptr -0x39[BP],0x00 
1275    03 56 C6                  ADD         DX,word ptr -0x3a[BP] 
1278    85 C0                     TEST        AX,AX 
127A    7D 02                     JGE         L$162 
127C    31 C0                     XOR         AX,AX 
127E                          L$162:
127E    85 DB                     TEST        BX,BX 
1280    7D 02                     JGE         L$163 
1282    31 DB                     XOR         BX,BX 
1284                          L$163:
1284    85 D2                     TEST        DX,DX 
1286    7D 02                     JGE         L$164 
1288    31 D2                     XOR         DX,DX 
128A                          L$164:
128A    3D FF 00                  CMP         AX,0x00ff 
128D    7E 03                     JLE         L$165 
128F    B8 FF 00                  MOV         AX,0x00ff 
1292                          L$165:
1292    81 FB FF 00               CMP         BX,0x00ff 
1296    7E 03                     JLE         L$166 
1298    BB FF 00                  MOV         BX,0x00ff 
129B                          L$166:
129B    81 FA FF 00               CMP         DX,0x00ff 
129F    7E 03                     JLE         L$167 
12A1    BA FF 00                  MOV         DX,0x00ff 
12A4                          L$167:
12A4    80 E3 E0                  AND         BL,0xe0 
12A7    30 FF                     XOR         BH,BH 
12A9    B1 03                     MOV         CL,0x03 
12AB    D3 FB                     SAR         BX,CL 
12AD    24 E0                     AND         AL,0xe0 
12AF    30 E4                     XOR         AH,AH 
12B1    09 C3                     OR          BX,AX 
12B3    88 D0                     MOV         AL,DL 
12B5    24 C0                     AND         AL,0xc0 
12B7    B1 06                     MOV         CL,0x06 
12B9    D3 F8                     SAR         AX,CL 
12BB    09 C3                     OR          BX,AX 
12BD    03 5E C8                  ADD         BX,word ptr -0x38[BP] 
12C0    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
12C3    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
12C6    01 F3                     ADD         BX,SI 
12C8    88 07                     MOV         byte ptr [BX],AL 
12CA    E9 36 FF                  JMP         L$160 
12CD                          L$168:
12CD    26 8B 9F 22 12            MOV         BX,word ptr ES:0x1222[BX] 
12D2    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
12D5    31 D2                     XOR         DX,DX 
12D7    31 C9                     XOR         CX,CX 
12D9    9A 00 00 00 00            CALL        __U4M 
12DE    89 C6                     MOV         SI,AX 
12E0    89 D7                     MOV         DI,DX 
12E2    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
12E5    31 C9                     XOR         CX,CX 
12E7    9A 00 00 00 00            CALL        __U4D 
12EC    89 46 F4                  MOV         word ptr -0xc[BP],AX 
12EF    31 D2                     XOR         DX,DX 
12F1    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
12F4    31 C9                     XOR         CX,CX 
12F6    9A 00 00 00 00            CALL        __U4M 
12FB    29 C6                     SUB         SI,AX 
12FD    89 FB                     MOV         BX,DI 
12FF    19 D3                     SBB         BX,DX 
1301    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1305    74 08                     JE          L$169 
1307    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
130A    89 46 BC                  MOV         word ptr -0x44[BP],AX 
130D    EB 06                     JMP         L$171 
130F                          L$169:
130F    E9 96 00                  JMP         L$178 
1312                          L$170:
1312    FF 46 BC                  INC         word ptr -0x44[BP] 
1315                          L$171:
1315    8B 46 BC                  MOV         AX,word ptr -0x44[BP] 
1318    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
131B    72 03                     JB          L$172 
131D    E9 E7 FC                  JMP         L$139 
1320                          L$172:
1320    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1323    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
1326    26 3B 05                  CMP         AX,word ptr ES:[DI] 
1329    72 52                     JB          L$173 
132B    26 3B 45 02               CMP         AX,word ptr ES:0x2[DI] 
132F    77 4C                     JA          L$173 
1331    26 2B 05                  SUB         AX,word ptr ES:[DI] 
1334    BA 03 00                  MOV         DX,0x0003 
1337    F7 E2                     MUL         DX 
1339    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
133C    8B 7E C2                  MOV         DI,word ptr -0x3e[BP] 
133F    01 C7                     ADD         DI,AX 
1341    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1344    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
1347    26 8A 45 01               MOV         AL,byte ptr ES:0x1[DI] 
134B    26 8A 6D 02               MOV         CH,byte ptr ES:0x2[DI] 
134F    24 E0                     AND         AL,0xe0 
1351    30 E4                     XOR         AH,AH 
1353    B1 03                     MOV         CL,0x03 
1355    89 C2                     MOV         DX,AX 
1357    D3 FA                     SAR         DX,CL 
1359    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
135C    24 E0                     AND         AL,0xe0 
135E    09 C2                     OR          DX,AX 
1360    88 E8                     MOV         AL,CH 
1362    24 C0                     AND         AL,0xc0 
1364    B1 06                     MOV         CL,0x06 
1366    D3 F8                     SAR         AX,CL 
1368    09 D0                     OR          AX,DX 
136A    8E 46 EA                  MOV         ES,word ptr -0x16[BP] 
136D    8B 7E C0                  MOV         DI,word ptr -0x40[BP] 
1370    01 C7                     ADD         DI,AX 
1372    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1375    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1378    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
137B    88 05                     MOV         byte ptr [DI],AL 
137D                          L$173:
137D    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1380    8B 7E A6                  MOV         DI,word ptr -0x5a[BP] 
1383    26 8B 85 22 12            MOV         AX,word ptr ES:0x1222[DI] 
1388    31 D2                     XOR         DX,DX 
138A    01 C6                     ADD         SI,AX 
138C    11 D3                     ADC         BX,DX 
138E                          L$174:
138E    31 C0                     XOR         AX,AX 
1390    85 DB                     TEST        BX,BX 
1392    77 0A                     JA          L$177 
1394    74 03                     JE          L$176 
1396                          L$175:
1396    E9 79 FF                  JMP         L$170 
1399                          L$176:
1399    3B 76 F6                  CMP         SI,word ptr -0xa[BP] 
139C    72 F8                     JB          L$175 
139E                          L$177:
139E    2B 76 F6                  SUB         SI,word ptr -0xa[BP] 
13A1    19 C3                     SBB         BX,AX 
13A3    FF 46 F4                  INC         word ptr -0xc[BP] 
13A6    EB E6                     JMP         L$174 
13A8                          L$178:
13A8    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
13AB    89 46 CE                  MOV         word ptr -0x32[BP],AX 
13AE    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
13B1    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
13B4    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
13B7    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
13BA    EB 03                     JMP         L$180 
13BC                          L$179:
13BC    FF 46 E4                  INC         word ptr -0x1c[BP] 
13BF                          L$180:
13BF    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
13C2    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
13C5    72 03                     JB          L$181 
13C7    E9 3D FC                  JMP         L$139 
13CA                          L$181:
13CA    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
13CD    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
13D0    26 3B 05                  CMP         AX,word ptr ES:[DI] 
13D3    73 03                     JAE         L$183 
13D5                          L$182:
13D5    E9 B6 00                  JMP         L$190 
13D8                          L$183:
13D8    26 3B 45 02               CMP         AX,word ptr ES:0x2[DI] 
13DC    77 F7                     JA          L$182 
13DE    26 2B 05                  SUB         AX,word ptr ES:[DI] 
13E1    BA 03 00                  MOV         DX,0x0003 
13E4    F7 E2                     MUL         DX 
13E6    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
13E9    8B 4E C2                  MOV         CX,word ptr -0x3e[BP] 
13EC    01 C1                     ADD         CX,AX 
13EE    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
13F1    30 E4                     XOR         AH,AH 
13F3    24 03                     AND         AL,0x03 
13F5    8E 46 D2                  MOV         ES,word ptr -0x2e[BP] 
13F8    8B 7E CE                  MOV         DI,word ptr -0x32[BP] 
13FB    01 C7                     ADD         DI,AX 
13FD    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1400    98                        CBW         
1401    89 46 B8                  MOV         word ptr -0x48[BP],AX 
1404    8E C2                     MOV         ES,DX 
1406    89 CF                     MOV         DI,CX 
1408    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
140B    26 8A 55 01               MOV         DL,byte ptr ES:0x1[DI] 
140F    26 8A 4D 02               MOV         CL,byte ptr ES:0x2[DI] 
1413    8B 7E C0                  MOV         DI,word ptr -0x40[BP] 
1416    8E 46 EA                  MOV         ES,word ptr -0x16[BP] 
1419    30 E4                     XOR         AH,AH 
141B    03 46 B8                  ADD         AX,word ptr -0x48[BP] 
141E    30 F6                     XOR         DH,DH 
1420    03 56 B8                  ADD         DX,word ptr -0x48[BP] 
1423    88 4E C6                  MOV         byte ptr -0x3a[BP],CL 
1426    C6 46 C7 00               MOV         byte ptr -0x39[BP],0x00 
142A    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
142D    03 4E B8                  ADD         CX,word ptr -0x48[BP] 
1430    89 4E E2                  MOV         word ptr -0x1e[BP],CX 
1433    85 C0                     TEST        AX,AX 
1435    7D 02                     JGE         L$184 
1437    31 C0                     XOR         AX,AX 
1439                          L$184:
1439    85 D2                     TEST        DX,DX 
143B    7D 02                     JGE         L$185 
143D    31 D2                     XOR         DX,DX 
143F                          L$185:
143F    83 7E E2 00               CMP         word ptr -0x1e[BP],0x0000 
1443    7D 05                     JGE         L$186 
1445    C7 46 E2 00 00            MOV         word ptr -0x1e[BP],0x0000 
144A                          L$186:
144A    3D FF 00                  CMP         AX,0x00ff 
144D    7E 03                     JLE         L$187 
144F    B8 FF 00                  MOV         AX,0x00ff 
1452                          L$187:
1452    81 FA FF 00               CMP         DX,0x00ff 
1456    7E 03                     JLE         L$188 
1458    BA FF 00                  MOV         DX,0x00ff 
145B                          L$188:
145B    81 7E E2 FF 00            CMP         word ptr -0x1e[BP],0x00ff 
1460    7E 05                     JLE         L$189 
1462    C7 46 E2 FF 00            MOV         word ptr -0x1e[BP],0x00ff 
1467                          L$189:
1467    80 E2 E0                  AND         DL,0xe0 
146A    30 F6                     XOR         DH,DH 
146C    B1 03                     MOV         CL,0x03 
146E    D3 FA                     SAR         DX,CL 
1470    24 E0                     AND         AL,0xe0 
1472    30 E4                     XOR         AH,AH 
1474    09 C2                     OR          DX,AX 
1476    8A 46 E2                  MOV         AL,byte ptr -0x1e[BP] 
1479    24 C0                     AND         AL,0xc0 
147B    B1 06                     MOV         CL,0x06 
147D    D3 F8                     SAR         AX,CL 
147F    09 D0                     OR          AX,DX 
1481    01 C7                     ADD         DI,AX 
1483    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1486    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1489    03 7E E4                  ADD         DI,word ptr -0x1c[BP] 
148C    88 05                     MOV         byte ptr [DI],AL 
148E                          L$190:
148E    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1491    8B 7E A6                  MOV         DI,word ptr -0x5a[BP] 
1494    26 8B 85 22 12            MOV         AX,word ptr ES:0x1222[DI] 
1499    31 D2                     XOR         DX,DX 
149B    01 C6                     ADD         SI,AX 
149D    11 D3                     ADC         BX,DX 
149F                          L$191:
149F    31 C0                     XOR         AX,AX 
14A1    85 DB                     TEST        BX,BX 
14A3    77 0A                     JA          L$194 
14A5    74 03                     JE          L$193 
14A7                          L$192:
14A7    E9 12 FF                  JMP         L$179 
14AA                          L$193:
14AA    3B 76 F6                  CMP         SI,word ptr -0xa[BP] 
14AD    72 F8                     JB          L$192 
14AF                          L$194:
14AF    2B 76 F6                  SUB         SI,word ptr -0xa[BP] 
14B2    19 C3                     SBB         BX,AX 
14B4    FF 46 F4                  INC         word ptr -0xc[BP] 
14B7    EB E6                     JMP         L$191 
14B9                          L$195:
14B9    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
14BC    30 E4                     XOR         AH,AH 
14BE    24 0F                     AND         AL,0x0f 
14C0    B1 04                     MOV         CL,0x04 
14C2    D3 E0                     SHL         AX,CL 
14C4    8C 56 D8                  MOV         word ptr -0x28[BP],SS 
14C7    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
14CA    01 C2                     ADD         DX,AX 
14CC    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
14CF    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
14D2    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
14D5    26 80 BF 28 12 00         CMP         byte ptr ES:0x1228[BX],0x00 
14DB    74 05                     JE          L$196 
14DD    8B 76 C4                  MOV         SI,word ptr -0x3c[BP] 
14E0    EB 5A                     JMP         L$201 
14E2                          L$196:
14E2    E9 9C 00                  JMP         L$204 
14E5                          L$197:
14E5    26 8A 47 01               MOV         AL,byte ptr ES:0x1[BX] 
14E9    30 E4                     XOR         AH,AH 
14EB    BA 96 00                  MOV         DX,0x0096 
14EE    F7 EA                     IMUL        DX 
14F0    89 C1                     MOV         CX,AX 
14F2    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
14F5    30 E4                     XOR         AH,AH 
14F7    BA 4C 00                  MOV         DX,0x004c 
14FA    F7 EA                     IMUL        DX 
14FC    01 C1                     ADD         CX,AX 
14FE    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
1502    30 E4                     XOR         AH,AH 
1504    BA 1E 00                  MOV         DX,0x001e 
1507    F7 EA                     IMUL        DX 
1509    01 C8                     ADD         AX,CX 
150B    88 E2                     MOV         DL,AH 
150D                          L$198:
150D    89 F1                     MOV         CX,SI 
150F    80 E1 07                  AND         CL,0x07 
1512    B8 80 00                  MOV         AX,0x0080 
1515    D3 F8                     SAR         AX,CL 
1517    89 F3                     MOV         BX,SI 
1519    83 E3 0F                  AND         BX,0x000f 
151C    C4 7E D6                  LES         DI,dword ptr -0x2a[BP] 
151F    01 DF                     ADD         DI,BX 
1521    B1 03                     MOV         CL,0x03 
1523    89 F3                     MOV         BX,SI 
1525    D3 EB                     SHR         BX,CL 
1527    89 D9                     MOV         CX,BX 
1529    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
152C    01 CB                     ADD         BX,CX 
152E    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
1531    72 04                     JB          L$199 
1533    08 07                     OR          byte ptr [BX],AL 
1535    EB 04                     JMP         L$200 
1537                          L$199:
1537    F6 D0                     NOT         AL 
1539    20 07                     AND         byte ptr [BX],AL 
153B                          L$200:
153B    46                        INC         SI 
153C                          L$201:
153C    3B 76 F2                  CMP         SI,word ptr -0xe[BP] 
153F    72 03                     JB          L$202 
1541    E9 C3 FA                  JMP         L$139 
1544                          L$202:
1544    89 F3                     MOV         BX,SI 
1546    D1 E3                     SHL         BX,0x01 
1548    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
154B    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
154E    26 8B 87 2A 12            MOV         AX,word ptr ES:0x122a[BX] 
1553    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
1556    26 3B 07                  CMP         AX,word ptr ES:[BX] 
1559    72 E0                     JB          L$200 
155B    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
155F    77 DA                     JA          L$200 
1561    26 2B 07                  SUB         AX,word ptr ES:[BX] 
1564    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
1567    30 F6                     XOR         DH,DH 
1569    F7 E2                     MUL         DX 
156B    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
156E    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
1571    01 C3                     ADD         BX,AX 
1573    80 7E FA 01               CMP         byte ptr -0x6[BP],0x01 
1577    74 03                     JE          L$203 
1579    E9 69 FF                  JMP         L$197 
157C                          L$203:
157C    26 8A 17                  MOV         DL,byte ptr ES:[BX] 
157F    EB 8C                     JMP         L$198 
1581                          L$204:
1581    26 8B 9F 22 12            MOV         BX,word ptr ES:0x1222[BX] 
1586    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
1589    31 D2                     XOR         DX,DX 
158B    31 C9                     XOR         CX,CX 
158D    9A 00 00 00 00            CALL        __U4M 
1592    89 C6                     MOV         SI,AX 
1594    89 D7                     MOV         DI,DX 
1596    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1599    31 C9                     XOR         CX,CX 
159B    9A 00 00 00 00            CALL        __U4D 
15A0    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
15A3    31 D2                     XOR         DX,DX 
15A5    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
15A8    31 C9                     XOR         CX,CX 
15AA    9A 00 00 00 00            CALL        __U4M 
15AF    29 C6                     SUB         SI,AX 
15B1    89 76 E0                  MOV         word ptr -0x20[BP],SI 
15B4    19 D7                     SBB         DI,DX 
15B6    89 7E E8                  MOV         word ptr -0x18[BP],DI 
15B9    8B 76 C4                  MOV         SI,word ptr -0x3c[BP] 
15BC    EB 01                     JMP         L$206 
15BE                          L$205:
15BE    46                        INC         SI 
15BF                          L$206:
15BF    3B 76 F2                  CMP         SI,word ptr -0xe[BP] 
15C2    72 03                     JB          L$207 
15C4    E9 40 FA                  JMP         L$139 
15C7                          L$207:
15C7    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
15CA    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
15CD    26 3B 07                  CMP         AX,word ptr ES:[BX] 
15D0    72 23                     JB          L$208 
15D2    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
15D6    77 71                     JA          L$211 
15D8    26 2B 07                  SUB         AX,word ptr ES:[BX] 
15DB    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
15DE    30 F6                     XOR         DH,DH 
15E0    F7 E2                     MUL         DX 
15E2    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
15E5    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
15E8    01 C3                     ADD         BX,AX 
15EA    80 7E FA 01               CMP         byte ptr -0x6[BP],0x01 
15EE    75 07                     JNE         L$209 
15F0    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
15F3    EB 2A                     JMP         L$210 
15F5                          L$208:
15F5    EB 5A                     JMP         L$213 
15F7                          L$209:
15F7    26 8A 47 01               MOV         AL,byte ptr ES:0x1[BX] 
15FB    30 E4                     XOR         AH,AH 
15FD    BA 96 00                  MOV         DX,0x0096 
1600    F7 EA                     IMUL        DX 
1602    89 C1                     MOV         CX,AX 
1604    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
1607    30 E4                     XOR         AH,AH 
1609    BA 4C 00                  MOV         DX,0x004c 
160C    F7 EA                     IMUL        DX 
160E    01 C1                     ADD         CX,AX 
1610    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
1614    30 E4                     XOR         AH,AH 
1616    BA 1E 00                  MOV         DX,0x001e 
1619    F7 EA                     IMUL        DX 
161B    01 C8                     ADD         AX,CX 
161D    88 E0                     MOV         AL,AH 
161F                          L$210:
161F    89 F1                     MOV         CX,SI 
1621    80 E1 07                  AND         CL,0x07 
1624    BA 80 00                  MOV         DX,0x0080 
1627    D3 FA                     SAR         DX,CL 
1629    89 F3                     MOV         BX,SI 
162B    30 FF                     XOR         BH,BH 
162D    80 E3 0F                  AND         BL,0x0f 
1630    C4 7E D6                  LES         DI,dword ptr -0x2a[BP] 
1633    01 DF                     ADD         DI,BX 
1635    B1 03                     MOV         CL,0x03 
1637    89 F3                     MOV         BX,SI 
1639    D3 EB                     SHR         BX,CL 
163B    89 D9                     MOV         CX,BX 
163D    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1640    01 CB                     ADD         BX,CX 
1642    26 3A 05                  CMP         AL,byte ptr ES:[DI] 
1645    72 04                     JB          L$212 
1647    08 17                     OR          byte ptr [BX],DL 
1649                          L$211:
1649    EB 06                     JMP         L$213 
164B                          L$212:
164B    88 D0                     MOV         AL,DL 
164D    F6 D0                     NOT         AL 
164F    20 07                     AND         byte ptr [BX],AL 
1651                          L$213:
1651    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1654    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
1657    26 8B 87 22 12            MOV         AX,word ptr ES:0x1222[BX] 
165C    31 D2                     XOR         DX,DX 
165E    01 46 E0                  ADD         word ptr -0x20[BP],AX 
1661    11 56 E8                  ADC         word ptr -0x18[BP],DX 
1664                          L$214:
1664    31 C0                     XOR         AX,AX 
1666    83 7E E8 00               CMP         word ptr -0x18[BP],0x0000 
166A    77 0D                     JA          L$217 
166C    74 03                     JE          L$216 
166E                          L$215:
166E    E9 4D FF                  JMP         L$205 
1671                          L$216:
1671    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1674    3B 56 F6                  CMP         DX,word ptr -0xa[BP] 
1677    72 F5                     JB          L$215 
1679                          L$217:
1679    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
167C    29 56 E0                  SUB         word ptr -0x20[BP],DX 
167F    19 46 E8                  SBB         word ptr -0x18[BP],AX 
1682    FF 46 E6                  INC         word ptr -0x1a[BP] 
1685    EB DD                     JMP         L$214 
1687                          L$218:
1687    89 EC                     MOV         SP,BP 
1689    E9 E0 EC                  JMP         L$32 

Routine Size: 2185 bytes,    Routine Base: Jpeg_TEXT + 0E03

168C                          void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * ):
168C    56                        PUSH        SI 
168D    57                        PUSH        DI 
168E    55                        PUSH        BP 
168F    89 E5                     MOV         BP,SP 
1691    83 EC 3C                  SUB         SP,0x003c 
1694    50                        PUSH        AX 
1695    52                        PUSH        DX 
1696    53                        PUSH        BX 
1697    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
169A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
169D    2B 07                     SUB         AX,word ptr [BX] 
169F    40                        INC         AX 
16A0    8E DA                     MOV         DS,DX 
16A2    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
16A5    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
16A8    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
16AB    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
16AE    8B 37                     MOV         SI,word ptr [BX] 
16B0    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
16B3    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
16B6    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
16B9    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
16BD    89 56 D8                  MOV         word ptr -0x28[BP],DX 
16C0    8A 57 06                  MOV         DL,byte ptr 0x6[BX] 
16C3    88 56 F6                  MOV         byte ptr -0xa[BP],DL 
16C6    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
16CB    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
16CE    89 56 D0                  MOV         word ptr -0x30[BP],DX 
16D1    8B 57 0E                  MOV         DX,word ptr 0xe[BX] 
16D4    89 56 CE                  MOV         word ptr -0x32[BP],DX 
16D7    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
16DA    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
16DD    8A 97 27 12               MOV         DL,byte ptr 0x1227[BX] 
16E1    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
16E4    30 F6                     XOR         DH,DH 
16E6    F7 E2                     MUL         DX 
16E8    89 46 DC                  MOV         word ptr -0x24[BP],AX 
16EB    8B 46 BE                  MOV         AX,word ptr -0x42[BP] 
16EE    89 46 CC                  MOV         word ptr -0x34[BP],AX 
16F1    89 4E E2                  MOV         word ptr -0x1e[BP],CX 
16F4    B1 04                     MOV         CL,0x04 
16F6    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
16FA    D2 E8                     SHR         AL,CL 
16FC    24 01                     AND         AL,0x01 
16FE    74 02                     JE          L$219 
1700    B0 01                     MOV         AL,0x01 
1702                          L$219:
1702    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
1705    3B 76 D8                  CMP         SI,word ptr -0x28[BP] 
1708    77 04                     JA          L$220 
170A    4E                        DEC         SI 
170B    89 76 D8                  MOV         word ptr -0x28[BP],SI 
170E                          L$220:
170E    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1711    8B 07                     MOV         AX,word ptr [BX] 
1713    3B 46 D8                  CMP         AX,word ptr -0x28[BP] 
1716    76 03                     JBE         L$222 
1718                          L$221:
1718    E9 6C FF                  JMP         L$218 
171B                          L$222:
171B    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
171E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1721    E9 3F 00                  JMP         L$227 
1724                          L$223:
1724    8A 17                     MOV         DL,byte ptr [BX] 
1726    30 F6                     XOR         DH,DH 
1728    43                        INC         BX 
1729    8E 46 CE                  MOV         ES,word ptr -0x32[BP] 
172C    8B 76 D0                  MOV         SI,word ptr -0x30[BP] 
172F    01 D6                     ADD         SI,DX 
1731    8B 7E D2                  MOV         DI,word ptr -0x2e[BP] 
1734    01 C7                     ADD         DI,AX 
1736    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
1739    8E C1                     MOV         ES,CX 
173B    26 88 15                  MOV         byte ptr ES:[DI],DL 
173E    40                        INC         AX 
173F                          L$224:
173F    3B 46 D8                  CMP         AX,word ptr -0x28[BP] 
1742    76 E0                     JBE         L$223 
1744                          L$225:
1744    8C D2                     MOV         DX,SS 
1746    8D 46 C4                  LEA         AX,-0x3c[BP] 
1749    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
174E    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1751    40                        INC         AX 
1752    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
1755    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
1758    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
175B    76 03                     JBE         L$226 
175D    89 47 02                  MOV         word ptr 0x2[BX],AX 
1760                          L$226:
1760    FF 46 F0                  INC         word ptr -0x10[BP] 
1763                          L$227:
1763    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1766    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1769    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
176C    77 AA                     JA          L$221 
176E    3B 46 E4                  CMP         AX,word ptr -0x1c[BP] 
1771    73 A5                     JAE         L$221 
1773    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
1776    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
1779    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
177C    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
177F    05 08 00                  ADD         AX,0x0008 
1782    BB 62 03                  MOV         BX,0x0362 
1785    53                        PUSH        BX 
1786    BB AB 03                  MOV         BX,offset L$277 
1789    B9 00 00                  MOV         CX,Jpeg_DATA2 
178C    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
1791    89 C6                     MOV         SI,AX 
1793    8E DA                     MOV         DS,DX 
1795    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1798    BA 07 00                  MOV         DX,0x0007 
179B    F7 EA                     IMUL        DX 
179D    01 C6                     ADD         SI,AX 
179F    16                        PUSH        SS 
17A0    07                        POP         ES 
17A1    8D 7E C4                  LEA         DI,-0x3c[BP] 
17A4    A5                        MOVSW       
17A5    A5                        MOVSW       
17A6    A5                        MOVSW       
17A7    A4                        MOVSB       
17A8    B8 64 03                  MOV         AX,0x0364 
17AB    50                        PUSH        AX 
17AC    BB C4 03                  MOV         BX,offset L$278 
17AF    B9 00 00                  MOV         CX,Jpeg_DATA2 
17B2    8C D2                     MOV         DX,SS 
17B4    8D 46 C4                  LEA         AX,-0x3c[BP] 
17B7    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
17BC    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
17BF    89 56 EE                  MOV         word ptr -0x12[BP],DX 
17C2    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
17C5    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
17C8    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
17CB    01 4E CC                  ADD         word ptr -0x34[BP],CX 
17CE    85 D2                     TEST        DX,DX 
17D0    75 04                     JNE         L$228 
17D2    85 C0                     TEST        AX,AX 
17D4    74 8A                     JE          L$226 
17D6                          L$228:
17D6    80 7E F6 08               CMP         byte ptr -0xa[BP],0x08 
17DA    75 73                     JNE         L$232 
17DC    80 7E FC 01               CMP         byte ptr -0x4[BP],0x01 
17E0    75 0C                     JNE         L$229 
17E2    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
17E5    26 8B 04                  MOV         AX,word ptr ES:[SI] 
17E8    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
17EB    E9 51 FF                  JMP         L$224 
17EE                          L$229:
17EE    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
17F2    74 5E                     JE          L$233 
17F4    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
17F7    26 8B 04                  MOV         AX,word ptr ES:[SI] 
17FA    EB 4B                     JMP         L$231 
17FC                          L$230:
17FC    8A 17                     MOV         DL,byte ptr [BX] 
17FE    88 56 F2                  MOV         byte ptr -0xe[BP],DL 
1801    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
1804    8A 77 02                  MOV         DH,byte ptr 0x2[BX] 
1807    88 76 FA                  MOV         byte ptr -0x6[BP],DH 
180A    80 E2 E0                  AND         DL,0xe0 
180D    30 F6                     XOR         DH,DH 
180F    B1 03                     MOV         CL,0x03 
1811    D3 FA                     SAR         DX,CL 
1813    89 D1                     MOV         CX,DX 
1815    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
1818    80 E2 E0                  AND         DL,0xe0 
181B    30 F6                     XOR         DH,DH 
181D    89 D6                     MOV         SI,DX 
181F    09 CE                     OR          SI,CX 
1821    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
1824    80 E2 C0                  AND         DL,0xc0 
1827    B1 06                     MOV         CL,0x06 
1829    D3 FA                     SAR         DX,CL 
182B    09 F2                     OR          DX,SI 
182D    8E 46 CE                  MOV         ES,word ptr -0x32[BP] 
1830    8B 76 D0                  MOV         SI,word ptr -0x30[BP] 
1833    01 D6                     ADD         SI,DX 
1835    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
1838    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
183B    8B 76 D2                  MOV         SI,word ptr -0x2e[BP] 
183E    01 C6                     ADD         SI,AX 
1840    26 88 14                  MOV         byte ptr ES:[SI],DL 
1843    83 C3 03                  ADD         BX,0x0003 
1846    40                        INC         AX 
1847                          L$231:
1847    3B 46 D8                  CMP         AX,word ptr -0x28[BP] 
184A    76 B0                     JBE         L$230 
184C    E9 F5 FE                  JMP         L$225 
184F                          L$232:
184F    E9 F9 00                  JMP         L$244 
1852                          L$233:
1852    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1855    25 03 00                  AND         AX,0x0003 
1858    D1 E0                     SHL         AX,0x01 
185A    D1 E0                     SHL         AX,0x01 
185C    8C D7                     MOV         DI,SS 
185E    BA 00 00                  MOV         DX,offset char signed const far ImageDecoder::colourDitherMatrix[] 
1861    01 C2                     ADD         DX,AX 
1863    89 56 E8                  MOV         word ptr -0x18[BP],DX 
1866    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
1869    26 8B 14                  MOV         DX,word ptr ES:[SI] 
186C    EB 42                     JMP         L$235 
186E                          L$234:
186E    8A 66 D4                  MOV         AH,byte ptr -0x2c[BP] 
1871    80 E4 E0                  AND         AH,0xe0 
1874    88 66 DA                  MOV         byte ptr -0x26[BP],AH 
1877    C6 46 DB 00               MOV         byte ptr -0x25[BP],0x00 
187B    B1 03                     MOV         CL,0x03 
187D    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
1880    D3 FE                     SAR         SI,CL 
1882    24 E0                     AND         AL,0xe0 
1884    30 E4                     XOR         AH,AH 
1886    09 F0                     OR          AX,SI 
1888    89 46 DA                  MOV         word ptr -0x26[BP],AX 
188B    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
188E    24 C0                     AND         AL,0xc0 
1890    30 E4                     XOR         AH,AH 
1892    B1 06                     MOV         CL,0x06 
1894    D3 F8                     SAR         AX,CL 
1896    0B 46 DA                  OR          AX,word ptr -0x26[BP] 
1899    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
189C    01 C6                     ADD         SI,AX 
189E    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
18A1    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
18A4    8B 76 D2                  MOV         SI,word ptr -0x2e[BP] 
18A7    01 D6                     ADD         SI,DX 
18A9    26 88 04                  MOV         byte ptr ES:[SI],AL 
18AC    83 C3 03                  ADD         BX,0x0003 
18AF    42                        INC         DX 
18B0                          L$235:
18B0    3B 56 D8                  CMP         DX,word ptr -0x28[BP] 
18B3    76 03                     JBE         L$236 
18B5    E9 8C FE                  JMP         L$225 
18B8                          L$236:
18B8    89 D0                     MOV         AX,DX 
18BA    30 F4                     XOR         AH,DH 
18BC    24 03                     AND         AL,0x03 
18BE    8E C7                     MOV         ES,DI 
18C0    8B 76 E8                  MOV         SI,word ptr -0x18[BP] 
18C3    01 C6                     ADD         SI,AX 
18C5    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
18C8    98                        CBW         
18C9    89 C6                     MOV         SI,AX 
18CB    8A 07                     MOV         AL,byte ptr [BX] 
18CD    8A 67 01                  MOV         AH,byte ptr 0x1[BX] 
18D0    88 66 F8                  MOV         byte ptr -0x8[BP],AH 
18D3    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
18D6    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
18D9    8B 4E D0                  MOV         CX,word ptr -0x30[BP] 
18DC    89 4E E6                  MOV         word ptr -0x1a[BP],CX 
18DF    8E 46 CE                  MOV         ES,word ptr -0x32[BP] 
18E2    30 E4                     XOR         AH,AH 
18E4    01 F0                     ADD         AX,SI 
18E6    8A 4E F8                  MOV         CL,byte ptr -0x8[BP] 
18E9    88 4E DA                  MOV         byte ptr -0x26[BP],CL 
18EC    C6 46 DB 00               MOV         byte ptr -0x25[BP],0x00 
18F0    8B 4E DA                  MOV         CX,word ptr -0x26[BP] 
18F3    01 F1                     ADD         CX,SI 
18F5    89 4E D4                  MOV         word ptr -0x2c[BP],CX 
18F8    8A 4E FE                  MOV         CL,byte ptr -0x2[BP] 
18FB    88 4E DA                  MOV         byte ptr -0x26[BP],CL 
18FE    C6 46 DB 00               MOV         byte ptr -0x25[BP],0x00 
1902    8B 4E DA                  MOV         CX,word ptr -0x26[BP] 
1905    01 F1                     ADD         CX,SI 
1907    89 4E EA                  MOV         word ptr -0x16[BP],CX 
190A    85 C0                     TEST        AX,AX 
190C    7D 02                     JGE         L$237 
190E    31 C0                     XOR         AX,AX 
1910                          L$237:
1910    83 7E D4 00               CMP         word ptr -0x2c[BP],0x0000 
1914    7D 05                     JGE         L$238 
1916    C7 46 D4 00 00            MOV         word ptr -0x2c[BP],0x0000 
191B                          L$238:
191B    83 7E EA 00               CMP         word ptr -0x16[BP],0x0000 
191F    7D 05                     JGE         L$239 
1921    C7 46 EA 00 00            MOV         word ptr -0x16[BP],0x0000 
1926                          L$239:
1926    3D FF 00                  CMP         AX,0x00ff 
1929    7E 03                     JLE         L$240 
192B    B8 FF 00                  MOV         AX,0x00ff 
192E                          L$240:
192E    81 7E D4 FF 00            CMP         word ptr -0x2c[BP],0x00ff 
1933    7E 05                     JLE         L$241 
1935    C7 46 D4 FF 00            MOV         word ptr -0x2c[BP],0x00ff 
193A                          L$241:
193A    81 7E EA FF 00            CMP         word ptr -0x16[BP],0x00ff 
193F    7F 03                     JG          L$243 
1941                          L$242:
1941    E9 2A FF                  JMP         L$234 
1944                          L$243:
1944    C7 46 EA FF 00            MOV         word ptr -0x16[BP],0x00ff 
1949    EB F6                     JMP         L$242 
194B                          L$244:
194B    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
194E    30 E4                     XOR         AH,AH 
1950    24 0F                     AND         AL,0x0f 
1952    B1 04                     MOV         CL,0x04 
1954    D3 E0                     SHL         AX,CL 
1956    8C 56 DE                  MOV         word ptr -0x22[BP],SS 
1959    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
195C    01 C2                     ADD         DX,AX 
195E    89 56 E0                  MOV         word ptr -0x20[BP],DX 
1961    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
1964    26 8B 04                  MOV         AX,word ptr ES:[SI] 
1967    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
196A    EB 73                     JMP         L$249 
196C                          L$245:
196C    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
196F    30 E4                     XOR         AH,AH 
1971    BA 96 00                  MOV         DX,0x0096 
1974    F7 EA                     IMUL        DX 
1976    89 C1                     MOV         CX,AX 
1978    8A 07                     MOV         AL,byte ptr [BX] 
197A    30 E4                     XOR         AH,AH 
197C    BA 4C 00                  MOV         DX,0x004c 
197F    F7 EA                     IMUL        DX 
1981    01 C1                     ADD         CX,AX 
1983    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
1986    30 E4                     XOR         AH,AH 
1988    BA 1E 00                  MOV         DX,0x001e 
198B    F7 EA                     IMUL        DX 
198D    01 C8                     ADD         AX,CX 
198F    88 E0                     MOV         AL,AH 
1991                          L$246:
1991    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
1994    80 E1 07                  AND         CL,0x07 
1997    BA 80 00                  MOV         DX,0x0080 
199A    D3 FA                     SAR         DX,CL 
199C    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
199F    83 E1 0F                  AND         CX,0x000f 
19A2    8E 46 DE                  MOV         ES,word ptr -0x22[BP] 
19A5    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
19A8    01 CF                     ADD         DI,CX 
19AA    B1 03                     MOV         CL,0x03 
19AC    8B 76 D6                  MOV         SI,word ptr -0x2a[BP] 
19AF    D3 EE                     SHR         SI,CL 
19B1    89 F1                     MOV         CX,SI 
19B3    8B 76 EE                  MOV         SI,word ptr -0x12[BP] 
19B6    89 76 EC                  MOV         word ptr -0x14[BP],SI 
19B9    8B 76 D2                  MOV         SI,word ptr -0x2e[BP] 
19BC    01 CE                     ADD         SI,CX 
19BE    26 3A 05                  CMP         AL,byte ptr ES:[DI] 
19C1    72 08                     JB          L$247 
19C3    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
19C6    26 08 14                  OR          byte ptr ES:[SI],DL 
19C9    EB 0A                     JMP         L$248 
19CB                          L$247:
19CB    88 D0                     MOV         AL,DL 
19CD    F6 D0                     NOT         AL 
19CF    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
19D2    26 20 04                  AND         byte ptr ES:[SI],AL 
19D5                          L$248:
19D5    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
19D8    30 E4                     XOR         AH,AH 
19DA    01 C3                     ADD         BX,AX 
19DC    FF 46 D6                  INC         word ptr -0x2a[BP] 
19DF                          L$249:
19DF    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
19E2    3B 46 D8                  CMP         AX,word ptr -0x28[BP] 
19E5    76 03                     JBE         L$250 
19E7    E9 5A FD                  JMP         L$225 
19EA                          L$250:
19EA    80 7E FC 01               CMP         byte ptr -0x4[BP],0x01 
19EE    74 03                     JE          L$251 
19F0    E9 79 FF                  JMP         L$245 
19F3                          L$251:
19F3    8A 07                     MOV         AL,byte ptr [BX] 
19F5    EB 9A                     JMP         L$246 

Routine Size: 875 bytes,    Routine Base: Jpeg_TEXT + 168C

19F7                          bool far JpegDecoder::CheckCancelRequested():
19F7    53                        PUSH        BX 
19F8    51                        PUSH        CX 
19F9    56                        PUSH        SI 
19FA    57                        PUSH        DI 
19FB    89 C6                     MOV         SI,AX 
19FD    89 D1                     MOV         CX,DX 
19FF    36 8B 1E 00 00            MOV         BX,word ptr SS:InputDriver far * far Platform::input 
1A04    36 8B 16 02 00            MOV         DX,word ptr SS:InputDriver far * far Platform::input+0x2 
1A09    85 D2                     TEST        DX,DX 
1A0B    75 04                     JNE         L$252 
1A0D    85 DB                     TEST        BX,BX 
1A0F    74 17                     JE          L$253 
1A11                          L$252:
1A11    8E DA                     MOV         DS,DX 
1A13    C5 3F                     LDS         DI,dword ptr [BX] 
1A15    89 D8                     MOV         AX,BX 
1A17    FF 5D 2C                  CALL        dword ptr 0x2c[DI] 
1A1A    3D 1B 00                  CMP         AX,0x001b 
1A1D    75 09                     JNE         L$253 
1A1F    8E D9                     MOV         DS,CX 
1A21    C6 84 1C 12 01            MOV         byte ptr 0x121c[SI],0x01 
1A26    EB 0D                     JMP         L$255 
1A28                          L$253:
1A28    8E D9                     MOV         DS,CX 
1A2A    8A 84 1C 12               MOV         AL,byte ptr 0x121c[SI] 
1A2E    84 C0                     TEST        AL,AL 
1A30    75 03                     JNE         L$255 
1A32                          L$254:
1A32    E9 3B EC                  JMP         L$71 
1A35                          L$255:
1A35    B0 01                     MOV         AL,0x01 
1A37    EB F9                     JMP         L$254 

Routine Size: 66 bytes,    Routine Base: Jpeg_TEXT + 19F7

1A39                          void far JpegDecoder::SetError( __anonymous_enum ):
1A39    51                        PUSH        CX 
1A3A    56                        PUSH        SI 
1A3B    89 C6                     MOV         SI,AX 
1A3D    89 D1                     MOV         CX,DX 
1A3F    88 D8                     MOV         AL,BL 
1A41    BA 00 10                  MOV         DX,0x1000 
1A44    52                        PUSH        DX 
1A45    30 F6                     XOR         DH,DH 
1A47    52                        PUSH        DX 
1A48    8E D9                     MOV         DS,CX 
1A4A    8A 94 19 12               MOV         DL,byte ptr 0x1219[SI] 
1A4E    52                        PUSH        DX 
1A4F    8A 94 1A 12               MOV         DL,byte ptr 0x121a[SI] 
1A53    52                        PUSH        DX 
1A54    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
1A58    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
1A5C    98                        CBW         
1A5D    89 C2                     MOV         DX,AX 
1A5F    50                        PUSH        AX 
1A60    B8 00 00                  MOV         AX,Jpeg_DATA2 
1A63    50                        PUSH        AX 
1A64    B8 DD 03                  MOV         AX,offset L$279 
1A67    50                        PUSH        AX 
1A68    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1A6D    83 C4 12                  ADD         SP,0x0012 
1A70    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1A74    D0 E8                     SHR         AL,0x01 
1A76    D0 E8                     SHR         AL,0x01 
1A78    24 01                     AND         AL,0x01 
1A7A    74 30                     JE          L$256 
1A7C    B8 00 10                  MOV         AX,0x1000 
1A7F    50                        PUSH        AX 
1A80    B8 01 00                  MOV         AX,0x0001 
1A83    50                        PUSH        AX 
1A84    30 C0                     XOR         AL,AL 
1A86    50                        PUSH        AX 
1A87    8E D9                     MOV         DS,CX 
1A89    8A 84 19 12               MOV         AL,byte ptr 0x1219[SI] 
1A8D    50                        PUSH        AX 
1A8E    8A 84 1A 12               MOV         AL,byte ptr 0x121a[SI] 
1A92    50                        PUSH        AX 
1A93    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
1A97    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
1A9B    52                        PUSH        DX 
1A9C    B8 00 00                  MOV         AX,Jpeg_DATA2 
1A9F    50                        PUSH        AX 
1AA0    B8 1F 04                  MOV         AX,offset L$280 
1AA3    50                        PUSH        AX 
1AA4    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
1AA9    83 C4 14                  ADD         SP,0x0014 
1AAC                          L$256:
1AAC    8E D9                     MOV         DS,CX 
1AAE    C6 44 08 03               MOV         byte ptr 0x8[SI],0x03 
1AB2    5E                        POP         SI 
1AB3    59                        POP         CX 
1AB4    CB                        RETF        

Routine Size: 124 bytes,    Routine Base: Jpeg_TEXT + 1A39

1AB5                          int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ):
1AB5    56                        PUSH        SI 
1AB6    55                        PUSH        BP 
1AB7    89 E5                     MOV         BP,SP 
1AB9    89 C6                     MOV         SI,AX 
1ABB    8E DA                     MOV         DS,DX 
1ABD    8B 44 72                  MOV         AX,word ptr 0x72[SI] 
1AC0    8B 54 74                  MOV         DX,word ptr 0x74[SI] 
1AC3    FF 76 08                  PUSH        word ptr 0x8[BP] 
1AC6    0E                        PUSH        CS 
1AC7    E8 00 00                  CALL        int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned ) 
1ACA    5D                        POP         BP 
1ACB    E9 27 E8                  JMP         L$27 

Routine Size: 25 bytes,    Routine Base: Jpeg_TEXT + 1AB5

1ACE                          int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * ):
1ACE    56                        PUSH        SI 
1ACF    57                        PUSH        DI 
1AD0    55                        PUSH        BP 
1AD1    89 E5                     MOV         BP,SP 
1AD3    89 C6                     MOV         SI,AX 
1AD5    8E DA                     MOV         DS,DX 
1AD7    8B 7C 72                  MOV         DI,word ptr 0x72[SI] 
1ADA    8B 74 74                  MOV         SI,word ptr 0x74[SI] 
1ADD    89 F8                     MOV         AX,DI 
1ADF    89 F2                     MOV         DX,SI 
1AE1    0E                        PUSH        CS 
1AE2    E8 00 00                  CALL        bool far JpegDecoder::CheckCancelRequested() 
1AE5    84 C0                     TEST        AL,AL 
1AE7    74 05                     JE          L$258 
1AE9                          L$257:
1AE9    31 C0                     XOR         AX,AX 
1AEB    E9 7E E8                  JMP         L$32 
1AEE                          L$258:
1AEE    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1AF1    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1AF4    89 F8                     MOV         AX,DI 
1AF6    89 F2                     MOV         DX,SI 
1AF8    0E                        PUSH        CS 
1AF9    E8 00 00                  CALL        void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * ) 
1AFC    89 F8                     MOV         AX,DI 
1AFE    89 F2                     MOV         DX,SI 
1B00    0E                        PUSH        CS 
1B01    E8 00 00                  CALL        bool far JpegDecoder::CheckCancelRequested() 
1B04    84 C0                     TEST        AL,AL 
1B06    75 E1                     JNE         L$257 
1B08    B8 01 00                  MOV         AX,0x0001 
1B0B    E9 5E E8                  JMP         L$32 

Routine Size: 64 bytes,    Routine Base: Jpeg_TEXT + 1ACE

No disassembly errors

List of external references

SYMBOL
-------
__U4D			0DDB 0EDA 0F07 0F69 0F94 10C5 12E8 159C 
__U4M			08BD 0DCE 0EC5 0EF4 0F54 0F81 10B6 10D3 12DA 12F7 158E 15AB 
__wcpp_4_ctor_array__	0037 
AppConfig far App::config
			0B4D 0B81 0C49 0C60 0CFB 0D0F 0E71 16F8 1A72 
bool far IsJpegStartOfFrame( char unsigned )
			052B 
bool far JpegDecoder::AllocateOutputImage()
			084B 
bool far JpegDecoder::AppendInput( char unsigned far *, int unsigned )
			00D8 
bool far JpegDecoder::CheckCancelRequested()
			1AE3 1B02 
bool far JpegDecoder::DecodeImage()
			012D 
bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & )
			03CB 03E2 0433 0476 04FC 0514 057A 0597 05B4 05CC 
bool far JpegDecoder::TryPrepare()
			010B 
bool far JpegDecoder::TryReadDimensions()
			00F9 
char signed const far ImageDecoder::colourDitherMatrix[]
			1165 185F 
char unsigned const far __typesig[]
			0029 002D 
char unsigned const far ImageDecoder::greyDitherMatrix[]
			14C8 195A 
char unsigned far JpegDecoder::ChooseScale()
			0AD6 
clock_			0A5E 0AAA 0BE1 
InputDriver far * far Platform::input
			1A02 1A07 
int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * )
			0BCD 0BD0 
int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned )
			079D 07A0 0A98 0A9B 
int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned )
			1AC8 
jd_decomp_		0BD8 
jd_prepare_		07A8 0AA3 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0198 08C8 0948 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			01A0 08D0 0950 
memcpy_			0278 074A 
memset_			077E 09AF 0A78 
VideoDriver far * far Platform::video
			0E43 16C9 
void (far * const far __vftbl[])()
			0021 0026 
void (far * const far __vftbl[])()
			0097 009C 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			025E 0351 072B 0921 09EA 0A17 104B 1078 178D 17B8 
void far App::LogNetworkStats( char const far *, ... )
			0CAE 0D5D 1AA5 
void far ImageDecoder::CalculateImageDimensions( int, int )
			0607 07F4 
void far JpegDecoder::BuildXScaleBuffer()
			0B24 
void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * )
			1AFA 
void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * )
			0EA9 
void far JpegDecoder::SetError( __anonymous_enum )
			00E7 03FE 0669 07D2 0AC8 
void far MemBlockHandle::Commit()
			0282 0998 09B9 100D 174A 
void far MemoryDebugLog( char const far *, ... )
			0182 0641 082F 0BBB 0C40 0CF2 1A69 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Jpeg_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle() SEGMENT ANY 'Jpeg_TEXT' 0000000A bytes
0000                          L$259:
0000                          far MemBlockHandle::MemBlockHandle():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C6 07 00                  MOV         byte ptr [BX],0x00 
0008    5B                        POP         BX 
0009    CB                        RETF        

Routine Size: 10 bytes,    Routine Base: W?$ct:MemBlockHandle$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: Jpeg_DATA2 BYTE USE16 00000478 bytes
0000                          L$260:
0000    4A 50 45 47 20 69 6E 70 75 74 20 74 6F 6F 20 6C JPEG input too l
0010    61 72 67 65 3A 20 62 79 74 65 73 3D 25 6C 75 20 arge: bytes=%lu 
0020    63 68 75 6E 6B 73 3D 25 75 00                   chunks=%u.
002A                          L$261:
002A    4A 50 45 47 20 69 6E 70 75 74 20 63 68 75 6E 6B JPEG input chunk
003A    20 61 6C 6C 6F 63 20 66 61 69 6C 65 64 3A 20 63  alloc failed: c
004A    68 75 6E 6B 3D 25 75 20 62 79 74 65 73 3D 25 6C hunk=%u bytes=%l
005A    75 00                                           u.
005C                          L$262:
005C    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
006C    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0075                          L$263:
0075    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0085    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
008E                          L$264:
008E    4A 50 45 47 20 64 69 6D 65 6E 73 69 6F 6E 73 20 JPEG dimensions 
009E    6F 6B 20 73 72 63 3D 25 75 78 25 75 20 6F 75 74 ok src=%ux%u out
00AE    3D 25 75 78 25 75 20 62 79 74 65 73 3D 25 6C 75 =%ux%u bytes=%lu
00BE    20 6D 61 72 6B 65 72 3D 25 30 32 78 00           marker=%02x.
00CB                          L$265:
00CB    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
00DB    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
00E4                          L$266:
00E4    4A 50 45 47 20 70 72 65 70 61 72 65 20 6F 6B 20 JPEG prepare ok 
00F4    73 72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 src=%ux%u out=%u
0104    78 25 75 20 62 79 74 65 73 3D 25 6C 75 20 70 6F x%u bytes=%lu po
0114    6F 6C 3D 25 75 20 77 6F 72 6B 3D 25 75 20 64 69 ol=%u work=%u di
0124    6D 73 4F 6E 6C 79 3D 25 64 00                   msOnly=%d.
012E                          L$267:
012E    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
013E    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0147                          L$268:
0147    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0157    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0160                          L$269:
0160    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0170    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0179                          L$270:
0179    4A 50 45 47 20 64 65 63 6F 64 65 20 62 65 67 69 JPEG decode begi
0189    6E 20 73 63 61 6C 65 3D 25 75 20 64 65 63 6F 6D n scale=%u decom
0199    70 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 25 p=%ux%u out=%ux%
01A9    75 20 62 79 74 65 73 3D 25 6C 75 20 66 61 73 74 u bytes=%lu fast
01B9    3D 25 75 20 74 62 6C 63 6C 69 70 3D 25 75 20 70 =%u tblclip=%u p
01C9    61 6C 65 74 74 65 66 61 73 74 3D 25 64 20 6F 75 alettefast=%d ou
01D9    74 66 6D 74 3D 25 75 20 70 72 65 70 4D 73 3D 25 tfmt=%u prepMs=%
01E9    6C 64 00                                        ld.
01EC                          L$271:
01EC    4A 50 45 47 20 64 65 63 6F 64 65 20 63 61 6E 63 JPEG decode canc
01FC    65 6C 6C 65 64 20 6C 69 6E 65 73 3D 25 75 20 62 elled lines=%u b
020C    79 74 65 73 3D 25 6C 75 20 64 65 63 6F 64 65 4D ytes=%lu decodeM
021C    73 3D 25 6C 64 20 74 6F 74 61 6C 4D 73 3D 25 6C s=%ld totalMs=%l
022C    64 00                                           d.
022E                          L$272:
022E    6A 70 65 67 2D 64 65 63 6F 64 65 20 72 65 73 75 jpeg-decode resu
023E    6C 74 3D 63 61 6E 63 65 6C 20 73 63 61 6C 65 3D lt=cancel scale=
024E    25 75 20 73 72 63 3D 25 75 78 25 75 20 6F 75 74 %u src=%ux%u out
025E    3D 25 75 78 25 75 20 62 79 74 65 73 3D 25 6C 75 =%ux%u bytes=%lu
026E    20 6C 69 6E 65 73 3D 25 75 20 64 65 63 6F 64 65  lines=%u decode
027E    4D 73 3D 25 6C 64 20 74 6F 74 61 6C 4D 73 3D 25 Ms=%ld totalMs=%
028E    6C 64 20 66 61 73 74 3D 25 75 20 74 62 6C 63 6C ld fast=%u tblcl
029E    69 70 3D 25 75 20 70 61 6C 65 74 74 65 66 61 73 ip=%u palettefas
02AE    74 3D 25 64 20 6F 75 74 66 6D 74 3D 25 75 00    t=%d outfmt=%u.
02BD                          L$273:
02BD    4A 50 45 47 20 64 65 63 6F 64 65 20 6F 6B 20 6C JPEG decode ok l
02CD    69 6E 65 73 3D 25 75 20 64 65 63 6F 64 65 4D 73 ines=%u decodeMs
02DD    3D 25 6C 64 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 =%ld totalMs=%ld
02ED    00                                              .
02EE                          L$274:
02EE    6A 70 65 67 2D 64 65 63 6F 64 65 20 72 65 73 75 jpeg-decode resu
02FE    6C 74 3D 6F 6B 20 73 63 61 6C 65 3D 25 75 20 73 lt=ok scale=%u s
030E    72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 rc=%ux%u out=%ux
031E    25 75 20 62 79 74 65 73 3D 25 6C 75 20 6C 69 6E %u bytes=%lu lin
032E    65 73 3D 25 75 20 64 65 63 6F 64 65 4D 73 3D 25 es=%u decodeMs=%
033E    6C 64 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 66 ld totalMs=%ld f
034E    61 73 74 3D 25 75 20 74 62 6C 63 6C 69 70 3D 25 ast=%u tblclip=%
035E    75 20 70 61 6C 65 74 74 65 66 61 73 74 3D 25 64 u palettefast=%d
036E    20 6F 75 74 66 6D 74 3D 25 75 00                 outfmt=%u.
0379                          L$275:
0379    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0389    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0392                          L$276:
0392    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
03A2    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
03AB                          L$277:
03AB    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
03BB    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
03C4                          L$278:
03C4    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
03D4    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
03DD                          L$279:
03DD    4A 50 45 47 20 65 72 72 6F 72 20 72 65 73 75 6C JPEG error resul
03ED    74 3D 25 64 20 62 79 74 65 73 3D 25 6C 75 20 70 t=%d bytes=%lu p
03FD    72 65 70 61 72 65 64 3D 25 64 20 65 6F 69 3D 25 repared=%d eoi=%
040D    64 20 66 61 73 74 3D 25 75 20 77 6F 72 6B 3D 25 d fast=%u work=%
041D    75 00                                           u.
041F                          L$280:
041F    6A 70 65 67 2D 64 65 63 6F 64 65 20 72 65 73 75 jpeg-decode resu
042F    6C 74 3D 65 72 72 6F 72 20 63 6F 64 65 3D 25 64 lt=error code=%d
043F    20 62 79 74 65 73 3D 25 6C 75 20 70 72 65 70 61  bytes=%lu prepa
044F    72 65 64 3D 25 64 20 65 6F 69 3D 25 64 20 66 61 red=%d eoi=%d fa
045F    73 74 3D 25 75 20 74 62 6C 63 6C 69 70 3D 25 75 st=%u tblclip=%u
046F    20 77 6F 72 6B 3D 25 75 00                       work=%u.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Jpeg_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ImageDecoder::Process( char unsigned far *, int unsigned )

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Jpeg_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far JpegDecoder::Process( char unsigned far *, int unsigned )

Segment: Jpeg_DATA3 BYTE USE16 00000000 bytes

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Jpeg_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$281 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$282 
0018                          L$281:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$283 
0026                          L$282:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$283:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Jpeg_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$284 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$285 
0018                          L$284:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$286 
0026                          L$285:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$286:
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

Comdat: char unsigned const far __typesig[] SEGMENT ANY 'Jpeg_DATA1' 00000016 bytes
0000                          char unsigned const far __typesig[]:
0000    00 01 02 00                                     ....
0004    00 00 00 00                                     DD	L$259
0008    00 00 00 00                                     DD	far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & )
000C    00 00 00 00                                     DD	far MemBlockHandle::~MemBlockHandle()
0010    07 00                                           ..
0012    04 00 00 00                                     DD	char unsigned far __typeid[]+0x4

Comdat: char unsigned far __typeid[] SEGMENT ANY 'Jpeg_DATA3' 00000016 bytes
0000                          char unsigned far __typeid[]:
0000    00 00 00 00 24 4D 65 6D 42 6C 6F 63 6B 48 61 6E ....$MemBlockHan
0010    64 6C 65 24 24 00                               dle$$.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far JpegDecoder::AllocateOutputImage()
			Jpeg_TEXT		0000085A
bool far JpegDecoder::AppendInput( char unsigned far *, int unsigned )
			Jpeg_TEXT		00000132
bool far JpegDecoder::CheckCancelRequested()
			Jpeg_TEXT		000019F7
bool far JpegDecoder::DecodeImage()
			Jpeg_TEXT		00000A49
bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & )
			Jpeg_TEXT		000002F9
bool far JpegDecoder::TryPrepare()
			Jpeg_TEXT		00000765
bool far JpegDecoder::TryReadDimensions()
			Jpeg_TEXT		00000398
char unsigned far JpegDecoder::ChooseScale()
			Jpeg_TEXT		00000D6D
far JpegDecoder::JpegDecoder()
			Jpeg_TEXT		00000001
int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * )
			Jpeg_TEXT		00001ACE
int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned )
			Jpeg_TEXT		00001AB5
int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned )
			Jpeg_TEXT		00000675
void far JpegDecoder::BuildXScaleBuffer()
			Jpeg_TEXT		00000DA6
void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * )
			Jpeg_TEXT		00000E03
void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * )
			Jpeg_TEXT		0000168C
void far JpegDecoder::Process( char unsigned far *, int unsigned )
			Jpeg_TEXT		000000BB
void far JpegDecoder::SetError( __anonymous_enum )
			Jpeg_TEXT		00001A39
