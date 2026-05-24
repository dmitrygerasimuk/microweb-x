Module: F:\DOS\MICROWEB\dev\src\Image\Decoder.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Decoder_TEXT BYTE USE16 0000043A bytes
0000                          void far ImageDecoder::Allocate():
0000    52                        PUSH        DX 
0001    36 8B 16 00 00            MOV         DX,word ptr SS:__345ncjImageDecoderUnion far * far imageDecoderUnion 
0006    36 A1 02 00               MOV         AX,word ptr SS:__345ncjImageDecoderUnion far * far imageDecoderUnion+0x2 
000A    85 C0                     TEST        AX,AX 
000C    75 15                     JNE         L$1 
000E    85 D2                     TEST        DX,DX 
0010    75 11                     JNE         L$1 
0012    B8 EE 6B                  MOV         AX,0x6bee 
0015    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
001A    36 A3 00 00               MOV         word ptr SS:__345ncjImageDecoderUnion far * far imageDecoderUnion,AX 
001E    36 89 16 02 00            MOV         word ptr SS:__345ncjImageDecoderUnion far * far imageDecoderUnion+0x2,DX 
0023                          L$1:
0023    36 8B 16 00 00            MOV         DX,word ptr SS:__345ncjImageDecoderUnion far * far imageDecoderUnion 
0028    36 A1 02 00               MOV         AX,word ptr SS:__345ncjImageDecoderUnion far * far imageDecoderUnion+0x2 
002C    85 C0                     TEST        AX,AX 
002E    75 14                     JNE         L$2 
0030    85 D2                     TEST        DX,DX 
0032    75 10                     JNE         L$2 
0034    B8 00 00                  MOV         AX,Decoder_DATA2 
0037    50                        PUSH        AX 
0038    B8 00 00                  MOV         AX,offset L$34 
003B    50                        PUSH        AX 
003C    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0041    83 C4 04                  ADD         SP,0x0004 
0044                          L$2:
0044    5A                        POP         DX 
0045    CB                        RETF        

Routine Size: 70 bytes,    Routine Base: Decoder_TEXT + 0000

0046                          ImageDecoder far * far ImageDecoder::Get():
0046    36 A1 00 00               MOV         AX,word ptr SS:__345ncjImageDecoderUnion far * far imageDecoderUnion 
004A    36 8B 16 02 00            MOV         DX,word ptr SS:__345ncjImageDecoderUnion far * far imageDecoderUnion+0x2 
004F    CB                        RETF        

Routine Size: 10 bytes,    Routine Base: Decoder_TEXT + 0046

