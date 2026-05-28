Module: F:\DOS\MICROWEB\dev\src\Image\Jpeg.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Jpeg_TEXT BYTE USE16 00001AF6 bytes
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
017D    B8 00 00                  MOV         AX,offset L$262 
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
01F6    B8 2A 00                  MOV         AX,offset L$263 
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
0252    BB 5C 00                  MOV         BX,offset L$264 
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
0348    BB 75 00                  MOV         BX,offset L$265 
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
063C    B8 8E 00                  MOV         AX,offset L$266 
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
0721    BB CB 00                  MOV         BX,offset L$267 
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
082A    B8 E4 00                  MOV         AX,offset L$268 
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
091A    BB 2E 01                  MOV         BX,offset L$269 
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
09E1    BB 47 01                  MOV         BX,offset L$270 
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
0A0B    BB 60 01                  MOV         BX,offset L$271 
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
0BB6    B8 79 01                  MOV         AX,offset L$272 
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
0C3B    B8 EC 01                  MOV         AX,offset L$273 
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
0CA9    B8 2E 02                  MOV         AX,offset L$274 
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
0CED    B8 BD 02                  MOV         AX,offset L$275 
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
0D58    B8 EE 02                  MOV         AX,offset L$276 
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
0DAE    89 C3                     MOV         BX,AX 
0DB0    8E DA                     MOV         DS,DX 
0DB2    C4 77 04                  LES         SI,dword ptr 0x4[BX] 
0DB5    26 81 3C 00 04            CMP         word ptr ES:[SI],0x0400 
0DBA    76 03                     JBE         L$127 
0DBC                          L$126:
0DBC    E9 AE F8                  JMP         L$69 
0DBF                          L$127:
0DBF    31 C9                     XOR         CX,CX 
0DC1    31 C0                     XOR         AX,AX 
0DC3    26 8B 34                  MOV         SI,word ptr ES:[SI] 
0DC6    8B 97 22 12               MOV         DX,word ptr 0x1222[BX] 
0DCA    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0DCD    31 D2                     XOR         DX,DX 
0DCF    EB 01                     JMP         L$129 
0DD1                          L$128:
0DD1    42                        INC         DX 
0DD2                          L$129:
0DD2    39 F2                     CMP         DX,SI 
0DD4    73 16                     JAE         L$131 
0DD6    89 D7                     MOV         DI,DX 
0DD8    D1 E7                     SHL         DI,0x01 
0DDA    01 DF                     ADD         DI,BX 
0DDC    89 8D 2A 12               MOV         word ptr 0x122a[DI],CX 
0DE0    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
0DE3                          L$130:
0DE3    39 F0                     CMP         AX,SI 
0DE5    72 EA                     JB          L$128 
0DE7    29 F0                     SUB         AX,SI 
0DE9    41                        INC         CX 
0DEA    EB F7                     JMP         L$130 
0DEC                          L$131:
0DEC    C6 87 28 12 01            MOV         byte ptr 0x1228[BX],0x01 
0DF1    EB C9                     JMP         L$126 

Routine Size: 77 bytes,    Routine Base: Jpeg_TEXT + 0DA6

