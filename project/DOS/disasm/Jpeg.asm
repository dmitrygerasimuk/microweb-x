Module: F:\DOS\MICROWEB\dev\src\Image\Jpeg.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Jpeg_TEXT BYTE USE16 0000197F bytes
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
00FB    E9 BE 01                  JMP         L$23 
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
012F    E9 8A 01                  JMP         L$23 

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
0142    76 30                     JBE         L$10 
0144    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0147    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
014A    8B 87 0E 12               MOV         AX,word ptr 0x120e[BX] 
014E    85 C0                     TEST        AX,AX 
0150    74 0F                     JE          L$8 
0152    89 C3                     MOV         BX,AX 
0154    D1 E3                     SHL         BX,0x01 
0156    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
0159    81 BF 0C 0E 00 04         CMP         word ptr 0xe0c[BX],0x0400 
015F    72 16                     JB          L$11 
0161                          L$8:
0161    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0164    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0167    81 BF 0E 12 00 02         CMP         word ptr 0x120e[BX],0x0200 
016D    72 0A                     JB          L$12 
016F                          L$9:
016F    30 C0                     XOR         AL,AL 
0171    E9 46 01                  JMP         L$22 
0174                          L$10:
0174    E9 41 01                  JMP         L$21 
0177                          L$11:
0177    EB 65                     JMP         L$13 
0179                          L$12:
0179    BB 00 04                  MOV         BX,0x0400 
017C    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
017F    8C D2                     MOV         DX,SS 
0181    8D 76 F4                  LEA         SI,-0xc[BP] 
0184    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
0189    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
018C    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
018F    8B 87 0E 12               MOV         AX,word ptr 0x120e[BX] 
0193    BA 07 00                  MOV         DX,0x0007 
0196    F7 EA                     IMUL        DX 
0198    01 C3                     ADD         BX,AX 
019A    1E                        PUSH        DS 
019B    07                        POP         ES 
019C    8D 7F 0E                  LEA         DI,0xe[BX] 
019F    16                        PUSH        SS 
01A0    1F                        POP         DS 
01A1    8D 76 F4                  LEA         SI,-0xc[BP] 
01A4    A5                        MOVSW       
01A5    A5                        MOVSW       
01A6    A5                        MOVSW       
01A7    A4                        MOVSB       
01A8    06                        PUSH        ES 
01A9    1F                        POP         DS 
01AA    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
01AD    8B 87 0E 12               MOV         AX,word ptr 0x120e[BX] 
01B1    BA 07 00                  MOV         DX,0x0007 
01B4    F7 EA                     IMUL        DX 
01B6    83 C3 0E                  ADD         BX,0x000e 
01B9    01 C3                     ADD         BX,AX 
01BB    8A 07                     MOV         AL,byte ptr [BX] 
01BD    84 C0                     TEST        AL,AL 
01BF    76 AE                     JBE         L$9 
01C1    3C 04                     CMP         AL,0x04 
01C3    77 AA                     JA          L$9 
01C5    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
01C8    8B 9F 0E 12               MOV         BX,word ptr 0x120e[BX] 
01CC    D1 E3                     SHL         BX,0x01 
01CE    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
01D1    C7 87 0E 0E 00 00         MOV         word ptr 0xe0e[BX],0x0000 
01D7    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
01DA    FF 87 0E 12               INC         word ptr 0x120e[BX] 
01DE                          L$13:
01DE    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
01E1    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
01E4    8B BF 0E 12               MOV         DI,word ptr 0x120e[BX] 
01E8    4F                        DEC         DI 
01E9    89 FB                     MOV         BX,DI 
01EB    D1 E3                     SHL         BX,0x01 
01ED    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
01F0    8B 87 0E 0E               MOV         AX,word ptr 0xe0e[BX] 
01F4    89 46 FE                  MOV         word ptr -0x2[BP],AX 
01F7    BE 00 04                  MOV         SI,0x0400 
01FA    29 C6                     SUB         SI,AX 
01FC    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
01FF    39 C6                     CMP         SI,AX 
0201    76 02                     JBE         L$14 
0203    89 C6                     MOV         SI,AX 
0205                          L$14:
0205    89 F8                     MOV         AX,DI 
0207    BA 07 00                  MOV         DX,0x0007 
020A    F7 EA                     IMUL        DX 
020C    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
020F    83 C2 0E                  ADD         DX,0x000e 
0212    01 C2                     ADD         DX,AX 
0214    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0217    B8 90 00                  MOV         AX,0x0090 
021A    50                        PUSH        AX 
021B    BB 5C 00                  MOV         BX,offset L$258 
021E    B9 00 00                  MOV         CX,Jpeg_DATA2 
0221    89 D0                     MOV         AX,DX 
0223    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0226    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
022B    85 D2                     TEST        DX,DX 
022D    75 07                     JNE         L$15 
022F    85 C0                     TEST        AX,AX 
0231    75 03                     JNE         L$15 
0233    E9 39 FF                  JMP         L$9 
0236                          L$15:
0236    56                        PUSH        SI 
0237    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
023A    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
023D    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
0240    9A 00 00 00 00            CALL        memcpy_ 
0245    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0248    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
024B    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
0250    31 C0                     XOR         AX,AX 
0252    EB 0D                     JMP         L$18 
0254                          L$16:
0254    30 D2                     XOR         DL,DL 
0256                          L$17:
0256    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0259    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
025C    88 97 18 12               MOV         byte ptr 0x1218[BX],DL 
0260    40                        INC         AX 
0261                          L$18:
0261    39 F0                     CMP         AX,SI 
0263    73 2A                     JAE         L$20 
0265    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0268    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
026B    01 C3                     ADD         BX,AX 
026D    8A 17                     MOV         DL,byte ptr [BX] 
026F    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0272    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0275    80 BF 18 12 00            CMP         byte ptr 0x1218[BX],0x00 
027A    74 0A                     JE          L$19 
027C    80 FA D9                  CMP         DL,0xd9 
027F    75 05                     JNE         L$19 
0281    C6 87 19 12 01            MOV         byte ptr 0x1219[BX],0x01 
0286                          L$19:
0286    80 FA FF                  CMP         DL,0xff 
0289    75 C9                     JNE         L$16 
028B    B2 01                     MOV         DL,0x01 
028D    EB C7                     JMP         L$17 
028F                          L$20:
028F    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0292    01 F0                     ADD         AX,SI 
0294    89 FB                     MOV         BX,DI 
0296    D1 E3                     SHL         BX,0x01 
0298    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
029B    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
029E    89 87 0E 0E               MOV         word ptr 0xe0e[BX],AX 
02A2    31 C0                     XOR         AX,AX 
02A4    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
02A7    01 B7 10 12               ADD         word ptr 0x1210[BX],SI 
02AB    11 87 12 12               ADC         word ptr 0x1212[BX],AX 
02AF    01 76 EE                  ADD         word ptr -0x12[BP],SI 
02B2    29 76 0A                  SUB         word ptr 0xa[BP],SI 
02B5    E9 86 FE                  JMP         L$7 
02B8                          L$21:
02B8    B0 01                     MOV         AL,0x01 
02BA                          L$22:
02BA    89 EC                     MOV         SP,BP 
02BC                          L$23:
02BC    5D                        POP         BP 
02BD    5F                        POP         DI 
02BE                          L$24:
02BE    5E                        POP         SI 
02BF    CA 02 00                  RETF        0x0002 

Routine Size: 400 bytes,    Routine Base: Jpeg_TEXT + 0132

02C2                          bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ):
02C2    56                        PUSH        SI 
02C3    57                        PUSH        DI 
02C4    55                        PUSH        BP 
02C5    89 E5                     MOV         BP,SP 
02C7    89 C6                     MOV         SI,AX 
02C9    8E DA                     MOV         DS,DX 
02CB    89 CA                     MOV         DX,CX 
02CD    8B 84 12 12               MOV         AX,word ptr 0x1212[SI] 
02D1    39 C1                     CMP         CX,AX 
02D3    77 08                     JA          L$25 
02D5    75 0A                     JNE         L$26 
02D7    3B 9C 10 12               CMP         BX,word ptr 0x1210[SI] 
02DB    72 04                     JB          L$26 
02DD                          L$25:
02DD    30 C0                     XOR         AL,AL 
02DF    EB 54                     JMP         L$29 
02E1                          L$26:
02E1    89 D8                     MOV         AX,BX 
02E3    B9 0A 00                  MOV         CX,0x000a 
02E6                          L$27:
02E6    D1 EA                     SHR         DX,0x01 
02E8    D1 D8                     RCR         AX,0x01 
02EA    E2 FA                     LOOP        L$27 
02EC    80 E7 03                  AND         BH,0x03 
02EF    89 DF                     MOV         DI,BX 
02F1    3B 84 0E 12               CMP         AX,word ptr 0x120e[SI] 
02F5    73 E6                     JAE         L$25 
02F7    89 C3                     MOV         BX,AX 
02F9    D1 E3                     SHL         BX,0x01 
02FB    01 F3                     ADD         BX,SI 
02FD    3B BF 0E 0E               CMP         DI,word ptr 0xe0e[BX] 
0301    73 DA                     JAE         L$25 
0303    BA 07 00                  MOV         DX,0x0007 
0306    F7 EA                     IMUL        DX 
0308    8D 54 0E                  LEA         DX,0xe[SI] 
030B    01 D0                     ADD         AX,DX 
030D    BA BD 00                  MOV         DX,0x00bd 
0310    52                        PUSH        DX 
0311    BB 75 00                  MOV         BX,offset L$259 
0314    B9 00 00                  MOV         CX,Jpeg_DATA2 
0317    8C DA                     MOV         DX,DS 
0319    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
031E    85 D2                     TEST        DX,DX 
0320    75 04                     JNE         L$28 
0322    85 C0                     TEST        AX,AX 
0324    74 B7                     JE          L$25 
0326                          L$28:
0326    8E DA                     MOV         DS,DX 
0328    89 C3                     MOV         BX,AX 
032A    01 FB                     ADD         BX,DI 
032C    8A 07                     MOV         AL,byte ptr [BX] 
032E    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0331    88 07                     MOV         byte ptr [BX],AL 
0333    B0 01                     MOV         AL,0x01 
0335                          L$29:
0335    5D                        POP         BP 
0336    5F                        POP         DI 
0337    5E                        POP         SI 
0338    CA 04 00                  RETF        0x0004 
033B                          bool far IsJpegStartOfFrame( char unsigned ):
033B    3C C0                     CMP         AL,0xc0 
033D    72 04                     JB          L$30 
033F    3C C3                     CMP         AL,0xc3 
0341    76 18                     JBE         L$33 
0343                          L$30:
0343    3C C5                     CMP         AL,0xc5 
0345    72 04                     JB          L$31 
0347    3C C7                     CMP         AL,0xc7 
0349    76 10                     JBE         L$33 
034B                          L$31:
034B    3C C9                     CMP         AL,0xc9 
034D    72 04                     JB          L$32 
034F    3C CB                     CMP         AL,0xcb 
0351    76 08                     JBE         L$33 
0353                          L$32:
0353    3C CD                     CMP         AL,0xcd 
0355    72 07                     JB          L$34 
0357    3C CF                     CMP         AL,0xcf 
0359    77 03                     JA          L$34 
035B                          L$33:
035B    B0 01                     MOV         AL,0x01 
035D    C3                        RET         
035E                          L$34:
035E    30 C0                     XOR         AL,AL 
0360    C3                        RET         

Routine Size: 159 bytes,    Routine Base: Jpeg_TEXT + 02C2