0050                          ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType ):
0050    53                        PUSH        BX 
0051    51                        PUSH        CX 
0052    55                        PUSH        BP 
0053    31 ED                     XOR         BP,BP 
0055    3C 02                     CMP         AL,0x02 
0057    74 0A                     JE          L$3 
0059    3C 01                     CMP         AL,0x01 
005B    74 44                     JE          L$7 
005D    84 C0                     TEST        AL,AL 
005F    74 21                     JE          L$5 
0061    EB 5D                     JMP         L$9 
0063                          L$3:
0063    8B 9E 00 00               MOV         BX,word ptr __345ncjImageDecoderUnion far * far imageDecoderUnion[BP] 
0067    8B 8E 02 00               MOV         CX,word ptr __345ncjImageDecoderUnion far * far imageDecoderUnion+0x2[BP] 
006B    B8 5E 0C                  MOV         AX,0x0c5e 
006E    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0073    85 D2                     TEST        DX,DX 
0075    75 04                     JNE         L$4 
0077    85 C0                     TEST        AX,AX 
0079    74 49                     JE          L$10 
007B                          L$4:
007B    9A 00 00 00 00            CALL        far JpegDecoder::JpegDecoder() 
0080    EB 42                     JMP         L$10 
0082                          L$5:
0082    8B 9E 00 00               MOV         BX,word ptr __345ncjImageDecoderUnion far * far imageDecoderUnion[BP] 
0086    8B 8E 02 00               MOV         CX,word ptr __345ncjImageDecoderUnion far * far imageDecoderUnion+0x2[BP] 
008A    B8 EE 6B                  MOV         AX,0x6bee 
008D    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0092    85 D2                     TEST        DX,DX 
0094    75 04                     JNE         L$6 
0096    85 C0                     TEST        AX,AX 
0098    74 2A                     JE          L$10 
009A                          L$6:
009A    9A 00 00 00 00            CALL        far GifDecoder::GifDecoder() 
009F    EB 23                     JMP         L$10 
00A1                          L$7:
00A1    8B 9E 00 00               MOV         BX,word ptr __345ncjImageDecoderUnion far * far imageDecoderUnion[BP] 
00A5    8B 8E 02 00               MOV         CX,word ptr __345ncjImageDecoderUnion far * far imageDecoderUnion+0x2[BP] 
00A9    B8 66 04                  MOV         AX,0x0466 
00AC    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
00B1    85 D2                     TEST        DX,DX 
00B3    75 04                     JNE         L$8 
00B5    85 C0                     TEST        AX,AX 
00B7    74 0B                     JE          L$10 
00B9                          L$8:
00B9    9A 00 00 00 00            CALL        far PngDecoder::PngDecoder() 
00BE    EB 04                     JMP         L$10 
00C0                          L$9:
00C0    31 C0                     XOR         AX,AX 
00C2    31 D2                     XOR         DX,DX 
00C4                          L$10:
00C4    5D                        POP         BP 
00C5    59                        POP         CX 
00C6    5B                        POP         BX 
00C7    CB                        RETF        

Routine Size: 120 bytes,    Routine Base: Decoder_TEXT + 0050

00C8                          ImageDecoder far * far ImageDecoder::CreateFromMIME( char const far * ):
00C8    53                        PUSH        BX 
00C9    51                        PUSH        CX 
00CA    56                        PUSH        SI 
00CB    57                        PUSH        DI 
00CC    89 C7                     MOV         DI,AX 
00CE    89 D6                     MOV         SI,DX 
00D0    BB 2C 00                  MOV         BX,offset L$35 
00D3    B9 00 00                  MOV         CX,Decoder_DATA2 
00D6    9A 00 00 00 00            CALL        stricmp_ 
00DB    85 C0                     TEST        AX,AX 
00DD    75 06                     JNE         L$12 
00DF                          L$11:
00DF    0E                        PUSH        CS 
00E0    E8 00 00                  CALL        ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType ) 
00E3    EB 34                     JMP         L$15 
00E5                          L$12:
00E5    BB 36 00                  MOV         BX,offset L$36 
00E8    B9 00 00                  MOV         CX,Decoder_DATA2 
00EB    89 F8                     MOV         AX,DI 
00ED    89 F2                     MOV         DX,SI 
00EF    9A 00 00 00 00            CALL        stricmp_ 
00F4    85 C0                     TEST        AX,AX 
00F6    75 05                     JNE         L$13 
00F8    B8 01 00                  MOV         AX,0x0001 
00FB    EB E2                     JMP         L$11 
00FD                          L$13:
00FD    BB 40 00                  MOV         BX,offset L$37 
0100    B9 00 00                  MOV         CX,Decoder_DATA2 
0103    89 F8                     MOV         AX,DI 
0105    89 F2                     MOV         DX,SI 
0107    9A 00 00 00 00            CALL        stricmp_ 
010C    85 C0                     TEST        AX,AX 
010E    75 05                     JNE         L$14 
0110    B8 02 00                  MOV         AX,0x0002 
0113    EB CA                     JMP         L$11 
0115                          L$14:
0115    31 C0                     XOR         AX,AX 
0117    31 D2                     XOR         DX,DX 
0119                          L$15:
0119    5F                        POP         DI 
011A    5E                        POP         SI 
011B    59                        POP         CX 
011C    5B                        POP         BX 
011D    CB                        RETF        