0DF3                          void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * ):
0DF3    56                        PUSH        SI 
0DF4    57                        PUSH        DI 
0DF5    55                        PUSH        BP 
0DF6    89 E5                     MOV         BP,SP 
0DF8    83 EC 58                  SUB         SP,0x0058 
0DFB    50                        PUSH        AX 
0DFC    52                        PUSH        DX 
0DFD    89 DF                     MOV         DI,BX 
0DFF    8E D9                     MOV         DS,CX 
0E01    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0E04    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0E08    26 2B 07                  SUB         AX,word ptr ES:[BX] 
0E0B    40                        INC         AX 
0E0C    8E C2                     MOV         ES,DX 
0E0E    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0E11    26 8B 5F 04               MOV         BX,word ptr ES:0x4[BX] 
0E15    8B 76 A6                  MOV         SI,word ptr -0x5a[BP] 
0E18    26 8E 44 06               MOV         ES,word ptr ES:0x6[SI] 
0E1C    26 8B 17                  MOV         DX,word ptr ES:[BX] 
0E1F    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0E22    26 8B 57 02               MOV         DX,word ptr ES:0x2[BX] 
0E26    89 56 E8                  MOV         word ptr -0x18[BP],DX 
0E29    26 8A 57 06               MOV         DL,byte ptr ES:0x6[BX] 
0E2D    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0E30    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
0E35    26 8B 57 0C               MOV         DX,word ptr ES:0xc[BX] 
0E39    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0E3C    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
0E40    89 56 C0                  MOV         word ptr -0x40[BP],DX 
0E43    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0E46    89 F3                     MOV         BX,SI 
0E48    26 8A 97 27 12            MOV         DL,byte ptr ES:0x1227[BX] 
0E4D    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
0E50    30 F6                     XOR         DH,DH 
0E52    F7 E2                     MUL         DX 
0E54    89 46 CE                  MOV         word ptr -0x32[BP],AX 
0E57    89 7E B0                  MOV         word ptr -0x50[BP],DI 
0E5A    89 4E C8                  MOV         word ptr -0x38[BP],CX 
0E5D    B1 04                     MOV         CL,0x04 
0E5F    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0E63    D2 E8                     SHR         AL,CL 
0E65    24 01                     AND         AL,0x01 
0E67    74 02                     JE          L$132 
0E69    B0 01                     MOV         AL,0x01 
0E6B                          L$132:
0E6B    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0E6E    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0E71    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0E74    26 8B 87 22 12            MOV         AX,word ptr ES:0x1222[BX] 
0E79    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
0E7C    75 20                     JNE         L$133 
0E7E    26 8B 87 24 12            MOV         AX,word ptr ES:0x1224[BX] 
0E83    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
0E86    75 16                     JNE         L$133 
0E88    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0E8B    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0E8E    89 FB                     MOV         BX,DI 
0E90    8C D9                     MOV         CX,DS 
0E92    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
0E95    8C C2                     MOV         DX,ES 
0E97    0E                        PUSH        CS 
0E98    E8 00 00                  CALL        void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * ) 
0E9B    E9 E7 07                  JMP         L$220 
0E9E                          L$133:
0E9E    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0EA1    8B 07                     MOV         AX,word ptr [BX] 
0EA3    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0EA6    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0EA9    8B B7 22 12               MOV         SI,word ptr 0x1222[BX] 
0EAD    31 D2                     XOR         DX,DX 
0EAF    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0EB2    31 C9                     XOR         CX,CX 
0EB4    9A 00 00 00 00            CALL        __U4M 
0EB9    31 FF                     XOR         DI,DI 
0EBB    01 F0                     ADD         AX,SI 
0EBD    11 FA                     ADC         DX,DI 
0EBF    05 FF FF                  ADD         AX,0xffff 
0EC2    83 D2 FF                  ADC         DX,0xffff 
0EC5    89 F3                     MOV         BX,SI 
0EC7    31 C9                     XOR         CX,CX 
0EC9    9A 00 00 00 00            CALL        __U4D 
0ECE    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0ED1    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0ED4    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0ED7    31 D2                     XOR         DX,DX 
0ED9    05 01 00                  ADD         AX,0x0001 
0EDC    11 FA                     ADC         DX,DI 
0EDE    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0EE1    31 C9                     XOR         CX,CX 
0EE3    9A 00 00 00 00            CALL        __U4M 
0EE8    01 F0                     ADD         AX,SI 
0EEA    11 FA                     ADC         DX,DI 
0EEC    05 FF FF                  ADD         AX,0xffff 
0EEF    83 D2 FF                  ADC         DX,0xffff 
0EF2    89 F3                     MOV         BX,SI 
0EF4    31 C9                     XOR         CX,CX 
0EF6    9A 00 00 00 00            CALL        __U4D 
0EFB    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0EFE    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
0F01    76 06                     JBE         L$134 
0F03    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0F06    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0F09                          L$134:
0F09    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0F0C    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0F0F    73 0B                     JAE         L$135 
0F11    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0F14    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0F17    89 46 B2                  MOV         word ptr -0x4e[BP],AX 
0F1A    EB 06                     JMP         L$137 
0F1C                          L$135:
0F1C    E9 66 07                  JMP         L$220 
0F1F                          L$136:
0F1F    FF 46 B2                  INC         word ptr -0x4e[BP] 
0F22                          L$137:
0F22    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
0F25    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0F28    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0F2B    77 EF                     JA          L$135 
0F2D    C7 46 BA 00 00            MOV         word ptr -0x46[BP],0x0000 
0F32    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0F35    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0F38    8B B7 24 12               MOV         SI,word ptr 0x1224[BX] 
0F3C    31 D2                     XOR         DX,DX 
0F3E    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0F41    31 C9                     XOR         CX,CX 
0F43    9A 00 00 00 00            CALL        __U4M 
0F48    31 FF                     XOR         DI,DI 
0F4A    01 F0                     ADD         AX,SI 
0F4C    11 FA                     ADC         DX,DI 
0F4E    05 FF FF                  ADD         AX,0xffff 
0F51    83 D2 FF                  ADC         DX,0xffff 
0F54    89 F3                     MOV         BX,SI 
0F56    31 C9                     XOR         CX,CX 
0F58    9A 00 00 00 00            CALL        __U4D 
0F5D    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
0F60    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
0F63    05 01 00                  ADD         AX,0x0001 
0F66    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
0F69    11 FA                     ADC         DX,DI 
0F6B    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0F6E    31 C9                     XOR         CX,CX 
0F70    9A 00 00 00 00            CALL        __U4M 
0F75    01 F0                     ADD         AX,SI 
0F77    11 FA                     ADC         DX,DI 
0F79    05 FF FF                  ADD         AX,0xffff 
0F7C    83 D2 FF                  ADC         DX,0xffff 
0F7F    89 F3                     MOV         BX,SI 
0F81    31 C9                     XOR         CX,CX 
0F83    9A 00 00 00 00            CALL        __U4D 
0F88    89 C6                     MOV         SI,AX 
0F8A    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0F8D    8B 46 B0                  MOV         AX,word ptr -0x50[BP] 
0F90    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0F93    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
0F96    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0F99    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0F9C    01 46 B0                  ADD         word ptr -0x50[BP],AX 
0F9F    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0FA2    39 C6                     CMP         SI,AX 
0FA4    76 03                     JBE         L$138 
0FA6    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0FA9                          L$138:
0FA9    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
0FAC    89 46 C2                  MOV         word ptr -0x3e[BP],AX 
0FAF    E9 63 00                  JMP         L$143 
0FB2                          L$139:
0FB2    40                        INC         AX 
0FB3                          L$140:
0FB3    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0FB6    73 3E                     JAE         L$141 
0FB8    89 C3                     MOV         BX,AX 
0FBA    D1 E3                     SHL         BX,0x01 
0FBC    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0FBF    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
0FC2    26 8B 97 2A 12            MOV         DX,word ptr ES:0x122a[BX] 
0FC7    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0FCA    26 3B 17                  CMP         DX,word ptr ES:[BX] 
0FCD    72 E3                     JB          L$139 
0FCF    26 3B 57 02               CMP         DX,word ptr ES:0x2[BX] 
0FD3    77 DD                     JA          L$139 
0FD5    26 2B 17                  SUB         DX,word ptr ES:[BX] 
0FD8    C4 5E EE                  LES         BX,dword ptr -0x12[BP] 
0FDB    01 D3                     ADD         BX,DX 
0FDD    26 8A 17                  MOV         DL,byte ptr ES:[BX] 
0FE0    30 F6                     XOR         DH,DH 
0FE2    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
0FE5    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
0FE8    01 D6                     ADD         SI,DX 
0FEA    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
0FED    01 C3                     ADD         BX,AX 
0FEF    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
0FF2    88 17                     MOV         byte ptr [BX],DL 
0FF4    EB BC                     JMP         L$139 
0FF6                          L$141:
0FF6    8C D2                     MOV         DX,SS 
0FF8    8D 46 A8                  LEA         AX,-0x58[BP] 
0FFB    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
1000    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
1003    40                        INC         AX 
1004    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
1007    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
100A    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
100D    76 03                     JBE         L$142 
100F    89 47 02                  MOV         word ptr 0x2[BX],AX 
1012                          L$142:
1012    FF 46 C2                  INC         word ptr -0x3e[BP] 
1015                          L$143:
1015    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
1018    3B 46 D8                  CMP         AX,word ptr -0x28[BP] 
101B    72 03                     JB          L$144 
101D    E9 FF FE                  JMP         L$136 
1020                          L$144:
1020    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
1023    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
1026    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1029    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
102C    05 08 00                  ADD         AX,0x0008 
102F    BB 9A 02                  MOV         BX,0x029a 
1032    53                        PUSH        BX 
1033    BB 79 03                  MOV         BX,offset L$277 
1036    B9 00 00                  MOV         CX,Jpeg_DATA2 
1039    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
103E    89 C1                     MOV         CX,AX 
1040    8E DA                     MOV         DS,DX 
1042    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
1045    BA 07 00                  MOV         DX,0x0007 
1048    F7 EA                     IMUL        DX 
104A    89 C6                     MOV         SI,AX 
104C    01 CE                     ADD         SI,CX 
104E    16                        PUSH        SS 
104F    07                        POP         ES 
1050    8D 7E A8                  LEA         DI,-0x58[BP] 
1053    A5                        MOVSW       
1054    A5                        MOVSW       
1055    A5                        MOVSW       
1056    A4                        MOVSB       
1057    B8 9C 02                  MOV         AX,0x029c 
105A    50                        PUSH        AX 
105B    BB 92 03                  MOV         BX,offset L$278 
105E    B9 00 00                  MOV         CX,Jpeg_DATA2 
1061    8C D2                     MOV         DX,SS 
1063    8D 46 A8                  LEA         AX,-0x58[BP] 
1066    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
106B    89 46 B6                  MOV         word ptr -0x4a[BP],AX 
106E    8E DA                     MOV         DS,DX 
1070    85 D2                     TEST        DX,DX 
1072    75 04                     JNE         L$145 
1074    85 C0                     TEST        AX,AX 
1076    74 9A                     JE          L$142 
1078                          L$145:
1078    80 7E FA 08               CMP         byte ptr -0x6[BP],0x08 
107C    75 58                     JNE         L$147 
107E    80 7E FC 01               CMP         byte ptr -0x4[BP],0x01 
1082    75 55                     JNE         L$148 
1084    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1087    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
108A    26 80 BF 28 12 00         CMP         byte ptr ES:0x1228[BX],0x00 
1090    74 06                     JE          L$146 
1092    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1095    E9 1B FF                  JMP         L$140 
1098                          L$146:
1098    26 8B 9F 22 12            MOV         BX,word ptr ES:0x1222[BX] 
109D    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
10A0    31 D2                     XOR         DX,DX 
10A2    31 C9                     XOR         CX,CX 
10A4    9A 00 00 00 00            CALL        __U4M 
10A9    89 46 BC                  MOV         word ptr -0x44[BP],AX 
10AC    89 D7                     MOV         DI,DX 
10AE    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
10B1    31 C9                     XOR         CX,CX 
10B3    9A 00 00 00 00            CALL        __U4D 
10B8    89 C6                     MOV         SI,AX 
10BA    31 D2                     XOR         DX,DX 
10BC    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
10BF    31 C9                     XOR         CX,CX 
10C1    9A 00 00 00 00            CALL        __U4M 
10C6    8B 5E BC                  MOV         BX,word ptr -0x44[BP] 
10C9    29 C3                     SUB         BX,AX 
10CB    89 D8                     MOV         AX,BX 
10CD    89 F9                     MOV         CX,DI 
10CF    19 D1                     SBB         CX,DX 
10D1    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
10D4    EB 06                     JMP         L$150 
10D6                          L$147:
10D6    E9 E5 03                  JMP         L$197 
10D9                          L$148:
10D9    EB 6A                     JMP         L$155 
10DB                          L$149:
10DB    43                        INC         BX 
10DC                          L$150:
10DC    3B 5E F4                  CMP         BX,word ptr -0xc[BP] 
10DF    72 03                     JB          L$151 
10E1    E9 12 FF                  JMP         L$141 
10E4                          L$151:
10E4    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
10E7    26 3B 35                  CMP         SI,word ptr ES:[DI] 
10EA    72 33                     JB          L$152 
10EC    26 3B 75 02               CMP         SI,word ptr ES:0x2[DI] 
10F0    77 2D                     JA          L$152 
10F2    89 F2                     MOV         DX,SI 
10F4    26 2B 15                  SUB         DX,word ptr ES:[DI] 
10F7    C4 7E EE                  LES         DI,dword ptr -0x12[BP] 
10FA    01 D7                     ADD         DI,DX 
10FC    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
10FF    88 56 CA                  MOV         byte ptr -0x36[BP],DL 
1102    C6 46 CB 00               MOV         byte ptr -0x35[BP],0x00 
1106    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
1109    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
110C    03 7E CA                  ADD         DI,word ptr -0x36[BP] 
110F    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
1112    01 DA                     ADD         DX,BX 
1114    89 56 BA                  MOV         word ptr -0x46[BP],DX 
1117    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
111A    8B 7E BA                  MOV         DI,word ptr -0x46[BP] 
111D    88 15                     MOV         byte ptr [DI],DL 
111F                          L$152:
111F    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1122    8B 7E A6                  MOV         DI,word ptr -0x5a[BP] 
1125    26 8B 95 22 12            MOV         DX,word ptr ES:0x1222[DI] 
112A    31 FF                     XOR         DI,DI 
112C    01 D0                     ADD         AX,DX 
112E    11 F9                     ADC         CX,DI 
1130                          L$153:
1130    31 D2                     XOR         DX,DX 
1132    85 C9                     TEST        CX,CX 
1134    77 07                     JA          L$154 
1136    75 A3                     JNE         L$149 
1138    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
113B    72 9E                     JB          L$149 
113D                          L$154:
113D    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
1140    19 D1                     SBB         CX,DX 
1142    46                        INC         SI 
1143    EB EB                     JMP         L$153 
1145                          L$155:
1145    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
1148    25 03 00                  AND         AX,0x0003 
114B    D1 E0                     SHL         AX,0x01 
114D    D1 E0                     SHL         AX,0x01 
114F    8C 56 DE                  MOV         word ptr -0x22[BP],SS 
1152    BA 00 00                  MOV         DX,offset char signed const far ImageDecoder::colourDitherMatrix[] 
1155    01 C2                     ADD         DX,AX 
1157    89 56 DA                  MOV         word ptr -0x26[BP],DX 
115A    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
115D    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
1160    26 80 BF 28 12 00         CMP         byte ptr ES:0x1228[BX],0x00 
1166    74 0B                     JE          L$156 
1168    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
116C    74 74                     JE          L$161 
116E    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
1171    EB 04                     JMP         L$158 
1173                          L$156:
1173    E9 41 01                  JMP         L$170 
1176                          L$157:
1176    46                        INC         SI 
1177                          L$158:
1177    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
117A    72 03                     JB          L$160 
117C                          L$159:
117C    E9 77 FE                  JMP         L$141 
117F                          L$160:
117F    89 F3                     MOV         BX,SI 
1181    D1 E3                     SHL         BX,0x01 
1183    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1186    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
1189    26 8B 87 2A 12            MOV         AX,word ptr ES:0x122a[BX] 
118E    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
1191    26 3B 07                  CMP         AX,word ptr ES:[BX] 
1194    72 E0                     JB          L$157 
1196    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
119A    77 DA                     JA          L$157 
119C    26 2B 07                  SUB         AX,word ptr ES:[BX] 
119F    BA 03 00                  MOV         DX,0x0003 
11A2    F7 E2                     MUL         DX 
11A4    C4 5E EE                  LES         BX,dword ptr -0x12[BP] 
11A7    01 C3                     ADD         BX,AX 
11A9    26 8A 2F                  MOV         CH,byte ptr ES:[BX] 
11AC    26 8A 47 01               MOV         AL,byte ptr ES:0x1[BX] 
11B0    26 8A 5F 02               MOV         BL,byte ptr ES:0x2[BX] 
11B4    24 E0                     AND         AL,0xe0 
11B6    30 E4                     XOR         AH,AH 
11B8    B1 03                     MOV         CL,0x03 
11BA    89 C2                     MOV         DX,AX 
11BC    D3 FA                     SAR         DX,CL 
11BE    88 E8                     MOV         AL,CH 
11C0    24 E0                     AND         AL,0xe0 
11C2    09 C2                     OR          DX,AX 
11C4    88 D8                     MOV         AL,BL 
11C6    24 C0                     AND         AL,0xc0 
11C8    B1 06                     MOV         CL,0x06 
11CA    D3 F8                     SAR         AX,CL 
11CC    09 D0                     OR          AX,DX 
11CE    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
11D1    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
11D4    01 C3                     ADD         BX,AX 
11D6    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
11D9    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
11DC    01 F3                     ADD         BX,SI 
11DE    88 07                     MOV         byte ptr [BX],AL 
11E0    EB 94                     JMP         L$157 
11E2                          L$161:
11E2    89 56 D0                  MOV         word ptr -0x30[BP],DX 
11E5    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
11E8    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
11EB    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
11EE    EB 01                     JMP         L$163 
11F0                          L$162:
11F0    46                        INC         SI 
11F1                          L$163:
11F1    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
11F4    73 86                     JAE         L$159 
11F6    89 F3                     MOV         BX,SI 
11F8    D1 E3                     SHL         BX,0x01 
11FA    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
11FD    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
1200    26 8B 87 2A 12            MOV         AX,word ptr ES:0x122a[BX] 
1205    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
1208    26 3B 07                  CMP         AX,word ptr ES:[BX] 
120B    72 E3                     JB          L$162 
120D    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
1211    77 DD                     JA          L$162 
1213    26 2B 07                  SUB         AX,word ptr ES:[BX] 
1216    BA 03 00                  MOV         DX,0x0003 
1219    F7 E2                     MUL         DX 
121B    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
121E    89 56 BE                  MOV         word ptr -0x42[BP],DX 
1221    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1224    01 C3                     ADD         BX,AX 
1226    89 F0                     MOV         AX,SI 
1228    30 E4                     XOR         AH,AH 
122A    24 03                     AND         AL,0x03 
122C    C4 7E D0                  LES         DI,dword ptr -0x30[BP] 
122F    01 C7                     ADD         DI,AX 
1231    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1234    98                        CBW         
1235    89 C2                     MOV         DX,AX 
1237    8E 46 BE                  MOV         ES,word ptr -0x42[BP] 
123A    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
123D    26 8A 4F 01               MOV         CL,byte ptr ES:0x1[BX] 
1241    26 8A 5F 02               MOV         BL,byte ptr ES:0x2[BX] 
1245    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
1248    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
124B    30 E4                     XOR         AH,AH 
124D    01 D0                     ADD         AX,DX 
124F    30 ED                     XOR         CH,CH 
1251    01 D1                     ADD         CX,DX 
1253    88 5E CA                  MOV         byte ptr -0x36[BP],BL 
1256    C6 46 CB 00               MOV         byte ptr -0x35[BP],0x00 
125A    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
125D    01 D3                     ADD         BX,DX 
125F    85 C0                     TEST        AX,AX 
1261    7D 02                     JGE         L$164 
1263    31 C0                     XOR         AX,AX 
1265                          L$164:
1265    85 C9                     TEST        CX,CX 
1267    7D 02                     JGE         L$165 
1269    31 C9                     XOR         CX,CX 
126B                          L$165:
126B    85 DB                     TEST        BX,BX 
126D    7D 02                     JGE         L$166 
126F    31 DB                     XOR         BX,BX 
1271                          L$166:
1271    3D FF 00                  CMP         AX,0x00ff 
1274    7E 03                     JLE         L$167 
1276    B8 FF 00                  MOV         AX,0x00ff 
1279                          L$167:
1279    81 F9 FF 00               CMP         CX,0x00ff 
127D    7E 03                     JLE         L$168 
127F    B9 FF 00                  MOV         CX,0x00ff 
1282                          L$168:
1282    81 FB FF 00               CMP         BX,0x00ff 
1286    7E 03                     JLE         L$169 
1288    BB FF 00                  MOV         BX,0x00ff 
128B                          L$169:
128B    88 CA                     MOV         DL,CL 
128D    80 E2 E0                  AND         DL,0xe0 
1290    30 F6                     XOR         DH,DH 
1292    B1 03                     MOV         CL,0x03 
1294    D3 FA                     SAR         DX,CL 
1296    24 E0                     AND         AL,0xe0 
1298    30 E4                     XOR         AH,AH 
129A    09 C2                     OR          DX,AX 
129C    88 D8                     MOV         AL,BL 
129E    24 C0                     AND         AL,0xc0 
12A0    B1 06                     MOV         CL,0x06 
12A2    D3 F8                     SAR         AX,CL 
12A4    09 D0                     OR          AX,DX 
12A6    89 FB                     MOV         BX,DI 
12A8    01 C3                     ADD         BX,AX 
12AA    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
12AD    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
12B0    01 F3                     ADD         BX,SI 
12B2    88 07                     MOV         byte ptr [BX],AL 
12B4    E9 39 FF                  JMP         L$162 
12B7                          L$170:
12B7    26 8B 9F 22 12            MOV         BX,word ptr ES:0x1222[BX] 
12BC    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
12BF    31 D2                     XOR         DX,DX 
12C1    31 C9                     XOR         CX,CX 
12C3    9A 00 00 00 00            CALL        __U4M 
12C8    89 C7                     MOV         DI,AX 
12CA    89 56 B4                  MOV         word ptr -0x4c[BP],DX 
12CD    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
12D0    31 C9                     XOR         CX,CX 
12D2    9A 00 00 00 00            CALL        __U4D 
12D7    89 C6                     MOV         SI,AX 
12D9    31 D2                     XOR         DX,DX 
12DB    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
12DE    31 C9                     XOR         CX,CX 
12E0    9A 00 00 00 00            CALL        __U4M 
12E5    29 C7                     SUB         DI,AX 
12E7    89 7E F2                  MOV         word ptr -0xe[BP],DI 
12EA    8B 5E B4                  MOV         BX,word ptr -0x4c[BP] 
12ED    19 D3                     SBB         BX,DX 
12EF    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
12F3    74 08                     JE          L$171 
12F5    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
12F8    89 46 E0                  MOV         word ptr -0x20[BP],AX 
12FB    EB 06                     JMP         L$173 
12FD                          L$171:
12FD    E9 9B 00                  JMP         L$180 
1300                          L$172:
1300    FF 46 E0                  INC         word ptr -0x20[BP] 
1303                          L$173:
1303    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
1306    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
1309    72 03                     JB          L$174 
130B    E9 E8 FC                  JMP         L$141 
130E                          L$174:
130E    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
1311    26 3B 35                  CMP         SI,word ptr ES:[DI] 
1314    72 55                     JB          L$175 
1316    26 3B 75 02               CMP         SI,word ptr ES:0x2[DI] 
131A    77 4F                     JA          L$175 
131C    89 F0                     MOV         AX,SI 
131E    26 2B 05                  SUB         AX,word ptr ES:[DI] 
1321    BA 03 00                  MOV         DX,0x0003 
1324    F7 E2                     MUL         DX 
1326    C4 7E EE                  LES         DI,dword ptr -0x12[BP] 
1329    01 C7                     ADD         DI,AX 
132B    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
132E    26 8A 45 01               MOV         AL,byte ptr ES:0x1[DI] 
1332    26 8A 75 02               MOV         DH,byte ptr ES:0x2[DI] 
1336    24 E0                     AND         AL,0xe0 
1338    30 E4                     XOR         AH,AH 
133A    B1 03                     MOV         CL,0x03 
133C    D3 F8                     SAR         AX,CL 
133E    89 C1                     MOV         CX,AX 
1340    88 D0                     MOV         AL,DL 
1342    24 E0                     AND         AL,0xe0 
1344    30 E4                     XOR         AH,AH 
1346    09 C8                     OR          AX,CX 
1348    89 46 BA                  MOV         word ptr -0x46[BP],AX 
134B    88 F0                     MOV         AL,DH 
134D    24 C0                     AND         AL,0xc0 
134F    30 E4                     XOR         AH,AH 
1351    B1 06                     MOV         CL,0x06 
1353    D3 F8                     SAR         AX,CL 
1355    0B 46 BA                  OR          AX,word ptr -0x46[BP] 
1358    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
135B    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
135E    01 C7                     ADD         DI,AX 
1360    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1363    8B 7E B6                  MOV         DI,word ptr -0x4a[BP] 
1366    03 7E E0                  ADD         DI,word ptr -0x20[BP] 
1369    88 05                     MOV         byte ptr [DI],AL 
136B                          L$175:
136B    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
136E    8B 7E A6                  MOV         DI,word ptr -0x5a[BP] 
1371    26 8B 85 22 12            MOV         AX,word ptr ES:0x1222[DI] 
1376    31 D2                     XOR         DX,DX 
1378    01 46 F2                  ADD         word ptr -0xe[BP],AX 
137B    11 D3                     ADC         BX,DX 
137D                          L$176:
137D    31 C0                     XOR         AX,AX 
137F    85 DB                     TEST        BX,BX 
1381    77 0D                     JA          L$179 
1383    74 03                     JE          L$178 
1385                          L$177:
1385    E9 78 FF                  JMP         L$172 
1388                          L$178:
1388    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
138B    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
138E    72 F5                     JB          L$177 
1390                          L$179:
1390    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1393    29 56 F2                  SUB         word ptr -0xe[BP],DX 
1396    19 C3                     SBB         BX,AX 
1398    46                        INC         SI 
1399    EB E2                     JMP         L$176 
139B                          L$180:
139B    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
139E    89 46 C6                  MOV         word ptr -0x3a[BP],AX 
13A1    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
13A4    89 46 CC                  MOV         word ptr -0x34[BP],AX 
13A7    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
13AA    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
13AD    EB 03                     JMP         L$182 
13AF                          L$181:
13AF    FF 46 E4                  INC         word ptr -0x1c[BP] 
13B2                          L$182:
13B2    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
13B5    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
13B8    72 03                     JB          L$183 
13BA    E9 39 FC                  JMP         L$141 
13BD                          L$183:
13BD    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
13C0    26 3B 35                  CMP         SI,word ptr ES:[DI] 
13C3    73 03                     JAE         L$185 
13C5                          L$184:
13C5    E9 C6 00                  JMP         L$192 
13C8                          L$185:
13C8    26 3B 75 02               CMP         SI,word ptr ES:0x2[DI] 
13CC    77 F7                     JA          L$184 
13CE    89 F0                     MOV         AX,SI 
13D0    26 2B 05                  SUB         AX,word ptr ES:[DI] 
13D3    BA 03 00                  MOV         DX,0x0003 
13D6    F7 E2                     MUL         DX 
13D8    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
13DB    89 56 B8                  MOV         word ptr -0x48[BP],DX 
13DE    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
13E1    01 C2                     ADD         DX,AX 
13E3    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
13E6    30 E4                     XOR         AH,AH 
13E8    24 03                     AND         AL,0x03 
13EA    8E 46 CC                  MOV         ES,word ptr -0x34[BP] 
13ED    8B 7E C6                  MOV         DI,word ptr -0x3a[BP] 
13F0    01 C7                     ADD         DI,AX 
13F2    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
13F5    98                        CBW         
13F6    89 46 BA                  MOV         word ptr -0x46[BP],AX 
13F9    8E 46 B8                  MOV         ES,word ptr -0x48[BP] 
13FC    89 D7                     MOV         DI,DX 
13FE    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1401    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
1405    26 8A 55 02               MOV         DL,byte ptr ES:0x2[DI] 
1409    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
140C    89 7E C4                  MOV         word ptr -0x3c[BP],DI 
140F    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
1412    30 E4                     XOR         AH,AH 
1414    03 46 BA                  ADD         AX,word ptr -0x46[BP] 
1417    30 ED                     XOR         CH,CH 
1419    03 4E BA                  ADD         CX,word ptr -0x46[BP] 
141C    88 56 CA                  MOV         byte ptr -0x36[BP],DL 
141F    C6 46 CB 00               MOV         byte ptr -0x35[BP],0x00 
1423    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
1426    03 56 BA                  ADD         DX,word ptr -0x46[BP] 
1429    85 C0                     TEST        AX,AX 
142B    7D 02                     JGE         L$186 
142D    31 C0                     XOR         AX,AX 
142F                          L$186:
142F    85 C9                     TEST        CX,CX 
1431    7D 02                     JGE         L$187 
1433    31 C9                     XOR         CX,CX 
1435                          L$187:
1435    85 D2                     TEST        DX,DX 
1437    7D 02                     JGE         L$188 
1439    31 D2                     XOR         DX,DX 
143B                          L$188:
143B    3D FF 00                  CMP         AX,0x00ff 
143E    7E 03                     JLE         L$189 
1440    B8 FF 00                  MOV         AX,0x00ff 
1443                          L$189:
1443    81 F9 FF 00               CMP         CX,0x00ff 
1447    7E 03                     JLE         L$190 
1449    B9 FF 00                  MOV         CX,0x00ff 
144C                          L$190:
144C    81 FA FF 00               CMP         DX,0x00ff 
1450    7E 03                     JLE         L$191 
1452    BA FF 00                  MOV         DX,0x00ff 
1455                          L$191:
1455    88 CC                     MOV         AH,CL 
1457    80 E4 E0                  AND         AH,0xe0 
145A    88 66 CA                  MOV         byte ptr -0x36[BP],AH 
145D    C6 46 CB 00               MOV         byte ptr -0x35[BP],0x00 
1461    B1 03                     MOV         CL,0x03 
1463    8B 7E CA                  MOV         DI,word ptr -0x36[BP] 
1466    D3 FF                     SAR         DI,CL 
1468    24 E0                     AND         AL,0xe0 
146A    30 E4                     XOR         AH,AH 
146C    09 F8                     OR          AX,DI 
146E    89 46 CA                  MOV         word ptr -0x36[BP],AX 
1471    88 D0                     MOV         AL,DL 
1473    24 C0                     AND         AL,0xc0 
1475    30 E4                     XOR         AH,AH 
1477    B1 06                     MOV         CL,0x06 
1479    D3 F8                     SAR         AX,CL 
147B    0B 46 CA                  OR          AX,word ptr -0x36[BP] 
147E    8B 7E C4                  MOV         DI,word ptr -0x3c[BP] 
1481    01 C7                     ADD         DI,AX 
1483    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1486    8B 7E B6                  MOV         DI,word ptr -0x4a[BP] 
1489    03 7E E4                  ADD         DI,word ptr -0x1c[BP] 
148C    88 05                     MOV         byte ptr [DI],AL 
148E                          L$192:
148E    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1491    8B 7E A6                  MOV         DI,word ptr -0x5a[BP] 
1494    26 8B 85 22 12            MOV         AX,word ptr ES:0x1222[DI] 
1499    31 D2                     XOR         DX,DX 
149B    01 46 F2                  ADD         word ptr -0xe[BP],AX 
149E    11 D3                     ADC         BX,DX 
14A0                          L$193:
14A0    31 C0                     XOR         AX,AX 
14A2    85 DB                     TEST        BX,BX 
14A4    77 0D                     JA          L$196 
14A6    74 03                     JE          L$195 
14A8                          L$194:
14A8    E9 04 FF                  JMP         L$181 
14AB                          L$195:
14AB    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
14AE    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
14B1    72 F5                     JB          L$194 
14B3                          L$196:
14B3    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
14B6    29 56 F2                  SUB         word ptr -0xe[BP],DX 
14B9    19 C3                     SBB         BX,AX 
14BB    46                        INC         SI 
14BC    EB E2                     JMP         L$193 
14BE                          L$197:
14BE    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
14C1    30 E4                     XOR         AH,AH 
14C3    24 0F                     AND         AL,0x0f 
14C5    B1 04                     MOV         CL,0x04 
14C7    D3 E0                     SHL         AX,CL 
14C9    8C 56 D6                  MOV         word ptr -0x2a[BP],SS 
14CC    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
14CF    01 C2                     ADD         DX,AX 
14D1    89 56 DC                  MOV         word ptr -0x24[BP],DX 
14D4    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
14D7    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
14DA    26 80 BF 28 12 00         CMP         byte ptr ES:0x1228[BX],0x00 
14E0    74 05                     JE          L$198 
14E2    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
14E5    EB 5C                     JMP         L$203 
14E7                          L$198:
14E7    E9 9B 00                  JMP         L$207 
14EA                          L$199:
14EA    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
14ED    26 8A 77 01               MOV         DH,byte ptr ES:0x1[BX] 
14F1    26 8A 57 02               MOV         DL,byte ptr ES:0x2[BX] 
14F5    30 E4                     XOR         AH,AH 
14F7    89 C1                     MOV         CX,AX 
14F9    D1 E1                     SHL         CX,0x01 
14FB    88 F0                     MOV         AL,DH 
14FD    89 C3                     MOV         BX,AX 
14FF    D1 E3                     SHL         BX,0x01 
1501    D1 E3                     SHL         BX,0x01 
1503    01 CB                     ADD         BX,CX 
1505    01 C3                     ADD         BX,AX 
1507    88 D0                     MOV         AL,DL 
1509    01 D8                     ADD         AX,BX 
150B    B1 03                     MOV         CL,0x03 
150D    D3 E8                     SHR         AX,CL 
150F                          L$200:
150F    89 F1                     MOV         CX,SI 
1511    80 E1 07                  AND         CL,0x07 
1514    BA 80 00                  MOV         DX,0x0080 
1517    D3 FA                     SAR         DX,CL 
1519    89 F3                     MOV         BX,SI 
151B    83 E3 0F                  AND         BX,0x000f 
151E    8E 46 D6                  MOV         ES,word ptr -0x2a[BP] 
1521    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
1524    01 DF                     ADD         DI,BX 
1526    B1 03                     MOV         CL,0x03 
1528    89 F3                     MOV         BX,SI 
152A    D3 EB                     SHR         BX,CL 
152C    89 D9                     MOV         CX,BX 
152E    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
1531    01 CB                     ADD         BX,CX 
1533    26 3A 05                  CMP         AL,byte ptr ES:[DI] 
1536    72 04                     JB          L$201 
1538    08 17                     OR          byte ptr [BX],DL 
153A    EB 06                     JMP         L$202 
153C                          L$201:
153C    88 D0                     MOV         AL,DL 
153E    F6 D0                     NOT         AL 
1540    20 07                     AND         byte ptr [BX],AL 
1542                          L$202:
1542    46                        INC         SI 
1543                          L$203:
1543    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
1546    72 03                     JB          L$205 
1548                          L$204:
1548    E9 AB FA                  JMP         L$141 
154B                          L$205:
154B    89 F3                     MOV         BX,SI 
154D    D1 E3                     SHL         BX,0x01 
154F    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1552    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
1555    26 8B 87 2A 12            MOV         AX,word ptr ES:0x122a[BX] 
155A    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
155D    26 3B 07                  CMP         AX,word ptr ES:[BX] 
1560    72 E0                     JB          L$202 
1562    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
1566    77 DA                     JA          L$202 
1568    26 2B 07                  SUB         AX,word ptr ES:[BX] 
156B    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
156E    30 F6                     XOR         DH,DH 
1570    F7 E2                     MUL         DX 
1572    C4 5E EE                  LES         BX,dword ptr -0x12[BP] 
1575    01 C3                     ADD         BX,AX 
1577    80 7E FC 01               CMP         byte ptr -0x4[BP],0x01 
157B    74 03                     JE          L$206 
157D    E9 6A FF                  JMP         L$199 
1580                          L$206:
1580    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
1583    EB 8A                     JMP         L$200 
1585                          L$207:
1585    26 8B 9F 22 12            MOV         BX,word ptr ES:0x1222[BX] 
158A    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
158D    31 D2                     XOR         DX,DX 
158F    31 C9                     XOR         CX,CX 
1591    9A 00 00 00 00            CALL        __U4M 
1596    89 C6                     MOV         SI,AX 
1598    89 D7                     MOV         DI,DX 
159A    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
159D    31 C9                     XOR         CX,CX 
159F    9A 00 00 00 00            CALL        __U4D 
15A4    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
15A7    31 D2                     XOR         DX,DX 
15A9    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
15AC    31 C9                     XOR         CX,CX 
15AE    9A 00 00 00 00            CALL        __U4M 
15B3    29 C6                     SUB         SI,AX 
15B5    89 76 E2                  MOV         word ptr -0x1e[BP],SI 
15B8    19 D7                     SBB         DI,DX 
15BA    89 7E EC                  MOV         word ptr -0x14[BP],DI 
15BD    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
15C0    EB 01                     JMP         L$209 
15C2                          L$208:
15C2    46                        INC         SI 
15C3                          L$209:
15C3    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
15C6    73 80                     JAE         L$204 
15C8    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
15CB    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
15CE    26 3B 07                  CMP         AX,word ptr ES:[BX] 
15D1    72 20                     JB          L$210 
15D3    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
15D7    77 6E                     JA          L$213 
15D9    26 2B 07                  SUB         AX,word ptr ES:[BX] 
15DC    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
15DF    30 F6                     XOR         DH,DH 
15E1    F7 E2                     MUL         DX 
15E3    C4 5E EE                  LES         BX,dword ptr -0x12[BP] 
15E6    01 C3                     ADD         BX,AX 
15E8    80 7E FC 01               CMP         byte ptr -0x4[BP],0x01 
15EC    75 07                     JNE         L$211 
15EE    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
15F1    EB 27                     JMP         L$212 
15F3                          L$210:
15F3    EB 5A                     JMP         L$215 
15F5                          L$211:
15F5    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
15F8    26 8A 77 01               MOV         DH,byte ptr ES:0x1[BX] 
15FC    26 8A 57 02               MOV         DL,byte ptr ES:0x2[BX] 
1600    30 E4                     XOR         AH,AH 
1602    89 C1                     MOV         CX,AX 
1604    D1 E1                     SHL         CX,0x01 
1606    88 F0                     MOV         AL,DH 
1608    89 C3                     MOV         BX,AX 
160A    D1 E3                     SHL         BX,0x01 
160C    D1 E3                     SHL         BX,0x01 
160E    01 CB                     ADD         BX,CX 
1610    01 C3                     ADD         BX,AX 
1612    88 D0                     MOV         AL,DL 
1614    01 D8                     ADD         AX,BX 
1616    B1 03                     MOV         CL,0x03 
1618    D3 E8                     SHR         AX,CL 
161A                          L$212:
161A    89 F1                     MOV         CX,SI 
161C    80 E1 07                  AND         CL,0x07 
161F    BA 80 00                  MOV         DX,0x0080 
1622    D3 FA                     SAR         DX,CL 
1624    89 F3                     MOV         BX,SI 
1626    30 FF                     XOR         BH,BH 
1628    80 E3 0F                  AND         BL,0x0f 
162B    8E 46 D6                  MOV         ES,word ptr -0x2a[BP] 
162E    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
1631    01 DF                     ADD         DI,BX 
1633    B1 03                     MOV         CL,0x03 
1635    89 F3                     MOV         BX,SI 
1637    D3 EB                     SHR         BX,CL 
1639    89 D9                     MOV         CX,BX 
163B    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
163E    01 CB                     ADD         BX,CX 
1640    26 3A 05                  CMP         AL,byte ptr ES:[DI] 
1643    72 04                     JB          L$214 
1645    08 17                     OR          byte ptr [BX],DL 
1647                          L$213:
1647    EB 06                     JMP         L$215 
1649                          L$214:
1649    88 D0                     MOV         AL,DL 
164B    F6 D0                     NOT         AL 
164D    20 07                     AND         byte ptr [BX],AL 
164F                          L$215:
164F    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1652    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
1655    26 8B 97 22 12            MOV         DX,word ptr ES:0x1222[BX] 
165A    31 C0                     XOR         AX,AX 
165C    01 56 E2                  ADD         word ptr -0x1e[BP],DX 
165F    11 46 EC                  ADC         word ptr -0x14[BP],AX 
1662                          L$216:
1662    31 C0                     XOR         AX,AX 
1664    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
1668    77 0D                     JA          L$219 
166A    74 03                     JE          L$218 
166C                          L$217:
166C    E9 53 FF                  JMP         L$208 
166F                          L$218:
166F    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
1672    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
1675    72 F5                     JB          L$217 
1677                          L$219:
1677    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
167A    29 56 E2                  SUB         word ptr -0x1e[BP],DX 
167D    19 46 EC                  SBB         word ptr -0x14[BP],AX 
1680    FF 46 E6                  INC         word ptr -0x1a[BP] 
1683    EB DD                     JMP         L$216 
1685                          L$220:
1685    89 EC                     MOV         SP,BP 
1687    E9 E2 EC                  JMP         L$32 