0361                          bool far JpegDecoder::TryReadDimensions():
0361    53                        PUSH        BX 
0362    51                        PUSH        CX 
0363    56                        PUSH        SI 
0364    57                        PUSH        DI 
0365    55                        PUSH        BP 
0366    89 E5                     MOV         BP,SP 
0368    83 EC 1A                  SUB         SP,0x001a 
036B    89 C6                     MOV         SI,AX 
036D    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0370    C7 46 E6 02 00            MOV         word ptr -0x1a[BP],0x0002 
0375    31 FF                     XOR         DI,DI 
0377    8E DA                     MOV         DS,DX 
0379    83 BC 12 12 00            CMP         word ptr 0x1212[SI],0x0000 
037E    75 07                     JNE         L$35 
0380    83 BC 10 12 02            CMP         word ptr 0x1210[SI],0x0002 
0385    72 42                     JB          L$37 
0387                          L$35:
0387    8D 56 F6                  LEA         DX,-0xa[BP] 
038A    16                        PUSH        SS 
038B    52                        PUSH        DX 
038C    31 DB                     XOR         BX,BX 
038E    31 C9                     XOR         CX,CX 
0390    8C DA                     MOV         DX,DS 
0392    0E                        PUSH        CS 
0393    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
0396    84 C0                     TEST        AL,AL 
0398    74 23                     JE          L$36 
039A    8D 56 F4                  LEA         DX,-0xc[BP] 
039D    16                        PUSH        SS 
039E    52                        PUSH        DX 
039F    BB 01 00                  MOV         BX,0x0001 
03A2    31 C9                     XOR         CX,CX 
03A4    89 F0                     MOV         AX,SI 
03A6    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
03A9    0E                        PUSH        CS 
03AA    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
03AD    84 C0                     TEST        AL,AL 
03AF    74 0C                     JE          L$36 
03B1    80 7E F6 FF               CMP         byte ptr -0xa[BP],0xff 
03B5    75 06                     JNE         L$36 
03B7    80 7E F4 D8               CMP         byte ptr -0xc[BP],0xd8 
03BB    74 0F                     JE          L$38 
03BD                          L$36:
03BD    BB 06 00                  MOV         BX,0x0006 
03C0    89 F0                     MOV         AX,SI 
03C2    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
03C5    0E                        PUSH        CS 
03C6    E8 00 00                  CALL        void far JpegDecoder::SetError( __anonymous_enum ) 
03C9                          L$37:
03C9    E9 37 02                  JMP         L$65 
03CC                          L$38:
03CC    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
03CF    83 C2 01                  ADD         DX,0x0001 
03D2    89 F8                     MOV         AX,DI 
03D4    15 00 00                  ADC         AX,0x0000 
03D7    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
03DA    3B 84 12 12               CMP         AX,word ptr 0x1212[SI] 
03DE    72 0B                     JB          L$41 
03E0    74 03                     JE          L$40 
03E2                          L$39:
03E2    E9 09 02                  JMP         L$64 
03E5                          L$40:
03E5    3B 94 10 12               CMP         DX,word ptr 0x1210[SI] 
03E9    73 F7                     JAE         L$39 
03EB                          L$41:
03EB    8D 56 F6                  LEA         DX,-0xa[BP] 
03EE    16                        PUSH        SS 
03EF    52                        PUSH        DX 
03F0    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
03F3    89 F9                     MOV         CX,DI 
03F5    89 F0                     MOV         AX,SI 
03F7    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
03FA    0E                        PUSH        CS 
03FB    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
03FE    84 C0                     TEST        AL,AL 
0400    75 03                     JNE         L$43 
0402                          L$42:
0402    E9 00 02                  JMP         L$66 
0405                          L$43:
0405    83 46 E6 01               ADD         word ptr -0x1a[BP],0x0001 
0409    83 D7 00                  ADC         DI,0x0000 
040C    80 7E F6 FF               CMP         byte ptr -0xa[BP],0xff 
0410    74 16                     JE          L$44 
0412    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0415    8B 84 12 12               MOV         AX,word ptr 0x1212[SI] 
0419    39 C7                     CMP         DI,AX 
041B    72 CE                     JB          L$41 
041D    75 09                     JNE         L$44 
041F    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0422    3B 84 10 12               CMP         AX,word ptr 0x1210[SI] 
0426    72 C3                     JB          L$41 
0428                          L$44:
0428    80 7E F6 FF               CMP         byte ptr -0xa[BP],0xff 
042C    75 B4                     JNE         L$39 
042E                          L$45:
042E    8D 56 F8                  LEA         DX,-0x8[BP] 
0431    16                        PUSH        SS 
0432    52                        PUSH        DX 
0433    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0436    89 F9                     MOV         CX,DI 
0438    89 F0                     MOV         AX,SI 
043A    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
043D    0E                        PUSH        CS 
043E    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
0441    84 C0                     TEST        AL,AL 
0443    74 BD                     JE          L$42 
0445    83 46 E6 01               ADD         word ptr -0x1a[BP],0x0001 
0449    83 D7 00                  ADC         DI,0x0000 
044C    80 7E F8 FF               CMP         byte ptr -0x8[BP],0xff 
0450    75 16                     JNE         L$46 
0452    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0455    8B 84 12 12               MOV         AX,word ptr 0x1212[SI] 
0459    39 C7                     CMP         DI,AX 
045B    72 D1                     JB          L$45 
045D    75 09                     JNE         L$46 
045F    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0462    3B 84 10 12               CMP         AX,word ptr 0x1210[SI] 
0466    72 C6                     JB          L$45 
0468                          L$46:
0468    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
046B    3C FF                     CMP         AL,0xff 
046D    75 03                     JNE         L$48 
046F                          L$47:
046F    E9 91 01                  JMP         L$65 
0472                          L$48:
0472    84 C0                     TEST        AL,AL 
0474    75 03                     JNE         L$50 
0476                          L$49:
0476    E9 53 FF                  JMP         L$38 
0479                          L$50:
0479    3C D9                     CMP         AL,0xd9 
047B    75 03                     JNE         L$52 
047D                          L$51:
047D    E9 3D FF                  JMP         L$36 
0480                          L$52:
0480    3C D8                     CMP         AL,0xd8 
0482    74 F2                     JE          L$49 
0484    3C 01                     CMP         AL,0x01 
0486    74 EE                     JE          L$49 
0488    3C D0                     CMP         AL,0xd0 
048A    72 04                     JB          L$53 
048C    3C D7                     CMP         AL,0xd7 
048E    76 E6                     JBE         L$49 
0490                          L$53:
0490    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0493    05 01 00                  ADD         AX,0x0001 
0496    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0499    89 F8                     MOV         AX,DI 
049B    15 00 00                  ADC         AX,0x0000 
049E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
04A1    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
04A4    3B 84 12 12               CMP         AX,word ptr 0x1212[SI] 
04A8    77 C5                     JA          L$47 
04AA    75 09                     JNE         L$54 
04AC    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
04AF    3B 84 10 12               CMP         AX,word ptr 0x1210[SI] 
04B3    73 BA                     JAE         L$47 
04B5                          L$54:
04B5    8D 56 F6                  LEA         DX,-0xa[BP] 
04B8    16                        PUSH        SS 
04B9    52                        PUSH        DX 
04BA    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
04BD    89 F9                     MOV         CX,DI 
04BF    89 F0                     MOV         AX,SI 
04C1    8C DA                     MOV         DX,DS 
04C3    0E                        PUSH        CS 
04C4    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
04C7    84 C0                     TEST        AL,AL 
04C9    74 A4                     JE          L$47 
04CB    8D 56 F4                  LEA         DX,-0xc[BP] 
04CE    16                        PUSH        SS 
04CF    52                        PUSH        DX 
04D0    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
04D3    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
04D6    89 F0                     MOV         AX,SI 
04D8    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
04DB    0E                        PUSH        CS 
04DC    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
04DF    84 C0                     TEST        AL,AL 
04E1    74 8C                     JE          L$47 
04E3    8A 76 F6                  MOV         DH,byte ptr -0xa[BP] 
04E6    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
04E9    83 FA 02                  CMP         DX,0x0002 
04EC    72 8F                     JB          L$51 
04EE    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
04F1    30 E4                     XOR         AH,AH 
04F3    E8 00 00                  CALL        bool far IsJpegStartOfFrame( char unsigned ) 
04F6    84 C0                     TEST        AL,AL 
04F8    75 03                     JNE         L$55 
04FA    E9 E7 00                  JMP         L$63 
04FD                          L$55:
04FD    83 FA 07                  CMP         DX,0x0007 
0500    73 03                     JAE         L$56 
0502    E9 B8 FE                  JMP         L$36 
0505                          L$56:
0505    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0508    05 06 00                  ADD         AX,0x0006 
050B    89 46 E8                  MOV         word ptr -0x18[BP],AX 
050E    89 F8                     MOV         AX,DI 
0510    15 00 00                  ADC         AX,0x0000 
0513    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0516    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0519    3B 84 12 12               CMP         AX,word ptr 0x1212[SI] 
051D    76 03                     JBE         L$58 
051F                          L$57:
051F    E9 E1 00                  JMP         L$65 
0522                          L$58:
0522    75 09                     JNE         L$59 
0524    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0527    3B 84 10 12               CMP         AX,word ptr 0x1210[SI] 
052B    73 F2                     JAE         L$57 
052D                          L$59:
052D    8D 56 FC                  LEA         DX,-0x4[BP] 
0530    16                        PUSH        SS 
0531    52                        PUSH        DX 
0532    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0535    83 C3 03                  ADD         BX,0x0003 
0538    89 F9                     MOV         CX,DI 
053A    83 D1 00                  ADC         CX,0x0000 
053D    89 F0                     MOV         AX,SI 
053F    8C DA                     MOV         DX,DS 
0541    0E                        PUSH        CS 
0542    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
0545    84 C0                     TEST        AL,AL 
0547    74 D6                     JE          L$57 
0549    8D 56 FA                  LEA         DX,-0x6[BP] 
054C    16                        PUSH        SS 
054D    52                        PUSH        DX 
054E    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0551    83 C3 04                  ADD         BX,0x0004 
0554    89 F9                     MOV         CX,DI 
0556    83 D1 00                  ADC         CX,0x0000 
0559    89 F0                     MOV         AX,SI 
055B    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
055E    0E                        PUSH        CS 
055F    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
0562    84 C0                     TEST        AL,AL 
0564    74 B9                     JE          L$57 
0566    8D 56 F2                  LEA         DX,-0xe[BP] 
0569    16                        PUSH        SS 
056A    52                        PUSH        DX 
056B    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
056E    83 C3 05                  ADD         BX,0x0005 
0571    89 F9                     MOV         CX,DI 
0573    83 D1 00                  ADC         CX,0x0000 
0576    89 F0                     MOV         AX,SI 
0578    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
057B    0E                        PUSH        CS 
057C    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
057F    84 C0                     TEST        AL,AL 
0581    74 9C                     JE          L$57 
0583    8D 56 FE                  LEA         DX,-0x2[BP] 
0586    16                        PUSH        SS 
0587    52                        PUSH        DX 
0588    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
058B    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
058E    89 F0                     MOV         AX,SI 
0590    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0593    0E                        PUSH        CS 
0594    E8 00 00                  CALL        bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & ) 
0597    84 C0                     TEST        AL,AL 
0599    74 68                     JE          L$65 
059B    8A 76 FC                  MOV         DH,byte ptr -0x4[BP] 
059E    30 D2                     XOR         DL,DL 
05A0    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
05A3    30 E4                     XOR         AH,AH 
05A5    89 D7                     MOV         DI,DX 
05A7    09 C7                     OR          DI,AX 
05A9    8A 66 F2                  MOV         AH,byte ptr -0xe[BP] 
05AC    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
05AF    85 C0                     TEST        AX,AX 
05B1    75 03                     JNE         L$61 
05B3                          L$60:
05B3    E9 07 FE                  JMP         L$36 
05B6                          L$61:
05B6    85 FF                     TEST        DI,DI 
05B8    74 F9                     JE          L$60 
05BA    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
05BD    89 84 1E 12               MOV         word ptr 0x121e[SI],AX 
05C1    89 BC 20 12               MOV         word ptr 0x1220[SI],DI 
05C5    89 F9                     MOV         CX,DI 
05C7    8B 9C 1E 12               MOV         BX,word ptr 0x121e[SI] 
05CB    89 F0                     MOV         AX,SI 
05CD    8C DA                     MOV         DX,DS 
05CF    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( int, int ) 
05D4    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
05D7    C6 84 1A 12 01            MOV         byte ptr 0x121a[SI],0x01 
05DC    C6 44 08 02               MOV         byte ptr 0x8[SI],0x02 
05E0                          L$62:
05E0    B0 01                     MOV         AL,0x01 
05E2    EB 21                     JMP         L$66 
05E4                          L$63:
05E4    30 E4                     XOR         AH,AH 
05E6    01 56 E6                  ADD         word ptr -0x1a[BP],DX 
05E9    11 C7                     ADC         DI,AX 
05EB    E9 DE FD                  JMP         L$38 
05EE                          L$64:
05EE    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
05F1    80 BC 19 12 00            CMP         byte ptr 0x1219[SI],0x00 
05F6    74 0B                     JE          L$65 
05F8    BB 06 00                  MOV         BX,0x0006 
05FB    89 F0                     MOV         AX,SI 
05FD    8C DA                     MOV         DX,DS 
05FF    0E                        PUSH        CS 
0600    E8 00 00                  CALL        void far JpegDecoder::SetError( __anonymous_enum ) 
0603                          L$65:
0603    30 C0                     XOR         AL,AL 
0605                          L$66:
0605    89 EC                     MOV         SP,BP 
0607                          L$67:
0607    5D                        POP         BP 
0608                          L$68:
0608    5F                        POP         DI 
0609    5E                        POP         SI 
060A    59                        POP         CX 
060B    5B                        POP         BX 
060C    CB                        RETF        

Routine Size: 684 bytes,    Routine Base: Jpeg_TEXT + 0361

060D                          int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned ):
060D    56                        PUSH        SI 
060E    57                        PUSH        DI 
060F    55                        PUSH        BP 
0610    89 E5                     MOV         BP,SP 
0612    83 EC 0A                  SUB         SP,0x000a 
0615    89 C6                     MOV         SI,AX 
0617    89 56 FE                  MOV         word ptr -0x2[BP],DX 
061A    89 5E F8                  MOV         word ptr -0x8[BP],BX 
061D    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0620    8E DA                     MOV         DS,DX 
0622    8B 94 14 12               MOV         DX,word ptr 0x1214[SI] 
0626    8B 84 16 12               MOV         AX,word ptr 0x1216[SI] 
062A    3B 84 12 12               CMP         AX,word ptr 0x1212[SI] 
062E    77 08                     JA          L$69 
0630    75 0B                     JNE         L$70 
0632    3B 94 10 12               CMP         DX,word ptr 0x1210[SI] 
0636    72 05                     JB          L$70 
0638                          L$69:
0638    31 C0                     XOR         AX,AX 
063A    E9 7D FC                  JMP         L$22 
063D                          L$70:
063D    8B 94 10 12               MOV         DX,word ptr 0x1210[SI] 
0641    8B 84 12 12               MOV         AX,word ptr 0x1212[SI] 
0645    2B 94 14 12               SUB         DX,word ptr 0x1214[SI] 
0649    1B 84 16 12               SBB         AX,word ptr 0x1216[SI] 
064D    75 08                     JNE         L$71 
064F    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
0652    73 03                     JAE         L$71 
0654    89 56 0A                  MOV         word ptr 0xa[BP],DX 
0657                          L$71:
0657    31 FF                     XOR         DI,DI 
0659                          L$72:
0659    3B 7E 0A                  CMP         DI,word ptr 0xa[BP] 
065C    72 03                     JB          L$73 
065E    E9 97 00                  JMP         L$79 
0661                          L$73:
0661    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0664    8B 84 14 12               MOV         AX,word ptr 0x1214[SI] 
0668    8B 94 16 12               MOV         DX,word ptr 0x1216[SI] 
066C    B9 0A 00                  MOV         CX,0x000a 
066F                          L$74:
066F    D1 EA                     SHR         DX,0x01 
0671    D1 D8                     RCR         AX,0x01 
0673    E2 FA                     LOOP        L$74 
0675    89 C2                     MOV         DX,AX 
0677    8B 9C 14 12               MOV         BX,word ptr 0x1214[SI] 
067B    80 E7 03                  AND         BH,0x03 
067E    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0681    D1 E0                     SHL         AX,0x01 
0683    89 F3                     MOV         BX,SI 
0685    01 C3                     ADD         BX,AX 
0687    8B 87 0E 0E               MOV         AX,word ptr 0xe0e[BX] 
068B    2B 46 F6                  SUB         AX,word ptr -0xa[BP] 
068E    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0691    29 FB                     SUB         BX,DI 
0693    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0696    39 D8                     CMP         AX,BX 
0698    73 03                     JAE         L$75 
069A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
069D                          L$75:
069D    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
06A1    75 06                     JNE         L$76 
06A3    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
06A7    74 3D                     JE          L$78 
06A9                          L$76:
06A9    89 D0                     MOV         AX,DX 
06AB    BA 07 00                  MOV         DX,0x0007 
06AE    F7 EA                     IMUL        DX 
06B0    8D 54 0E                  LEA         DX,0xe[SI] 
06B3    01 D0                     ADD         AX,DX 
06B5    BA 6B 01                  MOV         DX,0x016b 
06B8    52                        PUSH        DX 
06B9    BB CB 00                  MOV         BX,offset L$260 
06BC    B9 00 00                  MOV         CX,Jpeg_DATA2 
06BF    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
06C2    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
06C7    85 D2                     TEST        DX,DX 
06C9    75 04                     JNE         L$77 
06CB    85 C0                     TEST        AX,AX 
06CD    74 29                     JE          L$79 
06CF                          L$77:
06CF    FF 76 FC                  PUSH        word ptr -0x4[BP] 
06D2    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
06D5    01 C3                     ADD         BX,AX 
06D7    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
06DA    01 F8                     ADD         AX,DI 
06DC    89 D1                     MOV         CX,DX 
06DE    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
06E1    9A 00 00 00 00            CALL        memcpy_ 
06E6                          L$78:
06E6    31 C0                     XOR         AX,AX 
06E8    C5 56 FC                  LDS         DX,dword ptr -0x4[BP] 
06EB    01 94 14 12               ADD         word ptr 0x1214[SI],DX 
06EF    11 84 16 12               ADC         word ptr 0x1216[SI],AX 
06F3    01 D7                     ADD         DI,DX 
06F5    E9 61 FF                  JMP         L$72 
06F8                          L$79:
06F8    89 F8                     MOV         AX,DI 
06FA    E9 BD FB                  JMP         L$22 

Routine Size: 240 bytes,    Routine Base: Jpeg_TEXT + 060D

06FD                          bool far JpegDecoder::TryPrepare():
06FD    53                        PUSH        BX 
06FE    51                        PUSH        CX 
06FF    56                        PUSH        SI 
0700    57                        PUSH        DI 
0701    55                        PUSH        BP 
0702    89 E5                     MOV         BP,SP 
0704    83 EC 76                  SUB         SP,0x0076 
0707    89 C6                     MOV         SI,AX 
0709    89 D7                     MOV         DI,DX 
070B    B9 76 00                  MOV         CX,0x0076 
070E    31 DB                     XOR         BX,BX 
0710    8C D2                     MOV         DX,SS 
0712    8D 46 8A                  LEA         AX,-0x76[BP] 
0715    9A 00 00 00 00            CALL        memset_ 
071A    8E DF                     MOV         DS,DI 
071C    C7 84 14 12 00 00         MOV         word ptr 0x1214[SI],0x0000 
0722    C7 84 16 12 00 00         MOV         word ptr 0x1216[SI],0x0000 
0728    57                        PUSH        DI 
0729    56                        PUSH        SI 
072A    B8 00 10                  MOV         AX,0x1000 
072D    50                        PUSH        AX 
072E    8D 84 2A 1A               LEA         AX,0x1a2a[SI] 
0732    57                        PUSH        DI 
0733    50                        PUSH        AX 
0734    BB 00 00                  MOV         BX,offset int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ) 
0737    B9 00 00                  MOV         CX,seg int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ) 
073A    8C D2                     MOV         DX,SS 
073C    8D 46 8A                  LEA         AX,-0x76[BP] 
073F    9A 00 00 00 00            CALL        jd_prepare_ 
0744    88 C4                     MOV         AH,AL 
0746    84 C0                     TEST        AL,AL 
0748    74 27                     JE          L$83 
074A    8E DF                     MOV         DS,DI 
074C    80 BC 19 12 00            CMP         byte ptr 0x1219[SI],0x00 
0751    75 0C                     JNE         L$80 
0753    3C 03                     CMP         AL,0x03 
0755    74 08                     JE          L$80 
0757    3C 04                     CMP         AL,0x04 
0759    74 04                     JE          L$80 
075B    3C 05                     CMP         AL,0x05 
075D    75 0D                     JNE         L$82 
075F                          L$80:
075F    88 E0                     MOV         AL,AH 
0761    98                        CBW         
0762    89 C3                     MOV         BX,AX 
0764                          L$81:
0764    89 F0                     MOV         AX,SI 
0766    89 FA                     MOV         DX,DI 
0768    0E                        PUSH        CS 
0769    E8 00 00                  CALL        void far JpegDecoder::SetError( __anonymous_enum ) 
076C                          L$82:
076C    30 C0                     XOR         AL,AL 
076E    E9 94 FE                  JMP         L$66 
0771                          L$83:
0771    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
0774    8E DF                     MOV         DS,DI 
0776    89 84 1E 12               MOV         word ptr 0x121e[SI],AX 
077A    8B 46 A8                  MOV         AX,word ptr -0x58[BP] 
077D    89 84 20 12               MOV         word ptr 0x1220[SI],AX 
0781    89 C1                     MOV         CX,AX 
0783    8B 9C 1E 12               MOV         BX,word ptr 0x121e[SI] 
0787    89 F0                     MOV         AX,SI 
0789    89 FA                     MOV         DX,DI 
078B    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( int, int ) 
0790    8E DF                     MOV         DS,DI 
0792    C6 84 1A 12 01            MOV         byte ptr 0x121a[SI],0x01 
0797    80 7C 09 00               CMP         byte ptr 0x9[SI],0x00 
079B    74 07                     JE          L$84 
079D    C6 44 08 02               MOV         byte ptr 0x8[SI],0x02 
07A1    E9 3C FE                  JMP         L$62 
07A4                          L$84:
07A4    89 F0                     MOV         AX,SI 
07A6    89 FA                     MOV         DX,DI 
07A8    0E                        PUSH        CS 
07A9    E8 00 00                  CALL        bool far JpegDecoder::AllocateOutputImage() 
07AC    84 C0                     TEST        AL,AL 
07AE    74 03                     JE          L$85 
07B0    E9 2D FE                  JMP         L$62 
07B3                          L$85:
07B3    BB 03 00                  MOV         BX,0x0003 
07B6    EB AC                     JMP         L$81 

