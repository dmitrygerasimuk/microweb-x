Module: F:\DOS\MICROWEB\dev\src\Image\Decoder.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Decoder_TEXT BYTE USE16 00000440 bytes
0000                          void far ImageDecoder::Allocate():
0000    52                        PUSH        DX 
0001    36 8B 16 00 00            MOV         DX,word ptr SS:__1ok88nImageDecoderUnion far * far imageDecoderUnion 
0006    36 A1 02 00               MOV         AX,word ptr SS:__1ok88nImageDecoderUnion far * far imageDecoderUnion+0x2 
000A    85 C0                     TEST        AX,AX 
000C    75 15                     JNE         L$1 
000E    85 D2                     TEST        DX,DX 
0010    75 11                     JNE         L$1 
0012    B8 EE 6B                  MOV         AX,0x6bee 
0015    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
001A    36 A3 00 00               MOV         word ptr SS:__1ok88nImageDecoderUnion far * far imageDecoderUnion,AX 
001E    36 89 16 02 00            MOV         word ptr SS:__1ok88nImageDecoderUnion far * far imageDecoderUnion+0x2,DX 
0023                          L$1:
0023    36 8B 16 00 00            MOV         DX,word ptr SS:__1ok88nImageDecoderUnion far * far imageDecoderUnion 
0028    36 A1 02 00               MOV         AX,word ptr SS:__1ok88nImageDecoderUnion far * far imageDecoderUnion+0x2 
002C    85 C0                     TEST        AX,AX 
002E    75 14                     JNE         L$2 
0030    85 D2                     TEST        DX,DX 
0032    75 10                     JNE         L$2 
0034    B8 00 00                  MOV         AX,Decoder_DATA2 
0037    50                        PUSH        AX 
0038    B8 00 00                  MOV         AX,offset L$36 
003B    50                        PUSH        AX 
003C    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0041    83 C4 04                  ADD         SP,0x0004 
0044                          L$2:
0044    5A                        POP         DX 
0045    CB                        RETF        

Routine Size: 70 bytes,    Routine Base: Decoder_TEXT + 0000

0046                          ImageDecoder far * far ImageDecoder::Get():
0046    36 A1 00 00               MOV         AX,word ptr SS:__1ok88nImageDecoderUnion far * far imageDecoderUnion 
004A    36 8B 16 02 00            MOV         DX,word ptr SS:__1ok88nImageDecoderUnion far * far imageDecoderUnion+0x2 
004F    85 D2                     TEST        DX,DX 
0051    75 08                     JNE         L$3 
0053    85 C0                     TEST        AX,AX 
0055    75 04                     JNE         L$3 
0057    31 C0                     XOR         AX,AX 
0059    31 D2                     XOR         DX,DX 
005B                          L$3:
005B    CB                        RETF        

Routine Size: 22 bytes,    Routine Base: Decoder_TEXT + 0046