Routine Size: 2199 bytes,    Routine Base: Jpeg_TEXT + 0DF3

168A                          void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * ):
168A    56                        PUSH        SI 
168B    57                        PUSH        DI 
168C    55                        PUSH        BP 
168D    89 E5                     MOV         BP,SP 
168F    83 EC 3E                  SUB         SP,0x003e 
1692    50                        PUSH        AX 
1693    52                        PUSH        DX 
1694    89 DE                     MOV         SI,BX 
1696    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1699    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
169C    2B 07                     SUB         AX,word ptr [BX] 
169E    40                        INC         AX 
169F    8E DA                     MOV         DS,DX 
16A1    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
16A4    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
16A7    8B 7E C0                  MOV         DI,word ptr -0x40[BP] 
16AA    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
16AD    8B 17                     MOV         DX,word ptr [BX] 
16AF    89 56 D4                  MOV         word ptr -0x2c[BP],DX 
16B2    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
16B5    89 56 DE                  MOV         word ptr -0x22[BP],DX 
16B8    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
16BB    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
16BF    89 56 EE                  MOV         word ptr -0x12[BP],DX 
16C2    8A 57 06                  MOV         DL,byte ptr 0x6[BX] 
16C5    88 56 F8                  MOV         byte ptr -0x8[BP],DL 
16C8    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
16CD    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
16D0    89 56 D0                  MOV         word ptr -0x30[BP],DX 
16D3    8B 57 0E                  MOV         DX,word ptr 0xe[BX] 
16D6    89 56 CA                  MOV         word ptr -0x36[BP],DX 
16D9    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
16DC    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
16DF    8A 97 27 12               MOV         DL,byte ptr 0x1227[BX] 
16E3    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
16E6    30 F6                     XOR         DH,DH 
16E8    F7 E2                     MUL         DX 
16EA    89 46 DA                  MOV         word ptr -0x26[BP],AX 
16ED    89 76 CC                  MOV         word ptr -0x34[BP],SI 
16F0    89 4E E6                  MOV         word ptr -0x1a[BP],CX 
16F3    B1 04                     MOV         CL,0x04 
16F5    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
16F9    D2 E8                     SHR         AL,CL 
16FB    24 01                     AND         AL,0x01 
16FD    74 02                     JE          L$221 
16FF    B0 01                     MOV         AL,0x01 
1701                          L$221:
1701    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
1704    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1707    3B 46 D4                  CMP         AX,word ptr -0x2c[BP] 
170A    72 07                     JB          L$222 
170C    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
170F    48                        DEC         AX 
1710    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1713                          L$222:
1713    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1716    8B 07                     MOV         AX,word ptr [BX] 
1718    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
171B    76 03                     JBE         L$224 
171D                          L$223:
171D    E9 65 FF                  JMP         L$220 
1720                          L$224:
1720    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1723    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1726    E9 3F 00                  JMP         L$229 
1729                          L$225:
1729    8A 17                     MOV         DL,byte ptr [BX] 
172B    30 F6                     XOR         DH,DH 
172D    43                        INC         BX 
172E    8E 46 CA                  MOV         ES,word ptr -0x36[BP] 
1731    8B 7E D0                  MOV         DI,word ptr -0x30[BP] 
1734    01 D7                     ADD         DI,DX 
1736    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
1739    01 C6                     ADD         SI,AX 
173B    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
173E    8E C1                     MOV         ES,CX 
1740    26 88 14                  MOV         byte ptr ES:[SI],DL 
1743    40                        INC         AX 
1744                          L$226:
1744    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1747    76 E0                     JBE         L$225 
1749                          L$227:
1749    8C D2                     MOV         DX,SS 
174B    8D 46 C2                  LEA         AX,-0x3e[BP] 
174E    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
1753    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1756    40                        INC         AX 
1757    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
175A    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
175D    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
1760    76 03                     JBE         L$228 
1762    89 47 02                  MOV         word ptr 0x2[BX],AX 
1765                          L$228:
1765    FF 46 F0                  INC         word ptr -0x10[BP] 
1768                          L$229:
1768    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
176B    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
176E    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
1771    77 AA                     JA          L$223 
1773    3B 46 DE                  CMP         AX,word ptr -0x22[BP] 
1776    73 A5                     JAE         L$223 
1778    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
177B    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
177E    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1781    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
1784    05 08 00                  ADD         AX,0x0008 
1787    BB 6F 03                  MOV         BX,0x036f 
178A    53                        PUSH        BX 
178B    BB AB 03                  MOV         BX,offset L$279 
178E    B9 00 00                  MOV         CX,Jpeg_DATA2 
1791    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
1796    89 C1                     MOV         CX,AX 
1798    8E DA                     MOV         DS,DX 
179A    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
179D    BA 07 00                  MOV         DX,0x0007 
17A0    F7 EA                     IMUL        DX 
17A2    89 C6                     MOV         SI,AX 
17A4    01 CE                     ADD         SI,CX 
17A6    16                        PUSH        SS 
17A7    07                        POP         ES 
17A8    8D 7E C2                  LEA         DI,-0x3e[BP] 
17AB    A5                        MOVSW       
17AC    A5                        MOVSW       
17AD    A5                        MOVSW       
17AE    A4                        MOVSB       
17AF    B8 71 03                  MOV         AX,0x0371 
17B2    50                        PUSH        AX 
17B3    BB C4 03                  MOV         BX,offset L$280 
17B6    B9 00 00                  MOV         CX,Jpeg_DATA2 
17B9    8C D2                     MOV         DX,SS 
17BB    8D 46 C2                  LEA         AX,-0x3e[BP] 
17BE    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
17C3    89 46 EA                  MOV         word ptr -0x16[BP],AX 
17C6    89 56 CE                  MOV         word ptr -0x32[BP],DX 
17C9    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
17CC    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
17CF    8B 4E DA                  MOV         CX,word ptr -0x26[BP] 
17D2    01 4E CC                  ADD         word ptr -0x34[BP],CX 
17D5    85 D2                     TEST        DX,DX 
17D7    75 04                     JNE         L$230 
17D9    85 C0                     TEST        AX,AX 
17DB    74 88                     JE          L$228 
17DD                          L$230:
17DD    80 7E F8 08               CMP         byte ptr -0x8[BP],0x08 
17E1    75 6B                     JNE         L$234 
17E3    80 7E FA 01               CMP         byte ptr -0x6[BP],0x01 
17E7    75 0C                     JNE         L$231 
17E9    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
17EC    26 8B 04                  MOV         AX,word ptr ES:[SI] 
17EF    8B 4E CE                  MOV         CX,word ptr -0x32[BP] 
17F2    E9 4F FF                  JMP         L$226 
17F5                          L$231:
17F5    80 7E F6 00               CMP         byte ptr -0xa[BP],0x00 
17F9    74 56                     JE          L$235 
17FB    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
17FE    26 8B 04                  MOV         AX,word ptr ES:[SI] 
1801    EB 43                     JMP         L$233 
1803                          L$232:
1803    8A 2F                     MOV         CH,byte ptr [BX] 
1805    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
1808    8A 77 02                  MOV         DH,byte ptr 0x2[BX] 
180B    88 76 FC                  MOV         byte ptr -0x4[BP],DH 
180E    80 E2 E0                  AND         DL,0xe0 
1811    30 F6                     XOR         DH,DH 
1813    B1 03                     MOV         CL,0x03 
1815    89 D6                     MOV         SI,DX 
1817    D3 FE                     SAR         SI,CL 
1819    88 EA                     MOV         DL,CH 
181B    80 E2 E0                  AND         DL,0xe0 
181E    09 D6                     OR          SI,DX 
1820    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
1823    80 E2 C0                  AND         DL,0xc0 
1826    B1 06                     MOV         CL,0x06 
1828    D3 FA                     SAR         DX,CL 
182A    09 F2                     OR          DX,SI 
182C    8E 46 CA                  MOV         ES,word ptr -0x36[BP] 
182F    8B 76 D0                  MOV         SI,word ptr -0x30[BP] 
1832    01 D6                     ADD         SI,DX 
1834    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
1837    8E 46 CE                  MOV         ES,word ptr -0x32[BP] 
183A    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
183D    01 C6                     ADD         SI,AX 
183F    26 88 14                  MOV         byte ptr ES:[SI],DL 
1842    83 C3 03                  ADD         BX,0x0003 
1845    40                        INC         AX 
1846                          L$233:
1846    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1849    76 B8                     JBE         L$232 
184B    E9 FB FE                  JMP         L$227 
184E                          L$234:
184E    E9 EA 00                  JMP         L$246 
1851                          L$235:
1851    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1854    25 03 00                  AND         AX,0x0003 
1857    D1 E0                     SHL         AX,0x01 
1859    D1 E0                     SHL         AX,0x01 
185B    8C D7                     MOV         DI,SS 
185D    BA 00 00                  MOV         DX,offset char signed const far ImageDecoder::colourDitherMatrix[] 
1860    01 C2                     ADD         DX,AX 
1862    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
1865    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
1868    26 8B 14                  MOV         DX,word ptr ES:[SI] 
186B    EB 3B                     JMP         L$237 
186D                          L$236:
186D    24 E0                     AND         AL,0xe0 
186F    30 E4                     XOR         AH,AH 
1871    B1 03                     MOV         CL,0x03 
1873    D3 F8                     SAR         AX,CL 
1875    89 C1                     MOV         CX,AX 
1877    8A 46 D2                  MOV         AL,byte ptr -0x2e[BP] 
187A    24 E0                     AND         AL,0xe0 
187C    30 E4                     XOR         AH,AH 
187E    09 C8                     OR          AX,CX 
1880    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
1883    8A 46 EC                  MOV         AL,byte ptr -0x14[BP] 
1886    24 C0                     AND         AL,0xc0 
1888    30 E4                     XOR         AH,AH 
188A    B1 06                     MOV         CL,0x06 
188C    D3 F8                     SAR         AX,CL 
188E    0B 46 D6                  OR          AX,word ptr -0x2a[BP] 
1891    8B 76 E4                  MOV         SI,word ptr -0x1c[BP] 
1894    01 C6                     ADD         SI,AX 
1896    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1899    8E 46 CE                  MOV         ES,word ptr -0x32[BP] 
189C    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
189F    01 D6                     ADD         SI,DX 
18A1    26 88 04                  MOV         byte ptr ES:[SI],AL 
18A4    83 C3 03                  ADD         BX,0x0003 
18A7    42                        INC         DX 
18A8                          L$237:
18A8    3B 56 EE                  CMP         DX,word ptr -0x12[BP] 
18AB    76 03                     JBE         L$238 
18AD    E9 99 FE                  JMP         L$227 
18B0                          L$238:
18B0    89 D0                     MOV         AX,DX 
18B2    30 F4                     XOR         AH,DH 
18B4    24 03                     AND         AL,0x03 
18B6    8E C7                     MOV         ES,DI 
18B8    8B 76 E2                  MOV         SI,word ptr -0x1e[BP] 
18BB    01 C6                     ADD         SI,AX 
18BD    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
18C0    98                        CBW         
18C1    89 C6                     MOV         SI,AX 
18C3    8A 07                     MOV         AL,byte ptr [BX] 
18C5    8A 67 01                  MOV         AH,byte ptr 0x1[BX] 
18C8    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
18CB    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
18CE    88 66 F2                  MOV         byte ptr -0xe[BP],AH 
18D1    8B 4E D0                  MOV         CX,word ptr -0x30[BP] 
18D4    89 4E E4                  MOV         word ptr -0x1c[BP],CX 
18D7    8E 46 CA                  MOV         ES,word ptr -0x36[BP] 
18DA    30 E4                     XOR         AH,AH 
18DC    01 F0                     ADD         AX,SI 
18DE    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
18E1    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
18E4    30 E4                     XOR         AH,AH 
18E6    01 F0                     ADD         AX,SI 
18E8    8A 4E F2                  MOV         CL,byte ptr -0xe[BP] 
18EB    88 4E D6                  MOV         byte ptr -0x2a[BP],CL 
18EE    C6 46 D7 00               MOV         byte ptr -0x29[BP],0x00 
18F2    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
18F5    01 F1                     ADD         CX,SI 
18F7    89 4E EC                  MOV         word ptr -0x14[BP],CX 
18FA    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
18FE    7D 05                     JGE         L$239 
1900    C7 46 D2 00 00            MOV         word ptr -0x2e[BP],0x0000 
1905                          L$239:
1905    85 C0                     TEST        AX,AX 
1907    7D 02                     JGE         L$240 
1909    31 C0                     XOR         AX,AX 
190B                          L$240:
190B    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
190F    7D 05                     JGE         L$241 
1911    C7 46 EC 00 00            MOV         word ptr -0x14[BP],0x0000 
1916                          L$241:
1916    81 7E D2 FF 00            CMP         word ptr -0x2e[BP],0x00ff 
191B    7E 05                     JLE         L$242 
191D    C7 46 D2 FF 00            MOV         word ptr -0x2e[BP],0x00ff 
1922                          L$242:
1922    3D FF 00                  CMP         AX,0x00ff 
1925    7E 03                     JLE         L$243 
1927    B8 FF 00                  MOV         AX,0x00ff 
192A                          L$243:
192A    81 7E EC FF 00            CMP         word ptr -0x14[BP],0x00ff 
192F    7F 03                     JG          L$245 
1931                          L$244:
1931    E9 39 FF                  JMP         L$236 
1934                          L$245:
1934    C7 46 EC FF 00            MOV         word ptr -0x14[BP],0x00ff 
1939    EB F6                     JMP         L$244 
193B                          L$246:
193B    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
193E    30 E4                     XOR         AH,AH 
1940    24 0F                     AND         AL,0x0f 
1942    B1 04                     MOV         CL,0x04 
1944    D3 E0                     SHL         AX,CL 
1946    8C 56 DC                  MOV         word ptr -0x24[BP],SS 
1949    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
194C    01 C2                     ADD         DX,AX 
194E    89 56 D8                  MOV         word ptr -0x28[BP],DX 
1951    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
1954    26 8B 04                  MOV         AX,word ptr ES:[SI] 
1957    EB 6F                     JMP         L$251 
1959                          L$247:
1959    8A 17                     MOV         DL,byte ptr [BX] 
195B    8A 4F 01                  MOV         CL,byte ptr 0x1[BX] 
195E    8A 77 02                  MOV         DH,byte ptr 0x2[BX] 
1961    88 76 F4                  MOV         byte ptr -0xc[BP],DH 
1964    30 F6                     XOR         DH,DH 
1966    89 D6                     MOV         SI,DX 
1968    D1 E6                     SHL         SI,0x01 
196A    88 CA                     MOV         DL,CL 
196C    89 D1                     MOV         CX,DX 
196E    D1 E1                     SHL         CX,0x01 
1970    D1 E1                     SHL         CX,0x01 
1972    01 F1                     ADD         CX,SI 
1974    01 D1                     ADD         CX,DX 
1976    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
1979    01 CA                     ADD         DX,CX 
197B    B1 03                     MOV         CL,0x03 
197D    D3 EA                     SHR         DX,CL 
197F    88 D5                     MOV         CH,DL 
1981                          L$248:
1981    88 C1                     MOV         CL,AL 
1983    80 E1 07                  AND         CL,0x07 
1986    BA 80 00                  MOV         DX,0x0080 
1989    D3 FA                     SAR         DX,CL 
198B    89 C7                     MOV         DI,AX 
198D    83 E7 0F                  AND         DI,0x000f 
1990    8E 46 DC                  MOV         ES,word ptr -0x24[BP] 
1993    03 7E D8                  ADD         DI,word ptr -0x28[BP] 
1996    B1 03                     MOV         CL,0x03 
1998    89 C6                     MOV         SI,AX 
199A    D3 EE                     SHR         SI,CL 
199C    89 76 E0                  MOV         word ptr -0x20[BP],SI 
199F    8B 76 CE                  MOV         SI,word ptr -0x32[BP] 
19A2    89 76 E8                  MOV         word ptr -0x18[BP],SI 
19A5    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
19A8    03 76 E0                  ADD         SI,word ptr -0x20[BP] 
19AB    26 3A 2D                  CMP         CH,byte ptr ES:[DI] 
19AE    72 08                     JB          L$249 
19B0    8E 46 E8                  MOV         ES,word ptr -0x18[BP] 
19B3    26 08 14                  OR          byte ptr ES:[SI],DL 
19B6    EB 08                     JMP         L$250 
19B8                          L$249:
19B8    F6 D2                     NOT         DL 
19BA    8E 46 E8                  MOV         ES,word ptr -0x18[BP] 
19BD    26 20 14                  AND         byte ptr ES:[SI],DL 
19C0                          L$250:
19C0    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
19C3    30 F6                     XOR         DH,DH 
19C5    01 D3                     ADD         BX,DX 
19C7    40                        INC         AX 
19C8                          L$251:
19C8    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
19CB    76 03                     JBE         L$252 
19CD    E9 79 FD                  JMP         L$227 
19D0                          L$252:
19D0    80 7E FA 01               CMP         byte ptr -0x6[BP],0x01 
19D4    75 83                     JNE         L$247 
19D6    8A 2F                     MOV         CH,byte ptr [BX] 
19D8    EB A7                     JMP         L$248 