Routine Size: 187 bytes,    Routine Base: Jpeg_TEXT + 06FD

07B8                          bool far JpegDecoder::AllocateOutputImage():
07B8    53                        PUSH        BX 
07B9    51                        PUSH        CX 
07BA    56                        PUSH        SI 
07BB    57                        PUSH        DI 
07BC    55                        PUSH        BP 
07BD    89 E5                     MOV         BP,SP 
07BF    83 EC 20                  SUB         SP,0x0020 
07C2    50                        PUSH        AX 
07C3    52                        PUSH        DX 
07C4    8E DA                     MOV         DS,DX 
07C6    89 C3                     MOV         BX,AX 
07C8    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
07CB    89 C6                     MOV         SI,AX 
07CD    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
07D0    83 3F 00                  CMP         word ptr [BX],0x0000 
07D3    74 06                     JE          L$86 
07D5    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
07D9    75 05                     JNE         L$87 
07DB                          L$86:
07DB    30 C0                     XOR         AL,AL 
07DD    E9 25 FE                  JMP         L$66 
07E0                          L$87:
07E0    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
07E4    75 0B                     JNE         L$88 
07E6    8B 07                     MOV         AX,word ptr [BX] 
07E8    05 07 00                  ADD         AX,0x0007 
07EB    B1 03                     MOV         CL,0x03 
07ED    D3 E8                     SHR         AX,CL 
07EF    EB 02                     JMP         L$89 
07F1                          L$88:
07F1    8B 07                     MOV         AX,word ptr [BX] 
07F3                          L$89:
07F3    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
07F6    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
07F9    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
07FC    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
07FF    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0802    89 47 04                  MOV         word ptr 0x4[BX],AX 
0805    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0808    89 F3                     MOV         BX,SI 
080A    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
080D    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0810    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0813    31 D2                     XOR         DX,DX 
0815    BB 07 00                  MOV         BX,0x0007 
0818    31 C9                     XOR         CX,CX 
081A    9A 00 00 00 00            CALL        __U4M 
081F    85 D2                     TEST        DX,DX 
0821    75 B8                     JNE         L$86 
0823    89 C3                     MOV         BX,AX 
0825    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0828    8C D2                     MOV         DX,SS 
082A    8D 76 E0                  LEA         SI,-0x20[BP] 
082D    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
0832    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0835    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0838    8B 7D 04                  MOV         DI,word ptr 0x4[DI] 
083B    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
083E    8E 47 06                  MOV         ES,word ptr 0x6[BX] 
0841    8D 7D 08                  LEA         DI,0x8[DI] 
0844    16                        PUSH        SS 
0845    1F                        POP         DS 
0846    8D 76 E0                  LEA         SI,-0x20[BP] 
0849    A5                        MOVSW       
084A    A5                        MOVSW       
084B    A5                        MOVSW       
084C    A4                        MOVSB       
084D    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0850    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
0853    89 C3                     MOV         BX,AX 
0855    83 C3 08                  ADD         BX,0x0008 
0858    8A 07                     MOV         AL,byte ptr [BX] 
085A    84 C0                     TEST        AL,AL 
085C    77 03                     JA          L$91 
085E                          L$90:
085E    E9 7A FF                  JMP         L$86 
0861                          L$91:
0861    3C 04                     CMP         AL,0x04 
0863    77 F9                     JA          L$90 
0865    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0868    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
086B    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
086E    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0871    05 08 00                  ADD         AX,0x0008 
0874    BB BD 01                  MOV         BX,0x01bd 
0877    53                        PUSH        BX 
0878    BB 2E 01                  MOV         BX,offset L$261 
087B    B9 00 00                  MOV         CX,Jpeg_DATA2 
087E    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0883    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0886    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0889    31 C9                     XOR         CX,CX 
088B    EB 01                     JMP         L$93 
088D                          L$92:
088D    41                        INC         CX 
088E                          L$93:
088E    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0891    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0894    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0897    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
089A    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
089D    3B 4F 02                  CMP         CX,word ptr 0x2[BX] 
08A0    73 4E                     JAE         L$95 
08A2    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
08A5    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
08A8    8C D2                     MOV         DX,SS 
08AA    8D 76 E8                  LEA         SI,-0x18[BP] 
08AD    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
08B2    89 C8                     MOV         AX,CX 
08B4    BA 07 00                  MOV         DX,0x0007 
08B7    F7 EA                     IMUL        DX 
08B9    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
08BC    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
08BF    01 C3                     ADD         BX,AX 
08C1    8E C2                     MOV         ES,DX 
08C3    89 DF                     MOV         DI,BX 
08C5    16                        PUSH        SS 
08C6    1F                        POP         DS 
08C7    8D 76 E8                  LEA         SI,-0x18[BP] 
08CA    A5                        MOVSW       
08CB    A5                        MOVSW       
08CC    A5                        MOVSW       
08CD    A4                        MOVSB       
08CE    8E DA                     MOV         DS,DX 
08D0    8A 07                     MOV         AL,byte ptr [BX] 
08D2    84 C0                     TEST        AL,AL 
08D4    76 04                     JBE         L$94 
08D6    3C 04                     CMP         AL,0x04 
08D8    76 B3                     JBE         L$92 
08DA                          L$94:
08DA    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
08DD    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
08E0    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
08E3    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
08E6    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
08E9    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
08ED    E9 EB FE                  JMP         L$86 
08F0                          L$95:
08F0    8D 47 08                  LEA         AX,0x8[BX] 
08F3    8C DA                     MOV         DX,DS 
08F5    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
08FA    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
08FF    EB 1D                     JMP         L$99 
0901                          L$96:
0901    31 C0                     XOR         AX,AX 
0903                          L$97:
0903    89 D1                     MOV         CX,DX 
0905    89 C3                     MOV         BX,AX 
0907    89 F0                     MOV         AX,SI 
0909    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
090C    9A 00 00 00 00            CALL        memset_ 
0911    8C D2                     MOV         DX,SS 
0913    8D 46 F0                  LEA         AX,-0x10[BP] 
0916    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
091B                          L$98:
091B    FF 46 FE                  INC         word ptr -0x2[BP] 
091E                          L$99:
091E    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0921    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0924    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0927    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
092A    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
092D    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0930    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0933    72 03                     JB          L$100 
0935    E9 A8 FC                  JMP         L$62 
0938                          L$100:
0938    8D 47 08                  LEA         AX,0x8[BX] 
093B    BA CB 01                  MOV         DX,0x01cb 
093E    52                        PUSH        DX 
093F    BB 47 01                  MOV         BX,offset L$262 
0942    B9 00 00                  MOV         CX,Jpeg_DATA2 
0945    8C DA                     MOV         DX,DS 
0947    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
094C    89 C1                     MOV         CX,AX 
094E    8E DA                     MOV         DS,DX 
0950    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0953    BA 07 00                  MOV         DX,0x0007 
0956    F7 EA                     IMUL        DX 
0958    89 C6                     MOV         SI,AX 
095A    01 CE                     ADD         SI,CX 
095C    16                        PUSH        SS 
095D    07                        POP         ES 
095E    8D 7E F0                  LEA         DI,-0x10[BP] 
0961    A5                        MOVSW       
0962    A5                        MOVSW       
0963    A5                        MOVSW       
0964    A4                        MOVSB       
0965    B8 CD 01                  MOV         AX,0x01cd 
0968    50                        PUSH        AX 
0969    BB 60 01                  MOV         BX,offset L$263 
096C    B9 00 00                  MOV         CX,Jpeg_DATA2 
096F    8C D2                     MOV         DX,SS 
0971    8D 46 F0                  LEA         AX,-0x10[BP] 
0974    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0979    89 C6                     MOV         SI,AX 
097B    89 56 F8                  MOV         word ptr -0x8[BP],DX 
097E    85 D2                     TEST        DX,DX 
0980    75 04                     JNE         L$101 
0982    85 C0                     TEST        AX,AX 
0984    74 95                     JE          L$98 
0986                          L$101:
0986    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0989    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
098C    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
098F    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0992    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
0995    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0998    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
099C    74 03                     JE          L$102 
099E    E9 60 FF                  JMP         L$96 
09A1                          L$102:
09A1    B8 FF 00                  MOV         AX,0x00ff 
09A4    E9 5C FF                  JMP         L$97 

Routine Size: 495 bytes,    Routine Base: Jpeg_TEXT + 07B8

09A7                          bool far JpegDecoder::DecodeImage():
09A7    53                        PUSH        BX 
09A8    51                        PUSH        CX 
09A9    56                        PUSH        SI 
09AA    57                        PUSH        DI 
09AB    55                        PUSH        BP 
09AC    89 E5                     MOV         BP,SP 
09AE    81 EC 84 00               SUB         SP,0x0084 
09B2    81 ED 80 00               SUB         BP,0x0080 
09B6    89 C6                     MOV         SI,AX 
09B8    89 56 72                  MOV         word ptr 0x72[BP],DX 
09BB    9A 00 00 00 00            CALL        clock_ 
09C0    89 46 76                  MOV         word ptr 0x76[BP],AX 
09C3    89 D7                     MOV         DI,DX 
09C5    89 46 78                  MOV         word ptr 0x78[BP],AX 
09C8    89 56 7C                  MOV         word ptr 0x7c[BP],DX 
09CB    B9 76 00                  MOV         CX,0x0076 
09CE    31 DB                     XOR         BX,BX 
09D0    8C D2                     MOV         DX,SS 
09D2    8D 46 FC                  LEA         AX,-0x4[BP] 
09D5    9A 00 00 00 00            CALL        memset_ 
09DA    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
09DD    C7 84 14 12 00 00         MOV         word ptr 0x1214[SI],0x0000 
09E3    C7 84 16 12 00 00         MOV         word ptr 0x1216[SI],0x0000 
09E9    1E                        PUSH        DS 
09EA    56                        PUSH        SI 
09EB    B8 00 10                  MOV         AX,0x1000 
09EE    50                        PUSH        AX 
09EF    8D 84 2A 1A               LEA         AX,0x1a2a[SI] 
09F3    1E                        PUSH        DS 
09F4    50                        PUSH        AX 
09F5    BB 00 00                  MOV         BX,offset int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ) 
09F8    B9 00 00                  MOV         CX,seg int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ) 
09FB    8C D2                     MOV         DX,SS 
09FD    8D 46 FC                  LEA         AX,-0x4[BP] 
0A00    9A 00 00 00 00            CALL        jd_prepare_ 
0A05    88 C3                     MOV         BL,AL 
0A07    9A 00 00 00 00            CALL        clock_ 
0A0C    2B 46 76                  SUB         AX,word ptr 0x76[BP] 
0A0F    89 46 7A                  MOV         word ptr 0x7a[BP],AX 
0A12    19 FA                     SBB         DX,DI 
0A14    89 56 7E                  MOV         word ptr 0x7e[BP],DX 
0A17    84 DB                     TEST        BL,BL 
0A19    74 13                     JE          L$105 
0A1B    88 D8                     MOV         AL,BL 
0A1D                          L$103:
0A1D    98                        CBW         
0A1E    89 C3                     MOV         BX,AX 
0A20    89 F0                     MOV         AX,SI 
0A22    8B 56 72                  MOV         DX,word ptr 0x72[BP] 
0A25    0E                        PUSH        CS 
0A26    E8 00 00                  CALL        void far JpegDecoder::SetError( __anonymous_enum ) 
0A29                          L$104:
0A29    30 C0                     XOR         AL,AL 
0A2B    E9 ED 01                  JMP         L$118 
0A2E                          L$105:
0A2E    89 F0                     MOV         AX,SI 
0A30    8B 56 72                  MOV         DX,word ptr 0x72[BP] 
0A33    0E                        PUSH        CS 
0A34    E8 00 00                  CALL        char unsigned far JpegDecoder::ChooseScale() 
0A37    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0A3A    88 84 26 12               MOV         byte ptr 0x1226[SI],AL 
0A3E    30 E4                     XOR         AH,AH 
0A40    89 C2                     MOV         DX,AX 
0A42    8B 84 1E 12               MOV         AX,word ptr 0x121e[SI] 
0A46    88 D1                     MOV         CL,DL 
0A48    D3 E8                     SHR         AX,CL 
0A4A    89 84 22 12               MOV         word ptr 0x1222[SI],AX 
0A4E    8A 8C 26 12               MOV         CL,byte ptr 0x1226[SI] 
0A52    8B 84 20 12               MOV         AX,word ptr 0x1220[SI] 
0A56    D3 E8                     SHR         AX,CL 
0A58    89 84 24 12               MOV         word ptr 0x1224[SI],AX 
0A5C    83 BC 22 12 00            CMP         word ptr 0x1222[SI],0x0000 
0A61    75 06                     JNE         L$106 
0A63    C7 84 22 12 01 00         MOV         word ptr 0x1222[SI],0x0001 
0A69                          L$106:
0A69    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0A6C    83 BC 24 12 00            CMP         word ptr 0x1224[SI],0x0000 
0A71    75 06                     JNE         L$107 
0A73    C7 84 24 12 01 00         MOV         word ptr 0x1224[SI],0x0001 
0A79                          L$107:
0A79    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0A7C    C6 84 28 12 00            MOV         byte ptr 0x1228[SI],0x00 
0A81    89 F0                     MOV         AX,SI 
0A83    8C DA                     MOV         DX,DS 
0A85    0E                        PUSH        CS 
0A86    E8 00 00                  CALL        void far JpegDecoder::BuildXScaleBuffer() 
0A89    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0A8C    C6 84 27 12 03            MOV         byte ptr 0x1227[SI],0x03 
0A91    C6 46 08 00               MOV         byte ptr 0x8[BP],0x00 
0A95    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0A98    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0A9C    75 0E                     JNE         L$108 
0A9E    C6 46 08 02               MOV         byte ptr 0x8[BP],0x02 
0AA2    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0AA5    C6 84 27 12 01            MOV         byte ptr 0x1227[SI],0x01 
0AAA    EB 27                     JMP         L$110 
0AAC                          L$108:
0AAC    B1 04                     MOV         CL,0x04 
0AAE    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0AB2    D2 E8                     SHR         AL,CL 
0AB4    24 01                     AND         AL,0x01 
0AB6    74 1B                     JE          L$110 
0AB8    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0ABB    8A 84 26 12               MOV         AL,byte ptr 0x1226[SI] 
0ABF    84 C0                     TEST        AL,AL 
0AC1    74 04                     JE          L$109 
0AC3    3C 03                     CMP         AL,0x03 
0AC5    75 0C                     JNE         L$110 
0AC7                          L$109:
0AC7    B0 01                     MOV         AL,0x01 
0AC9    88 46 08                  MOV         byte ptr 0x8[BP],AL 
0ACC    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0ACF    88 84 27 12               MOV         byte ptr 0x1227[SI],AL 
0AD3                          L$110:
0AD3    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0AD6    8A 84 26 12               MOV         AL,byte ptr 0x1226[SI] 
0ADA    30 E4                     XOR         AH,AH 
0ADC    50                        PUSH        AX 
0ADD    BB 00 00                  MOV         BX,offset int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * ) 
0AE0    B9 00 00                  MOV         CX,seg int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * ) 
0AE3    8C D2                     MOV         DX,SS 
0AE5    8D 46 FC                  LEA         AX,-0x4[BP] 
0AE8    9A 00 00 00 00            CALL        jd_decomp_ 
0AED    88 C3                     MOV         BL,AL 
0AEF    88 C7                     MOV         BH,AL 
0AF1    9A 00 00 00 00            CALL        clock_ 
0AF6    2B 46 78                  SUB         AX,word ptr 0x78[BP] 
0AF9    1B 56 7C                  SBB         DX,word ptr 0x7c[BP] 
0AFC    89 C7                     MOV         DI,AX 
0AFE    2B 7E 7A                  SUB         DI,word ptr 0x7a[BP] 
0B01    89 D1                     MOV         CX,DX 
0B03    1B 4E 7E                  SBB         CX,word ptr 0x7e[BP] 
0B06    89 4E 74                  MOV         word ptr 0x74[BP],CX 
0B09    84 DB                     TEST        BL,BL 
0B0B    75 03                     JNE         L$111 
0B0D    E9 88 00                  JMP         L$116 
0B10                          L$111:
0B10    80 FB 01                  CMP         BL,0x01 
0B13    74 03                     JE          L$112 
0B15    E9 7B 00                  JMP         L$115 
0B18                          L$112:
0B18    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0B1B    80 BC 1C 12 00            CMP         byte ptr 0x121c[SI],0x00 
0B20    74 71                     JE          L$115 
0B22    C6 44 08 04               MOV         byte ptr 0x8[SI],0x04 
0B26    36 8A 1E 01 00            MOV         BL,byte ptr SS:AppConfig far App::config+0x1 
0B2B    D0 EB                     SHR         BL,0x01 
0B2D    D0 EB                     SHR         BL,0x01 
0B2F    20 FB                     AND         BL,BH 
0B31    75 03                     JNE         L$114 
0B33                          L$113:
0B33    E9 F3 FE                  JMP         L$104 
0B36                          L$114:
0B36    8A 5E 08                  MOV         BL,byte ptr 0x8[BP] 
0B39    30 FF                     XOR         BH,BH 
0B3B    53                        PUSH        BX 
0B3C    B1 04                     MOV         CL,0x04 
0B3E    36 8A 1E 01 00            MOV         BL,byte ptr SS:AppConfig far App::config+0x1 
0B43    D2 EB                     SHR         BL,CL 
0B45    80 E3 01                  AND         BL,0x01 
0B48    53                        PUSH        BX 
0B49    BB 01 00                  MOV         BX,0x0001 
0B4C    53                        PUSH        BX 
0B4D    30 DB                     XOR         BL,BL 
0B4F    53                        PUSH        BX 
0B50    52                        PUSH        DX 
0B51    50                        PUSH        AX 
0B52    89 F8                     MOV         AX,DI 
0B54    8B 56 74                  MOV         DX,word ptr 0x74[BP] 
0B57    52                        PUSH        DX 
0B58    50                        PUSH        AX 
0B59    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0B5C    FF 74 02                  PUSH        word ptr 0x2[SI] 
0B5F    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
0B63    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
0B67    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0B6A    FF 77 02                  PUSH        word ptr 0x2[BX] 
0B6D    FF 37                     PUSH        word ptr [BX] 
0B6F    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0B72    FF B4 20 12               PUSH        word ptr 0x1220[SI] 
0B76    FF B4 1E 12               PUSH        word ptr 0x121e[SI] 
0B7A    8A 84 26 12               MOV         AL,byte ptr 0x1226[SI] 
0B7E    30 E4                     XOR         AH,AH 
0B80    50                        PUSH        AX 
0B81    B8 00 00                  MOV         AX,Jpeg_DATA2 
0B84    50                        PUSH        AX 
0B85    B8 2E 02                  MOV         AX,offset L$264 
0B88    50                        PUSH        AX 
0B89    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0B8E    83 C4 24                  ADD         SP,0x0024 
0B91    EB A0                     JMP         L$113 
0B93                          L$115:
0B93    88 F8                     MOV         AL,BH 
0B95    E9 85 FE                  JMP         L$103 
0B98                          L$116:
0B98    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0B9B    C6 84 1B 12 01            MOV         byte ptr 0x121b[SI],0x01 
0BA0    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0BA3    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0BA6    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0BA9    89 5C 02                  MOV         word ptr 0x2[SI],BX 
0BAC    C6 44 08 02               MOV         byte ptr 0x8[SI],0x02 
0BB0    36 8A 1E 01 00            MOV         BL,byte ptr SS:AppConfig far App::config+0x1 
0BB5    D0 EB                     SHR         BL,0x01 
0BB7    D0 EB                     SHR         BL,0x01 
0BB9    80 E3 01                  AND         BL,0x01 
0BBC    74 5B                     JE          L$117 
0BBE    8A 5E 08                  MOV         BL,byte ptr 0x8[BP] 
0BC1    30 FF                     XOR         BH,BH 
0BC3    53                        PUSH        BX 
0BC4    B1 04                     MOV         CL,0x04 
0BC6    36 8A 1E 01 00            MOV         BL,byte ptr SS:AppConfig far App::config+0x1 
0BCB    D2 EB                     SHR         BL,CL 
0BCD    80 E3 01                  AND         BL,0x01 
0BD0    53                        PUSH        BX 
0BD1    BB 01 00                  MOV         BX,0x0001 
0BD4    53                        PUSH        BX 
0BD5    30 DB                     XOR         BL,BL 
0BD7    53                        PUSH        BX 
0BD8    52                        PUSH        DX 
0BD9    50                        PUSH        AX 
0BDA    89 F8                     MOV         AX,DI 
0BDC    8B 56 74                  MOV         DX,word ptr 0x74[BP] 
0BDF    52                        PUSH        DX 
0BE0    50                        PUSH        AX 
0BE1    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0BE4    FF 74 02                  PUSH        word ptr 0x2[SI] 
0BE7    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
0BEB    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
0BEF    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0BF2    FF 77 02                  PUSH        word ptr 0x2[BX] 
0BF5    FF 37                     PUSH        word ptr [BX] 
0BF7    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0BFA    FF B4 20 12               PUSH        word ptr 0x1220[SI] 
0BFE    FF B4 1E 12               PUSH        word ptr 0x121e[SI] 
0C02    8A 84 26 12               MOV         AL,byte ptr 0x1226[SI] 
0C06    30 E4                     XOR         AH,AH 
0C08    50                        PUSH        AX 
0C09    B8 00 00                  MOV         AX,Jpeg_DATA2 
0C0C    50                        PUSH        AX 
0C0D    B8 EE 02                  MOV         AX,offset L$265 
0C10    50                        PUSH        AX 
0C11    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0C16    83 C4 24                  ADD         SP,0x0024 
0C19                          L$117:
0C19    B0 01                     MOV         AL,0x01 
0C1B                          L$118:
0C1B    8D A6 80 00               LEA         SP,0x80[BP] 
0C1F    E9 E5 F9                  JMP         L$67 