Routine Size: 86 bytes,    Routine Base: Decoder_TEXT + 00C8

011E                          ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * ):
011E    53                        PUSH        BX 
011F    51                        PUSH        CX 
0120    56                        PUSH        SI 
0121    57                        PUSH        DI 
0122    89 C3                     MOV         BX,AX 
0124    89 D1                     MOV         CX,DX 
0126    9A 00 00 00 00            CALL        strlen_ 
012B    89 CF                     MOV         DI,CX 
012D    89 DE                     MOV         SI,BX 
012F    01 C6                     ADD         SI,AX 
0131    8E DF                     MOV         DS,DI 
0133                          L$16:
0133    39 DE                     CMP         SI,BX 
0135    76 DE                     JBE         L$14 
0137    4E                        DEC         SI 
0138    80 3C 2E                  CMP         byte ptr [SI],0x2e 
013B    75 F6                     JNE         L$16 
013D    46                        INC         SI 
013E    BB 4B 00                  MOV         BX,offset L$38 
0141    B9 00 00                  MOV         CX,Decoder_DATA2 
0144    89 F0                     MOV         AX,SI 
0146    89 FA                     MOV         DX,DI 
0148    9A 00 00 00 00            CALL        stricmp_ 
014D    85 C0                     TEST        AX,AX 
014F    75 06                     JNE         L$18 
0151                          L$17:
0151    0E                        PUSH        CS 
0152    E8 00 00                  CALL        ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType ) 
0155    EB C2                     JMP         L$15 
0157                          L$18:
0157    BB 4F 00                  MOV         BX,offset L$39 
015A    B9 00 00                  MOV         CX,Decoder_DATA2 
015D    89 F0                     MOV         AX,SI 
015F    89 FA                     MOV         DX,DI 
0161    9A 00 00 00 00            CALL        stricmp_ 
0166    85 C0                     TEST        AX,AX 
0168    75 05                     JNE         L$19 
016A    B8 01 00                  MOV         AX,0x0001 
016D    EB E2                     JMP         L$17 
016F                          L$19:
016F    BB 53 00                  MOV         BX,offset L$40 
0172    B9 00 00                  MOV         CX,Decoder_DATA2 
0175    89 F0                     MOV         AX,SI 
0177    89 FA                     MOV         DX,DI 
0179    9A 00 00 00 00            CALL        stricmp_ 
017E    85 C0                     TEST        AX,AX 
0180    74 13                     JE          L$20 
0182    BB 58 00                  MOV         BX,offset L$41 
0185    B9 00 00                  MOV         CX,Decoder_DATA2 
0188    89 F0                     MOV         AX,SI 
018A    89 FA                     MOV         DX,DI 
018C    9A 00 00 00 00            CALL        stricmp_ 
0191    85 C0                     TEST        AX,AX 
0193    75 80                     JNE         L$14 
0195                          L$20:
0195    B8 02 00                  MOV         AX,0x0002 
0198    EB B7                     JMP         L$17 

Routine Size: 124 bytes,    Routine Base: Decoder_TEXT + 011E