Routine Size: 848 bytes,    Routine Base: Jpeg_TEXT + 168A

19DA                          bool far JpegDecoder::CheckCancelRequested():
19DA    53                        PUSH        BX 
19DB    51                        PUSH        CX 
19DC    56                        PUSH        SI 
19DD    57                        PUSH        DI 
19DE    89 C6                     MOV         SI,AX 
19E0    89 D1                     MOV         CX,DX 
19E2    36 8B 1E 00 00            MOV         BX,word ptr SS:InputDriver far * far Platform::input 
19E7    36 8B 16 02 00            MOV         DX,word ptr SS:InputDriver far * far Platform::input+0x2 
19EC    85 D2                     TEST        DX,DX 
19EE    75 04                     JNE         L$253 
19F0    85 DB                     TEST        BX,BX 
19F2    74 17                     JE          L$254 
19F4                          L$253:
19F4    8E DA                     MOV         DS,DX 
19F6    C5 3F                     LDS         DI,dword ptr [BX] 
19F8    89 D8                     MOV         AX,BX 
19FA    FF 5D 2C                  CALL        dword ptr 0x2c[DI] 
19FD    3D 1B 00                  CMP         AX,0x001b 
1A00    75 09                     JNE         L$254 
1A02    8E D9                     MOV         DS,CX 
1A04    C6 84 1C 12 01            MOV         byte ptr 0x121c[SI],0x01 
1A09    EB 0D                     JMP         L$256 
1A0B                          L$254:
1A0B    8E D9                     MOV         DS,CX 
1A0D    8A 84 1C 12               MOV         AL,byte ptr 0x121c[SI] 
1A11    84 C0                     TEST        AL,AL 
1A13    75 03                     JNE         L$256 
1A15                          L$255:
1A15    E9 58 EC                  JMP         L$71 
1A18                          L$256:
1A18    B0 01                     MOV         AL,0x01 
1A1A    EB F9                     JMP         L$255 