005C                          ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType ):
005C    53                        PUSH        BX 
005D    51                        PUSH        CX 
005E    88 C2                     MOV         DL,AL 
0060    36 A1 00 00               MOV         AX,word ptr SS:__1ok88nImageDecoderUnion far * far imageDecoderUnion 
0064    36 8B 0E 02 00            MOV         CX,word ptr SS:__1ok88nImageDecoderUnion far * far imageDecoderUnion+0x2 
0069    85 C9                     TEST        CX,CX 
006B    75 59                     JNE         L$11 
006D    85 C0                     TEST        AX,AX 
006F    75 55                     JNE         L$11 
0071                          L$4:
0071    31 C0                     XOR         AX,AX 
0073    31 D2                     XOR         DX,DX 
0075    59                        POP         CX 
0076    5B                        POP         BX 
0077    CB                        RETF        
0078                          L$5:
0078    89 C3                     MOV         BX,AX 
007A    B8 2A 2A                  MOV         AX,0x2a2a 
007D    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0082    85 D2                     TEST        DX,DX 
0084    75 04                     JNE         L$6 
0086    85 C0                     TEST        AX,AX 
0088    74 4C                     JE          L$12 
008A                          L$6:
008A    9A 00 00 00 00            CALL        far JpegDecoder::JpegDecoder() 
008F    59                        POP         CX 
0090    5B                        POP         BX 
0091    CB                        RETF        
0092                          L$7:
0092    89 C3                     MOV         BX,AX 
0094    B8 EE 6B                  MOV         AX,0x6bee 
0097    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
009C    85 D2                     TEST        DX,DX 
009E    75 04                     JNE         L$8 
00A0    85 C0                     TEST        AX,AX 
00A2    74 32                     JE          L$12 
00A4                          L$8:
00A4    9A 00 00 00 00            CALL        far GifDecoder::GifDecoder() 
00A9    59                        POP         CX 
00AA    5B                        POP         BX 
00AB    CB                        RETF        
00AC                          L$9:
00AC    89 C3                     MOV         BX,AX 
00AE    B8 66 04                  MOV         AX,0x0466 
00B1    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
00B6    85 D2                     TEST        DX,DX 
00B8    75 04                     JNE         L$10 
00BA    85 C0                     TEST        AX,AX 
00BC    74 18                     JE          L$12 
00BE                          L$10:
00BE    9A 00 00 00 00            CALL        far PngDecoder::PngDecoder() 
00C3    59                        POP         CX 
00C4    5B                        POP         BX 
00C5    CB                        RETF        
00C6                          L$11:
00C6    80 FA 02                  CMP         DL,0x02 
00C9    74 AD                     JE          L$5 
00CB    80 FA 01                  CMP         DL,0x01 
00CE    74 DC                     JE          L$9 
00D0    84 D2                     TEST        DL,DL 
00D2    74 BE                     JE          L$7 
00D4    EB 9B                     JMP         L$4 
00D6                          L$12:
00D6    59                        POP         CX 
00D7    5B                        POP         BX 
00D8    CB                        RETF        

Routine Size: 125 bytes,    Routine Base: Decoder_TEXT + 005C

00D9                          ImageDecoder far * far ImageDecoder::CreateFromMIME( char const far * ):
00D9    53                        PUSH        BX 
00DA    51                        PUSH        CX 
00DB    56                        PUSH        SI 
00DC    57                        PUSH        DI 
00DD    89 C7                     MOV         DI,AX 
00DF    89 D6                     MOV         SI,DX 
00E1    BB 2C 00                  MOV         BX,offset L$37 
00E4    B9 00 00                  MOV         CX,Decoder_DATA2 
00E7    9A 00 00 00 00            CALL        stricmp_ 
00EC    85 C0                     TEST        AX,AX 
00EE    75 06                     JNE         L$14 
00F0                          L$13:
00F0    0E                        PUSH        CS 
00F1    E8 00 00                  CALL        ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType ) 
00F4    EB 34                     JMP         L$17 
00F6                          L$14:
00F6    BB 36 00                  MOV         BX,offset L$38 
00F9    B9 00 00                  MOV         CX,Decoder_DATA2 
00FC    89 F8                     MOV         AX,DI 
00FE    89 F2                     MOV         DX,SI 
0100    9A 00 00 00 00            CALL        stricmp_ 
0105    85 C0                     TEST        AX,AX 
0107    75 05                     JNE         L$15 
0109    B8 01 00                  MOV         AX,0x0001 
010C    EB E2                     JMP         L$13 
010E                          L$15:
010E    BB 40 00                  MOV         BX,offset L$39 
0111    B9 00 00                  MOV         CX,Decoder_DATA2 
0114    89 F8                     MOV         AX,DI 
0116    89 F2                     MOV         DX,SI 
0118    9A 00 00 00 00            CALL        stricmp_ 
011D    85 C0                     TEST        AX,AX 
011F    75 05                     JNE         L$16 
0121    B8 02 00                  MOV         AX,0x0002 
0124    EB CA                     JMP         L$13 
0126                          L$16:
0126    31 C0                     XOR         AX,AX 
0128    31 D2                     XOR         DX,DX 
012A                          L$17:
012A    5F                        POP         DI 
012B    5E                        POP         SI 
012C    59                        POP         CX 
012D    5B                        POP         BX 
012E    CB                        RETF        

Routine Size: 86 bytes,    Routine Base: Decoder_TEXT + 00D9