Routine Size: 635 bytes,    Routine Base: Jpeg_TEXT + 09A7

0C22                          char unsigned far JpegDecoder::ChooseScale():
0C22    53                        PUSH        BX 
0C23    51                        PUSH        CX 
0C24    56                        PUSH        SI 
0C25    57                        PUSH        DI 
0C26    89 C3                     MOV         BX,AX 
0C28    8E DA                     MOV         DS,DX 
0C2A    30 E4                     XOR         AH,AH 
0C2C    B0 01                     MOV         AL,0x01 
0C2E    EB 06                     JMP         L$120 
0C30                          L$119:
0C30    FE C0                     INC         AL 
0C32    3C 03                     CMP         AL,0x03 
0C34    77 20                     JA          L$121 
0C36                          L$120:
0C36    88 C1                     MOV         CL,AL 
0C38    8B BF 1E 12               MOV         DI,word ptr 0x121e[BX] 
0C3C    D3 EF                     SHR         DI,CL 
0C3E    8B 97 20 12               MOV         DX,word ptr 0x1220[BX] 
0C42    D3 EA                     SHR         DX,CL 
0C44    C4 77 04                  LES         SI,dword ptr 0x4[BX] 
0C47    26 3B 3C                  CMP         DI,word ptr ES:[SI] 
0C4A    72 E4                     JB          L$119 
0C4C    26 3B 54 02               CMP         DX,word ptr ES:0x2[SI] 
0C50    72 DE                     JB          L$119 
0C52    88 C4                     MOV         AH,AL 
0C54    EB DA                     JMP         L$119 
0C56                          L$121:
0C56    88 E0                     MOV         AL,AH 
0C58    E9 AD F9                  JMP         L$68 

Routine Size: 57 bytes,    Routine Base: Jpeg_TEXT + 0C22

0C5B                          void far JpegDecoder::BuildXScaleBuffer():
0C5B    53                        PUSH        BX 
0C5C    51                        PUSH        CX 
0C5D    56                        PUSH        SI 
0C5E    57                        PUSH        DI 
0C5F    55                        PUSH        BP 
0C60    89 E5                     MOV         BP,SP 
0C62    50                        PUSH        AX 
0C63    89 C3                     MOV         BX,AX 
0C65    8E DA                     MOV         DS,DX 
0C67    C4 77 04                  LES         SI,dword ptr 0x4[BX] 
0C6A    26 81 3C 00 04            CMP         word ptr ES:[SI],0x0400 
0C6F    76 03                     JBE         L$123 
0C71                          L$122:
0C71    E9 91 F9                  JMP         L$66 
0C74                          L$123:
0C74    31 C9                     XOR         CX,CX 
0C76    31 C0                     XOR         AX,AX 
0C78    26 8B 34                  MOV         SI,word ptr ES:[SI] 
0C7B    8B 97 22 12               MOV         DX,word ptr 0x1222[BX] 
0C7F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0C82    31 D2                     XOR         DX,DX 
0C84    EB 01                     JMP         L$125 
0C86                          L$124:
0C86    42                        INC         DX 
0C87                          L$125:
0C87    39 F2                     CMP         DX,SI 
0C89    73 16                     JAE         L$127 
0C8B    89 D7                     MOV         DI,DX 
0C8D    D1 E7                     SHL         DI,0x01 
0C8F    01 DF                     ADD         DI,BX 
0C91    89 8D 2A 12               MOV         word ptr 0x122a[DI],CX 
0C95    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
0C98                          L$126:
0C98    39 F0                     CMP         AX,SI 
0C9A    72 EA                     JB          L$124 
0C9C    29 F0                     SUB         AX,SI 
0C9E    41                        INC         CX 
0C9F    EB F7                     JMP         L$126 
0CA1                          L$127:
0CA1    C6 87 28 12 01            MOV         byte ptr 0x1228[BX],0x01 
0CA6    EB C9                     JMP         L$122 

Routine Size: 77 bytes,    Routine Base: Jpeg_TEXT + 0C5B