Routine Size: 66 bytes,    Routine Base: Jpeg_TEXT + 19DA

1A1C                          void far JpegDecoder::SetError( __anonymous_enum ):
1A1C    51                        PUSH        CX 
1A1D    56                        PUSH        SI 
1A1E    89 C6                     MOV         SI,AX 
1A20    89 D1                     MOV         CX,DX 
1A22    88 D8                     MOV         AL,BL 
1A24    BA 00 10                  MOV         DX,0x1000 
1A27    52                        PUSH        DX 
1A28    30 F6                     XOR         DH,DH 
1A2A    52                        PUSH        DX 
1A2B    8E D9                     MOV         DS,CX 
1A2D    8A 94 19 12               MOV         DL,byte ptr 0x1219[SI] 
1A31    52                        PUSH        DX 
1A32    8A 94 1A 12               MOV         DL,byte ptr 0x121a[SI] 
1A36    52                        PUSH        DX 
1A37    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
1A3B    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
1A3F    98                        CBW         
1A40    89 C2                     MOV         DX,AX 
1A42    50                        PUSH        AX 
1A43    B8 00 00                  MOV         AX,Jpeg_DATA2 
1A46    50                        PUSH        AX 
1A47    B8 DD 03                  MOV         AX,offset L$281 
1A4A    50                        PUSH        AX 
1A4B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1A50    83 C4 12                  ADD         SP,0x0012 
1A53    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1A57    D0 E8                     SHR         AL,0x01 
1A59    D0 E8                     SHR         AL,0x01 
1A5B    24 01                     AND         AL,0x01 
1A5D    74 30                     JE          L$257 
1A5F    B8 00 10                  MOV         AX,0x1000 
1A62    50                        PUSH        AX 
1A63    B8 01 00                  MOV         AX,0x0001 
1A66    50                        PUSH        AX 
1A67    30 C0                     XOR         AL,AL 
1A69    50                        PUSH        AX 
1A6A    8E D9                     MOV         DS,CX 
1A6C    8A 84 19 12               MOV         AL,byte ptr 0x1219[SI] 
1A70    50                        PUSH        AX 
1A71    8A 84 1A 12               MOV         AL,byte ptr 0x121a[SI] 
1A75    50                        PUSH        AX 
1A76    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
1A7A    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
1A7E    52                        PUSH        DX 
1A7F    B8 00 00                  MOV         AX,Jpeg_DATA2 
1A82    50                        PUSH        AX 
1A83    B8 1F 04                  MOV         AX,offset L$282 
1A86    50                        PUSH        AX 
1A87    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
1A8C    83 C4 14                  ADD         SP,0x0014 
1A8F                          L$257:
1A8F    8E D9                     MOV         DS,CX 
1A91    C6 44 08 03               MOV         byte ptr 0x8[SI],0x03 
1A95    5E                        POP         SI 
1A96    59                        POP         CX 
1A97    CB                        RETF        