012F                          ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * ):
012F    53                        PUSH        BX 
0130    51                        PUSH        CX 
0131    56                        PUSH        SI 
0132    57                        PUSH        DI 
0133    89 C3                     MOV         BX,AX 
0135    89 D1                     MOV         CX,DX 
0137    9A 00 00 00 00            CALL        strlen_ 
013C    89 CF                     MOV         DI,CX 
013E    89 DE                     MOV         SI,BX 
0140    01 C6                     ADD         SI,AX 
0142    8E DF                     MOV         DS,DI 
0144                          L$18:
0144    39 DE                     CMP         SI,BX 
0146    76 DE                     JBE         L$16 
0148    4E                        DEC         SI 
0149    80 3C 2E                  CMP         byte ptr [SI],0x2e 
014C    75 F6                     JNE         L$18 
014E    46                        INC         SI 
014F    BB 4B 00                  MOV         BX,offset L$40 
0152    B9 00 00                  MOV         CX,Decoder_DATA2 
0155    89 F0                     MOV         AX,SI 
0157    89 FA                     MOV         DX,DI 
0159    9A 00 00 00 00            CALL        stricmp_ 
015E    85 C0                     TEST        AX,AX 
0160    75 06                     JNE         L$20 
0162                          L$19:
0162    0E                        PUSH        CS 
0163    E8 00 00                  CALL        ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType ) 
0166    EB C2                     JMP         L$17 
0168                          L$20:
0168    BB 4F 00                  MOV         BX,offset L$41 
016B    B9 00 00                  MOV         CX,Decoder_DATA2 
016E    89 F0                     MOV         AX,SI 
0170    89 FA                     MOV         DX,DI 
0172    9A 00 00 00 00            CALL        stricmp_ 
0177    85 C0                     TEST        AX,AX 
0179    75 05                     JNE         L$21 
017B    B8 01 00                  MOV         AX,0x0001 
017E    EB E2                     JMP         L$19 
0180                          L$21:
0180    BB 53 00                  MOV         BX,offset L$42 
0183    B9 00 00                  MOV         CX,Decoder_DATA2 
0186    89 F0                     MOV         AX,SI 
0188    89 FA                     MOV         DX,DI 
018A    9A 00 00 00 00            CALL        stricmp_ 
018F    85 C0                     TEST        AX,AX 
0191    74 13                     JE          L$22 
0193    BB 58 00                  MOV         BX,offset L$43 
0196    B9 00 00                  MOV         CX,Decoder_DATA2 
0199    89 F0                     MOV         AX,SI 
019B    89 FA                     MOV         DX,DI 
019D    9A 00 00 00 00            CALL        stricmp_ 
01A2    85 C0                     TEST        AX,AX 
01A4    75 80                     JNE         L$16 
01A6                          L$22:
01A6    B8 02 00                  MOV         AX,0x0002 
01A9    EB B7                     JMP         L$19 

Routine Size: 124 bytes,    Routine Base: Decoder_TEXT + 012F

01AB                          bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ):
01AB    56                        PUSH        SI 
01AC    57                        PUSH        DI 
01AD    55                        PUSH        BP 
01AE    89 E5                     MOV         BP,SP 
01B0    83 EC 06                  SUB         SP,0x0006 
01B3    89 C7                     MOV         DI,AX 
01B5    89 56 FC                  MOV         word ptr -0x4[BP],DX 
01B8    89 DE                     MOV         SI,BX 
01BA    89 4E FE                  MOV         word ptr -0x2[BP],CX 
01BD    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
01C0    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
01C3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01C6    2B 05                     SUB         AX,word ptr [DI] 
01C8    89 46 FA                  MOV         word ptr -0x6[BP],AX 
01CB    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
01CE    3B 07                     CMP         AX,word ptr [BX] 
01D0    77 2D                     JA          L$23 
01D2    50                        PUSH        AX 
01D3    8E D9                     MOV         DS,CX 
01D5    8B 1C                     MOV         BX,word ptr [SI] 
01D7    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
01DA    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
01DD    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01E0    03 05                     ADD         AX,word ptr [DI] 
01E2    9A 00 00 00 00            CALL        memcpy_ 
01E7    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
01EA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01ED    01 04                     ADD         word ptr [SI],AX 
01EF    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
01F2    29 07                     SUB         word ptr [BX],AX 
01F4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01F7    C7 05 00 00               MOV         word ptr [DI],0x0000 
01FB    B0 01                     MOV         AL,0x01 
01FD    EB 33                     JMP         L$24 
01FF                          L$23:
01FF    FF 37                     PUSH        word ptr [BX] 
0201    8E D9                     MOV         DS,CX 
0203    8B 1C                     MOV         BX,word ptr [SI] 
0205    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0208    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
020B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
020E    03 05                     ADD         AX,word ptr [DI] 
0210    9A 00 00 00 00            CALL        memcpy_ 
0215    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0218    8B 07                     MOV         AX,word ptr [BX] 
021A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
021D    01 04                     ADD         word ptr [SI],AX 
021F    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0222    8B 07                     MOV         AX,word ptr [BX] 
0224    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0227    01 05                     ADD         word ptr [DI],AX 
0229    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
022C    C7 07 00 00               MOV         word ptr [BX],0x0000 
0230    30 C0                     XOR         AL,AL 
0232                          L$24:
0232    89 EC                     MOV         SP,BP 
0234    5D                        POP         BP 
0235    5F                        POP         DI 
0236    5E                        POP         SI 
0237    CA 0A 00                  RETF        0x000a 