0CA8                          void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * ):
0CA8    56                        PUSH        SI 
0CA9    57                        PUSH        DI 
0CAA    55                        PUSH        BP 
0CAB    89 E5                     MOV         BP,SP 
0CAD    83 EC 58                  SUB         SP,0x0058 
0CB0    50                        PUSH        AX 
0CB1    52                        PUSH        DX 
0CB2    89 DF                     MOV         DI,BX 
0CB4    8E D9                     MOV         DS,CX 
0CB6    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0CB9    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0CBD    26 2B 07                  SUB         AX,word ptr ES:[BX] 
0CC0    40                        INC         AX 
0CC1    8E C2                     MOV         ES,DX 
0CC3    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0CC6    26 8B 5F 04               MOV         BX,word ptr ES:0x4[BX] 
0CCA    8B 76 A6                  MOV         SI,word ptr -0x5a[BP] 
0CCD    26 8E 44 06               MOV         ES,word ptr ES:0x6[SI] 
0CD1    26 8B 17                  MOV         DX,word ptr ES:[BX] 
0CD4    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0CD7    26 8B 57 02               MOV         DX,word ptr ES:0x2[BX] 
0CDB    89 56 E8                  MOV         word ptr -0x18[BP],DX 
0CDE    26 8A 57 06               MOV         DL,byte ptr ES:0x6[BX] 
0CE2    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0CE5    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
0CEA    26 8B 57 0C               MOV         DX,word ptr ES:0xc[BX] 
0CEE    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0CF1    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
0CF5    89 56 C0                  MOV         word ptr -0x40[BP],DX 
0CF8    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0CFB    89 F3                     MOV         BX,SI 
0CFD    26 8A 97 27 12            MOV         DL,byte ptr ES:0x1227[BX] 
0D02    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
0D05    30 F6                     XOR         DH,DH 
0D07    F7 E2                     MUL         DX 
0D09    89 46 CE                  MOV         word ptr -0x32[BP],AX 
0D0C    89 7E B0                  MOV         word ptr -0x50[BP],DI 
0D0F    89 4E C8                  MOV         word ptr -0x38[BP],CX 
0D12    B1 04                     MOV         CL,0x04 
0D14    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0D18    D2 E8                     SHR         AL,CL 
0D1A    24 01                     AND         AL,0x01 
0D1C    74 02                     JE          L$128 
0D1E    B0 01                     MOV         AL,0x01 
0D20                          L$128:
0D20    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0D23    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0D26    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0D29    26 8B 87 22 12            MOV         AX,word ptr ES:0x1222[BX] 
0D2E    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
0D31    75 20                     JNE         L$129 
0D33    26 8B 87 24 12            MOV         AX,word ptr ES:0x1224[BX] 
0D38    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
0D3B    75 16                     JNE         L$129 
0D3D    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0D40    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0D43    89 FB                     MOV         BX,DI 
0D45    8C D9                     MOV         CX,DS 
0D47    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
0D4A    8C C2                     MOV         DX,ES 
0D4C    0E                        PUSH        CS 
0D4D    E8 00 00                  CALL        void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * ) 
0D50    E9 E7 07                  JMP         L$216 
0D53                          L$129:
0D53    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0D56    8B 07                     MOV         AX,word ptr [BX] 
0D58    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0D5B    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0D5E    8B B7 22 12               MOV         SI,word ptr 0x1222[BX] 
0D62    31 D2                     XOR         DX,DX 
0D64    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0D67    31 C9                     XOR         CX,CX 
0D69    9A 00 00 00 00            CALL        __U4M 
0D6E    31 FF                     XOR         DI,DI 
0D70    01 F0                     ADD         AX,SI 
0D72    11 FA                     ADC         DX,DI 
0D74    05 FF FF                  ADD         AX,0xffff 
0D77    83 D2 FF                  ADC         DX,0xffff 
0D7A    89 F3                     MOV         BX,SI 
0D7C    31 C9                     XOR         CX,CX 
0D7E    9A 00 00 00 00            CALL        __U4D 
0D83    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0D86    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0D89    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0D8C    31 D2                     XOR         DX,DX 
0D8E    05 01 00                  ADD         AX,0x0001 
0D91    11 FA                     ADC         DX,DI 
0D93    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0D96    31 C9                     XOR         CX,CX 
0D98    9A 00 00 00 00            CALL        __U4M 
0D9D    01 F0                     ADD         AX,SI 
0D9F    11 FA                     ADC         DX,DI 
0DA1    05 FF FF                  ADD         AX,0xffff 
0DA4    83 D2 FF                  ADC         DX,0xffff 
0DA7    89 F3                     MOV         BX,SI 
0DA9    31 C9                     XOR         CX,CX 
0DAB    9A 00 00 00 00            CALL        __U4D 
0DB0    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0DB3    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
0DB6    76 06                     JBE         L$130 
0DB8    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0DBB    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0DBE                          L$130:
0DBE    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0DC1    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0DC4    73 0B                     JAE         L$131 
0DC6    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0DC9    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0DCC    89 46 B2                  MOV         word ptr -0x4e[BP],AX 
0DCF    EB 06                     JMP         L$133 
0DD1                          L$131:
0DD1    E9 66 07                  JMP         L$216 
0DD4                          L$132:
0DD4    FF 46 B2                  INC         word ptr -0x4e[BP] 
0DD7                          L$133:
0DD7    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
0DDA    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0DDD    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0DE0    77 EF                     JA          L$131 
0DE2    C7 46 BA 00 00            MOV         word ptr -0x46[BP],0x0000 
0DE7    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0DEA    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0DED    8B B7 24 12               MOV         SI,word ptr 0x1224[BX] 
0DF1    31 D2                     XOR         DX,DX 
0DF3    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0DF6    31 C9                     XOR         CX,CX 
0DF8    9A 00 00 00 00            CALL        __U4M 
0DFD    31 FF                     XOR         DI,DI 
0DFF    01 F0                     ADD         AX,SI 
0E01    11 FA                     ADC         DX,DI 
0E03    05 FF FF                  ADD         AX,0xffff 
0E06    83 D2 FF                  ADC         DX,0xffff 
0E09    89 F3                     MOV         BX,SI 
0E0B    31 C9                     XOR         CX,CX 
0E0D    9A 00 00 00 00            CALL        __U4D 
0E12    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
0E15    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
0E18    05 01 00                  ADD         AX,0x0001 
0E1B    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
0E1E    11 FA                     ADC         DX,DI 
0E20    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0E23    31 C9                     XOR         CX,CX 
0E25    9A 00 00 00 00            CALL        __U4M 
0E2A    01 F0                     ADD         AX,SI 
0E2C    11 FA                     ADC         DX,DI 
0E2E    05 FF FF                  ADD         AX,0xffff 
0E31    83 D2 FF                  ADC         DX,0xffff 
0E34    89 F3                     MOV         BX,SI 
0E36    31 C9                     XOR         CX,CX 
0E38    9A 00 00 00 00            CALL        __U4D 
0E3D    89 C6                     MOV         SI,AX 
0E3F    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0E42    8B 46 B0                  MOV         AX,word ptr -0x50[BP] 
0E45    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0E48    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
0E4B    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0E4E    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0E51    01 46 B0                  ADD         word ptr -0x50[BP],AX 
0E54    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0E57    39 C6                     CMP         SI,AX 
0E59    76 03                     JBE         L$134 
0E5B    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0E5E                          L$134:
0E5E    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
0E61    89 46 C2                  MOV         word ptr -0x3e[BP],AX 
0E64    E9 63 00                  JMP         L$139 
0E67                          L$135:
0E67    40                        INC         AX 
0E68                          L$136:
0E68    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0E6B    73 3E                     JAE         L$137 
0E6D    89 C3                     MOV         BX,AX 
0E6F    D1 E3                     SHL         BX,0x01 
0E71    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0E74    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
0E77    26 8B 97 2A 12            MOV         DX,word ptr ES:0x122a[BX] 
0E7C    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0E7F    26 3B 17                  CMP         DX,word ptr ES:[BX] 
0E82    72 E3                     JB          L$135 
0E84    26 3B 57 02               CMP         DX,word ptr ES:0x2[BX] 
0E88    77 DD                     JA          L$135 
0E8A    26 2B 17                  SUB         DX,word ptr ES:[BX] 
0E8D    C4 5E EE                  LES         BX,dword ptr -0x12[BP] 
0E90    01 D3                     ADD         BX,DX 
0E92    26 8A 17                  MOV         DL,byte ptr ES:[BX] 
0E95    30 F6                     XOR         DH,DH 
0E97    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
0E9A    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
0E9D    01 D6                     ADD         SI,DX 
0E9F    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
0EA2    01 C3                     ADD         BX,AX 
0EA4    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
0EA7    88 17                     MOV         byte ptr [BX],DL 
0EA9    EB BC                     JMP         L$135 
0EAB                          L$137:
0EAB    8C D2                     MOV         DX,SS 
0EAD    8D 46 A8                  LEA         AX,-0x58[BP] 
0EB0    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
0EB5    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
0EB8    40                        INC         AX 
0EB9    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0EBC    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0EBF    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0EC2    76 03                     JBE         L$138 
0EC4    89 47 02                  MOV         word ptr 0x2[BX],AX 
0EC7                          L$138:
0EC7    FF 46 C2                  INC         word ptr -0x3e[BP] 
0ECA                          L$139:
0ECA    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
0ECD    3B 46 D8                  CMP         AX,word ptr -0x28[BP] 
0ED0    72 03                     JB          L$140 
0ED2    E9 FF FE                  JMP         L$132 
0ED5                          L$140:
0ED5    8E 5E A4                  MOV         DS,word ptr -0x5c[BP] 
0ED8    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0EDB    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0EDE    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0EE1    05 08 00                  ADD         AX,0x0008 
0EE4    BB 9A 02                  MOV         BX,0x029a 
0EE7    53                        PUSH        BX 
0EE8    BB 79 03                  MOV         BX,offset L$266 
0EEB    B9 00 00                  MOV         CX,Jpeg_DATA2 
0EEE    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0EF3    89 C1                     MOV         CX,AX 
0EF5    8E DA                     MOV         DS,DX 
0EF7    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
0EFA    BA 07 00                  MOV         DX,0x0007 
0EFD    F7 EA                     IMUL        DX 
0EFF    89 C6                     MOV         SI,AX 
0F01    01 CE                     ADD         SI,CX 
0F03    16                        PUSH        SS 
0F04    07                        POP         ES 
0F05    8D 7E A8                  LEA         DI,-0x58[BP] 
0F08    A5                        MOVSW       
0F09    A5                        MOVSW       
0F0A    A5                        MOVSW       
0F0B    A4                        MOVSB       
0F0C    B8 9C 02                  MOV         AX,0x029c 
0F0F    50                        PUSH        AX 
0F10    BB 92 03                  MOV         BX,offset L$267 
0F13    B9 00 00                  MOV         CX,Jpeg_DATA2 
0F16    8C D2                     MOV         DX,SS 
0F18    8D 46 A8                  LEA         AX,-0x58[BP] 
0F1B    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0F20    89 46 B6                  MOV         word ptr -0x4a[BP],AX 
0F23    8E DA                     MOV         DS,DX 
0F25    85 D2                     TEST        DX,DX 
0F27    75 04                     JNE         L$141 
0F29    85 C0                     TEST        AX,AX 
0F2B    74 9A                     JE          L$138 
0F2D                          L$141:
0F2D    80 7E FA 08               CMP         byte ptr -0x6[BP],0x08 
0F31    75 58                     JNE         L$143 
0F33    80 7E FC 01               CMP         byte ptr -0x4[BP],0x01 
0F37    75 55                     JNE         L$144 
0F39    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0F3C    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
0F3F    26 80 BF 28 12 00         CMP         byte ptr ES:0x1228[BX],0x00 
0F45    74 06                     JE          L$142 
0F47    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0F4A    E9 1B FF                  JMP         L$136 
0F4D                          L$142:
0F4D    26 8B 9F 22 12            MOV         BX,word ptr ES:0x1222[BX] 
0F52    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0F55    31 D2                     XOR         DX,DX 
0F57    31 C9                     XOR         CX,CX 
0F59    9A 00 00 00 00            CALL        __U4M 
0F5E    89 46 BC                  MOV         word ptr -0x44[BP],AX 
0F61    89 D7                     MOV         DI,DX 
0F63    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0F66    31 C9                     XOR         CX,CX 
0F68    9A 00 00 00 00            CALL        __U4D 
0F6D    89 C6                     MOV         SI,AX 
0F6F    31 D2                     XOR         DX,DX 
0F71    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0F74    31 C9                     XOR         CX,CX 
0F76    9A 00 00 00 00            CALL        __U4M 
0F7B    8B 5E BC                  MOV         BX,word ptr -0x44[BP] 
0F7E    29 C3                     SUB         BX,AX 
0F80    89 D8                     MOV         AX,BX 
0F82    89 F9                     MOV         CX,DI 
0F84    19 D1                     SBB         CX,DX 
0F86    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0F89    EB 06                     JMP         L$146 
0F8B                          L$143:
0F8B    E9 E5 03                  JMP         L$193 
0F8E                          L$144:
0F8E    EB 6A                     JMP         L$151 
0F90                          L$145:
0F90    43                        INC         BX 
0F91                          L$146:
0F91    3B 5E F4                  CMP         BX,word ptr -0xc[BP] 
0F94    72 03                     JB          L$147 
0F96    E9 12 FF                  JMP         L$137 
0F99                          L$147:
0F99    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
0F9C    26 3B 35                  CMP         SI,word ptr ES:[DI] 
0F9F    72 33                     JB          L$148 
0FA1    26 3B 75 02               CMP         SI,word ptr ES:0x2[DI] 
0FA5    77 2D                     JA          L$148 
0FA7    89 F2                     MOV         DX,SI 
0FA9    26 2B 15                  SUB         DX,word ptr ES:[DI] 
0FAC    C4 7E EE                  LES         DI,dword ptr -0x12[BP] 
0FAF    01 D7                     ADD         DI,DX 
0FB1    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0FB4    88 56 CA                  MOV         byte ptr -0x36[BP],DL 
0FB7    C6 46 CB 00               MOV         byte ptr -0x35[BP],0x00 
0FBB    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
0FBE    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
0FC1    03 7E CA                  ADD         DI,word ptr -0x36[BP] 
0FC4    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
0FC7    01 DA                     ADD         DX,BX 
0FC9    89 56 BA                  MOV         word ptr -0x46[BP],DX 
0FCC    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0FCF    8B 7E BA                  MOV         DI,word ptr -0x46[BP] 
0FD2    88 15                     MOV         byte ptr [DI],DL 
0FD4                          L$148:
0FD4    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
0FD7    8B 7E A6                  MOV         DI,word ptr -0x5a[BP] 
0FDA    26 8B 95 22 12            MOV         DX,word ptr ES:0x1222[DI] 
0FDF    31 FF                     XOR         DI,DI 
0FE1    01 D0                     ADD         AX,DX 
0FE3    11 F9                     ADC         CX,DI 
0FE5                          L$149:
0FE5    31 D2                     XOR         DX,DX 
0FE7    85 C9                     TEST        CX,CX 
0FE9    77 07                     JA          L$150 
0FEB    75 A3                     JNE         L$145 
0FED    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
0FF0    72 9E                     JB          L$145 
0FF2                          L$150:
0FF2    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
0FF5    19 D1                     SBB         CX,DX 
0FF7    46                        INC         SI 
0FF8    EB EB                     JMP         L$149 
0FFA                          L$151:
0FFA    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
0FFD    25 03 00                  AND         AX,0x0003 
1000    D1 E0                     SHL         AX,0x01 
1002    D1 E0                     SHL         AX,0x01 
1004    8C 56 DE                  MOV         word ptr -0x22[BP],SS 
1007    BA 00 00                  MOV         DX,offset char signed const far ImageDecoder::colourDitherMatrix[] 
100A    01 C2                     ADD         DX,AX 
100C    89 56 DA                  MOV         word ptr -0x26[BP],DX 
100F    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1012    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
1015    26 80 BF 28 12 00         CMP         byte ptr ES:0x1228[BX],0x00 
101B    74 0B                     JE          L$152 
101D    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1021    74 74                     JE          L$157 
1023    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
1026    EB 04                     JMP         L$154 
1028                          L$152:
1028    E9 41 01                  JMP         L$166 
102B                          L$153:
102B    46                        INC         SI 
102C                          L$154:
102C    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
102F    72 03                     JB          L$156 
1031                          L$155:
1031    E9 77 FE                  JMP         L$137 
1034                          L$156:
1034    89 F3                     MOV         BX,SI 
1036    D1 E3                     SHL         BX,0x01 
1038    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
103B    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
103E    26 8B 87 2A 12            MOV         AX,word ptr ES:0x122a[BX] 
1043    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
1046    26 3B 07                  CMP         AX,word ptr ES:[BX] 
1049    72 E0                     JB          L$153 
104B    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
104F    77 DA                     JA          L$153 
1051    26 2B 07                  SUB         AX,word ptr ES:[BX] 
1054    BA 03 00                  MOV         DX,0x0003 
1057    F7 E2                     MUL         DX 
1059    C4 5E EE                  LES         BX,dword ptr -0x12[BP] 
105C    01 C3                     ADD         BX,AX 
105E    26 8A 2F                  MOV         CH,byte ptr ES:[BX] 
1061    26 8A 47 01               MOV         AL,byte ptr ES:0x1[BX] 
1065    26 8A 5F 02               MOV         BL,byte ptr ES:0x2[BX] 
1069    24 E0                     AND         AL,0xe0 
106B    30 E4                     XOR         AH,AH 
106D    B1 03                     MOV         CL,0x03 
106F    89 C2                     MOV         DX,AX 
1071    D3 FA                     SAR         DX,CL 
1073    88 E8                     MOV         AL,CH 
1075    24 E0                     AND         AL,0xe0 
1077    09 C2                     OR          DX,AX 
1079    88 D8                     MOV         AL,BL 
107B    24 C0                     AND         AL,0xc0 
107D    B1 06                     MOV         CL,0x06 
107F    D3 F8                     SAR         AX,CL 
1081    09 D0                     OR          AX,DX 
1083    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
1086    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
1089    01 C3                     ADD         BX,AX 
108B    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
108E    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
1091    01 F3                     ADD         BX,SI 
1093    88 07                     MOV         byte ptr [BX],AL 
1095    EB 94                     JMP         L$153 
1097                          L$157:
1097    89 56 D0                  MOV         word ptr -0x30[BP],DX 
109A    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
109D    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
10A0    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
10A3    EB 01                     JMP         L$159 
10A5                          L$158:
10A5    46                        INC         SI 
10A6                          L$159:
10A6    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
10A9    73 86                     JAE         L$155 
10AB    89 F3                     MOV         BX,SI 
10AD    D1 E3                     SHL         BX,0x01 
10AF    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
10B2    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
10B5    26 8B 87 2A 12            MOV         AX,word ptr ES:0x122a[BX] 
10BA    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
10BD    26 3B 07                  CMP         AX,word ptr ES:[BX] 
10C0    72 E3                     JB          L$158 
10C2    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
10C6    77 DD                     JA          L$158 
10C8    26 2B 07                  SUB         AX,word ptr ES:[BX] 
10CB    BA 03 00                  MOV         DX,0x0003 
10CE    F7 E2                     MUL         DX 
10D0    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
10D3    89 56 BE                  MOV         word ptr -0x42[BP],DX 
10D6    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
10D9    01 C3                     ADD         BX,AX 
10DB    89 F0                     MOV         AX,SI 
10DD    30 E4                     XOR         AH,AH 
10DF    24 03                     AND         AL,0x03 
10E1    C4 7E D0                  LES         DI,dword ptr -0x30[BP] 
10E4    01 C7                     ADD         DI,AX 
10E6    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
10E9    98                        CBW         
10EA    89 C2                     MOV         DX,AX 
10EC    8E 46 BE                  MOV         ES,word ptr -0x42[BP] 
10EF    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
10F2    26 8A 4F 01               MOV         CL,byte ptr ES:0x1[BX] 
10F6    26 8A 5F 02               MOV         BL,byte ptr ES:0x2[BX] 
10FA    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
10FD    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
1100    30 E4                     XOR         AH,AH 
1102    01 D0                     ADD         AX,DX 
1104    30 ED                     XOR         CH,CH 
1106    01 D1                     ADD         CX,DX 
1108    88 5E CA                  MOV         byte ptr -0x36[BP],BL 
110B    C6 46 CB 00               MOV         byte ptr -0x35[BP],0x00 
110F    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
1112    01 D3                     ADD         BX,DX 
1114    85 C0                     TEST        AX,AX 
1116    7D 02                     JGE         L$160 
1118    31 C0                     XOR         AX,AX 
111A                          L$160:
111A    85 C9                     TEST        CX,CX 
111C    7D 02                     JGE         L$161 
111E    31 C9                     XOR         CX,CX 
1120                          L$161:
1120    85 DB                     TEST        BX,BX 
1122    7D 02                     JGE         L$162 
1124    31 DB                     XOR         BX,BX 
1126                          L$162:
1126    3D FF 00                  CMP         AX,0x00ff 
1129    7E 03                     JLE         L$163 
112B    B8 FF 00                  MOV         AX,0x00ff 
112E                          L$163:
112E    81 F9 FF 00               CMP         CX,0x00ff 
1132    7E 03                     JLE         L$164 
1134    B9 FF 00                  MOV         CX,0x00ff 
1137                          L$164:
1137    81 FB FF 00               CMP         BX,0x00ff 
113B    7E 03                     JLE         L$165 
113D    BB FF 00                  MOV         BX,0x00ff 
1140                          L$165:
1140    88 CA                     MOV         DL,CL 
1142    80 E2 E0                  AND         DL,0xe0 
1145    30 F6                     XOR         DH,DH 
1147    B1 03                     MOV         CL,0x03 
1149    D3 FA                     SAR         DX,CL 
114B    24 E0                     AND         AL,0xe0 
114D    30 E4                     XOR         AH,AH 
114F    09 C2                     OR          DX,AX 
1151    88 D8                     MOV         AL,BL 
1153    24 C0                     AND         AL,0xc0 
1155    B1 06                     MOV         CL,0x06 
1157    D3 F8                     SAR         AX,CL 
1159    09 D0                     OR          AX,DX 
115B    89 FB                     MOV         BX,DI 
115D    01 C3                     ADD         BX,AX 
115F    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
1162    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
1165    01 F3                     ADD         BX,SI 
1167    88 07                     MOV         byte ptr [BX],AL 
1169    E9 39 FF                  JMP         L$158 
116C                          L$166:
116C    26 8B 9F 22 12            MOV         BX,word ptr ES:0x1222[BX] 
1171    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1174    31 D2                     XOR         DX,DX 
1176    31 C9                     XOR         CX,CX 
1178    9A 00 00 00 00            CALL        __U4M 
117D    89 C7                     MOV         DI,AX 
117F    89 56 B4                  MOV         word ptr -0x4c[BP],DX 
1182    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1185    31 C9                     XOR         CX,CX 
1187    9A 00 00 00 00            CALL        __U4D 
118C    89 C6                     MOV         SI,AX 
118E    31 D2                     XOR         DX,DX 
1190    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1193    31 C9                     XOR         CX,CX 
1195    9A 00 00 00 00            CALL        __U4M 
119A    29 C7                     SUB         DI,AX 
119C    89 7E F2                  MOV         word ptr -0xe[BP],DI 
119F    8B 5E B4                  MOV         BX,word ptr -0x4c[BP] 
11A2    19 D3                     SBB         BX,DX 
11A4    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
11A8    74 08                     JE          L$167 
11AA    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
11AD    89 46 E0                  MOV         word ptr -0x20[BP],AX 
11B0    EB 06                     JMP         L$169 
11B2                          L$167:
11B2    E9 9B 00                  JMP         L$176 
11B5                          L$168:
11B5    FF 46 E0                  INC         word ptr -0x20[BP] 
11B8                          L$169:
11B8    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
11BB    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
11BE    72 03                     JB          L$170 
11C0    E9 E8 FC                  JMP         L$137 
11C3                          L$170:
11C3    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
11C6    26 3B 35                  CMP         SI,word ptr ES:[DI] 
11C9    72 55                     JB          L$171 
11CB    26 3B 75 02               CMP         SI,word ptr ES:0x2[DI] 
11CF    77 4F                     JA          L$171 
11D1    89 F0                     MOV         AX,SI 
11D3    26 2B 05                  SUB         AX,word ptr ES:[DI] 
11D6    BA 03 00                  MOV         DX,0x0003 
11D9    F7 E2                     MUL         DX 
11DB    C4 7E EE                  LES         DI,dword ptr -0x12[BP] 
11DE    01 C7                     ADD         DI,AX 
11E0    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
11E3    26 8A 45 01               MOV         AL,byte ptr ES:0x1[DI] 
11E7    26 8A 75 02               MOV         DH,byte ptr ES:0x2[DI] 
11EB    24 E0                     AND         AL,0xe0 
11ED    30 E4                     XOR         AH,AH 
11EF    B1 03                     MOV         CL,0x03 
11F1    D3 F8                     SAR         AX,CL 
11F3    89 C1                     MOV         CX,AX 
11F5    88 D0                     MOV         AL,DL 
11F7    24 E0                     AND         AL,0xe0 
11F9    30 E4                     XOR         AH,AH 
11FB    09 C8                     OR          AX,CX 
11FD    89 46 BA                  MOV         word ptr -0x46[BP],AX 
1200    88 F0                     MOV         AL,DH 
1202    24 C0                     AND         AL,0xc0 
1204    30 E4                     XOR         AH,AH 
1206    B1 06                     MOV         CL,0x06 
1208    D3 F8                     SAR         AX,CL 
120A    0B 46 BA                  OR          AX,word ptr -0x46[BP] 
120D    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
1210    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
1213    01 C7                     ADD         DI,AX 
1215    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1218    8B 7E B6                  MOV         DI,word ptr -0x4a[BP] 
121B    03 7E E0                  ADD         DI,word ptr -0x20[BP] 
121E    88 05                     MOV         byte ptr [DI],AL 
1220                          L$171:
1220    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1223    8B 7E A6                  MOV         DI,word ptr -0x5a[BP] 
1226    26 8B 85 22 12            MOV         AX,word ptr ES:0x1222[DI] 
122B    31 D2                     XOR         DX,DX 
122D    01 46 F2                  ADD         word ptr -0xe[BP],AX 
1230    11 D3                     ADC         BX,DX 
1232                          L$172:
1232    31 C0                     XOR         AX,AX 
1234    85 DB                     TEST        BX,BX 
1236    77 0D                     JA          L$175 
1238    74 03                     JE          L$174 
123A                          L$173:
123A    E9 78 FF                  JMP         L$168 
123D                          L$174:
123D    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1240    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
1243    72 F5                     JB          L$173 
1245                          L$175:
1245    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1248    29 56 F2                  SUB         word ptr -0xe[BP],DX 
124B    19 C3                     SBB         BX,AX 
124D    46                        INC         SI 
124E    EB E2                     JMP         L$172 
1250                          L$176:
1250    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1253    89 46 C6                  MOV         word ptr -0x3a[BP],AX 
1256    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1259    89 46 CC                  MOV         word ptr -0x34[BP],AX 
125C    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
125F    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1262    EB 03                     JMP         L$178 
1264                          L$177:
1264    FF 46 E4                  INC         word ptr -0x1c[BP] 
1267                          L$178:
1267    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
126A    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
126D    72 03                     JB          L$179 
126F    E9 39 FC                  JMP         L$137 
1272                          L$179:
1272    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
1275    26 3B 35                  CMP         SI,word ptr ES:[DI] 
1278    73 03                     JAE         L$181 
127A                          L$180:
127A    E9 C6 00                  JMP         L$188 
127D                          L$181:
127D    26 3B 75 02               CMP         SI,word ptr ES:0x2[DI] 
1281    77 F7                     JA          L$180 
1283    89 F0                     MOV         AX,SI 
1285    26 2B 05                  SUB         AX,word ptr ES:[DI] 
1288    BA 03 00                  MOV         DX,0x0003 
128B    F7 E2                     MUL         DX 
128D    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1290    89 56 B8                  MOV         word ptr -0x48[BP],DX 
1293    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1296    01 C2                     ADD         DX,AX 
1298    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
129B    30 E4                     XOR         AH,AH 
129D    24 03                     AND         AL,0x03 
129F    8E 46 CC                  MOV         ES,word ptr -0x34[BP] 
12A2    8B 7E C6                  MOV         DI,word ptr -0x3a[BP] 
12A5    01 C7                     ADD         DI,AX 
12A7    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
12AA    98                        CBW         
12AB    89 46 BA                  MOV         word ptr -0x46[BP],AX 
12AE    8E 46 B8                  MOV         ES,word ptr -0x48[BP] 
12B1    89 D7                     MOV         DI,DX 
12B3    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
12B6    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
12BA    26 8A 55 02               MOV         DL,byte ptr ES:0x2[DI] 
12BE    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
12C1    89 7E C4                  MOV         word ptr -0x3c[BP],DI 
12C4    8E 46 C0                  MOV         ES,word ptr -0x40[BP] 
12C7    30 E4                     XOR         AH,AH 
12C9    03 46 BA                  ADD         AX,word ptr -0x46[BP] 
12CC    30 ED                     XOR         CH,CH 
12CE    03 4E BA                  ADD         CX,word ptr -0x46[BP] 
12D1    88 56 CA                  MOV         byte ptr -0x36[BP],DL 
12D4    C6 46 CB 00               MOV         byte ptr -0x35[BP],0x00 
12D8    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
12DB    03 56 BA                  ADD         DX,word ptr -0x46[BP] 
12DE    85 C0                     TEST        AX,AX 
12E0    7D 02                     JGE         L$182 
12E2    31 C0                     XOR         AX,AX 
12E4                          L$182:
12E4    85 C9                     TEST        CX,CX 
12E6    7D 02                     JGE         L$183 
12E8    31 C9                     XOR         CX,CX 
12EA                          L$183:
12EA    85 D2                     TEST        DX,DX 
12EC    7D 02                     JGE         L$184 
12EE    31 D2                     XOR         DX,DX 
12F0                          L$184:
12F0    3D FF 00                  CMP         AX,0x00ff 
12F3    7E 03                     JLE         L$185 
12F5    B8 FF 00                  MOV         AX,0x00ff 
12F8                          L$185:
12F8    81 F9 FF 00               CMP         CX,0x00ff 
12FC    7E 03                     JLE         L$186 
12FE    B9 FF 00                  MOV         CX,0x00ff 
1301                          L$186:
1301    81 FA FF 00               CMP         DX,0x00ff 
1305    7E 03                     JLE         L$187 
1307    BA FF 00                  MOV         DX,0x00ff 
130A                          L$187:
130A    88 CC                     MOV         AH,CL 
130C    80 E4 E0                  AND         AH,0xe0 
130F    88 66 CA                  MOV         byte ptr -0x36[BP],AH 
1312    C6 46 CB 00               MOV         byte ptr -0x35[BP],0x00 
1316    B1 03                     MOV         CL,0x03 
1318    8B 7E CA                  MOV         DI,word ptr -0x36[BP] 
131B    D3 FF                     SAR         DI,CL 
131D    24 E0                     AND         AL,0xe0 
131F    30 E4                     XOR         AH,AH 
1321    09 F8                     OR          AX,DI 
1323    89 46 CA                  MOV         word ptr -0x36[BP],AX 
1326    88 D0                     MOV         AL,DL 
1328    24 C0                     AND         AL,0xc0 
132A    30 E4                     XOR         AH,AH 
132C    B1 06                     MOV         CL,0x06 
132E    D3 F8                     SAR         AX,CL 
1330    0B 46 CA                  OR          AX,word ptr -0x36[BP] 
1333    8B 7E C4                  MOV         DI,word ptr -0x3c[BP] 
1336    01 C7                     ADD         DI,AX 
1338    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
133B    8B 7E B6                  MOV         DI,word ptr -0x4a[BP] 
133E    03 7E E4                  ADD         DI,word ptr -0x1c[BP] 
1341    88 05                     MOV         byte ptr [DI],AL 
1343                          L$188:
1343    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1346    8B 7E A6                  MOV         DI,word ptr -0x5a[BP] 
1349    26 8B 85 22 12            MOV         AX,word ptr ES:0x1222[DI] 
134E    31 D2                     XOR         DX,DX 
1350    01 46 F2                  ADD         word ptr -0xe[BP],AX 
1353    11 D3                     ADC         BX,DX 
1355                          L$189:
1355    31 C0                     XOR         AX,AX 
1357    85 DB                     TEST        BX,BX 
1359    77 0D                     JA          L$192 
135B    74 03                     JE          L$191 
135D                          L$190:
135D    E9 04 FF                  JMP         L$177 
1360                          L$191:
1360    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1363    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
1366    72 F5                     JB          L$190 
1368                          L$192:
1368    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
136B    29 56 F2                  SUB         word ptr -0xe[BP],DX 
136E    19 C3                     SBB         BX,AX 
1370    46                        INC         SI 
1371    EB E2                     JMP         L$189 
1373                          L$193:
1373    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
1376    30 E4                     XOR         AH,AH 
1378    24 0F                     AND         AL,0x0f 
137A    B1 04                     MOV         CL,0x04 
137C    D3 E0                     SHL         AX,CL 
137E    8C 56 D6                  MOV         word ptr -0x2a[BP],SS 
1381    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
1384    01 C2                     ADD         DX,AX 
1386    89 56 DC                  MOV         word ptr -0x24[BP],DX 
1389    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
138C    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
138F    26 80 BF 28 12 00         CMP         byte ptr ES:0x1228[BX],0x00 
1395    74 05                     JE          L$194 
1397    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
139A    EB 5C                     JMP         L$199 
139C                          L$194:
139C    E9 9B 00                  JMP         L$203 
139F                          L$195:
139F    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
13A2    26 8A 77 01               MOV         DH,byte ptr ES:0x1[BX] 
13A6    26 8A 57 02               MOV         DL,byte ptr ES:0x2[BX] 
13AA    30 E4                     XOR         AH,AH 
13AC    89 C1                     MOV         CX,AX 
13AE    D1 E1                     SHL         CX,0x01 
13B0    88 F0                     MOV         AL,DH 
13B2    89 C3                     MOV         BX,AX 
13B4    D1 E3                     SHL         BX,0x01 
13B6    D1 E3                     SHL         BX,0x01 
13B8    01 CB                     ADD         BX,CX 
13BA    01 C3                     ADD         BX,AX 
13BC    88 D0                     MOV         AL,DL 
13BE    01 D8                     ADD         AX,BX 
13C0    B1 03                     MOV         CL,0x03 
13C2    D3 E8                     SHR         AX,CL 
13C4                          L$196:
13C4    89 F1                     MOV         CX,SI 
13C6    80 E1 07                  AND         CL,0x07 
13C9    BA 80 00                  MOV         DX,0x0080 
13CC    D3 FA                     SAR         DX,CL 
13CE    89 F3                     MOV         BX,SI 
13D0    83 E3 0F                  AND         BX,0x000f 
13D3    8E 46 D6                  MOV         ES,word ptr -0x2a[BP] 
13D6    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
13D9    01 DF                     ADD         DI,BX 
13DB    B1 03                     MOV         CL,0x03 
13DD    89 F3                     MOV         BX,SI 
13DF    D3 EB                     SHR         BX,CL 
13E1    89 D9                     MOV         CX,BX 
13E3    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
13E6    01 CB                     ADD         BX,CX 
13E8    26 3A 05                  CMP         AL,byte ptr ES:[DI] 
13EB    72 04                     JB          L$197 
13ED    08 17                     OR          byte ptr [BX],DL 
13EF    EB 06                     JMP         L$198 
13F1                          L$197:
13F1    88 D0                     MOV         AL,DL 
13F3    F6 D0                     NOT         AL 
13F5    20 07                     AND         byte ptr [BX],AL 
13F7                          L$198:
13F7    46                        INC         SI 
13F8                          L$199:
13F8    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
13FB    72 03                     JB          L$201 
13FD                          L$200:
13FD    E9 AB FA                  JMP         L$137 
1400                          L$201:
1400    89 F3                     MOV         BX,SI 
1402    D1 E3                     SHL         BX,0x01 
1404    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1407    03 5E A6                  ADD         BX,word ptr -0x5a[BP] 
140A    26 8B 87 2A 12            MOV         AX,word ptr ES:0x122a[BX] 
140F    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
1412    26 3B 07                  CMP         AX,word ptr ES:[BX] 
1415    72 E0                     JB          L$198 
1417    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
141B    77 DA                     JA          L$198 
141D    26 2B 07                  SUB         AX,word ptr ES:[BX] 
1420    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
1423    30 F6                     XOR         DH,DH 
1425    F7 E2                     MUL         DX 
1427    C4 5E EE                  LES         BX,dword ptr -0x12[BP] 
142A    01 C3                     ADD         BX,AX 
142C    80 7E FC 01               CMP         byte ptr -0x4[BP],0x01 
1430    74 03                     JE          L$202 
1432    E9 6A FF                  JMP         L$195 
1435                          L$202:
1435    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
1438    EB 8A                     JMP         L$196 
143A                          L$203:
143A    26 8B 9F 22 12            MOV         BX,word ptr ES:0x1222[BX] 
143F    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1442    31 D2                     XOR         DX,DX 
1444    31 C9                     XOR         CX,CX 
1446    9A 00 00 00 00            CALL        __U4M 
144B    89 C6                     MOV         SI,AX 
144D    89 D7                     MOV         DI,DX 
144F    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1452    31 C9                     XOR         CX,CX 
1454    9A 00 00 00 00            CALL        __U4D 
1459    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
145C    31 D2                     XOR         DX,DX 
145E    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1461    31 C9                     XOR         CX,CX 
1463    9A 00 00 00 00            CALL        __U4M 
1468    29 C6                     SUB         SI,AX 
146A    89 76 E2                  MOV         word ptr -0x1e[BP],SI 
146D    19 D7                     SBB         DI,DX 
146F    89 7E EC                  MOV         word ptr -0x14[BP],DI 
1472    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
1475    EB 01                     JMP         L$205 
1477                          L$204:
1477    46                        INC         SI 
1478                          L$205:
1478    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
147B    73 80                     JAE         L$200 
147D    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1480    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
1483    26 3B 07                  CMP         AX,word ptr ES:[BX] 
1486    72 20                     JB          L$206 
1488    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
148C    77 6E                     JA          L$209 
148E    26 2B 07                  SUB         AX,word ptr ES:[BX] 
1491    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
1494    30 F6                     XOR         DH,DH 
1496    F7 E2                     MUL         DX 
1498    C4 5E EE                  LES         BX,dword ptr -0x12[BP] 
149B    01 C3                     ADD         BX,AX 
149D    80 7E FC 01               CMP         byte ptr -0x4[BP],0x01 
14A1    75 07                     JNE         L$207 
14A3    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
14A6    EB 27                     JMP         L$208 
14A8                          L$206:
14A8    EB 5A                     JMP         L$211 
14AA                          L$207:
14AA    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
14AD    26 8A 77 01               MOV         DH,byte ptr ES:0x1[BX] 
14B1    26 8A 57 02               MOV         DL,byte ptr ES:0x2[BX] 
14B5    30 E4                     XOR         AH,AH 
14B7    89 C1                     MOV         CX,AX 
14B9    D1 E1                     SHL         CX,0x01 
14BB    88 F0                     MOV         AL,DH 
14BD    89 C3                     MOV         BX,AX 
14BF    D1 E3                     SHL         BX,0x01 
14C1    D1 E3                     SHL         BX,0x01 
14C3    01 CB                     ADD         BX,CX 
14C5    01 C3                     ADD         BX,AX 
14C7    88 D0                     MOV         AL,DL 
14C9    01 D8                     ADD         AX,BX 
14CB    B1 03                     MOV         CL,0x03 
14CD    D3 E8                     SHR         AX,CL 
14CF                          L$208:
14CF    89 F1                     MOV         CX,SI 
14D1    80 E1 07                  AND         CL,0x07 
14D4    BA 80 00                  MOV         DX,0x0080 
14D7    D3 FA                     SAR         DX,CL 
14D9    89 F3                     MOV         BX,SI 
14DB    30 FF                     XOR         BH,BH 
14DD    80 E3 0F                  AND         BL,0x0f 
14E0    8E 46 D6                  MOV         ES,word ptr -0x2a[BP] 
14E3    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
14E6    01 DF                     ADD         DI,BX 
14E8    B1 03                     MOV         CL,0x03 
14EA    89 F3                     MOV         BX,SI 
14EC    D3 EB                     SHR         BX,CL 
14EE    89 D9                     MOV         CX,BX 
14F0    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
14F3    01 CB                     ADD         BX,CX 
14F5    26 3A 05                  CMP         AL,byte ptr ES:[DI] 
14F8    72 04                     JB          L$210 
14FA    08 17                     OR          byte ptr [BX],DL 
14FC                          L$209:
14FC    EB 06                     JMP         L$211 
14FE                          L$210:
14FE    88 D0                     MOV         AL,DL 
1500    F6 D0                     NOT         AL 
1502    20 07                     AND         byte ptr [BX],AL 
1504                          L$211:
1504    8E 46 A4                  MOV         ES,word ptr -0x5c[BP] 
1507    8B 5E A6                  MOV         BX,word ptr -0x5a[BP] 
150A    26 8B 97 22 12            MOV         DX,word ptr ES:0x1222[BX] 
150F    31 C0                     XOR         AX,AX 
1511    01 56 E2                  ADD         word ptr -0x1e[BP],DX 
1514    11 46 EC                  ADC         word ptr -0x14[BP],AX 
1517                          L$212:
1517    31 C0                     XOR         AX,AX 
1519    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
151D    77 0D                     JA          L$215 
151F    74 03                     JE          L$214 
1521                          L$213:
1521    E9 53 FF                  JMP         L$204 
1524                          L$214:
1524    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
1527    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
152A    72 F5                     JB          L$213 
152C                          L$215:
152C    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
152F    29 56 E2                  SUB         word ptr -0x1e[BP],DX 
1532    19 46 EC                  SBB         word ptr -0x14[BP],AX 
1535    FF 46 E6                  INC         word ptr -0x1a[BP] 
1538    EB DD                     JMP         L$212 
153A                          L$216:
153A    89 EC                     MOV         SP,BP 
153C    E9 F6 ED                  JMP         L$29 