Routine Size: 124 bytes,    Routine Base: Jpeg_TEXT + 1A1C

1A98                          int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ):
1A98    56                        PUSH        SI 
1A99    55                        PUSH        BP 
1A9A    89 E5                     MOV         BP,SP 
1A9C    89 C6                     MOV         SI,AX 
1A9E    8E DA                     MOV         DS,DX 
1AA0    8B 44 72                  MOV         AX,word ptr 0x72[SI] 
1AA3    8B 54 74                  MOV         DX,word ptr 0x74[SI] 
1AA6    FF 76 08                  PUSH        word ptr 0x8[BP] 
1AA9    0E                        PUSH        CS 
1AAA    E8 00 00                  CALL        int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned ) 
1AAD    5D                        POP         BP 
1AAE    E9 44 E8                  JMP         L$27 

Routine Size: 25 bytes,    Routine Base: Jpeg_TEXT + 1A98

1AB1                          int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * ):
1AB1    56                        PUSH        SI 
1AB2    57                        PUSH        DI 
1AB3    55                        PUSH        BP 
1AB4    89 E5                     MOV         BP,SP 
1AB6    89 C7                     MOV         DI,AX 
1AB8    8E DA                     MOV         DS,DX 
1ABA    8B 75 72                  MOV         SI,word ptr 0x72[DI] 
1ABD    8B 7D 74                  MOV         DI,word ptr 0x74[DI] 
1AC0    8E DF                     MOV         DS,DI 
1AC2    80 BC 1C 12 00            CMP         byte ptr 0x121c[SI],0x00 
1AC7    74 05                     JE          L$259 
1AC9                          L$258:
1AC9    31 C0                     XOR         AX,AX 
1ACB    E9 9E E8                  JMP         L$32 
1ACE                          L$259:
1ACE    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1AD1    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1AD4    89 F0                     MOV         AX,SI 
1AD6    89 FA                     MOV         DX,DI 
1AD8    0E                        PUSH        CS 
1AD9    E8 00 00                  CALL        void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * ) 
1ADC    8E DF                     MOV         DS,DI 
1ADE    F6 44 02 0F               TEST        byte ptr 0x2[SI],0x0f 
1AE2    75 0C                     JNE         L$260 
1AE4    89 F0                     MOV         AX,SI 
1AE6    89 FA                     MOV         DX,DI 
1AE8    0E                        PUSH        CS 
1AE9    E8 00 00                  CALL        bool far JpegDecoder::CheckCancelRequested() 
1AEC    84 C0                     TEST        AL,AL 
1AEE    75 D9                     JNE         L$258 
1AF0                          L$260:
1AF0    B8 01 00                  MOV         AX,0x0001 
1AF3    E9 76 E8                  JMP         L$32 