Routine Size: 143 bytes,    Routine Base: Decoder_TEXT + 01AB

023A                          bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned ):
023A    56                        PUSH        SI 
023B    57                        PUSH        DI 
023C    55                        PUSH        BP 
023D    89 E5                     MOV         BP,SP 
023F    89 C6                     MOV         SI,AX 
0241    8E DA                     MOV         DS,DX 
0243    89 DF                     MOV         DI,BX 
0245    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0248    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
024B    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
024E    2B 04                     SUB         AX,word ptr [SI] 
0250    8E C2                     MOV         ES,DX 
0252    26 3B 07                  CMP         AX,word ptr ES:[BX] 
0255    77 12                     JA          L$25 
0257    8E C1                     MOV         ES,CX 
0259    26 01 05                  ADD         word ptr ES:[DI],AX 
025C    8E C2                     MOV         ES,DX 
025E    26 29 07                  SUB         word ptr ES:[BX],AX 
0261    C7 04 00 00               MOV         word ptr [SI],0x0000 
0265    B0 01                     MOV         AL,0x01 
0267    EB 17                     JMP         L$26 
0269                          L$25:
0269    26 8B 07                  MOV         AX,word ptr ES:[BX] 
026C    8E C1                     MOV         ES,CX 
026E    26 01 05                  ADD         word ptr ES:[DI],AX 
0271    8E C2                     MOV         ES,DX 
0273    26 8B 07                  MOV         AX,word ptr ES:[BX] 
0276    01 04                     ADD         word ptr [SI],AX 
0278    8E DA                     MOV         DS,DX 
027A    C7 07 00 00               MOV         word ptr [BX],0x0000 
027E    30 C0                     XOR         AL,AL 
0280                          L$26:
0280    5D                        POP         BP 
0281    5F                        POP         DI 
0282    5E                        POP         SI 
0283    CA 06 00                  RETF        0x0006 

Routine Size: 76 bytes,    Routine Base: Decoder_TEXT + 023A

0286                          void far ImageDecoder::Begin( Image far *, bool ):
0286    56                        PUSH        SI 
0287    57                        PUSH        DI 
0288    55                        PUSH        BP 
0289    89 E5                     MOV         BP,SP 
028B    89 C6                     MOV         SI,AX 
028D    8E DA                     MOV         DS,DX 
028F    8A 46 0A                  MOV         AL,byte ptr 0xa[BP] 
0292    84 C0                     TEST        AL,AL 
0294    74 02                     JE          L$27 
0296    B0 01                     MOV         AL,0x01 
0298                          L$27:
0298    88 44 09                  MOV         byte ptr 0x9[SI],AL 
029B    C6 44 08 01               MOV         byte ptr 0x8[SI],0x01 
029F    89 5C 04                  MOV         word ptr 0x4[SI],BX 
02A2    89 4C 06                  MOV         word ptr 0x6[SI],CX 
02A5    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
02AA    26 C4 7F 04               LES         DI,dword ptr ES:0x4[BX] 
02AE    26 80 7D 08 00            CMP         byte ptr ES:0x8[DI],0x00 
02B3    75 05                     JNE         L$28 
02B5    B9 01 00                  MOV         CX,0x0001 
02B8    EB 03                     JMP         L$29 
02BA                          L$28:
02BA    B9 08 00                  MOV         CX,0x0008 
02BD                          L$29:
02BD    C4 5C 04                  LES         BX,dword ptr 0x4[SI] 
02C0    26 88 4F 06               MOV         byte ptr ES:0x6[BX],CL 
02C4    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
02C7    C6 47 14 00               MOV         byte ptr 0x14[BX],0x00 
02CB    5D                        POP         BP 
02CC    5F                        POP         DI 
02CD    5E                        POP         SI 
02CE    CA 02 00                  RETF        0x0002 