Routine Size: 2199 bytes,    Routine Base: Jpeg_TEXT + 0CA8

153F                          void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * ):
153F    56                        PUSH        SI 
1540    57                        PUSH        DI 
1541    55                        PUSH        BP 
1542    89 E5                     MOV         BP,SP 
1544    83 EC 3E                  SUB         SP,0x003e 
1547    50                        PUSH        AX 
1548    52                        PUSH        DX 
1549    89 DE                     MOV         SI,BX 
154B    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
154E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1551    2B 07                     SUB         AX,word ptr [BX] 
1553    40                        INC         AX 
1554    8E DA                     MOV         DS,DX 
1556    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
1559    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
155C    8B 7E C0                  MOV         DI,word ptr -0x40[BP] 
155F    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1562    8B 17                     MOV         DX,word ptr [BX] 
1564    89 56 D4                  MOV         word ptr -0x2c[BP],DX 
1567    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
156A    89 56 DE                  MOV         word ptr -0x22[BP],DX 
156D    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
1570    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
1574    89 56 EE                  MOV         word ptr -0x12[BP],DX 
1577    8A 57 06                  MOV         DL,byte ptr 0x6[BX] 
157A    88 56 F8                  MOV         byte ptr -0x8[BP],DL 
157D    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1582    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
1585    89 56 D0                  MOV         word ptr -0x30[BP],DX 
1588    8B 57 0E                  MOV         DX,word ptr 0xe[BX] 
158B    89 56 CA                  MOV         word ptr -0x36[BP],DX 
158E    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1591    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
1594    8A 97 27 12               MOV         DL,byte ptr 0x1227[BX] 
1598    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
159B    30 F6                     XOR         DH,DH 
159D    F7 E2                     MUL         DX 
159F    89 46 DA                  MOV         word ptr -0x26[BP],AX 
15A2    89 76 CC                  MOV         word ptr -0x34[BP],SI 
15A5    89 4E E6                  MOV         word ptr -0x1a[BP],CX 
15A8    B1 04                     MOV         CL,0x04 
15AA    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
15AE    D2 E8                     SHR         AL,CL 
15B0    24 01                     AND         AL,0x01 
15B2    74 02                     JE          L$217 
15B4    B0 01                     MOV         AL,0x01 
15B6                          L$217:
15B6    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
15B9    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
15BC    3B 46 D4                  CMP         AX,word ptr -0x2c[BP] 
15BF    72 07                     JB          L$218 
15C1    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
15C4    48                        DEC         AX 
15C5    89 46 EE                  MOV         word ptr -0x12[BP],AX 
15C8                          L$218:
15C8    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
15CB    8B 07                     MOV         AX,word ptr [BX] 
15CD    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
15D0    76 03                     JBE         L$220 
15D2                          L$219:
15D2    E9 65 FF                  JMP         L$216 
15D5                          L$220:
15D5    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
15D8    89 46 F0                  MOV         word ptr -0x10[BP],AX 
15DB    E9 3F 00                  JMP         L$225 
15DE                          L$221:
15DE    8A 17                     MOV         DL,byte ptr [BX] 
15E0    30 F6                     XOR         DH,DH 
15E2    43                        INC         BX 
15E3    8E 46 CA                  MOV         ES,word ptr -0x36[BP] 
15E6    8B 7E D0                  MOV         DI,word ptr -0x30[BP] 
15E9    01 D7                     ADD         DI,DX 
15EB    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
15EE    01 C6                     ADD         SI,AX 
15F0    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
15F3    8E C1                     MOV         ES,CX 
15F5    26 88 14                  MOV         byte ptr ES:[SI],DL 
15F8    40                        INC         AX 
15F9                          L$222:
15F9    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
15FC    76 E0                     JBE         L$221 
15FE                          L$223:
15FE    8C D2                     MOV         DX,SS 
1600    8D 46 C2                  LEA         AX,-0x3e[BP] 
1603    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
1608    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
160B    40                        INC         AX 
160C    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
160F    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
1612    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
1615    76 03                     JBE         L$224 
1617    89 47 02                  MOV         word ptr 0x2[BX],AX 
161A                          L$224:
161A    FF 46 F0                  INC         word ptr -0x10[BP] 
161D                          L$225:
161D    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1620    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
1623    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
1626    77 AA                     JA          L$219 
1628    3B 46 DE                  CMP         AX,word ptr -0x22[BP] 
162B    73 A5                     JAE         L$219 
162D    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
1630    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
1633    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1636    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
1639    05 08 00                  ADD         AX,0x0008 
163C    BB 6F 03                  MOV         BX,0x036f 
163F    53                        PUSH        BX 
1640    BB AB 03                  MOV         BX,offset L$268 
1643    B9 00 00                  MOV         CX,Jpeg_DATA2 
1646    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
164B    89 C1                     MOV         CX,AX 
164D    8E DA                     MOV         DS,DX 
164F    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1652    BA 07 00                  MOV         DX,0x0007 
1655    F7 EA                     IMUL        DX 
1657    89 C6                     MOV         SI,AX 
1659    01 CE                     ADD         SI,CX 
165B    16                        PUSH        SS 
165C    07                        POP         ES 
165D    8D 7E C2                  LEA         DI,-0x3e[BP] 
1660    A5                        MOVSW       
1661    A5                        MOVSW       
1662    A5                        MOVSW       
1663    A4                        MOVSB       
1664    B8 71 03                  MOV         AX,0x0371 
1667    50                        PUSH        AX 
1668    BB C4 03                  MOV         BX,offset L$269 
166B    B9 00 00                  MOV         CX,Jpeg_DATA2 
166E    8C D2                     MOV         DX,SS 
1670    8D 46 C2                  LEA         AX,-0x3e[BP] 
1673    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
1678    89 46 EA                  MOV         word ptr -0x16[BP],AX 
167B    89 56 CE                  MOV         word ptr -0x32[BP],DX 
167E    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
1681    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1684    8B 4E DA                  MOV         CX,word ptr -0x26[BP] 
1687    01 4E CC                  ADD         word ptr -0x34[BP],CX 
168A    85 D2                     TEST        DX,DX 
168C    75 04                     JNE         L$226 
168E    85 C0                     TEST        AX,AX 
1690    74 88                     JE          L$224 
1692                          L$226:
1692    80 7E F8 08               CMP         byte ptr -0x8[BP],0x08 
1696    75 6B                     JNE         L$230 
1698    80 7E FA 01               CMP         byte ptr -0x6[BP],0x01 
169C    75 0C                     JNE         L$227 
169E    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
16A1    26 8B 04                  MOV         AX,word ptr ES:[SI] 
16A4    8B 4E CE                  MOV         CX,word ptr -0x32[BP] 
16A7    E9 4F FF                  JMP         L$222 
16AA                          L$227:
16AA    80 7E F6 00               CMP         byte ptr -0xa[BP],0x00 
16AE    74 56                     JE          L$231 
16B0    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
16B3    26 8B 04                  MOV         AX,word ptr ES:[SI] 
16B6    EB 43                     JMP         L$229 
16B8                          L$228:
16B8    8A 2F                     MOV         CH,byte ptr [BX] 
16BA    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
16BD    8A 77 02                  MOV         DH,byte ptr 0x2[BX] 
16C0    88 76 FC                  MOV         byte ptr -0x4[BP],DH 
16C3    80 E2 E0                  AND         DL,0xe0 
16C6    30 F6                     XOR         DH,DH 
16C8    B1 03                     MOV         CL,0x03 
16CA    89 D6                     MOV         SI,DX 
16CC    D3 FE                     SAR         SI,CL 
16CE    88 EA                     MOV         DL,CH 
16D0    80 E2 E0                  AND         DL,0xe0 
16D3    09 D6                     OR          SI,DX 
16D5    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
16D8    80 E2 C0                  AND         DL,0xc0 
16DB    B1 06                     MOV         CL,0x06 
16DD    D3 FA                     SAR         DX,CL 
16DF    09 F2                     OR          DX,SI 
16E1    8E 46 CA                  MOV         ES,word ptr -0x36[BP] 
16E4    8B 76 D0                  MOV         SI,word ptr -0x30[BP] 
16E7    01 D6                     ADD         SI,DX 
16E9    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
16EC    8E 46 CE                  MOV         ES,word ptr -0x32[BP] 
16EF    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
16F2    01 C6                     ADD         SI,AX 
16F4    26 88 14                  MOV         byte ptr ES:[SI],DL 
16F7    83 C3 03                  ADD         BX,0x0003 
16FA    40                        INC         AX 
16FB                          L$229:
16FB    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
16FE    76 B8                     JBE         L$228 
1700    E9 FB FE                  JMP         L$223 
1703                          L$230:
1703    E9 EA 00                  JMP         L$242 
1706                          L$231:
1706    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1709    25 03 00                  AND         AX,0x0003 
170C    D1 E0                     SHL         AX,0x01 
170E    D1 E0                     SHL         AX,0x01 
1710    8C D7                     MOV         DI,SS 
1712    BA 00 00                  MOV         DX,offset char signed const far ImageDecoder::colourDitherMatrix[] 
1715    01 C2                     ADD         DX,AX 
1717    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
171A    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
171D    26 8B 14                  MOV         DX,word ptr ES:[SI] 
1720    EB 3B                     JMP         L$233 
1722                          L$232:
1722    24 E0                     AND         AL,0xe0 
1724    30 E4                     XOR         AH,AH 
1726    B1 03                     MOV         CL,0x03 
1728    D3 F8                     SAR         AX,CL 
172A    89 C1                     MOV         CX,AX 
172C    8A 46 D2                  MOV         AL,byte ptr -0x2e[BP] 
172F    24 E0                     AND         AL,0xe0 
1731    30 E4                     XOR         AH,AH 
1733    09 C8                     OR          AX,CX 
1735    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
1738    8A 46 EC                  MOV         AL,byte ptr -0x14[BP] 
173B    24 C0                     AND         AL,0xc0 
173D    30 E4                     XOR         AH,AH 
173F    B1 06                     MOV         CL,0x06 
1741    D3 F8                     SAR         AX,CL 
1743    0B 46 D6                  OR          AX,word ptr -0x2a[BP] 
1746    8B 76 E4                  MOV         SI,word ptr -0x1c[BP] 
1749    01 C6                     ADD         SI,AX 
174B    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
174E    8E 46 CE                  MOV         ES,word ptr -0x32[BP] 
1751    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
1754    01 D6                     ADD         SI,DX 
1756    26 88 04                  MOV         byte ptr ES:[SI],AL 
1759    83 C3 03                  ADD         BX,0x0003 
175C    42                        INC         DX 
175D                          L$233:
175D    3B 56 EE                  CMP         DX,word ptr -0x12[BP] 
1760    76 03                     JBE         L$234 
1762    E9 99 FE                  JMP         L$223 
1765                          L$234:
1765    89 D0                     MOV         AX,DX 
1767    30 F4                     XOR         AH,DH 
1769    24 03                     AND         AL,0x03 
176B    8E C7                     MOV         ES,DI 
176D    8B 76 E2                  MOV         SI,word ptr -0x1e[BP] 
1770    01 C6                     ADD         SI,AX 
1772    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1775    98                        CBW         
1776    89 C6                     MOV         SI,AX 
1778    8A 07                     MOV         AL,byte ptr [BX] 
177A    8A 67 01                  MOV         AH,byte ptr 0x1[BX] 
177D    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
1780    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
1783    88 66 F2                  MOV         byte ptr -0xe[BP],AH 
1786    8B 4E D0                  MOV         CX,word ptr -0x30[BP] 
1789    89 4E E4                  MOV         word ptr -0x1c[BP],CX 
178C    8E 46 CA                  MOV         ES,word ptr -0x36[BP] 
178F    30 E4                     XOR         AH,AH 
1791    01 F0                     ADD         AX,SI 
1793    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
1796    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1799    30 E4                     XOR         AH,AH 
179B    01 F0                     ADD         AX,SI 
179D    8A 4E F2                  MOV         CL,byte ptr -0xe[BP] 
17A0    88 4E D6                  MOV         byte ptr -0x2a[BP],CL 
17A3    C6 46 D7 00               MOV         byte ptr -0x29[BP],0x00 
17A7    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
17AA    01 F1                     ADD         CX,SI 
17AC    89 4E EC                  MOV         word ptr -0x14[BP],CX 
17AF    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
17B3    7D 05                     JGE         L$235 
17B5    C7 46 D2 00 00            MOV         word ptr -0x2e[BP],0x0000 
17BA                          L$235:
17BA    85 C0                     TEST        AX,AX 
17BC    7D 02                     JGE         L$236 
17BE    31 C0                     XOR         AX,AX 
17C0                          L$236:
17C0    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
17C4    7D 05                     JGE         L$237 
17C6    C7 46 EC 00 00            MOV         word ptr -0x14[BP],0x0000 
17CB                          L$237:
17CB    81 7E D2 FF 00            CMP         word ptr -0x2e[BP],0x00ff 
17D0    7E 05                     JLE         L$238 
17D2    C7 46 D2 FF 00            MOV         word ptr -0x2e[BP],0x00ff 
17D7                          L$238:
17D7    3D FF 00                  CMP         AX,0x00ff 
17DA    7E 03                     JLE         L$239 
17DC    B8 FF 00                  MOV         AX,0x00ff 
17DF                          L$239:
17DF    81 7E EC FF 00            CMP         word ptr -0x14[BP],0x00ff 
17E4    7F 03                     JG          L$241 
17E6                          L$240:
17E6    E9 39 FF                  JMP         L$232 
17E9                          L$241:
17E9    C7 46 EC FF 00            MOV         word ptr -0x14[BP],0x00ff 
17EE    EB F6                     JMP         L$240 
17F0                          L$242:
17F0    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
17F3    30 E4                     XOR         AH,AH 
17F5    24 0F                     AND         AL,0x0f 
17F7    B1 04                     MOV         CL,0x04 
17F9    D3 E0                     SHL         AX,CL 
17FB    8C 56 DC                  MOV         word ptr -0x24[BP],SS 
17FE    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
1801    01 C2                     ADD         DX,AX 
1803    89 56 D8                  MOV         word ptr -0x28[BP],DX 
1806    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
1809    26 8B 04                  MOV         AX,word ptr ES:[SI] 
180C    EB 6F                     JMP         L$247 
180E                          L$243:
180E    8A 17                     MOV         DL,byte ptr [BX] 
1810    8A 4F 01                  MOV         CL,byte ptr 0x1[BX] 
1813    8A 77 02                  MOV         DH,byte ptr 0x2[BX] 
1816    88 76 F4                  MOV         byte ptr -0xc[BP],DH 
1819    30 F6                     XOR         DH,DH 
181B    89 D6                     MOV         SI,DX 
181D    D1 E6                     SHL         SI,0x01 
181F    88 CA                     MOV         DL,CL 
1821    89 D1                     MOV         CX,DX 
1823    D1 E1                     SHL         CX,0x01 
1825    D1 E1                     SHL         CX,0x01 
1827    01 F1                     ADD         CX,SI 
1829    01 D1                     ADD         CX,DX 
182B    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
182E    01 CA                     ADD         DX,CX 
1830    B1 03                     MOV         CL,0x03 
1832    D3 EA                     SHR         DX,CL 
1834    88 D5                     MOV         CH,DL 
1836                          L$244:
1836    88 C1                     MOV         CL,AL 
1838    80 E1 07                  AND         CL,0x07 
183B    BA 80 00                  MOV         DX,0x0080 
183E    D3 FA                     SAR         DX,CL 
1840    89 C7                     MOV         DI,AX 
1842    83 E7 0F                  AND         DI,0x000f 
1845    8E 46 DC                  MOV         ES,word ptr -0x24[BP] 
1848    03 7E D8                  ADD         DI,word ptr -0x28[BP] 
184B    B1 03                     MOV         CL,0x03 
184D    89 C6                     MOV         SI,AX 
184F    D3 EE                     SHR         SI,CL 
1851    89 76 E0                  MOV         word ptr -0x20[BP],SI 
1854    8B 76 CE                  MOV         SI,word ptr -0x32[BP] 
1857    89 76 E8                  MOV         word ptr -0x18[BP],SI 
185A    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
185D    03 76 E0                  ADD         SI,word ptr -0x20[BP] 
1860    26 3A 2D                  CMP         CH,byte ptr ES:[DI] 
1863    72 08                     JB          L$245 
1865    8E 46 E8                  MOV         ES,word ptr -0x18[BP] 
1868    26 08 14                  OR          byte ptr ES:[SI],DL 
186B    EB 08                     JMP         L$246 
186D                          L$245:
186D    F6 D2                     NOT         DL 
186F    8E 46 E8                  MOV         ES,word ptr -0x18[BP] 
1872    26 20 14                  AND         byte ptr ES:[SI],DL 
1875                          L$246:
1875    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
1878    30 F6                     XOR         DH,DH 
187A    01 D3                     ADD         BX,DX 
187C    40                        INC         AX 
187D                          L$247:
187D    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1880    76 03                     JBE         L$248 
1882    E9 79 FD                  JMP         L$223 
1885                          L$248:
1885    80 7E FA 01               CMP         byte ptr -0x6[BP],0x01 
1889    75 83                     JNE         L$243 
188B    8A 2F                     MOV         CH,byte ptr [BX] 
188D    EB A7                     JMP         L$244 