Routine Size: 69 bytes,    Routine Base: Jpeg_TEXT + 1AB1

No disassembly errors

List of external references

SYMBOL
-------
__U4D			0ECA 0EF7 0F59 0F84 10B4 12D3 15A0 
__U4M			08BD 0EB5 0EE4 0F44 0F71 10A5 10C2 12C4 12E1 1592 15AF 
__wcpp_4_ctor_array__	0037 
AppConfig far App::config
			0B4D 0B81 0C49 0C60 0CFB 0D0F 0E61 16F7 1A55 
bool far IsJpegStartOfFrame( char unsigned )
			052B 
bool far JpegDecoder::AllocateOutputImage()
			084B 
bool far JpegDecoder::AppendInput( char unsigned far *, int unsigned )
			00D8 
bool far JpegDecoder::CheckCancelRequested()
			1AEA 
bool far JpegDecoder::DecodeImage()
			012D 
bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & )
			03CB 03E2 0433 0476 04FC 0514 057A 0597 05B4 05CC 
bool far JpegDecoder::TryPrepare()
			010B 
bool far JpegDecoder::TryReadDimensions()
			00F9 
char signed const far ImageDecoder::colourDitherMatrix[]
			1153 185E 
char unsigned const far __typesig[]
			0029 002D 
char unsigned const far ImageDecoder::greyDitherMatrix[]
			14CD 194A 