Routine Size: 75 bytes,    Routine Base: Decoder_TEXT + 0286

02D1                          void far ImageDecoder::CalculateImageDimensions( Image far *, int, int ):
02D1    56                        PUSH        SI 
02D2    57                        PUSH        DI 
02D3    55                        PUSH        BP 
02D4    89 E5                     MOV         BP,SP 
02D6    83 EC 0E                  SUB         SP,0x000e 
02D9    89 C6                     MOV         SI,AX 
02DB    8E DA                     MOV         DS,DX 
02DD    89 5E FE                  MOV         word ptr -0x2[BP],BX 
02E0    89 CF                     MOV         DI,CX 
02E2    89 5C 10                  MOV         word ptr 0x10[SI],BX 
02E5    89 4C 12                  MOV         word ptr 0x12[SI],CX 
02E8    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
02ED    26 8B 47 10               MOV         AX,word ptr ES:0x10[BX] 
02F1    26 8B 57 12               MOV         DX,word ptr ES:0x12[BX] 
02F5    89 46 F6                  MOV         word ptr -0xa[BP],AX 
02F8    89 56 F8                  MOV         word ptr -0x8[BP],DX 
02FB    8E C2                     MOV         ES,DX 
02FD    89 C3                     MOV         BX,AX 
02FF    26 83 7F 0C 64            CMP         word ptr ES:0xc[BX],0x0064 
0304    74 25                     JE          L$30 
0306    26 8B 47 0C               MOV         AX,word ptr ES:0xc[BX] 
030A    99                        CWD         
030B    89 46 F4                  MOV         word ptr -0xc[BP],AX 
030E    89 56 F2                  MOV         word ptr -0xe[BP],DX 
0311    89 C8                     MOV         AX,CX 
0313    99                        CWD         
0314    BB 64 00                  MOV         BX,0x0064 
0317    31 C9                     XOR         CX,CX 
0319    9A 00 00 00 00            CALL        __I4M 
031E    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0321    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0324    9A 00 00 00 00            CALL        __I4D 
0329    89 C7                     MOV         DI,AX 
032B                          L$30:
032B    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
032E    26 8B 47 0E               MOV         AX,word ptr ES:0xe[BX] 
0332    3D 64 00                  CMP         AX,0x0064 
0335    74 45                     JE          L$31 
0337    99                        CWD         
0338    89 46 F4                  MOV         word ptr -0xc[BP],AX 
033B    89 56 F2                  MOV         word ptr -0xe[BP],DX 
033E    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0341    99                        CWD         
0342    89 C3                     MOV         BX,AX 
0344    89 D1                     MOV         CX,DX 
0346    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0349    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
034C    9A 00 00 00 00            CALL        __I4M 
0351    BB 64 00                  MOV         BX,0x0064 
0354    31 C9                     XOR         CX,CX 
0356    9A 00 00 00 00            CALL        __I4D 
035B    89 46 FE                  MOV         word ptr -0x2[BP],AX 
035E    89 F8                     MOV         AX,DI 
0360    99                        CWD         
0361    89 C3                     MOV         BX,AX 
0363    89 D1                     MOV         CX,DX 
0365    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0368    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
036B    9A 00 00 00 00            CALL        __I4M 
0370    BB 64 00                  MOV         BX,0x0064 
0373    31 C9                     XOR         CX,CX 
0375    9A 00 00 00 00            CALL        __I4D 
037A    89 C7                     MOV         DI,AX 
037C                          L$31:
037C    83 FF 01                  CMP         DI,0x0001 
037F    7D 03                     JGE         L$32 
0381    BF 01 00                  MOV         DI,0x0001 
0384                          L$32:
0384    83 7E FE 01               CMP         word ptr -0x2[BP],0x0001 
0388    7D 05                     JGE         L$33 
038A    C7 46 FE 01 00            MOV         word ptr -0x2[BP],0x0001 
038F                          L$33:
038F    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0392    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0395    89 7E FA                  MOV         word ptr -0x6[BP],DI 
0398    8B 04                     MOV         AX,word ptr [SI] 
039A    85 C0                     TEST        AX,AX 
039C    74 3F                     JE          L$34 
039E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
03A1    83 7C 02 00               CMP         word ptr 0x2[SI],0x0000 
03A5    75 36                     JNE         L$34 
03A7    89 F8                     MOV         AX,DI 
03A9    99                        CWD         
03AA    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
03AD    31 C9                     XOR         CX,CX 
03AF    9A 00 00 00 00            CALL        __I4M 
03B4    89 46 F2                  MOV         word ptr -0xe[BP],AX 
03B7    89 D3                     MOV         BX,DX 
03B9    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
03BC    99                        CWD         
03BD    89 C1                     MOV         CX,AX 
03BF    89 56 F4                  MOV         word ptr -0xc[BP],DX 
03C2    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
03C5    89 DA                     MOV         DX,BX 
03C7    89 CB                     MOV         BX,CX 
03C9    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
03CC    9A 00 00 00 00            CALL        __I4D 
03D1    89 46 FA                  MOV         word ptr -0x6[BP],AX 
03D4    85 C0                     TEST        AX,AX 
03D6    7F 05                     JG          L$34 
03D8    C7 46 FA 01 00            MOV         word ptr -0x6[BP],0x0001 
03DD                          L$34:
03DD    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
03E0    85 C0                     TEST        AX,AX 
03E2    74 3A                     JE          L$35 
03E4    89 46 FA                  MOV         word ptr -0x6[BP],AX 
03E7    83 3C 00                  CMP         word ptr [SI],0x0000 
03EA    75 32                     JNE         L$35 
03EC    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
03EF    99                        CWD         
03F0    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
03F3    31 C9                     XOR         CX,CX 
03F5    9A 00 00 00 00            CALL        __I4M 
03FA    89 46 F4                  MOV         word ptr -0xc[BP],AX 
03FD    89 D1                     MOV         CX,DX 
03FF    89 F8                     MOV         AX,DI 
0401    99                        CWD         
0402    89 C3                     MOV         BX,AX 
0404    89 D7                     MOV         DI,DX 
0406    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0409    89 CA                     MOV         DX,CX 
040B    89 F9                     MOV         CX,DI 
040D    9A 00 00 00 00            CALL        __I4D 
0412    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0415    85 C0                     TEST        AX,AX 
0417    7F 05                     JG          L$35 
0419    C7 46 FC 01 00            MOV         word ptr -0x4[BP],0x0001 
041E                          L$35:
041E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0421    89 04                     MOV         word ptr [SI],AX 
0423    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0426    89 44 02                  MOV         word ptr 0x2[SI],AX 
0429    89 EC                     MOV         SP,BP 
042B    5D                        POP         BP 
042C    5F                        POP         DI 
042D    5E                        POP         SI 
042E    CB                        RETF        