019A                          bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ):
019A    56                        PUSH        SI 
019B    57                        PUSH        DI 
019C    55                        PUSH        BP 
019D    89 E5                     MOV         BP,SP 
019F    83 EC 06                  SUB         SP,0x0006 
01A2    89 C7                     MOV         DI,AX 
01A4    89 56 FC                  MOV         word ptr -0x4[BP],DX 
01A7    89 DE                     MOV         SI,BX 
01A9    89 4E FE                  MOV         word ptr -0x2[BP],CX 
01AC    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
01AF    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
01B2    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01B5    2B 05                     SUB         AX,word ptr [DI] 
01B7    89 46 FA                  MOV         word ptr -0x6[BP],AX 
01BA    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
01BD    3B 07                     CMP         AX,word ptr [BX] 
01BF    77 2D                     JA          L$21 
01C1    50                        PUSH        AX 
01C2    8E D9                     MOV         DS,CX 
01C4    8B 1C                     MOV         BX,word ptr [SI] 
01C6    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
01C9    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
01CC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01CF    03 05                     ADD         AX,word ptr [DI] 
01D1    9A 00 00 00 00            CALL        memcpy_ 
01D6    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
01D9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01DC    01 04                     ADD         word ptr [SI],AX 
01DE    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
01E1    29 07                     SUB         word ptr [BX],AX 
01E3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01E6    C7 05 00 00               MOV         word ptr [DI],0x0000 
01EA    B0 01                     MOV         AL,0x01 
01EC    EB 33                     JMP         L$22 
01EE                          L$21:
01EE    FF 37                     PUSH        word ptr [BX] 
01F0    8E D9                     MOV         DS,CX 
01F2    8B 1C                     MOV         BX,word ptr [SI] 
01F4    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
01F7    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
01FA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01FD    03 05                     ADD         AX,word ptr [DI] 
01FF    9A 00 00 00 00            CALL        memcpy_ 
0204    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0207    8B 07                     MOV         AX,word ptr [BX] 
0209    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
020C    01 04                     ADD         word ptr [SI],AX 
020E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0211    8B 07                     MOV         AX,word ptr [BX] 
0213    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0216    01 05                     ADD         word ptr [DI],AX 
0218    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
021B    C7 07 00 00               MOV         word ptr [BX],0x0000 
021F    30 C0                     XOR         AL,AL 
0221                          L$22:
0221    89 EC                     MOV         SP,BP 
0223    5D                        POP         BP 
0224    5F                        POP         DI 
0225    5E                        POP         SI 
0226    CA 0A 00                  RETF        0x000a 

Routine Size: 143 bytes,    Routine Base: Decoder_TEXT + 019A

0229                          bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned ):
0229    56                        PUSH        SI 
022A    57                        PUSH        DI 
022B    55                        PUSH        BP 
022C    89 E5                     MOV         BP,SP 
022E    89 C6                     MOV         SI,AX 
0230    8E DA                     MOV         DS,DX 
0232    89 DF                     MOV         DI,BX 
0234    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0237    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
023A    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
023D    2B 04                     SUB         AX,word ptr [SI] 
023F    8E C2                     MOV         ES,DX 
0241    26 3B 07                  CMP         AX,word ptr ES:[BX] 
0244    77 12                     JA          L$23 
0246    8E C1                     MOV         ES,CX 
0248    26 01 05                  ADD         word ptr ES:[DI],AX 
024B    8E C2                     MOV         ES,DX 
024D    26 29 07                  SUB         word ptr ES:[BX],AX 
0250    C7 04 00 00               MOV         word ptr [SI],0x0000 
0254    B0 01                     MOV         AL,0x01 
0256    EB 17                     JMP         L$24 
0258                          L$23:
0258    26 8B 07                  MOV         AX,word ptr ES:[BX] 
025B    8E C1                     MOV         ES,CX 
025D    26 01 05                  ADD         word ptr ES:[DI],AX 
0260    8E C2                     MOV         ES,DX 
0262    26 8B 07                  MOV         AX,word ptr ES:[BX] 
0265    01 04                     ADD         word ptr [SI],AX 
0267    8E DA                     MOV         DS,DX 
0269    C7 07 00 00               MOV         word ptr [BX],0x0000 
026D    30 C0                     XOR         AL,AL 
026F                          L$24:
026F    5D                        POP         BP 
0270    5F                        POP         DI 
0271    5E                        POP         SI 
0272    CA 06 00                  RETF        0x0006 