Routine Size: 848 bytes,    Routine Base: Jpeg_TEXT + 153F

188F                          bool far JpegDecoder::CheckCancelRequested():
188F    53                        PUSH        BX 
1890    51                        PUSH        CX 
1891    56                        PUSH        SI 
1892    57                        PUSH        DI 
1893    89 C6                     MOV         SI,AX 
1895    89 D1                     MOV         CX,DX 
1897    36 8B 1E 00 00            MOV         BX,word ptr SS:InputDriver far * far Platform::input 
189C    36 8B 16 02 00            MOV         DX,word ptr SS:InputDriver far * far Platform::input+0x2 
18A1    85 D2                     TEST        DX,DX 
18A3    75 04                     JNE         L$249 
18A5    85 DB                     TEST        BX,BX 
18A7    74 17                     JE          L$250 
18A9                          L$249:
18A9    8E DA                     MOV         DS,DX 
18AB    C5 3F                     LDS         DI,dword ptr [BX] 
18AD    89 D8                     MOV         AX,BX 
18AF    FF 5D 2C                  CALL        dword ptr 0x2c[DI] 
18B2    3D 1B 00                  CMP         AX,0x001b 
18B5    75 09                     JNE         L$250 
18B7    8E D9                     MOV         DS,CX 
18B9    C6 84 1C 12 01            MOV         byte ptr 0x121c[SI],0x01 
18BE    EB 0D                     JMP         L$252 
18C0                          L$250:
18C0    8E D9                     MOV         DS,CX 
18C2    8A 84 1C 12               MOV         AL,byte ptr 0x121c[SI] 
18C6    84 C0                     TEST        AL,AL 
18C8    75 03                     JNE         L$252 
18CA                          L$251:
18CA    E9 3B ED                  JMP         L$68 
18CD                          L$252:
18CD    B0 01                     MOV         AL,0x01 
18CF    EB F9                     JMP         L$251 