Routine Size: 350 bytes,    Routine Base: Decoder_TEXT + 02D1

042F                          void far ImageDecoder::CalculateImageDimensions( int, int ):
042F    56                        PUSH        SI 
0430    89 C6                     MOV         SI,AX 
0432    8E DA                     MOV         DS,DX 
0434    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0437    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
043A    0E                        PUSH        CS 
043B    E8 00 00                  CALL        void far ImageDecoder::CalculateImageDimensions( Image far *, int, int ) 
043E    5E                        POP         SI 
043F    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Decoder_TEXT + 042F

No disassembly errors

List of external references

SYMBOL
-------
__1ok88nImageDecoderUnion far * far imageDecoderUnion
			0004 0008 001C 0021 0026 002A 0048 004D 0062 0067 
__I4D			0325 0357 0376 03CD 040E 
__I4M			031A 034D 036C 03B0 03F6 
far GifDecoder::GifDecoder()
			00A5 
far JpegDecoder::JpegDecoder()
			008B 
far PngDecoder::PngDecoder()
			00BF 
ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType )
			00F2 0164 
memcpy_			01E3 0211 
stricmp_		00E8 0101 0119 015A 0173 018B 019E 
strlen_			0138 
VideoDriver far * far Platform::video
			02A8 02EB 
void far * far operator new( int unsigned )
			0016 
void far * far operator new( int unsigned, void far * )
			007E 0098 00B2 
void far ImageDecoder::CalculateImageDimensions( Image far *, int, int )
			043C 
void far Platform::FatalError( char const far *, ... )
			003D 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 PARA USE16 00000110 bytes