Routine Size: 76 bytes,    Routine Base: Decoder_TEXT + 0229

0275                          void far ImageDecoder::Begin( Image far *, bool ):
0275    56                        PUSH        SI 
0276    57                        PUSH        DI 
0277    55                        PUSH        BP 
0278    89 E5                     MOV         BP,SP 
027A    89 C6                     MOV         SI,AX 
027C    8E DA                     MOV         DS,DX 
027E    8A 46 0A                  MOV         AL,byte ptr 0xa[BP] 
0281    84 C0                     TEST        AL,AL 
0283    74 02                     JE          L$25 
0285    B0 01                     MOV         AL,0x01 
0287                          L$25:
0287    88 44 09                  MOV         byte ptr 0x9[SI],AL 
028A    C6 44 08 01               MOV         byte ptr 0x8[SI],0x01 
028E    89 5C 04                  MOV         word ptr 0x4[SI],BX 
0291    89 4C 06                  MOV         word ptr 0x6[SI],CX 
0294    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
0299    26 C4 7F 04               LES         DI,dword ptr ES:0x4[BX] 
029D    26 80 7D 08 00            CMP         byte ptr ES:0x8[DI],0x00 
02A2    75 05                     JNE         L$26 
02A4    B9 01 00                  MOV         CX,0x0001 
02A7    EB 03                     JMP         L$27 
02A9                          L$26:
02A9    B9 08 00                  MOV         CX,0x0008 
02AC                          L$27:
02AC    C4 5C 04                  LES         BX,dword ptr 0x4[SI] 
02AF    26 88 4F 06               MOV         byte ptr ES:0x6[BX],CL 
02B3    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
02B6    C6 47 14 00               MOV         byte ptr 0x14[BX],0x00 
02BA    5D                        POP         BP 
02BB    5F                        POP         DI 
02BC    5E                        POP         SI 
02BD    CA 02 00                  RETF        0x0002 

Routine Size: 75 bytes,    Routine Base: Decoder_TEXT + 0275