Routine Size: 66 bytes,    Routine Base: Jpeg_TEXT + 188F

18D1                          void far JpegDecoder::SetError( __anonymous_enum ):
18D1    51                        PUSH        CX 
18D2    56                        PUSH        SI 
18D3    89 C6                     MOV         SI,AX 
18D5    89 D1                     MOV         CX,DX 
18D7    88 D8                     MOV         AL,BL 
18D9    36 8A 26 01 00            MOV         AH,byte ptr SS:AppConfig far App::config+0x1 
18DE    D0 EC                     SHR         AH,0x01 
18E0    D0 EC                     SHR         AH,0x01 
18E2    80 E4 01                  AND         AH,0x01 
18E5    74 31                     JE          L$253 
18E7    BA 00 10                  MOV         DX,0x1000 
18EA    52                        PUSH        DX 
18EB    BA 01 00                  MOV         DX,0x0001 
18EE    52                        PUSH        DX 
18EF    30 D2                     XOR         DL,DL 
18F1    52                        PUSH        DX 
18F2    8E D9                     MOV         DS,CX 
18F4    8A 94 19 12               MOV         DL,byte ptr 0x1219[SI] 
18F8    52                        PUSH        DX 
18F9    8A 94 1A 12               MOV         DL,byte ptr 0x121a[SI] 
18FD    52                        PUSH        DX 
18FE    FF B4 12 12               PUSH        word ptr 0x1212[SI] 
1902    FF B4 10 12               PUSH        word ptr 0x1210[SI] 
1906    98                        CBW         
1907    50                        PUSH        AX 
1908    B8 00 00                  MOV         AX,Jpeg_DATA2 
190B    50                        PUSH        AX 
190C    B8 1F 04                  MOV         AX,offset L$270 
190F    50                        PUSH        AX 
1910    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
1915    83 C4 14                  ADD         SP,0x0014 
1918                          L$253:
1918    8E D9                     MOV         DS,CX 
191A    C6 44 08 03               MOV         byte ptr 0x8[SI],0x03 
191E    5E                        POP         SI 
191F    59                        POP         CX 
1920    CB                        RETF        

Routine Size: 80 bytes,    Routine Base: Jpeg_TEXT + 18D1

1921                          int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned ):
1921    56                        PUSH        SI 
1922    55                        PUSH        BP 
1923    89 E5                     MOV         BP,SP 
1925    89 C6                     MOV         SI,AX 
1927    8E DA                     MOV         DS,DX 
1929    8B 44 72                  MOV         AX,word ptr 0x72[SI] 
192C    8B 54 74                  MOV         DX,word ptr 0x74[SI] 
192F    FF 76 08                  PUSH        word ptr 0x8[BP] 
1932    0E                        PUSH        CS 
1933    E8 00 00                  CALL        int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned ) 
1936    5D                        POP         BP 
1937    E9 84 E9                  JMP         L$24 

Routine Size: 25 bytes,    Routine Base: Jpeg_TEXT + 1921

193A                          int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * ):
193A    56                        PUSH        SI 
193B    57                        PUSH        DI 
193C    55                        PUSH        BP 
193D    89 E5                     MOV         BP,SP 
193F    89 C7                     MOV         DI,AX 
1941    8E DA                     MOV         DS,DX 
1943    8B 75 72                  MOV         SI,word ptr 0x72[DI] 
1946    8B 7D 74                  MOV         DI,word ptr 0x74[DI] 
1949    8E DF                     MOV         DS,DI 
194B    80 BC 1C 12 00            CMP         byte ptr 0x121c[SI],0x00 
1950    74 05                     JE          L$255 
1952                          L$254:
1952    31 C0                     XOR         AX,AX 
1954    E9 DE E9                  JMP         L$29 
1957                          L$255:
1957    FF 76 0C                  PUSH        word ptr 0xc[BP] 
195A    FF 76 0A                  PUSH        word ptr 0xa[BP] 
195D    89 F0                     MOV         AX,SI 
195F    89 FA                     MOV         DX,DI 
1961    0E                        PUSH        CS 
1962    E8 00 00                  CALL        void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * ) 
1965    8E DF                     MOV         DS,DI 
1967    F6 44 02 0F               TEST        byte ptr 0x2[SI],0x0f 
196B    75 0C                     JNE         L$256 
196D    89 F0                     MOV         AX,SI 
196F    89 FA                     MOV         DX,DI 
1971    0E                        PUSH        CS 
1972    E8 00 00                  CALL        bool far JpegDecoder::CheckCancelRequested() 
1975    84 C0                     TEST        AL,AL 
1977    75 D9                     JNE         L$254 
1979                          L$256:
1979    B8 01 00                  MOV         AX,0x0001 
197C    E9 B6 E9                  JMP         L$29 

Routine Size: 69 bytes,    Routine Base: Jpeg_TEXT + 193A

No disassembly errors

List of external references

SYMBOL
-------
__U4D			0D7F 0DAC 0E0E 0E39 0F69 1188 1455 
__U4M			081B 0D6A 0D99 0DF9 0E26 0F5A 0F77 1179 1196 1447 1464 
__wcpp_4_ctor_array__	0037 
AppConfig far App::config
			0AB0 0B29 0B41 0BB3 0BC9 0D16 15AC 18DC 
bool far IsJpegStartOfFrame( char unsigned )
			04F4 
bool far JpegDecoder::AllocateOutputImage()
			07AA 
bool far JpegDecoder::AppendInput( char unsigned far *, int unsigned )
			00D8 
bool far JpegDecoder::CheckCancelRequested()
			1973 
bool far JpegDecoder::DecodeImage()
			012D 
bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & )
			0394 03AB 03FC 043F 04C5 04DD 0543 0560 057D 0595 
bool far JpegDecoder::TryPrepare()
			010B 
bool far JpegDecoder::TryReadDimensions()
			00F9 
char signed const far ImageDecoder::colourDitherMatrix[]
			1008 1713 
char unsigned const far __typesig[]
			0029 002D 
char unsigned const far ImageDecoder::greyDitherMatrix[]
			1382 17FF 
char unsigned far JpegDecoder::ChooseScale()
			0A35 
clock_			09BC 0A08 0AF2 
InputDriver far * far Platform::input
			189A 189F 
int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * )
			0ADE 0AE1 
int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned )
			0735 0738 09F6 09F9 
int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned )
			1934 
jd_decomp_		0AE9 
jd_prepare_		0740 0A01 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			017D 0826 08A6 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			0185 082E 08AE 
memcpy_			0241 06E2 
memset_			0716 090D 09D6 
VideoDriver far * far Platform::video
			0CE8 1580 
void (far * const far __vftbl[])()
			0021 0026 
void (far * const far __vftbl[])()
			0097 009C 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			0227 031A 06C3 087F 0948 0975 0EEF 0F1C 1647 1674 
void far App::LogNetworkStats( char const far *, ... )
			0B8A 0C12 1911 
void far ImageDecoder::CalculateImageDimensions( int, int )
			05D0 078C 
void far JpegDecoder::BuildXScaleBuffer()
			0A87 
void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * )
			1963 
void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * )
			0D4E 
void far JpegDecoder::SetError( __anonymous_enum )
			00E7 03C7 0601 076A 0A27 
void far MemBlockHandle::Commit()
			024C 08F6 0917 0EB1 1604 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Jpeg_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle() SEGMENT ANY 'Jpeg_TEXT' 0000000A bytes
0000                          L$257:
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
0000    4A 50 45 47 20 69 6E 70 75 74 20 74 6F 6F 20 6C JPEG input too l
0010    61 72 67 65 3A 20 62 79 74 65 73 3D 25 6C 75 20 arge: bytes=%lu 
0020    63 68 75 6E 6B 73 3D 25 75 00 4A 50 45 47 20 69 chunks=%u.JPEG i
0030    6E 70 75 74 20 63 68 75 6E 6B 20 61 6C 6C 6F 63 nput chunk alloc
0040    20 66 61 69 6C 65 64 3A 20 63 68 75 6E 6B 3D 25  failed: chunk=%
0050    75 20 62 79 74 65 73 3D 25 6C 75 00             u bytes=%lu.
005C                          L$258:
005C    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
006C    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0075                          L$259:
0075    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0085    4A 70 65 67 2E 63 70 70 00 4A 50 45 47 20 64 69 Jpeg.cpp.JPEG di
0095    6D 65 6E 73 69 6F 6E 73 20 6F 6B 20 73 72 63 3D mensions ok src=
00A5    25 75 78 25 75 20 6F 75 74 3D 25 75 78 25 75 20 %ux%u out=%ux%u 
00B5    62 79 74 65 73 3D 25 6C 75 20 6D 61 72 6B 65 72 bytes=%lu marker
00C5    3D 25 30 32 78 00                               =%02x.
00CB                          L$260:
00CB    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
00DB    4A 70 65 67 2E 63 70 70 00 4A 50 45 47 20 70 72 Jpeg.cpp.JPEG pr
00EB    65 70 61 72 65 20 6F 6B 20 73 72 63 3D 25 75 78 epare ok src=%ux
00FB    25 75 20 6F 75 74 3D 25 75 78 25 75 20 62 79 74 %u out=%ux%u byt
010B    65 73 3D 25 6C 75 20 70 6F 6F 6C 3D 25 75 20 77 es=%lu pool=%u w
011B    6F 72 6B 3D 25 75 20 64 69 6D 73 4F 6E 6C 79 3D ork=%u dimsOnly=
012B    25 64 00                                        %d.
012E                          L$261:
012E    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
013E    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0147                          L$262:
0147    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0157    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0160                          L$263:
0160    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0170    4A 70 65 67 2E 63 70 70 00 4A 50 45 47 20 64 65 Jpeg.cpp.JPEG de
0180    63 6F 64 65 20 62 65 67 69 6E 20 73 63 61 6C 65 code begin scale
0190    3D 25 75 20 64 65 63 6F 6D 70 3D 25 75 78 25 75 =%u decomp=%ux%u
01A0    20 6F 75 74 3D 25 75 78 25 75 20 62 79 74 65 73  out=%ux%u bytes
01B0    3D 25 6C 75 20 66 61 73 74 3D 25 75 20 74 62 6C =%lu fast=%u tbl
01C0    63 6C 69 70 3D 25 75 20 70 61 6C 65 74 74 65 66 clip=%u palettef
01D0    61 73 74 3D 25 64 20 6F 75 74 66 6D 74 3D 25 75 ast=%d outfmt=%u
01E0    20 70 72 65 70 4D 73 3D 25 6C 64 00 4A 50 45 47  prepMs=%ld.JPEG
01F0    20 64 65 63 6F 64 65 20 63 61 6E 63 65 6C 6C 65  decode cancelle
0200    64 20 6C 69 6E 65 73 3D 25 75 20 62 79 74 65 73 d lines=%u bytes
0210    3D 25 6C 75 20 64 65 63 6F 64 65 4D 73 3D 25 6C =%lu decodeMs=%l
0220    64 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 00       d totalMs=%ld.
022E                          L$264:
022E    6A 70 65 67 2D 64 65 63 6F 64 65 20 72 65 73 75 jpeg-decode resu
023E    6C 74 3D 63 61 6E 63 65 6C 20 73 63 61 6C 65 3D lt=cancel scale=
024E    25 75 20 73 72 63 3D 25 75 78 25 75 20 6F 75 74 %u src=%ux%u out
025E    3D 25 75 78 25 75 20 62 79 74 65 73 3D 25 6C 75 =%ux%u bytes=%lu
026E    20 6C 69 6E 65 73 3D 25 75 20 64 65 63 6F 64 65  lines=%u decode
027E    4D 73 3D 25 6C 64 20 74 6F 74 61 6C 4D 73 3D 25 Ms=%ld totalMs=%
028E    6C 64 20 66 61 73 74 3D 25 75 20 74 62 6C 63 6C ld fast=%u tblcl
029E    69 70 3D 25 75 20 70 61 6C 65 74 74 65 66 61 73 ip=%u palettefas
02AE    74 3D 25 64 20 6F 75 74 66 6D 74 3D 25 75 00 4A t=%d outfmt=%u.J
02BE    50 45 47 20 64 65 63 6F 64 65 20 6F 6B 20 6C 69 PEG decode ok li
02CE    6E 65 73 3D 25 75 20 64 65 63 6F 64 65 4D 73 3D nes=%u decodeMs=
02DE    25 6C 64 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 00 %ld totalMs=%ld.
02EE                          L$265:
02EE    6A 70 65 67 2D 64 65 63 6F 64 65 20 72 65 73 75 jpeg-decode resu
02FE    6C 74 3D 6F 6B 20 73 63 61 6C 65 3D 25 75 20 73 lt=ok scale=%u s
030E    72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 rc=%ux%u out=%ux
031E    25 75 20 62 79 74 65 73 3D 25 6C 75 20 6C 69 6E %u bytes=%lu lin
032E    65 73 3D 25 75 20 64 65 63 6F 64 65 4D 73 3D 25 es=%u decodeMs=%
033E    6C 64 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 66 ld totalMs=%ld f
034E    61 73 74 3D 25 75 20 74 62 6C 63 6C 69 70 3D 25 ast=%u tblclip=%
035E    75 20 70 61 6C 65 74 74 65 66 61 73 74 3D 25 64 u palettefast=%d
036E    20 6F 75 74 66 6D 74 3D 25 75 00                 outfmt=%u.
0379                          L$266:
0379    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0389    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0392                          L$267:
0392    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
03A2    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
03AB                          L$268:
03AB    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
03BB    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
03C4                          L$269:
03C4    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
03D4    4A 70 65 67 2E 63 70 70 00 4A 50 45 47 20 65 72 Jpeg.cpp.JPEG er
03E4    72 6F 72 20 72 65 73 75 6C 74 3D 25 64 20 62 79 ror result=%d by
03F4    74 65 73 3D 25 6C 75 20 70 72 65 70 61 72 65 64 tes=%lu prepared
0404    3D 25 64 20 65 6F 69 3D 25 64 20 66 61 73 74 3D =%d eoi=%d fast=
0414    25 75 20 77 6F 72 6B 3D 25 75 00                %u work=%u.
041F                          L$270:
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
0012    75 04                     JNE         L$271 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$272 
0018                          L$271:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$273 
0026                          L$272:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$273:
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
0012    75 04                     JNE         L$274 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$275 
0018                          L$274:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$276 
0026                          L$275:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$276:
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
0004    00 00 00 00                                     DD	L$257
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
			Jpeg_TEXT		000007B8
bool far JpegDecoder::AppendInput( char unsigned far *, int unsigned )
			Jpeg_TEXT		00000132
bool far JpegDecoder::CheckCancelRequested()
			Jpeg_TEXT		0000188F
bool far JpegDecoder::DecodeImage()
			Jpeg_TEXT		000009A7
bool far JpegDecoder::GetInputByte( long unsigned, char unsigned far & )
			Jpeg_TEXT		000002C2
bool far JpegDecoder::TryPrepare()
			Jpeg_TEXT		000006FD
bool far JpegDecoder::TryReadDimensions()
			Jpeg_TEXT		00000361
char unsigned far JpegDecoder::ChooseScale()
			Jpeg_TEXT		00000C22
far JpegDecoder::JpegDecoder()
			Jpeg_TEXT		00000001
int far JpegDecoder::OutputCallback( JDEC far *, void far *, __2qaekcJRECT far * )
			Jpeg_TEXT		0000193A
int unsigned far JpegDecoder::InputCallback( JDEC far *, char unsigned far *, int unsigned )
			Jpeg_TEXT		00001921
int unsigned far JpegDecoder::ReadInput( char unsigned far *, int unsigned )
			Jpeg_TEXT		0000060D
void far JpegDecoder::BuildXScaleBuffer()
			Jpeg_TEXT		00000C5B
void far JpegDecoder::EmitRect( char unsigned far *, __2qaekcJRECT far * )
			Jpeg_TEXT		00000CA8
void far JpegDecoder::EmitRectDirect( char unsigned far *, __2qaekcJRECT far * )
			Jpeg_TEXT		0000153F
void far JpegDecoder::Process( char unsigned far *, int unsigned )
			Jpeg_TEXT		000000BB
void far JpegDecoder::SetError( __anonymous_enum )
			Jpeg_TEXT		000018D1