0000                          char signed const far ImageDecoder::colourDitherMatrix[]:
0000    E0 00 E8 08 10 F0 18 F8 EC 0C E4 04 1C FC 14 F4 ................
0010                          char unsigned const far ImageDecoder::greyDitherMatrix[]:
0010    00 80 20 A0 08 88 28 A8 02 82 22 A2 0A 8A 2A AA .. ...(..."...*.
0020    C0 40 E0 60 C8 48 E8 68 C2 42 E2 62 CA 4A EA 6A .@.`.H.h.B.b.J.j
0030    30 B0 10 90 38 B8 18 98 32 B2 12 92 3A BA 1A 9A 0...8...2...:...
0040    F0 70 D0 50 F8 78 D8 58 F2 72 D2 52 FA 7A DA 5A .p.P.x.X.r.R.z.Z
0050    0C 8C 2C AC 04 84 24 A4 0E 8E 2E AE 06 86 26 A6 ..,...$.......&.
0060    CC 4C EC 6C C4 44 E4 64 CE 4E EE 6E C6 46 E6 66 .L.l.D.d.N.n.F.f
0070    3C BC 1C 9C 34 B4 14 94 3E BE 1E 9E 36 B6 16 96 <...4...>...6...
0080    FC 7C DC 5C F4 74 D4 54 FE 7E DE 5E F6 76 D6 56 .|.\.t.T.~.^.v.V
0090    03 83 23 A3 0B 8B 2B AB 01 81 21 A1 09 89 29 A9 ..#...+...!...).
00A0    C3 43 E3 63 CB 4B EB 6B C1 41 E1 61 C9 49 E9 69 .C.c.K.k.A.a.I.i
00B0    33 B3 13 93 3B BB 1B 9B 31 B1 11 91 39 B9 19 99 3...;...1...9...
00C0    F3 73 D3 53 FB 7B DB 5B F1 71 D1 51 F9 79 D9 59 .s.S.{.[.q.Q.y.Y
00D0    0F 8F 2F AF 07 87 27 A7 0D 8D 2D AD 05 85 25 A5 ../...'...-...%.
00E0    CF 4F EF 6F C7 47 E7 67 CD 4D ED 6D C5 45 E5 65 .O.o.G.g.M.m.E.e
00F0    3F BF 1F 9F 37 B7 17 97 3D BD 1D 9D 35 B5 15 95 ?...7...=...5...
0100    FE 7F DF 5F F7 77 D7 57 FD 7D DD 5D F5 75 D5 55 ..._.w.W.}.].u.U

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS WORD USE16 00000004 bytes
0000                          __1ok88nImageDecoderUnion far * far imageDecoderUnion:

BSS Size: 4 bytes

Segment: Decoder_DATA1 PARA USE16 00000000 bytes

Segment: Decoder_DATA2 BYTE USE16 0000005C bytes
0000                          L$36:
0000    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
0010    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 69 6D te memory for im
0020    61 67 65 20 64 65 63 6F 64 65 72 00             age decoder.
002C                          L$37:
002C    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
0036                          L$38:
0036    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0040                          L$39:
0040    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
004B                          L$40:
004B    67 69 66 00                                     gif.
004F                          L$41:
004F    70 6E 67 00                                     png.
0053                          L$42:
0053    6A 70 65 67 00                                  jpeg.
0058                          L$43:
0058    6A 70 67 00                                     jpg.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned )
			Decoder_TEXT		000001AB
bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned )
			Decoder_TEXT		0000023A
char signed const far ImageDecoder::colourDitherMatrix[]
			CONST2			00000000
char unsigned const far ImageDecoder::greyDitherMatrix[]
			CONST2			00000010
ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType )
			Decoder_TEXT		0000005C
ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * )
			Decoder_TEXT		0000012F
ImageDecoder far * far ImageDecoder::CreateFromMIME( char const far * )
			Decoder_TEXT		000000D9
ImageDecoder far * far ImageDecoder::Get()
			Decoder_TEXT		00000046
void far ImageDecoder::Allocate()
			Decoder_TEXT		00000000
void far ImageDecoder::Begin( Image far *, bool )
			Decoder_TEXT		00000286
void far ImageDecoder::CalculateImageDimensions( Image far *, int, int )
			Decoder_TEXT		000002D1
void far ImageDecoder::CalculateImageDimensions( int, int )
			Decoder_TEXT		0000042F