02C0                          void far ImageDecoder::CalculateImageDimensions( int, int ):
02C0    56                        PUSH        SI 
02C1    57                        PUSH        DI 
02C2    55                        PUSH        BP 
02C3    89 E5                     MOV         BP,SP 
02C5    83 EC 0E                  SUB         SP,0x000e 
02C8    89 C6                     MOV         SI,AX 
02CA    8E DA                     MOV         DS,DX 
02CC    89 5E FE                  MOV         word ptr -0x2[BP],BX 
02CF    89 CF                     MOV         DI,CX 
02D1    C4 5C 04                  LES         BX,dword ptr 0x4[SI] 
02D4    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
02D7    26 89 47 10               MOV         word ptr ES:0x10[BX],AX 
02DB    C4 5C 04                  LES         BX,dword ptr 0x4[SI] 
02DE    26 89 4F 12               MOV         word ptr ES:0x12[BX],CX 
02E2    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
02E7    26 8B 47 10               MOV         AX,word ptr ES:0x10[BX] 
02EB    26 8B 57 12               MOV         DX,word ptr ES:0x12[BX] 
02EF    89 46 F6                  MOV         word ptr -0xa[BP],AX 
02F2    89 56 F8                  MOV         word ptr -0x8[BP],DX 
02F5    8E C2                     MOV         ES,DX 
02F7    89 C3                     MOV         BX,AX 
02F9    26 83 7F 0C 64            CMP         word ptr ES:0xc[BX],0x0064 
02FE    74 25                     JE          L$28 
0300    26 8B 47 0C               MOV         AX,word ptr ES:0xc[BX] 
0304    99                        CWD         
0305    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0308    89 56 F4                  MOV         word ptr -0xc[BP],DX 
030B    89 C8                     MOV         AX,CX 
030D    99                        CWD         
030E    BB 64 00                  MOV         BX,0x0064 
0311    31 C9                     XOR         CX,CX 
0313    9A 00 00 00 00            CALL        __I4M 
0318    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
031B    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
031E    9A 00 00 00 00            CALL        __I4D 
0323    89 C7                     MOV         DI,AX 
0325                          L$28:
0325    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
0328    26 8B 47 0E               MOV         AX,word ptr ES:0xe[BX] 
032C    3D 64 00                  CMP         AX,0x0064 
032F    74 45                     JE          L$29 
0331    99                        CWD         
0332    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0335    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0338    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
033B    99                        CWD         
033C    89 C3                     MOV         BX,AX 
033E    89 D1                     MOV         CX,DX 
0340    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0343    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0346    9A 00 00 00 00            CALL        __I4M 
034B    BB 64 00                  MOV         BX,0x0064 
034E    31 C9                     XOR         CX,CX 
0350    9A 00 00 00 00            CALL        __I4D 
0355    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0358    89 F8                     MOV         AX,DI 
035A    99                        CWD         
035B    89 C3                     MOV         BX,AX 
035D    89 D1                     MOV         CX,DX 
035F    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0362    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0365    9A 00 00 00 00            CALL        __I4M 
036A    BB 64 00                  MOV         BX,0x0064 
036D    31 C9                     XOR         CX,CX 
036F    9A 00 00 00 00            CALL        __I4D 
0374    89 C7                     MOV         DI,AX 
0376                          L$29:
0376    83 FF 01                  CMP         DI,0x0001 
0379    7D 03                     JGE         L$30 
037B    BF 01 00                  MOV         DI,0x0001 
037E                          L$30:
037E    83 7E FE 01               CMP         word ptr -0x2[BP],0x0001 
0382    7D 05                     JGE         L$31 
0384    C7 46 FE 01 00            MOV         word ptr -0x2[BP],0x0001 
0389                          L$31:
0389    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
038C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
038F    89 7E FC                  MOV         word ptr -0x4[BP],DI 
0392    C4 5C 04                  LES         BX,dword ptr 0x4[SI] 
0395    26 8B 07                  MOV         AX,word ptr ES:[BX] 
0398    85 C0                     TEST        AX,AX 
039A    74 3E                     JE          L$32 
039C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
039F    26 83 7F 02 00            CMP         word ptr ES:0x2[BX],0x0000 
03A4    75 34                     JNE         L$32 
03A6    89 F8                     MOV         AX,DI 
03A8    99                        CWD         
03A9    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
03AC    31 C9                     XOR         CX,CX 
03AE    9A 00 00 00 00            CALL        __I4M 
03B3    89 C3                     MOV         BX,AX 
03B5    89 56 F2                  MOV         word ptr -0xe[BP],DX 
03B8    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
03BB    99                        CWD         
03BC    89 46 F4                  MOV         word ptr -0xc[BP],AX 
03BF    89 D1                     MOV         CX,DX 
03C1    89 D8                     MOV         AX,BX 
03C3    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
03C6    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
03C9    9A 00 00 00 00            CALL        __I4D 
03CE    89 46 FC                  MOV         word ptr -0x4[BP],AX 
03D1    85 C0                     TEST        AX,AX 
03D3    7F 05                     JG          L$32 
03D5    C7 46 FC 01 00            MOV         word ptr -0x4[BP],0x0001 
03DA                          L$32:
03DA    C4 5C 04                  LES         BX,dword ptr 0x4[SI] 
03DD    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
03E1    85 C0                     TEST        AX,AX 
03E3    74 3D                     JE          L$33 
03E5    89 46 FC                  MOV         word ptr -0x4[BP],AX 
03E8    26 83 3F 00               CMP         word ptr ES:[BX],0x0000 
03EC    75 34                     JNE         L$33 
03EE    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
03F1    99                        CWD         
03F2    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
03F5    31 C9                     XOR         CX,CX 
03F7    9A 00 00 00 00            CALL        __I4M 
03FC    89 46 F4                  MOV         word ptr -0xc[BP],AX 
03FF    89 D3                     MOV         BX,DX 
0401    89 F8                     MOV         AX,DI 
0403    99                        CWD         
0404    89 C1                     MOV         CX,AX 
0406    89 D7                     MOV         DI,DX 
0408    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
040B    89 DA                     MOV         DX,BX 
040D    89 CB                     MOV         BX,CX 
040F    89 F9                     MOV         CX,DI 
0411    9A 00 00 00 00            CALL        __I4D 
0416    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0419    85 C0                     TEST        AX,AX 
041B    7F 05                     JG          L$33 
041D    C7 46 FA 01 00            MOV         word ptr -0x6[BP],0x0001 
0422                          L$33:
0422    C4 5C 04                  LES         BX,dword ptr 0x4[SI] 
0425    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0428    26 89 07                  MOV         word ptr ES:[BX],AX 
042B    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
042E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0431    89 47 02                  MOV         word ptr 0x2[BX],AX 
0434    89 EC                     MOV         SP,BP 
0436    5D                        POP         BP 
0437    5F                        POP         DI 
0438    5E                        POP         SI 
0439    CB                        RETF        