char unsigned far JpegDecoder::ChooseScale()
			0AD6 
clock_			0A5E 0AAA 0BE1 
InputDriver far * far Platform::input
			19E5 19EA 
int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * )
			0BCD 0BD0 
int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned )
			079D 07A0 0A98 0A9B 
int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned )
			1AAB 
jd_decomp_		0BD8 
jd_prepare_		07A8 0AA3 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0198 08C8 0948 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			01A0 08D0 0950 
memcpy_			0278 074A 
memset_			077E 09AF 0A78 
VideoDriver far * far Platform::video
			0E33 16CB 
void (far * const far __vftbl[])()
			0021 0026 
void (far * const far __vftbl[])()
			0097 009C 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			025E 0351 072B 0921 09EA 0A17 103A 1067 1792 17BF 
void far App::LogNetworkStats( char const far *, ... )
			0CAE 0D5D 1A88 
void far ImageDecoder::CalculateImageDimensions( int, int )
			0607 07F4 
void far JpegDecoder::BuildXScaleBuffer()
			0B24 
void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * )
			1ADA 
void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * )
			0E99 
void far JpegDecoder::SetError( __anonymous_enum )
			00E7 03FE 0669 07D2 0AC8 
void far MemBlockHandle::Commit()
			0282 0998 09B9 0FFC 174F 
void far MemoryDebugLog( char const far *, ... )
			0182 0641 082F 0BBB 0C40 0CF2 1A4C 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Jpeg_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle() SEGMENT ANY 'Jpeg_TEXT' 0000000A bytes
0000                          L$261:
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
0000                          L$262:
0000    4A 50 45 47 20 69 6E 70 75 74 20 74 6F 6F 20 6C JPEG input too l
0010    61 72 67 65 3A 20 62 79 74 65 73 3D 25 6C 75 20 arge: bytes=%lu 
0020    63 68 75 6E 6B 73 3D 25 75 00                   chunks=%u.
002A                          L$263:
002A    4A 50 45 47 20 69 6E 70 75 74 20 63 68 75 6E 6B JPEG input chunk
003A    20 61 6C 6C 6F 63 20 66 61 69 6C 65 64 3A 20 63  alloc failed: c
004A    68 75 6E 6B 3D 25 75 20 62 79 74 65 73 3D 25 6C hunk=%u bytes=%l
005A    75 00                                           u.
005C                          L$264:
005C    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
006C    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0075                          L$265:
0075    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0085    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
008E                          L$266:
008E    4A 50 45 47 20 64 69 6D 65 6E 73 69 6F 6E 73 20 JPEG dimensions 
009E    6F 6B 20 73 72 63 3D 25 75 78 25 75 20 6F 75 74 ok src=%ux%u out
00AE    3D 25 75 78 25 75 20 62 79 74 65 73 3D 25 6C 75 =%ux%u bytes=%lu
00BE    20 6D 61 72 6B 65 72 3D 25 30 32 78 00           marker=%02x.
00CB                          L$267:
00CB    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
00DB    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
00E4                          L$268:
00E4    4A 50 45 47 20 70 72 65 70 61 72 65 20 6F 6B 20 JPEG prepare ok 
00F4    73 72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 src=%ux%u out=%u
0104    78 25 75 20 62 79 74 65 73 3D 25 6C 75 20 70 6F x%u bytes=%lu po
0114    6F 6C 3D 25 75 20 77 6F 72 6B 3D 25 75 20 64 69 ol=%u work=%u di
0124    6D 73 4F 6E 6C 79 3D 25 64 00                   msOnly=%d.
012E                          L$269:
012E    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
013E    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0147                          L$270:
0147    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0157    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0160                          L$271:
0160    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0170    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0179                          L$272:
0179    4A 50 45 47 20 64 65 63 6F 64 65 20 62 65 67 69 JPEG decode begi
0189    6E 20 73 63 61 6C 65 3D 25 75 20 64 65 63 6F 6D n scale=%u decom
0199    70 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 25 p=%ux%u out=%ux%
01A9    75 20 62 79 74 65 73 3D 25 6C 75 20 66 61 73 74 u bytes=%lu fast
01B9    3D 25 75 20 74 62 6C 63 6C 69 70 3D 25 75 20 70 =%u tblclip=%u p
01C9    61 6C 65 74 74 65 66 61 73 74 3D 25 64 20 6F 75 alettefast=%d ou
01D9    74 66 6D 74 3D 25 75 20 70 72 65 70 4D 73 3D 25 tfmt=%u prepMs=%
01E9    6C 64 00                                        ld.
01EC                          L$273:
01EC    4A 50 45 47 20 64 65 63 6F 64 65 20 63 61 6E 63 JPEG decode canc
01FC    65 6C 6C 65 64 20 6C 69 6E 65 73 3D 25 75 20 62 elled lines=%u b
020C    79 74 65 73 3D 25 6C 75 20 64 65 63 6F 64 65 4D ytes=%lu decodeM
021C    73 3D 25 6C 64 20 74 6F 74 61 6C 4D 73 3D 25 6C s=%ld totalMs=%l
022C    64 00                                           d.
022E                          L$274:
022E    6A 70 65 67 2D 64 65 63 6F 64 65 20 72 65 73 75 jpeg-decode resu
023E    6C 74 3D 63 61 6E 63 65 6C 20 73 63 61 6C 65 3D lt=cancel scale=
024E    25 75 20 73 72 63 3D 25 75 78 25 75 20 6F 75 74 %u src=%ux%u out
025E    3D 25 75 78 25 75 20 62 79 74 65 73 3D 25 6C 75 =%ux%u bytes=%lu
026E    20 6C 69 6E 65 73 3D 25 75 20 64 65 63 6F 64 65  lines=%u decode
027E    4D 73 3D 25 6C 64 20 74 6F 74 61 6C 4D 73 3D 25 Ms=%ld totalMs=%
028E    6C 64 20 66 61 73 74 3D 25 75 20 74 62 6C 63 6C ld fast=%u tblcl
029E    69 70 3D 25 75 20 70 61 6C 65 74 74 65 66 61 73 ip=%u palettefas
02AE    74 3D 25 64 20 6F 75 74 66 6D 74 3D 25 75 00    t=%d outfmt=%u.
02BD                          L$275:
02BD    4A 50 45 47 20 64 65 63 6F 64 65 20 6F 6B 20 6C JPEG decode ok l
02CD    69 6E 65 73 3D 25 75 20 64 65 63 6F 64 65 4D 73 ines=%u decodeMs
02DD    3D 25 6C 64 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 =%ld totalMs=%ld
02ED    00                                              .
02EE                          L$276:
02EE    6A 70 65 67 2D 64 65 63 6F 64 65 20 72 65 73 75 jpeg-decode resu
02FE    6C 74 3D 6F 6B 20 73 63 61 6C 65 3D 25 75 20 73 lt=ok scale=%u s
030E    72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 rc=%ux%u out=%ux
031E    25 75 20 62 79 74 65 73 3D 25 6C 75 20 6C 69 6E %u bytes=%lu lin
032E    65 73 3D 25 75 20 64 65 63 6F 64 65 4D 73 3D 25 es=%u decodeMs=%
033E    6C 64 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 66 ld totalMs=%ld f
034E    61 73 74 3D 25 75 20 74 62 6C 63 6C 69 70 3D 25 ast=%u tblclip=%
035E    75 20 70 61 6C 65 74 74 65 66 61 73 74 3D 25 64 u palettefast=%d
036E    20 6F 75 74 66 6D 74 3D 25 75 00                 outfmt=%u.
0379                          L$277:
0379    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0389    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0392                          L$278:
0392    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
03A2    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
03AB                          L$279:
03AB    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
03BB    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
03C4                          L$280:
03C4    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
03D4    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
03DD                          L$281:
03DD    4A 50 45 47 20 65 72 72 6F 72 20 72 65 73 75 6C JPEG error resul
03ED    74 3D 25 64 20 62 79 74 65 73 3D 25 6C 75 20 70 t=%d bytes=%lu p
03FD    72 65 70 61 72 65 64 3D 25 64 20 65 6F 69 3D 25 repared=%d eoi=%
040D    64 20 66 61 73 74 3D 25 75 20 77 6F 72 6B 3D 25 d fast=%u work=%
041D    75 00                                           u.
041F                          L$282:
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
0012    75 04                     JNE         L$283 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$284 
0018                          L$283:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$285 
0026                          L$284:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$285:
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
0012    75 04                     JNE         L$286 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$287 
0018                          L$286:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$288 
0026                          L$287:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$288:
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
0004    00 00 00 00                                     DD	L$261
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
			Jpeg_TEXT		000019DA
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
			Jpeg_TEXT		00001AB1
int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned )
			Jpeg_TEXT		00001A98
int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned )
			Jpeg_TEXT		00000675
void far JpegDecoder::BuildXScaleBuffer()
			Jpeg_TEXT		00000DA6
void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * )
			Jpeg_TEXT		00000DF3
void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * )
			Jpeg_TEXT		0000168A
void far JpegDecoder::Process( char unsigned far *, int unsigned )
			Jpeg_TEXT		000000BB
void far JpegDecoder::SetError( __anonymous_enum )
			Jpeg_TEXT		00001A1C