Routine Size: 378 bytes,    Routine Base: Decoder_TEXT + 02C0

No disassembly errors

List of external references

SYMBOL
-------
__345ncjImageDecoderUnion far * far imageDecoderUnion
			0004 0008 001C 0021 0026 002A 0048 004D 0065 0069 0084 0088 00A3 00A7 
__I4D			031F 0351 0370 03CA 0412 
__I4M			0314 0347 0366 03AF 03F8 
far GifDecoder::GifDecoder()
			009B 
far JpegDecoder::JpegDecoder()
			007C 
far PngDecoder::PngDecoder()
			00BA 
ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType )
			00E1 0153 
memcpy_			01D2 0200 
stricmp_		00D7 00F0 0108 0149 0162 017A 018D 
strlen_			0127 
VideoDriver far * far Platform::video
			0297 02E5 
void far * far operator new( int unsigned )
			0016 
void far * far operator new( int unsigned, void far * )
			006F 008E 00AD 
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
0000                          __345ncjImageDecoderUnion far * far imageDecoderUnion:

BSS Size: 4 bytes

Segment: Decoder_DATA1 PARA USE16 00000000 bytes

Segment: Decoder_DATA2 BYTE USE16 0000005C bytes
0000                          L$34:
0000    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
0010    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 69 6D te memory for im
0020    61 67 65 20 64 65 63 6F 64 65 72 00             age decoder.
002C                          L$35:
002C    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
0036                          L$36:
0036    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0040                          L$37:
0040    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
004B                          L$38:
004B    67 69 66 00                                     gif.
004F                          L$39:
004F    70 6E 67 00                                     png.
0053                          L$40:
0053    6A 70 65 67 00                                  jpeg.
0058                          L$41:
0058    6A 70 67 00                                     jpg.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned )
			Decoder_TEXT		0000019A
bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned )
			Decoder_TEXT		00000229
char signed const far ImageDecoder::colourDitherMatrix[]
			CONST2			00000000
char unsigned const far ImageDecoder::greyDitherMatrix[]
			CONST2			00000010
ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType )
			Decoder_TEXT		00000050
ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * )
			Decoder_TEXT		0000011E
ImageDecoder far * far ImageDecoder::CreateFromMIME( char const far * )
			Decoder_TEXT		000000C8
ImageDecoder far * far ImageDecoder::Get()
			Decoder_TEXT		00000046
void far ImageDecoder::Allocate()
			Decoder_TEXT		00000000
void far ImageDecoder::Begin( Image far *, bool )
			Decoder_TEXT		00000275
void far ImageDecoder::CalculateImageDimensions( int, int )
			Decoder_TEXT		000002C0
