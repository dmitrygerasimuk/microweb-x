Module: F:\DOS\MICROWEB\dev\src\HTTP.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: HTTP_TEXT BYTE USE16 000021F7 bytes
0000                          char const far * far SkipHeaderSpace( char const far * ):
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005                          L$1:
0005    8A 07                     MOV         AL,byte ptr [BX] 
0007    3C 20                     CMP         AL,0x20 
0009    74 04                     JE          L$2 
000B    3C 09                     CMP         AL,0x09 
000D    75 03                     JNE         L$3 
000F                          L$2:
000F    43                        INC         BX 
0010    EB F3                     JMP         L$1 
0012                          L$3:
0012    89 D8                     MOV         AX,BX 
0014    8C DA                     MOV         DX,DS 
0016    5B                        POP         BX 
0017    C3                        RET         
0018                          char const far * far HeaderValue( char const far * ):
0018    53                        PUSH        BX 
0019    BB 3A 00                  MOV         BX,0x003a 
001C    9A 00 00 00 00            CALL        strchr_ 
0021    85 D2                     TEST        DX,DX 
0023    75 0A                     JNE         L$4 
0025    85 C0                     TEST        AX,AX 
0027    75 06                     JNE         L$4 
0029    31 C0                     XOR         AX,AX 
002B    31 D2                     XOR         DX,DX 
002D    5B                        POP         BX 
002E    C3                        RET         
002F                          L$4:
002F    40                        INC         AX 
0030    E8 00 00                  CALL        char const far * far SkipHeaderSpace( char const far * ) 
0033    5B                        POP         BX 
0034    C3                        RET         
0035                          void far CopyCookieToken( char far *, int, char const far *, char const far * ):
0035    51                        PUSH        CX 
0036    56                        PUSH        SI 
0037    57                        PUSH        DI 
0038    55                        PUSH        BP 
0039    89 E5                     MOV         BP,SP 
003B    50                        PUSH        AX 
003C    89 C7                     MOV         DI,AX 
003E    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0041    31 C0                     XOR         AX,AX 
0043    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0046    8E C2                     MOV         ES,DX 
0048                          L$5:
0048    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
004B    3B 5E 0E                  CMP         BX,word ptr 0xe[BP] 
004E    73 1A                     JAE         L$6 
0050    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0053    4B                        DEC         BX 
0054    39 D8                     CMP         AX,BX 
0056    7D 12                     JGE         L$6 
0058    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
005B    89 C3                     MOV         BX,AX 
005D    FF 46 0A                  INC         word ptr 0xa[BP] 
0060    40                        INC         AX 
0061    01 FB                     ADD         BX,DI 
0063    8A 0C                     MOV         CL,byte ptr [SI] 
0065    26 88 0F                  MOV         byte ptr ES:[BX],CL 
0068    EB DE                     JMP         L$5 
006A                          L$6:
006A    8E DA                     MOV         DS,DX 
006C    89 FB                     MOV         BX,DI 
006E    01 C3                     ADD         BX,AX 
0070    C6 07 00                  MOV         byte ptr [BX],0x00 
0073    89 EC                     MOV         SP,BP 
0075    5D                        POP         BP 
0076    5F                        POP         DI 
0077    5E                        POP         SI 
0078    59                        POP         CX 
0079    C2 08 00                  RET         0x0008 
007C                          bool far CookieTokenFits( char const far *, char const far *, int ):
007C    55                        PUSH        BP 
007D    89 E5                     MOV         BP,SP 
007F    39 C3                     CMP         BX,AX 
0081    72 0B                     JB          L$7 
0083    29 C3                     SUB         BX,AX 
0085    3B 5E 04                  CMP         BX,word ptr 0x4[BP] 
0088    7D 04                     JGE         L$7 
008A    B0 01                     MOV         AL,0x01 
008C    EB 02                     JMP         L$8 
008E                          L$7:
008E    30 C0                     XOR         AL,AL 
0090                          L$8:
0090    5D                        POP         BP 
0091    C2 02 00                  RET         0x0002 
0094                          bool far CookiePathMatches( char const far *, char const far * ):
0094    56                        PUSH        SI 
0095    57                        PUSH        DI 
0096    55                        PUSH        BP 
0097    89 E5                     MOV         BP,SP 
0099    50                        PUSH        AX 
009A    50                        PUSH        AX 
009B    52                        PUSH        DX 
009C    89 DF                     MOV         DI,BX 
009E    89 4E FE                  MOV         word ptr -0x2[BP],CX 
00A1    89 D8                     MOV         AX,BX 
00A3    89 CA                     MOV         DX,CX 
00A5    9A 00 00 00 00            CALL        strlen_ 
00AA    89 C6                     MOV         SI,AX 
00AC    85 C0                     TEST        AX,AX 
00AE    75 08                     JNE         L$11 
00B0                          L$9:
00B0    B0 01                     MOV         AL,0x01 
00B2                          L$10:
00B2    89 EC                     MOV         SP,BP 
00B4    5D                        POP         BP 
00B5    5F                        POP         DI 
00B6    5E                        POP         SI 
00B7    C3                        RET         
00B8                          L$11:
00B8    50                        PUSH        AX 
00B9    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
00BC    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
00BF    9A 00 00 00 00            CALL        strncmp_ 
00C4    85 C0                     TEST        AX,AX 
00C6    75 24                     JNE         L$12 
00C8    83 FE 01                  CMP         SI,0x0001 
00CB    74 E3                     JE          L$9 
00CD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
00D0    89 FB                     MOV         BX,DI 
00D2    01 F3                     ADD         BX,SI 
00D4    80 7F FF 2F               CMP         byte ptr -0x1[BX],0x2f 
00D8    74 D6                     JE          L$9 
00DA    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
00DD    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
00E0    01 F3                     ADD         BX,SI 
00E2    8A 07                     MOV         AL,byte ptr [BX] 
00E4    84 C0                     TEST        AL,AL 
00E6    74 C8                     JE          L$9 
00E8    3C 2F                     CMP         AL,0x2f 
00EA    74 C4                     JE          L$9 
00EC                          L$12:
00EC    30 C0                     XOR         AL,AL 
00EE    EB C2                     JMP         L$10 
00F0                          bool far ParseHTTPStatusCode( char const far *, int far & ):
00F0    56                        PUSH        SI 
00F1    57                        PUSH        DI 
00F2    55                        PUSH        BP 
00F3    89 E5                     MOV         BP,SP 
00F5    50                        PUSH        AX 
00F6    50                        PUSH        AX 
00F7    89 C6                     MOV         SI,AX 
00F9    89 D7                     MOV         DI,DX 
00FB    89 4E FE                  MOV         word ptr -0x2[BP],CX 
00FE    31 D2                     XOR         DX,DX 
0100    31 C9                     XOR         CX,CX 
0102                          L$13:
0102    8E DF                     MOV         DS,DI 
0104    8A 04                     MOV         AL,byte ptr [SI] 
0106    84 C0                     TEST        AL,AL 
0108    74 36                     JE          L$14 
010A    83 F9 03                  CMP         CX,0x0003 
010D    7D 31                     JGE         L$14 
010F    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0112    C6 46 FD 00               MOV         byte ptr -0x3[BP],0x00 
0116    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0119    9A 00 00 00 00            CALL        isdigit_ 
011E    85 C0                     TEST        AX,AX 
0120    74 1E                     JE          L$14 
0122    8E DF                     MOV         DS,DI 
0124    8A 04                     MOV         AL,byte ptr [SI] 
0126    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0129    C6 46 FD 00               MOV         byte ptr -0x3[BP],0x00 
012D    89 D0                     MOV         AX,DX 
012F    BA 0A 00                  MOV         DX,0x000a 
0132    F7 EA                     IMUL        DX 
0134    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0137    83 EA 30                  SUB         DX,0x0030 
013A    01 C2                     ADD         DX,AX 
013C    46                        INC         SI 
013D    41                        INC         CX 
013E    EB C2                     JMP         L$13 
0140                          L$14:
0140    85 C9                     TEST        CX,CX 
0142    75 05                     JNE         L$15 
0144    30 C0                     XOR         AL,AL 
0146    E9 69 FF                  JMP         L$10 
0149                          L$15:
0149    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
014C    89 17                     MOV         word ptr [BX],DX 
014E    E9 5F FF                  JMP         L$9 
0151                          bool far IsRecentHTTPActivity( long unsigned ):
0151    53                        PUSH        BX 
0152    51                        PUSH        CX 
0153    89 C1                     MOV         CX,AX 
0155    89 D3                     MOV         BX,DX 
0157    89 D0                     MOV         AX,DX 
0159    09 C8                     OR          AX,CX 
015B    74 15                     JE          L$16 
015D    9A 00 00 00 00            CALL        clock_ 
0162    29 C8                     SUB         AX,CX 
0164    19 DA                     SBB         DX,BX 
0166    75 0A                     JNE         L$16 
0168    3D F4 01                  CMP         AX,0x01f4 
016B    77 05                     JA          L$16 
016D    B0 01                     MOV         AL,0x01 
016F    59                        POP         CX 
0170    5B                        POP         BX 
0171    C3                        RET         
0172                          L$16:
0172    30 C0                     XOR         AL,AL 
0174    59                        POP         CX 
0175    5B                        POP         BX 
0176    C3                        RET         

Routine Size: 375 bytes,    Routine Base: HTTP_TEXT + 0000

0177                          far HTTPRequest::HTTPRequest():
0177    53                        PUSH        BX 
0178    89 C3                     MOV         BX,AX 
017A    8E DA                     MOV         DS,DX 
017C    C7 07 00 00               MOV         word ptr [BX],0x0000 
0180    43                        INC         BX 
0181    43                        INC         BX 
0182    C6 07 00                  MOV         byte ptr [BX],0x00 
0185    4B                        DEC         BX 
0186    4B                        DEC         BX 
0187    C7 87 58 04 00 00         MOV         word ptr 0x458[BX],0x0000 
018D    C7 87 5A 04 00 00         MOV         word ptr 0x45a[BX],0x0000 
0193    C7 87 80 06 00 00         MOV         word ptr 0x680[BX],0x0000 
0199    C7 87 82 06 00 00         MOV         word ptr 0x682[BX],0x0000 
019F    C7 87 9E 08 20 4E         MOV         word ptr 0x89e[BX],0x4e20 
01A5    C7 87 A0 08 00 00         MOV         word ptr 0x8a0[BX],0x0000 
01AB    C6 87 A2 08 00            MOV         byte ptr 0x8a2[BX],0x00 
01B0    C6 87 AE 08 00            MOV         byte ptr 0x8ae[BX],0x00 
01B5    C6 87 5F 06 00            MOV         byte ptr 0x65f[BX],0x00 
01BA    89 D8                     MOV         AX,BX 
01BC    5B                        POP         BX 
01BD    CB                        RETF        

Routine Size: 71 bytes,    Routine Base: HTTP_TEXT + 0177

01BE                          void far HTTPRequest::Reset():
01BE    53                        PUSH        BX 
01BF    89 C3                     MOV         BX,AX 
01C1    8E DA                     MOV         DS,DX 
01C3    C7 87 84 08 00 00         MOV         word ptr 0x884[BX],0x0000 
01C9    C7 87 86 08 FF FF         MOV         word ptr 0x886[BX],0xffff 
01CF    C7 87 88 08 00 00         MOV         word ptr 0x888[BX],0x0000 
01D5    C7 87 8A 08 00 00         MOV         word ptr 0x88a[BX],0x0000 
01DB    C7 87 8C 08 00 00         MOV         word ptr 0x88c[BX],0x0000 
01E1    C7 87 8E 08 00 00         MOV         word ptr 0x88e[BX],0x0000 
01E7    C7 87 90 08 00 00         MOV         word ptr 0x890[BX],0x0000 
01ED    C6 87 5E 04 00            MOV         byte ptr 0x45e[BX],0x00 
01F2    8A 87 AE 08               MOV         AL,byte ptr 0x8ae[BX] 
01F6    88 87 5E 06               MOV         byte ptr 0x65e[BX],AL 
01FA    C6 87 5F 06 00            MOV         byte ptr 0x65f[BX],0x00 
01FF    C7 87 96 08 00 00         MOV         word ptr 0x896[BX],0x0000 
0205    C7 87 98 08 00 00         MOV         word ptr 0x898[BX],0x0000 
020B    C7 87 9A 08 00 00         MOV         word ptr 0x89a[BX],0x0000 
0211    C7 87 9C 08 00 00         MOV         word ptr 0x89c[BX],0x0000 
0217    5B                        POP         BX 
0218    CB                        RETF        

Routine Size: 91 bytes,    Routine Base: HTTP_TEXT + 01BE

0219                          void far HTTPRequest::WriteLine( char const far *, ... ):
0219    53                        PUSH        BX 
021A    51                        PUSH        CX 
021B    52                        PUSH        DX 
021C    56                        PUSH        SI 
021D    57                        PUSH        DI 
021E    55                        PUSH        BP 
021F    89 E5                     MOV         BP,SP 
0221    50                        PUSH        AX 
0222    50                        PUSH        AX 
0223    8B 76 10                  MOV         SI,word ptr 0x10[BP] 
0226    8B 7E 12                  MOV         DI,word ptr 0x12[BP] 
0229    8D 5E 18                  LEA         BX,0x18[BP] 
022C    89 5E FC                  MOV         word ptr -0x4[BP],BX 
022F    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
0232    B9 00 02                  MOV         CX,0x0200 
0235    8E DF                     MOV         DS,DI 
0237    2B 8C 84 08               SUB         CX,word ptr 0x884[SI] 
023B    49                        DEC         CX 
023C    49                        DEC         CX 
023D    8D 5E FC                  LEA         BX,-0x4[BP] 
0240    16                        PUSH        SS 
0241    53                        PUSH        BX 
0242    FF 76 16                  PUSH        word ptr 0x16[BP] 
0245    FF 76 14                  PUSH        word ptr 0x14[BP] 
0248    8D 84 84 06               LEA         AX,0x684[SI] 
024C    03 84 84 08               ADD         AX,word ptr 0x884[SI] 
0250    89 CB                     MOV         BX,CX 
0252    89 FA                     MOV         DX,DI 
0254    9A 00 00 00 00            CALL        vsnprintf_ 
0259    89 C3                     MOV         BX,AX 
025B    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0260    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
0265    85 C0                     TEST        AX,AX 
0267    7C 04                     JL          L$17 
0269    39 C8                     CMP         AX,CX 
026B    7C 15                     JL          L$18 
026D                          L$17:
026D    BB 09 00                  MOV         BX,0x0009 
0270    89 F0                     MOV         AX,SI 
0272    89 FA                     MOV         DX,DI 
0274    0E                        PUSH        CS 
0275    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0278    8E DF                     MOV         DS,DI 
027A    C7 84 86 08 FF FF         MOV         word ptr 0x886[SI],0xffff 
0280    EB 3B                     JMP         L$20 
0282                          L$18:
0282    8E DF                     MOV         DS,DI 
0284    83 BC 86 08 FF            CMP         word ptr 0x886[SI],0xffff 
0289    75 06                     JNE         L$19 
028B    C7 84 86 08 00 00         MOV         word ptr 0x886[SI],0x0000 
0291                          L$19:
0291    8E DF                     MOV         DS,DI 
0293    01 9C 84 08               ADD         word ptr 0x884[SI],BX 
0297    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
029B    89 C3                     MOV         BX,AX 
029D    43                        INC         BX 
029E    89 9C 84 08               MOV         word ptr 0x884[SI],BX 
02A2    89 F3                     MOV         BX,SI 
02A4    01 C3                     ADD         BX,AX 
02A6    C6 87 84 06 0D            MOV         byte ptr 0x684[BX],0x0d 
02AB    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
02AF    89 C3                     MOV         BX,AX 
02B1    43                        INC         BX 
02B2    89 9C 84 08               MOV         word ptr 0x884[SI],BX 
02B6    01 C6                     ADD         SI,AX 
02B8    C6 84 84 06 0A            MOV         byte ptr 0x684[SI],0x0a 
02BD                          L$20:
02BD    89 EC                     MOV         SP,BP 
02BF    5D                        POP         BP 
02C0    5F                        POP         DI 
02C1    5E                        POP         SI 
02C2    5A                        POP         DX 
02C3    59                        POP         CX 
02C4    5B                        POP         BX 
02C5    CB                        RETF        

Routine Size: 173 bytes,    Routine Base: HTTP_TEXT + 0219

02C6                          bool far HTTPRequest::SendPendingWrites():
02C6    53                        PUSH        BX 
02C7    51                        PUSH        CX 
02C8    56                        PUSH        SI 
02C9    57                        PUSH        DI 
02CA    55                        PUSH        BP 
02CB    89 E5                     MOV         BP,SP 
02CD    83 EC 06                  SUB         SP,0x0006 
02D0    89 C6                     MOV         SI,AX 
02D2    89 56 FE                  MOV         word ptr -0x2[BP],DX 
02D5    8E DA                     MOV         DS,DX 
02D7    8B 84 58 04               MOV         AX,word ptr 0x458[SI] 
02DB    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
02DF    85 D2                     TEST        DX,DX 
02E1    75 04                     JNE         L$21 
02E3    85 C0                     TEST        AX,AX 
02E5    74 68                     JE          L$22 
02E7                          L$21:
02E7    83 BC 86 08 00            CMP         word ptr 0x886[SI],0x0000 
02EC    7C 61                     JL          L$22 
02EE    89 C7                     MOV         DI,AX 
02F0    8E DA                     MOV         DS,DX 
02F2    8B 05                     MOV         AX,word ptr [DI] 
02F4    89 46 FA                  MOV         word ptr -0x6[BP],AX 
02F7    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
02FA    89 46 FC                  MOV         word ptr -0x4[BP],AX 
02FD    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0300    26 8B 84 84 08            MOV         AX,word ptr ES:0x884[SI] 
0305    26 2B 84 86 08            SUB         AX,word ptr ES:0x886[SI] 
030A    50                        PUSH        AX 
030B    8D 9C 84 06               LEA         BX,0x684[SI] 
030F    26 03 9C 86 08            ADD         BX,word ptr ES:0x886[SI] 
0314    8C C1                     MOV         CX,ES 
0316    89 F8                     MOV         AX,DI 
0318    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
031B    FF 1D                     CALL        dword ptr [DI] 
031D    89 C3                     MOV         BX,AX 
031F    85 C0                     TEST        AX,AX 
0321    7E 2E                     JLE         L$23 
0323    9A 00 00 00 00            CALL        clock_ 
0328    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
032B    89 84 8A 08               MOV         word ptr 0x88a[SI],AX 
032F    89 94 8C 08               MOV         word ptr 0x88c[SI],DX 
0333    01 9C 86 08               ADD         word ptr 0x886[SI],BX 
0337    8B 84 86 08               MOV         AX,word ptr 0x886[SI] 
033B    3B 84 84 08               CMP         AX,word ptr 0x884[SI] 
033F    7C 29                     JL          L$24 
0341    C7 84 86 08 FF FF         MOV         word ptr 0x886[SI],0xffff 
0347    C7 84 84 08 00 00         MOV         word ptr 0x884[SI],0x0000 
034D    EB 1B                     JMP         L$24 
034F                          L$22:
034F    EB 31                     JMP         L$30 
0351                          L$23:
0351    7D 17                     JGE         L$24 
0353    BB 09 00                  MOV         BX,0x0009 
0356    89 F0                     MOV         AX,SI 
0358    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
035B    0E                        PUSH        CS 
035C    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
035F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0362    C7 84 86 08 FF FF         MOV         word ptr 0x886[SI],0xffff 
0368    EB 14                     JMP         L$29 
036A                          L$24:
036A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
036D    83 BC 86 08 00            CMP         word ptr 0x886[SI],0x0000 
0372    7C 0A                     JL          L$29 
0374                          L$25:
0374    B0 01                     MOV         AL,0x01 
0376                          L$26:
0376    89 EC                     MOV         SP,BP 
0378                          L$27:
0378    5D                        POP         BP 
0379                          L$28:
0379    5F                        POP         DI 
037A    5E                        POP         SI 
037B    59                        POP         CX 
037C    5B                        POP         BX 
037D    CB                        RETF        
037E                          L$29:
037E    30 C0                     XOR         AL,AL 
0380    EB F4                     JMP         L$26 
0382                          L$30:
0382    30 C0                     XOR         AL,AL 
0384    EB F0                     JMP         L$26 

Routine Size: 192 bytes,    Routine Base: HTTP_TEXT + 02C6

0386                          bool far HTTPRequest::SendRequestContent():
0386    53                        PUSH        BX 
0387    51                        PUSH        CX 
0388    56                        PUSH        SI 
0389    57                        PUSH        DI 
038A    55                        PUSH        BP 
038B    89 E5                     MOV         BP,SP 
038D    83 EC 08                  SUB         SP,0x0008 
0390    89 C6                     MOV         SI,AX 
0392    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0395    8E DA                     MOV         DS,DX 
0397    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
039B    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
039F    85 C0                     TEST        AX,AX 
03A1    75 04                     JNE         L$31 
03A3    85 D2                     TEST        DX,DX 
03A5    74 DB                     JE          L$30 
03A7                          L$31:
03A7    8B 94 80 06               MOV         DX,word ptr 0x680[SI] 
03AB    8B 84 82 06               MOV         AX,word ptr 0x682[SI] 
03AF    85 C0                     TEST        AX,AX 
03B1    75 04                     JNE         L$32 
03B3    85 D2                     TEST        DX,DX 
03B5    74 CB                     JE          L$30 
03B7                          L$32:
03B7    89 D3                     MOV         BX,DX 
03B9    8E D8                     MOV         DS,AX 
03BB    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
03BE    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
03C1    85 D2                     TEST        DX,DX 
03C3    75 04                     JNE         L$33 
03C5    85 C0                     TEST        AX,AX 
03C7    74 B9                     JE          L$30 
03C9                          L$33:
03C9    9A 00 00 00 00            CALL        strlen_ 
03CE    89 46 FC                  MOV         word ptr -0x4[BP],AX 
03D1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03D4    3B 84 88 08               CMP         AX,word ptr 0x888[SI] 
03D8    7E A8                     JLE         L$30 
03DA    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
03DE    8B 15                     MOV         DX,word ptr [DI] 
03E0    89 56 FA                  MOV         word ptr -0x6[BP],DX 
03E3    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
03E6    89 56 F8                  MOV         word ptr -0x8[BP],DX 
03E9    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
03EC    26 2B 84 88 08            SUB         AX,word ptr ES:0x888[SI] 
03F1    50                        PUSH        AX 
03F2    26 C4 9C 80 06            LES         BX,dword ptr ES:0x680[SI] 
03F7    26 8B 47 04               MOV         AX,word ptr ES:0x4[BX] 
03FB    26 8B 4F 06               MOV         CX,word ptr ES:0x6[BX] 
03FF    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0402    89 C3                     MOV         BX,AX 
0404    26 03 9C 88 08            ADD         BX,word ptr ES:0x888[SI] 
0409    89 F8                     MOV         AX,DI 
040B    8C DA                     MOV         DX,DS 
040D    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0410    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
0413    FF 1D                     CALL        dword ptr [DI] 
0415    89 C3                     MOV         BX,AX 
0417    85 C0                     TEST        AX,AX 
0419    7E 16                     JLE         L$34 
041B    9A 00 00 00 00            CALL        clock_ 
0420    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0423    89 84 8A 08               MOV         word ptr 0x88a[SI],AX 
0427    89 94 8C 08               MOV         word ptr 0x88c[SI],DX 
042B    01 9C 88 08               ADD         word ptr 0x888[SI],BX 
042F    EB 0E                     JMP         L$35 
0431                          L$34:
0431    7D 0C                     JGE         L$35 
0433    BB 09 00                  MOV         BX,0x0009 
0436    89 F0                     MOV         AX,SI 
0438    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
043B    0E                        PUSH        CS 
043C    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
043F                          L$35:
043F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0442    80 3C 04                  CMP         byte ptr [SI],0x04 
0445    75 03                     JNE         L$37 
0447                          L$36:
0447    E9 38 FF                  JMP         L$30 
044A                          L$37:
044A    8B 84 88 08               MOV         AX,word ptr 0x888[SI] 
044E    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0451    7D F4                     JGE         L$36 
0453    E9 1E FF                  JMP         L$25 

Routine Size: 208 bytes,    Routine Base: HTTP_TEXT + 0386

0456                          bool far HTTPRequest::IsSending() const:
0456    53                        PUSH        BX 
0457    51                        PUSH        CX 
0458    89 C3                     MOV         BX,AX 
045A    89 D1                     MOV         CX,DX 
045C    8E DA                     MOV         DS,DX 
045E    8B 87 8A 08               MOV         AX,word ptr 0x88a[BX] 
0462    8B 97 8C 08               MOV         DX,word ptr 0x88c[BX] 
0466    E8 00 00                  CALL        bool far IsRecentHTTPActivity( long unsigned ) 
0469    84 C0                     TEST        AL,AL 
046B    75 24                     JNE         L$39 
046D    8E D9                     MOV         DS,CX 
046F    8B 87 58 04               MOV         AX,word ptr 0x458[BX] 
0473    8B 97 5A 04               MOV         DX,word ptr 0x45a[BX] 
0477    85 D2                     TEST        DX,DX 
0479    75 04                     JNE         L$38 
047B    85 C0                     TEST        AX,AX 
047D    74 17                     JE          L$40 
047F                          L$38:
047F    83 BF 86 08 00            CMP         word ptr 0x886[BX],0x0000 
0484    7D 0B                     JGE         L$39 
0486    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0489    3C 11                     CMP         AL,0x11 
048B    74 04                     JE          L$39 
048D    3C 12                     CMP         AL,0x12 
048F    75 05                     JNE         L$40 
0491                          L$39:
0491    B0 01                     MOV         AL,0x01 
0493    59                        POP         CX 
0494    5B                        POP         BX 
0495    CB                        RETF        
0496                          L$40:
0496    30 C0                     XOR         AL,AL 
0498    59                        POP         CX 
0499    5B                        POP         BX 
049A    CB                        RETF        

Routine Size: 69 bytes,    Routine Base: HTTP_TEXT + 0456

049B                          bool far HTTPRequest::IsReceiving() const:
049B    53                        PUSH        BX 
049C    51                        PUSH        CX 
049D    89 C3                     MOV         BX,AX 
049F    89 D1                     MOV         CX,DX 
04A1    8E DA                     MOV         DS,DX 
04A3    8B 87 8E 08               MOV         AX,word ptr 0x88e[BX] 
04A7    8B 97 90 08               MOV         DX,word ptr 0x890[BX] 
04AB    E8 00 00                  CALL        bool far IsRecentHTTPActivity( long unsigned ) 
04AE    84 C0                     TEST        AL,AL 
04B0    75 2E                     JNE         L$42 
04B2    8E D9                     MOV         DS,CX 
04B4    8B 87 58 04               MOV         AX,word ptr 0x458[BX] 
04B8    8B 97 5A 04               MOV         DX,word ptr 0x45a[BX] 
04BC    85 D2                     TEST        DX,DX 
04BE    75 04                     JNE         L$41 
04C0    85 C0                     TEST        AX,AX 
04C2    74 21                     JE          L$43 
04C4                          L$41:
04C4    80 3F 02                  CMP         byte ptr [BX],0x02 
04C7    74 17                     JE          L$42 
04C9    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
04CC    3C 13                     CMP         AL,0x13 
04CE    74 10                     JE          L$42 
04D0    3C 14                     CMP         AL,0x14 
04D2    74 0C                     JE          L$42 
04D4    3C 15                     CMP         AL,0x15 
04D6    74 08                     JE          L$42 
04D8    3C 16                     CMP         AL,0x16 
04DA    74 04                     JE          L$42 
04DC    3C 17                     CMP         AL,0x17 
04DE    75 05                     JNE         L$43 
04E0                          L$42:
04E0    B0 01                     MOV         AL,0x01 
04E2    59                        POP         CX 
04E3    5B                        POP         BX 
04E4    CB                        RETF        
04E5                          L$43:
04E5    30 C0                     XOR         AL,AL 
04E7    59                        POP         CX 
04E8    5B                        POP         BX 
04E9    CB                        RETF        

Routine Size: 79 bytes,    Routine Base: HTTP_TEXT + 049B

04EA                          void far HTTPRequest::SetResponseTimeoutSeconds( int ):
04EA    51                        PUSH        CX 
04EB    56                        PUSH        SI 
04EC    89 C6                     MOV         SI,AX 
04EE    8E DA                     MOV         DS,DX 
04F0    89 D8                     MOV         AX,BX 
04F2    85 DB                     TEST        BX,BX 
04F4    7F 0F                     JG          L$44 
04F6    C7 84 9E 08 20 4E         MOV         word ptr 0x89e[SI],0x4e20 
04FC    C7 84 A0 08 00 00         MOV         word ptr 0x8a0[SI],0x0000 
0502    5E                        POP         SI 
0503    59                        POP         CX 
0504    CB                        RETF        
0505                          L$44:
0505    99                        CWD         
0506    BB E8 03                  MOV         BX,0x03e8 
0509    31 C9                     XOR         CX,CX 
050B    9A 00 00 00 00            CALL        __U4M 
0510    89 84 9E 08               MOV         word ptr 0x89e[SI],AX 
0514    89 94 A0 08               MOV         word ptr 0x8a0[SI],DX 
0518    5E                        POP         SI 
0519    59                        POP         CX 
051A    CB                        RETF        

Routine Size: 49 bytes,    Routine Base: HTTP_TEXT + 04EA

051B                          void far HTTPRequest::SetRejectHTTPSRedirects( bool ):
051B    56                        PUSH        SI 
051C    89 C6                     MOV         SI,AX 
051E    8E DA                     MOV         DS,DX 
0520    84 DB                     TEST        BL,BL 
0522    74 04                     JE          L$45 
0524    B0 01                     MOV         AL,0x01 
0526    EB 02                     JMP         L$46 
0528                          L$45:
0528    30 C0                     XOR         AL,AL 
052A                          L$46:
052A    88 84 A2 08               MOV         byte ptr 0x8a2[SI],AL 
052E    5E                        POP         SI 
052F    CB                        RETF        

Routine Size: 21 bytes,    Routine Base: HTTP_TEXT + 051B

0530                          void far HTTPRequest::LogCookieRejected( char const far *, char const far * ):
0530    56                        PUSH        SI 
0531    55                        PUSH        BP 
0532    89 E5                     MOV         BP,SP 
0534    89 CE                     MOV         SI,CX 
0536    36 8A 0E 01 00            MOV         CL,byte ptr SS:AppConfig far App::config+0x1 
053B    D0 E9                     SHR         CL,0x01 
053D    D0 E9                     SHR         CL,0x01 
053F    80 E1 01                  AND         CL,0x01 
0542    74 25                     JE          L$47 
0544    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0547    FF 76 08                  PUSH        word ptr 0x8[BP] 
054A    89 C1                     MOV         CX,AX 
054C    81 C1 52 02               ADD         CX,0x0252 
0550    52                        PUSH        DX 
0551    51                        PUSH        CX 
0552    05 02 02                  ADD         AX,0x0202 
0555    52                        PUSH        DX 
0556    50                        PUSH        AX 
0557    56                        PUSH        SI 
0558    53                        PUSH        BX 
0559    B8 00 00                  MOV         AX,HTTP_DATA2 
055C    50                        PUSH        AX 
055D    B8 00 00                  MOV         AX,offset L$388 
0560    50                        PUSH        AX 
0561    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0566    83 C4 14                  ADD         SP,0x0014 
0569                          L$47:
0569    5D                        POP         BP 
056A    5E                        POP         SI 
056B    CA 04 00                  RETF        0x0004 

Routine Size: 62 bytes,    Routine Base: HTTP_TEXT + 0530

056E                          void far HTTPRequest::StoreCookie( char const far * ):
056E    56                        PUSH        SI 
056F    57                        PUSH        DI 
0570    55                        PUSH        BP 
0571    89 E5                     MOV         BP,SP 
0573    83 EC 30                  SUB         SP,0x0030 
0576    50                        PUSH        AX 
0577    52                        PUSH        DX 
0578    53                        PUSH        BX 
0579    51                        PUSH        CX 
057A    89 D8                     MOV         AX,BX 
057C    89 CA                     MOV         DX,CX 
057E    E8 00 00                  CALL        char const far * far SkipHeaderSpace( char const far * ) 
0581    89 C6                     MOV         SI,AX 
0583    89 D1                     MOV         CX,DX 
0585    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0588    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
058B    BB 3D 00                  MOV         BX,0x003d 
058E    9A 00 00 00 00            CALL        strchr_ 
0593    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0596    89 56 DE                  MOV         word ptr -0x22[BP],DX 
0599    85 D2                     TEST        DX,DX 
059B    75 04                     JNE         L$48 
059D    85 C0                     TEST        AX,AX 
059F    74 08                     JE          L$49 
05A1                          L$48:
05A1    39 CA                     CMP         DX,CX 
05A3    75 1D                     JNE         L$51 
05A5    39 F0                     CMP         AX,SI 
05A7    75 19                     JNE         L$51 
05A9                          L$49:
05A9    FF 76 C8                  PUSH        word ptr -0x38[BP] 
05AC    FF 76 CA                  PUSH        word ptr -0x36[BP] 
05AF    BB 42 00                  MOV         BX,offset L$389 
05B2                          L$50:
05B2    B9 00 00                  MOV         CX,HTTP_DATA2 
05B5    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
05B8    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
05BB    0E                        PUSH        CS 
05BC    E8 00 00                  CALL        void far HTTPRequest::LogCookieRejected( char const far *, char const far * ) 
05BF    E9 E5 02                  JMP         L$78 
05C2                          L$51:
05C2    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
05C5    40                        INC         AX 
05C6    89 46 E8                  MOV         word ptr -0x18[BP],AX 
05C9    89 46 F8                  MOV         word ptr -0x8[BP],AX 
05CC    89 56 F2                  MOV         word ptr -0xe[BP],DX 
05CF    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
05D2                          L$52:
05D2    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
05D5    8A 07                     MOV         AL,byte ptr [BX] 
05D7    84 C0                     TEST        AL,AL 
05D9    74 09                     JE          L$53 
05DB    3C 3B                     CMP         AL,0x3b 
05DD    74 05                     JE          L$53 
05DF    FF 46 F8                  INC         word ptr -0x8[BP] 
05E2    EB EE                     JMP         L$52 
05E4                          L$53:
05E4    B8 20 00                  MOV         AX,0x0020 
05E7    50                        PUSH        AX 
05E8    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
05EB    8B 4E DE                  MOV         CX,word ptr -0x22[BP] 
05EE    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
05F1    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
05F4    E8 00 00                  CALL        bool far CookieTokenFits( char const far *, char const far *, int ) 
05F7    84 C0                     TEST        AL,AL 
05F9    74 17                     JE          L$54 
05FB    B8 60 00                  MOV         AX,0x0060 
05FE    50                        PUSH        AX 
05FF    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0602    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0605    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0608    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
060B    E8 00 00                  CALL        bool far CookieTokenFits( char const far *, char const far *, int ) 
060E    84 C0                     TEST        AL,AL 
0610    75 0B                     JNE         L$55 
0612                          L$54:
0612    FF 76 C8                  PUSH        word ptr -0x38[BP] 
0615    FF 76 CA                  PUSH        word ptr -0x36[BP] 
0618    BB 4C 00                  MOV         BX,offset L$390 
061B    EB 95                     JMP         L$50 
061D                          L$55:
061D    C7 46 F4 56 00            MOV         word ptr -0xc[BP],offset L$391 
0622    B8 00 00                  MOV         AX,HTTP_DATA2 
0625    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0628    89 46 FA                  MOV         word ptr -0x6[BP],AX 
062B    BF 56 00                  MOV         DI,offset L$391 
062E    47                        INC         DI 
062F    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0632    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0635                          L$56:
0635    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0638                          L$57:
0638    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
063B    8A 04                     MOV         AL,byte ptr [SI] 
063D    84 C0                     TEST        AL,AL 
063F    74 50                     JE          L$60 
0641    3C 3B                     CMP         AL,0x3b 
0643    75 01                     JNE         L$58 
0645    46                        INC         SI 
0646                          L$58:
0646    89 F0                     MOV         AX,SI 
0648    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
064B    E8 00 00                  CALL        char const far * far SkipHeaderSpace( char const far * ) 
064E    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0651    89 C6                     MOV         SI,AX 
0653    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0656    B8 05 00                  MOV         AX,0x0005 
0659    50                        PUSH        AX 
065A    BB 58 00                  MOV         BX,offset L$392 
065D    B9 00 00                  MOV         CX,HTTP_DATA2 
0660    89 F0                     MOV         AX,SI 
0662    9A 00 00 00 00            CALL        strnicmp_ 
0667    85 C0                     TEST        AX,AX 
0669    75 52                     JNE         L$63 
066B    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
066E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0671    89 F0                     MOV         AX,SI 
0673    05 05 00                  ADD         AX,0x0005 
0676    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0679    89 C7                     MOV         DI,AX 
067B    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
067E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0681    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0684                          L$59:
0684    8A 05                     MOV         AL,byte ptr [DI] 
0686    84 C0                     TEST        AL,AL 
0688    74 09                     JE          L$61 
068A    3C 3B                     CMP         AL,0x3b 
068C    74 05                     JE          L$61 
068E    47                        INC         DI 
068F    EB F3                     JMP         L$59 
0691                          L$60:
0691    EB 3D                     JMP         L$67 
0693                          L$61:
0693    B8 40 00                  MOV         AX,0x0040 
0696    50                        PUSH        AX 
0697    89 FB                     MOV         BX,DI 
0699    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
069C    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
069F    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
06A2    E8 00 00                  CALL        bool far CookieTokenFits( char const far *, char const far *, int ) 
06A5    84 C0                     TEST        AL,AL 
06A7    75 0C                     JNE         L$62 
06A9    FF 76 C8                  PUSH        word ptr -0x38[BP] 
06AC    FF 76 CA                  PUSH        word ptr -0x36[BP] 
06AF    BB 5E 00                  MOV         BX,offset L$393 
06B2    E9 FD FE                  JMP         L$50 
06B5                          L$62:
06B5    89 FE                     MOV         SI,DI 
06B7    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
06BA    E9 78 FF                  JMP         L$56 
06BD                          L$63:
06BD    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
06C0                          L$64:
06C0    8A 04                     MOV         AL,byte ptr [SI] 
06C2    84 C0                     TEST        AL,AL 
06C4    75 03                     JNE         L$66 
06C6                          L$65:
06C6    E9 6F FF                  JMP         L$57 
06C9                          L$66:
06C9    3C 3B                     CMP         AL,0x3b 
06CB    74 F9                     JE          L$65 
06CD    46                        INC         SI 
06CE    EB F0                     JMP         L$64 
06D0                          L$67:
06D0    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
06D3    2B 46 EE                  SUB         AX,word ptr -0x12[BP] 
06D6    89 46 D0                  MOV         word ptr -0x30[BP],AX 
06D9    89 F8                     MOV         AX,DI 
06DB    2B 46 F4                  SUB         AX,word ptr -0xc[BP] 
06DE    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
06E1    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
06E4    2B 5E E8                  SUB         BX,word ptr -0x18[BP] 
06E7    89 5E D4                  MOV         word ptr -0x2c[BP],BX 
06EA    C7 46 F6 FF FF            MOV         word ptr -0xa[BP],0xffff 
06EF    30 C0                     XOR         AL,AL 
06F1    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
06F4    30 E4                     XOR         AH,AH 
06F6    89 46 EC                  MOV         word ptr -0x14[BP],AX 
06F9    8C D6                     MOV         SI,SS 
06FB    EB 0C                     JMP         L$69 
06FD                          L$68:
06FD    FF 46 EC                  INC         word ptr -0x14[BP] 
0700    83 7E EC 10               CMP         word ptr -0x14[BP],0x0010 
0704    7C 03                     JL          L$69 
0706    E9 93 00                  JMP         L$71 
0709                          L$69:
0709    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
070C    BA 11 01                  MOV         DX,0x0111 
070F    F7 EA                     IMUL        DX 
0711    89 C3                     MOV         BX,AX 
0713    36 80 BF 00 00 00         CMP         byte ptr SS:StoredCookie far httpCookies[][BX],0x00 
0719    74 E2                     JE          L$68 
071B    8B 56 CE                  MOV         DX,word ptr -0x32[BP] 
071E    81 C2 02 02               ADD         DX,0x0202 
0722    B8 00 00                  MOV         AX,offset StoredCookie far httpCookies[] 
0725    01 D8                     ADD         AX,BX 
0727    89 46 E0                  MOV         word ptr -0x20[BP],AX 
072A    40                        INC         AX 
072B    89 D3                     MOV         BX,DX 
072D    8B 4E CC                  MOV         CX,word ptr -0x34[BP] 
0730    8C D2                     MOV         DX,SS 
0732    9A 00 00 00 00            CALL        stricmp_ 
0737    85 C0                     TEST        AX,AX 
0739    75 C2                     JNE         L$68 
073B    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
073E    05 51 00                  ADD         AX,0x0051 
0741    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0744    8C D2                     MOV         DX,SS 
0746    9A 00 00 00 00            CALL        strlen_ 
074B    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
074E    75 AD                     JNE         L$68 
0750    50                        PUSH        AX 
0751    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0754    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
0757    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
075A    8C D2                     MOV         DX,SS 
075C    9A 00 00 00 00            CALL        strncmp_ 
0761    85 C0                     TEST        AX,AX 
0763    75 98                     JNE         L$68 
0765    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
0768    05 91 00                  ADD         AX,0x0091 
076B    89 46 DC                  MOV         word ptr -0x24[BP],AX 
076E    8C D2                     MOV         DX,SS 
0770    9A 00 00 00 00            CALL        strlen_ 
0775    3B 46 D0                  CMP         AX,word ptr -0x30[BP] 
0778    75 83                     JNE         L$68 
077A    50                        PUSH        AX 
077B    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
077E    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
0781    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0784    8C D2                     MOV         DX,SS 
0786    9A 00 00 00 00            CALL        strnicmp_ 
078B    85 C0                     TEST        AX,AX 
078D    74 03                     JE          L$70 
078F    E9 6B FF                  JMP         L$68 
0792                          L$70:
0792    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0795    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0798    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
079C                          L$71:
079C    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
07A0    7D 1E                     JGE         L$74 
07A2    31 DB                     XOR         BX,BX 
07A4    EB 06                     JMP         L$73 
07A6                          L$72:
07A6    43                        INC         BX 
07A7    83 FB 10                  CMP         BX,0x0010 
07AA    7D 14                     JGE         L$74 
07AC                          L$73:
07AC    89 D8                     MOV         AX,BX 
07AE    BA 11 01                  MOV         DX,0x0111 
07B1    F7 EA                     IMUL        DX 
07B3    89 C6                     MOV         SI,AX 
07B5    36 80 BC 00 00 00         CMP         byte ptr SS:StoredCookie far httpCookies[][SI],0x00 
07BB    75 E9                     JNE         L$72 
07BD    89 5E F6                  MOV         word ptr -0xa[BP],BX 
07C0                          L$74:
07C0    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
07C4    7D 17                     JGE         L$75 
07C6    36 A1 00 00               MOV         AX,word ptr SS:int far nextCookieSlot 
07CA    89 46 F6                  MOV         word ptr -0xa[BP],AX 
07CD    40                        INC         AX 
07CE    36 A3 00 00               MOV         word ptr SS:int far nextCookieSlot,AX 
07D2    3D 10 00                  CMP         AX,0x0010 
07D5    7C 06                     JL          L$75 
07D7    31 C0                     XOR         AX,AX 
07D9    36 A3 00 00               MOV         word ptr SS:int far nextCookieSlot,AX 
07DD                          L$75:
07DD    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
07E0    BA 11 01                  MOV         DX,0x0111 
07E3    F7 EA                     IMUL        DX 
07E5    8C 56 D2                  MOV         word ptr -0x2e[BP],SS 
07E8    BE 00 00                  MOV         SI,offset StoredCookie far httpCookies[] 
07EB    01 C6                     ADD         SI,AX 
07ED    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
07F0    C6 04 01                  MOV         byte ptr [SI],0x01 
07F3    B8 50 00                  MOV         AX,0x0050 
07F6    50                        PUSH        AX 
07F7    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
07FA    05 02 02                  ADD         AX,0x0202 
07FD    89 46 DA                  MOV         word ptr -0x26[BP],AX 
0800    8D 44 01                  LEA         AX,0x1[SI] 
0803    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
0806    8B 4E CC                  MOV         CX,word ptr -0x34[BP] 
0809    8C DA                     MOV         DX,DS 
080B    9A 00 00 00 00            CALL        strncpy_ 
0810    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
0813    C6 44 50 00               MOV         byte ptr 0x50[SI],0x00 
0817    FF 76 FA                  PUSH        word ptr -0x6[BP] 
081A    57                        PUSH        DI 
081B    FF 76 F0                  PUSH        word ptr -0x10[BP] 
081E    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0821    8D 44 51                  LEA         AX,0x51[SI] 
0824    BB 40 00                  MOV         BX,0x0040 
0827    8C DA                     MOV         DX,DS 
0829    E8 00 00                  CALL        void far CopyCookieToken( char far *, int, char const far *, char const far * ) 
082C    FF 76 DE                  PUSH        word ptr -0x22[BP] 
082F    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
0832    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
0835    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0838    8D 84 91 00               LEA         AX,0x91[SI] 
083C    BB 20 00                  MOV         BX,0x0020 
083F    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
0842    E8 00 00                  CALL        void far CopyCookieToken( char far *, int, char const far *, char const far * ) 
0845    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0848    FF 76 F8                  PUSH        word ptr -0x8[BP] 
084B    FF 76 D6                  PUSH        word ptr -0x2a[BP] 
084E    FF 76 E8                  PUSH        word ptr -0x18[BP] 
0851    8D 84 B1 00               LEA         AX,0xb1[SI] 
0855    BB 60 00                  MOV         BX,0x0060 
0858    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
085B    E8 00 00                  CALL        void far CopyCookieToken( char far *, int, char const far *, char const far * ) 
085E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0862    D0 E8                     SHR         AL,0x01 
0864    D0 E8                     SHR         AL,0x01 
0866    24 01                     AND         AL,0x01 
0868    74 3D                     JE          L$78 
086A    FF 76 D4                  PUSH        word ptr -0x2c[BP] 
086D    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
0870    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0873    FF 76 D0                  PUSH        word ptr -0x30[BP] 
0876    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0879    FF 76 F4                  PUSH        word ptr -0xc[BP] 
087C    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
087F    FF 76 CC                  PUSH        word ptr -0x34[BP] 
0882    FF 76 DA                  PUSH        word ptr -0x26[BP] 
0885    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0888    84 C0                     TEST        AL,AL 
088A    74 05                     JE          L$76 
088C    B8 01 00                  MOV         AX,0x0001 
088F    EB 02                     JMP         L$77 
0891                          L$76:
0891    30 E4                     XOR         AH,AH 
0893                          L$77:
0893    50                        PUSH        AX 
0894    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0897    B8 00 00                  MOV         AX,HTTP_DATA2 
089A    50                        PUSH        AX 
089B    B8 6D 00                  MOV         AX,offset L$394 
089E    50                        PUSH        AX 
089F    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
08A4    83 C4 1A                  ADD         SP,0x001a 
08A7                          L$78:
08A7    89 EC                     MOV         SP,BP 
08A9    5D                        POP         BP 
08AA    5F                        POP         DI 
08AB    5E                        POP         SI 
08AC    CB                        RETF        

Routine Size: 831 bytes,    Routine Base: HTTP_TEXT + 056E

08AD                          bool far HTTPRequest::AppendMatchingCookies( char far *, int ):
08AD    56                        PUSH        SI 
08AE    57                        PUSH        DI 
08AF    55                        PUSH        BP 
08B0    89 E5                     MOV         BP,SP 
08B2    83 EC 0A                  SUB         SP,0x000a 
08B5    50                        PUSH        AX 
08B6    52                        PUSH        DX 
08B7    89 DE                     MOV         SI,BX 
08B9    89 4E F6                  MOV         word ptr -0xa[BP],CX 
08BC    8E D9                     MOV         DS,CX 
08BE    C6 04 00                  MOV         byte ptr [SI],0x00 
08C1    31 C0                     XOR         AX,AX 
08C3    89 46 F8                  MOV         word ptr -0x8[BP],AX 
08C6    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
08C9    89 46 FA                  MOV         word ptr -0x6[BP],AX 
08CC    EB 57                     JMP         L$82 
08CE                          L$79:
08CE    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
08D2    74 10                     JE          L$80 
08D4    BB BF 00                  MOV         BX,offset L$395 
08D7    B9 00 00                  MOV         CX,HTTP_DATA2 
08DA    89 F0                     MOV         AX,SI 
08DC    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
08DF    9A 00 00 00 00            CALL        strcat_ 
08E4                          L$80:
08E4    8D 9D 91 00               LEA         BX,0x91[DI] 
08E8    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
08EB    89 F0                     MOV         AX,SI 
08ED    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
08F0    9A 00 00 00 00            CALL        strcat_ 
08F5    BB C2 00                  MOV         BX,offset L$396 
08F8    B9 00 00                  MOV         CX,HTTP_DATA2 
08FB    89 F0                     MOV         AX,SI 
08FD    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0900    9A 00 00 00 00            CALL        strcat_ 
0905    8D 9D B1 00               LEA         BX,0xb1[DI] 
0909    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
090C    89 F0                     MOV         AX,SI 
090E    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0911    9A 00 00 00 00            CALL        strcat_ 
0916    FF 46 F8                  INC         word ptr -0x8[BP] 
0919                          L$81:
0919    FF 46 FA                  INC         word ptr -0x6[BP] 
091C    83 7E FA 10               CMP         word ptr -0x6[BP],0x0010 
0920    7C 03                     JL          L$82 
0922    E9 85 00                  JMP         L$85 
0925                          L$82:
0925    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0928    BB 11 01                  MOV         BX,0x0111 
092B    F7 EB                     IMUL        BX 
092D    8C 56 FC                  MOV         word ptr -0x4[BP],SS 
0930    BF 00 00                  MOV         DI,offset StoredCookie far httpCookies[] 
0933    01 C7                     ADD         DI,AX 
0935    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0938    80 3D 00                  CMP         byte ptr [DI],0x00 
093B    74 DC                     JE          L$81 
093D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0940    81 C3 02 02               ADD         BX,0x0202 
0944    8D 45 01                  LEA         AX,0x1[DI] 
0947    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
094A    8C DA                     MOV         DX,DS 
094C    9A 00 00 00 00            CALL        stricmp_ 
0951    85 C0                     TEST        AX,AX 
0953    75 C4                     JNE         L$81 
0955    8D 5D 51                  LEA         BX,0x51[DI] 
0958    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
095B    05 52 02                  ADD         AX,0x0252 
095E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0961    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
0964    E8 00 00                  CALL        bool far CookiePathMatches( char const far *, char const far * ) 
0967    84 C0                     TEST        AL,AL 
0969    74 AE                     JE          L$81 
096B    89 F0                     MOV         AX,SI 
096D    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0970    9A 00 00 00 00            CALL        strlen_ 
0975    89 C3                     MOV         BX,AX 
0977    8D 85 91 00               LEA         AX,0x91[DI] 
097B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
097E    9A 00 00 00 00            CALL        strlen_ 
0983    01 C3                     ADD         BX,AX 
0985    8D 85 B1 00               LEA         AX,0xb1[DI] 
0989    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
098C    9A 00 00 00 00            CALL        strlen_ 
0991    01 D8                     ADD         AX,BX 
0993    05 03 00                  ADD         AX,0x0003 
0996    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
099A    74 02                     JE          L$83 
099C    40                        INC         AX 
099D    40                        INC         AX 
099E                          L$83:
099E    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
09A1    7D 03                     JGE         L$84 
09A3    E9 28 FF                  JMP         L$79 
09A6                          L$84:
09A6    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
09AA                          L$85:
09AA    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
09AD                          L$86:
09AD    89 EC                     MOV         SP,BP 
09AF    5D                        POP         BP 
09B0    5F                        POP         DI 
09B1    5E                        POP         SI 
09B2    CA 02 00                  RETF        0x0002 

Routine Size: 264 bytes,    Routine Base: HTTP_TEXT + 08AD

09B5                          bool far HTTPRequest::IsRedirectResponse() const:
09B5    53                        PUSH        BX 
09B6    89 C3                     MOV         BX,AX 
09B8    8E DA                     MOV         DS,DX 
09BA    8B 87 5C 04               MOV         AX,word ptr 0x45c[BX] 
09BE    3D 2D 01                  CMP         AX,0x012d 
09C1    74 14                     JE          L$87 
09C3    3D 2E 01                  CMP         AX,0x012e 
09C6    74 0F                     JE          L$87 
09C8    3D 2F 01                  CMP         AX,0x012f 
09CB    74 0A                     JE          L$87 
09CD    3D 33 01                  CMP         AX,0x0133 
09D0    74 05                     JE          L$87 
09D2    3D 34 01                  CMP         AX,0x0134 
09D5    75 04                     JNE         L$88 
09D7                          L$87:
09D7    B0 01                     MOV         AL,0x01 
09D9    5B                        POP         BX 
09DA    CB                        RETF        
09DB                          L$88:
09DB    30 C0                     XOR         AL,AL 
09DD    5B                        POP         BX 
09DE    CB                        RETF        

Routine Size: 42 bytes,    Routine Base: HTTP_TEXT + 09B5

09DF                          void far HTTPRequest::ResetTimeOutTimer():
09DF    53                        PUSH        BX 
09E0    51                        PUSH        CX 
09E1    56                        PUSH        SI 
09E2    57                        PUSH        DI 
09E3    89 C3                     MOV         BX,AX 
09E5    89 D7                     MOV         DI,DX 
09E7    9A 00 00 00 00            CALL        clock_ 
09EC    8E DF                     MOV         DS,DI 
09EE    8B 8F 9E 08               MOV         CX,word ptr 0x89e[BX] 
09F2    8B B7 A0 08               MOV         SI,word ptr 0x8a0[BX] 
09F6    01 C8                     ADD         AX,CX 
09F8    89 87 AA 08               MOV         word ptr 0x8aa[BX],AX 
09FC    11 F2                     ADC         DX,SI 
09FE    89 97 AC 08               MOV         word ptr 0x8ac[BX],DX 
0A02    E9 74 F9                  JMP         L$28 

Routine Size: 38 bytes,    Routine Base: HTTP_TEXT + 09DF

0A05                          void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ):
0A05    51                        PUSH        CX 
0A06    56                        PUSH        SI 
0A07    57                        PUSH        DI 
0A08    55                        PUSH        BP 
0A09    89 E5                     MOV         BP,SP 
0A0B    83 EC 0C                  SUB         SP,0x000c 
0A0E    89 C6                     MOV         SI,AX 
0A10    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0A13    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
0A16    8D 7C 02                  LEA         DI,0x2[SI] 
0A19    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0A1C    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0A1F    89 F8                     MOV         AX,DI 
0A21    9A 00 00 00 00            CALL        strcpy_ 
0A26    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0A29    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A2C    88 84 AE 08               MOV         byte ptr 0x8ae[SI],AL 
0A30    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0A33    89 84 80 06               MOV         word ptr 0x680[SI],AX 
0A37    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0A3A    89 84 82 06               MOV         word ptr 0x682[SI],AX 
0A3E    89 F0                     MOV         AX,SI 
0A40    8C DA                     MOV         DX,DS 
0A42    0E                        PUSH        CS 
0A43    E8 00 00                  CALL        void far HTTPRequest::Reset() 
0A46    B8 07 00                  MOV         AX,0x0007 
0A49    50                        PUSH        AX 
0A4A    BB C4 00                  MOV         BX,offset L$397 
0A4D    B9 00 00                  MOV         CX,HTTP_DATA2 
0A50    89 F8                     MOV         AX,DI 
0A52    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0A55    9A 00 00 00 00            CALL        strnicmp_ 
0A5A    85 C0                     TEST        AX,AX 
0A5C    75 65                     JNE         L$89 
0A5E    8D 4C 09                  LEA         CX,0x9[SI] 
0A61    B8 CC 00                  MOV         AX,offset L$398 
0A64    BA 00 00                  MOV         DX,HTTP_DATA2 
0A67    9A 00 00 00 00            CALL        getenv_ 
0A6C    89 C3                     MOV         BX,AX 
0A6E    89 F0                     MOV         AX,SI 
0A70    05 02 02                  ADD         AX,0x0202 
0A73    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0A76    89 F0                     MOV         AX,SI 
0A78    05 52 02                  ADD         AX,0x0252 
0A7B    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0A7E    85 D2                     TEST        DX,DX 
0A80    75 44                     JNE         L$90 
0A82    85 DB                     TEST        BX,BX 
0A84    75 74                     JNE         L$92 
0A86    BB 2F 00                  MOV         BX,0x002f 
0A89    89 C8                     MOV         AX,CX 
0A8B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0A8E    9A 00 00 00 00            CALL        strchr_ 
0A93    89 C7                     MOV         DI,AX 
0A95    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0A98    85 D2                     TEST        DX,DX 
0A9A    75 2C                     JNE         L$91 
0A9C    85 C0                     TEST        AX,AX 
0A9E    75 28                     JNE         L$91 
0AA0    B8 50 00                  MOV         AX,0x0050 
0AA3    50                        PUSH        AX 
0AA4    89 CB                     MOV         BX,CX 
0AA6    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0AA9    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0AAC    89 CA                     MOV         DX,CX 
0AAE    9A 00 00 00 00            CALL        strncpy_ 
0AB3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0AB6    C7 84 51 02 00 2F         MOV         word ptr 0x251[SI],0x2f00 
0ABC    C6 84 53 02 00            MOV         byte ptr 0x253[SI],0x00 
0AC1    EB 6A                     JMP         L$94 
0AC3                          L$89:
0AC3    E9 DB 00                  JMP         L$100 
0AC6                          L$90:
0AC6    EB 32                     JMP         L$92 
0AC8                          L$91:
0AC8    29 C8                     SUB         AX,CX 
0ACA    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0ACD    50                        PUSH        AX 
0ACE    89 CB                     MOV         BX,CX 
0AD0    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0AD3    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0AD6    89 CA                     MOV         DX,CX 
0AD8    9A 00 00 00 00            CALL        strncpy_ 
0ADD    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0AE0    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0AE3    01 F3                     ADD         BX,SI 
0AE5    C6 87 02 02 00            MOV         byte ptr 0x202[BX],0x00 
0AEA    C6 84 51 02 00            MOV         byte ptr 0x251[SI],0x00 
0AEF    B8 00 02                  MOV         AX,0x0200 
0AF2    50                        PUSH        AX 
0AF3    89 FB                     MOV         BX,DI 
0AF5    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0AF8    EB 21                     JMP         L$93 
0AFA                          L$92:
0AFA    B8 50 00                  MOV         AX,0x0050 
0AFD    50                        PUSH        AX 
0AFE    89 D1                     MOV         CX,DX 
0B00    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0B03    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0B06    9A 00 00 00 00            CALL        strncpy_ 
0B0B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B0E    C6 84 51 02 00            MOV         byte ptr 0x251[SI],0x00 
0B13    B8 00 02                  MOV         AX,0x0200 
0B16    50                        PUSH        AX 
0B17    89 FB                     MOV         BX,DI 
0B19    8C D9                     MOV         CX,DS 
0B1B                          L$93:
0B1B    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0B1E    8C DA                     MOV         DX,DS 
0B20    9A 00 00 00 00            CALL        strncpy_ 
0B25    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B28    C6 84 51 04 00            MOV         byte ptr 0x451[SI],0x00 
0B2D                          L$94:
0B2D    8D 84 52 02               LEA         AX,0x252[SI] 
0B31    BB D7 00                  MOV         BX,offset L$399 
0B34    B9 00 00                  MOV         CX,HTTP_DATA2 
0B37    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0B3A    9A 00 00 00 00            CALL        strstr_ 
0B3F    89 C3                     MOV         BX,AX 
0B41    85 D2                     TEST        DX,DX 
0B43    75 04                     JNE         L$95 
0B45    85 C0                     TEST        AX,AX 
0B47    74 05                     JE          L$96 
0B49                          L$95:
0B49    8E DA                     MOV         DS,DX 
0B4B    C6 07 00                  MOV         byte ptr [BX],0x00 
0B4E                          L$96:
0B4E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B51    C7 84 56 04 50 00         MOV         word ptr 0x456[SI],0x0050 
0B57    8D 84 02 02               LEA         AX,0x202[SI] 
0B5B    BB 3A 00                  MOV         BX,0x003a 
0B5E    8C DA                     MOV         DX,DS 
0B60    9A 00 00 00 00            CALL        strchr_ 
0B65    89 C3                     MOV         BX,AX 
0B67    89 D1                     MOV         CX,DX 
0B69    85 D2                     TEST        DX,DX 
0B6B    75 04                     JNE         L$97 
0B6D    85 C0                     TEST        AX,AX 
0B6F    74 1F                     JE          L$99 
0B71                          L$97:
0B71    40                        INC         AX 
0B72    9A 00 00 00 00            CALL        atoi_ 
0B77    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B7A    89 84 56 04               MOV         word ptr 0x456[SI],AX 
0B7E    85 C0                     TEST        AX,AX 
0B80    75 09                     JNE         L$98 
0B82    BB 01 00                  MOV         BX,0x0001 
0B85    89 F0                     MOV         AX,SI 
0B87    8C DA                     MOV         DX,DS 
0B89    EB 3E                     JMP         L$102 
0B8B                          L$98:
0B8B    8E D9                     MOV         DS,CX 
0B8D    C6 07 00                  MOV         byte ptr [BX],0x00 
0B90                          L$99:
0B90    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B93    C7 04 01 0C               MOV         word ptr [SI],0x0c01 
0B97    89 F0                     MOV         AX,SI 
0B99    8C DA                     MOV         DX,DS 
0B9B    0E                        PUSH        CS 
0B9C    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0B9F    EB 2C                     JMP         L$103 
0BA1                          L$100:
0BA1    B8 08 00                  MOV         AX,0x0008 
0BA4    50                        PUSH        AX 
0BA5    BB D9 00                  MOV         BX,offset L$400 
0BA8    B9 00 00                  MOV         CX,HTTP_DATA2 
0BAB    89 F8                     MOV         AX,DI 
0BAD    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0BB0    9A 00 00 00 00            CALL        strnicmp_ 
0BB5    85 C0                     TEST        AX,AX 
0BB7    75 08                     JNE         L$101 
0BB9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0BBC    C6 04 05                  MOV         byte ptr [SI],0x05 
0BBF    EB 0C                     JMP         L$103 
0BC1                          L$101:
0BC1    BB 02 00                  MOV         BX,0x0002 
0BC4    89 F0                     MOV         AX,SI 
0BC6    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0BC9                          L$102:
0BC9    0E                        PUSH        CS 
0BCA    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0BCD                          L$103:
0BCD    89 EC                     MOV         SP,BP 
0BCF    5D                        POP         BP 
0BD0    5F                        POP         DI 
0BD1    5E                        POP         SI 
0BD2    59                        POP         CX 
0BD3    CA 08 00                  RETF        0x0008 

Routine Size: 465 bytes,    Routine Base: HTTP_TEXT + 0A05

0BD6                          int unsigned far HTTPRequest::ReadData( char far *, int unsigned ):
0BD6    56                        PUSH        SI 
0BD7    57                        PUSH        DI 
0BD8    55                        PUSH        BP 
0BD9    89 E5                     MOV         BP,SP 
0BDB    50                        PUSH        AX 
0BDC    50                        PUSH        AX 
0BDD    89 C6                     MOV         SI,AX 
0BDF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0BE2    8E DA                     MOV         DS,DX 
0BE4    80 3C 02                  CMP         byte ptr [SI],0x02 
0BE7    74 03                     JE          L$104 
0BE9    E9 32 01                  JMP         L$118 
0BEC                          L$104:
0BEC    8B 84 58 04               MOV         AX,word ptr 0x458[SI] 
0BF0    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0BF4    85 D2                     TEST        DX,DX 
0BF6    75 04                     JNE         L$105 
0BF8    85 C0                     TEST        AX,AX 
0BFA    74 56                     JE          L$108 
0BFC                          L$105:
0BFC    80 7C 01 15               CMP         byte ptr 0x1[SI],0x15 
0C00    75 50                     JNE         L$108 
0C02    80 BC A8 08 00            CMP         byte ptr 0x8a8[SI],0x00 
0C07    74 1A                     JE          L$107 
0C09    8B 84 A6 08               MOV         AX,word ptr 0x8a6[SI] 
0C0D    85 C0                     TEST        AX,AX 
0C0F    7C 0B                     JL          L$106 
0C11    75 10                     JNE         L$107 
0C13    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0C16    3B 84 A4 08               CMP         AX,word ptr 0x8a4[SI] 
0C1A    76 07                     JBE         L$107 
0C1C                          L$106:
0C1C    8B 84 A4 08               MOV         AX,word ptr 0x8a4[SI] 
0C20    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0C23                          L$107:
0C23    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C26    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
0C2A    8B 05                     MOV         AX,word ptr [DI] 
0C2C    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0C2F    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
0C32    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C35    89 F8                     MOV         AX,DI 
0C37    8C DA                     MOV         DX,DS 
0C39    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0C3C    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
0C40    89 C3                     MOV         BX,AX 
0C42    85 C0                     TEST        AX,AX 
0C44    7D 0F                     JGE         L$109 
0C46    BB 06 00                  MOV         BX,0x0006 
0C49    89 F0                     MOV         AX,SI 
0C4B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0C4E    0E                        PUSH        CS 
0C4F    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0C52                          L$108:
0C52    E9 C9 00                  JMP         L$118 
0C55                          L$109:
0C55    7F 03                     JG          L$110 
0C57    E9 A6 00                  JMP         L$117 
0C5A                          L$110:
0C5A    9A 00 00 00 00            CALL        clock_ 
0C5F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C62    89 84 8E 08               MOV         word ptr 0x88e[SI],AX 
0C66    89 94 90 08               MOV         word ptr 0x890[SI],DX 
0C6A    89 F0                     MOV         AX,SI 
0C6C    8C DA                     MOV         DX,DS 
0C6E    0E                        PUSH        CS 
0C6F    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0C72    89 D9                     MOV         CX,BX 
0C74    89 D8                     MOV         AX,BX 
0C76    99                        CWD         
0C77    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C7A    01 84 9A 08               ADD         word ptr 0x89a[SI],AX 
0C7E    11 94 9C 08               ADC         word ptr 0x89c[SI],DX 
0C82    83 BC 94 08 00            CMP         word ptr 0x894[SI],0x0000 
0C87    7F 09                     JG          L$111 
0C89    75 50                     JNE         L$116 
0C8B    83 BC 92 08 00            CMP         word ptr 0x892[SI],0x0000 
0C90    76 49                     JBE         L$116 
0C92                          L$111:
0C92    29 84 92 08               SUB         word ptr 0x892[SI],AX 
0C96    19 94 94 08               SBB         word ptr 0x894[SI],DX 
0C9A    8B 84 94 08               MOV         AX,word ptr 0x894[SI] 
0C9E    85 C0                     TEST        AX,AX 
0CA0    7C 09                     JL          L$112 
0CA2    75 37                     JNE         L$116 
0CA4    83 BC 92 08 00            CMP         word ptr 0x892[SI],0x0000 
0CA9    77 30                     JA          L$116 
0CAB                          L$112:
0CAB    8B 84 80 06               MOV         AX,word ptr 0x680[SI] 
0CAF    8B 94 82 06               MOV         DX,word ptr 0x682[SI] 
0CB3    85 D2                     TEST        DX,DX 
0CB5    75 04                     JNE         L$113 
0CB7    85 C0                     TEST        AX,AX 
0CB9    74 12                     JE          L$114 
0CBB                          L$113:
0CBB    89 C3                     MOV         BX,AX 
0CBD    8E DA                     MOV         DS,DX 
0CBF    80 7F 0C 00               CMP         byte ptr 0xc[BX],0x00 
0CC3    74 08                     JE          L$114 
0CC5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CC8    C6 04 03                  MOV         byte ptr [SI],0x03 
0CCB    EB 09                     JMP         L$115 
0CCD                          L$114:
0CCD    89 F0                     MOV         AX,SI 
0CCF    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0CD2    0E                        PUSH        CS 
0CD3    E8 00 00                  CALL        void far HTTPRequest::Stop() 
0CD6                          L$115:
0CD6    89 C8                     MOV         AX,CX 
0CD8    E9 D2 FC                  JMP         L$86 
0CDB                          L$116:
0CDB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CDE    80 BC A8 08 00            CMP         byte ptr 0x8a8[SI],0x00 
0CE3    74 F1                     JE          L$115 
0CE5    89 C8                     MOV         AX,CX 
0CE7    99                        CWD         
0CE8    29 84 A4 08               SUB         word ptr 0x8a4[SI],AX 
0CEC    19 94 A6 08               SBB         word ptr 0x8a6[SI],DX 
0CF0    8B 84 A6 08               MOV         AX,word ptr 0x8a6[SI] 
0CF4    0B 84 A4 08               OR          AX,word ptr 0x8a4[SI] 
0CF8    75 DC                     JNE         L$115 
0CFA    C6 44 01 16               MOV         byte ptr 0x1[SI],0x16 
0CFE    EB D6                     JMP         L$115 
0D00                          L$117:
0D00    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D03    C5 9C 58 04               LDS         BX,dword ptr 0x458[SI] 
0D07    C4 3F                     LES         DI,dword ptr [BX] 
0D09    89 D8                     MOV         AX,BX 
0D0B    8C DA                     MOV         DX,DS 
0D0D    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
0D11    84 C0                     TEST        AL,AL 
0D13    74 09                     JE          L$118 
0D15    89 F0                     MOV         AX,SI 
0D17    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0D1A    0E                        PUSH        CS 
0D1B    E8 00 00                  CALL        void far HTTPRequest::HandleClosedContentSocket() 
0D1E                          L$118:
0D1E    31 C0                     XOR         AX,AX 
0D20    E9 8A FC                  JMP         L$86 

Routine Size: 333 bytes,    Routine Base: HTTP_TEXT + 0BD6

0D23                          void far HTTPRequest::HandleClosedContentSocket():
0D23    53                        PUSH        BX 
0D24    51                        PUSH        CX 
0D25    56                        PUSH        SI 
0D26    57                        PUSH        DI 
0D27    89 C6                     MOV         SI,AX 
0D29    89 D1                     MOV         CX,DX 
0D2B    8E DA                     MOV         DS,DX 
0D2D    80 BC A8 08 00            CMP         byte ptr 0x8a8[SI],0x00 
0D32    75 11                     JNE         L$119 
0D34    8B 84 94 08               MOV         AX,word ptr 0x894[SI] 
0D38    85 C0                     TEST        AX,AX 
0D3A    7F 09                     JG          L$119 
0D3C    75 15                     JNE         L$120 
0D3E    83 BC 92 08 00            CMP         word ptr 0x892[SI],0x0000 
0D43    76 0E                     JBE         L$120 
0D45                          L$119:
0D45    BB 06 00                  MOV         BX,0x0006 
0D48    89 F0                     MOV         AX,SI 
0D4A    89 CA                     MOV         DX,CX 
0D4C    0E                        PUSH        CS 
0D4D    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0D50    E9 26 F6                  JMP         L$28 
0D53                          L$120:
0D53    8B 84 58 04               MOV         AX,word ptr 0x458[SI] 
0D57    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0D5B    85 D2                     TEST        DX,DX 
0D5D    75 04                     JNE         L$121 
0D5F    85 C0                     TEST        AX,AX 
0D61    74 0A                     JE          L$122 
0D63                          L$121:
0D63    89 C3                     MOV         BX,AX 
0D65    8E DA                     MOV         DS,DX 
0D67    C4 3F                     LES         DI,dword ptr [BX] 
0D69    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0D6D                          L$122:
0D6D    8E D9                     MOV         DS,CX 
0D6F    C6 04 03                  MOV         byte ptr [SI],0x03 
0D72    E9 04 F6                  JMP         L$28 

Routine Size: 82 bytes,    Routine Base: HTTP_TEXT + 0D23

0D75                          void far HTTPRequest::Stop():
0D75    53                        PUSH        BX 
0D76    51                        PUSH        CX 
0D77    56                        PUSH        SI 
0D78    57                        PUSH        DI 
0D79    55                        PUSH        BP 
0D7A    89 E5                     MOV         BP,SP 
0D7C    83 EC 06                  SUB         SP,0x0006 
0D7F    89 C6                     MOV         SI,AX 
0D81    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0D84    8E DA                     MOV         DS,DX 
0D86    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0D8A    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0D8E    85 C0                     TEST        AX,AX 
0D90    75 04                     JNE         L$123 
0D92    85 D2                     TEST        DX,DX 
0D94    74 47                     JE          L$124 
0D96                          L$123:
0D96    89 D3                     MOV         BX,DX 
0D98    8E D8                     MOV         DS,AX 
0D9A    C4 3F                     LES         DI,dword ptr [BX] 
0D9C    89 D0                     MOV         AX,DX 
0D9E    8C DA                     MOV         DX,DS 
0DA0    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0DA4    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
0DA9    8B 05                     MOV         AX,word ptr [DI] 
0DAB    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0DAE    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0DB1    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0DB4    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0DB7    26 8B 9C 58 04            MOV         BX,word ptr ES:0x458[SI] 
0DBC    26 8B 8C 5A 04            MOV         CX,word ptr ES:0x45a[SI] 
0DC1    89 F8                     MOV         AX,DI 
0DC3    8C DA                     MOV         DX,DS 
0DC5    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0DC8    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0DCB    FF 5D 20                  CALL        dword ptr 0x20[DI] 
0DCE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DD1    C7 84 58 04 00 00         MOV         word ptr 0x458[SI],0x0000 
0DD7    C7 84 5A 04 00 00         MOV         word ptr 0x45a[SI],0x0000 
0DDD                          L$124:
0DDD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DE0    C6 04 00                  MOV         byte ptr [SI],0x00 
0DE3    E9 90 F5                  JMP         L$26 

Routine Size: 113 bytes,    Routine Base: HTTP_TEXT + 0D75

0DE6                          void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ):
0DE6    56                        PUSH        SI 
0DE7    89 C6                     MOV         SI,AX 
0DE9    8E DA                     MOV         DS,DX 
0DEB    C6 04 04                  MOV         byte ptr [SI],0x04 
0DEE    88 5C 01                  MOV         byte ptr 0x1[SI],BL 
0DF1    5E                        POP         SI 
0DF2    CB                        RETF        

Routine Size: 13 bytes,    Routine Base: HTTP_TEXT + 0DE6

0DF3                          void far HTTPRequest::Update():
0DF3    53                        PUSH        BX 
0DF4    51                        PUSH        CX 
0DF5    56                        PUSH        SI 
0DF6    57                        PUSH        DI 
0DF7    55                        PUSH        BP 
0DF8    89 E5                     MOV         BP,SP 
0DFA    81 EC 4E 04               SUB         SP,0x044e 
0DFE    50                        PUSH        AX 
0DFF    52                        PUSH        DX 
0E00    81 ED CC 04               SUB         BP,0x04cc 
0E04    8E DA                     MOV         DS,DX 
0E06    89 C3                     MOV         BX,AX 
0E08    8A 07                     MOV         AL,byte ptr [BX] 
0E0A    84 C0                     TEST        AL,AL 
0E0C    74 2C                     JE          L$127 
0E0E    3C 01                     CMP         AL,0x01 
0E10    74 04                     JE          L$125 
0E12    3C 02                     CMP         AL,0x02 
0E14    75 27                     JNE         L$128 
0E16                          L$125:
0E16    9A 00 00 00 00            CALL        clock_ 
0E1B    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0E1E    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0E21    3B 97 AC 08               CMP         DX,word ptr 0x8ac[BX] 
0E25    77 08                     JA          L$126 
0E27    75 14                     JNE         L$128 
0E29    3B 87 AA 08               CMP         AX,word ptr 0x8aa[BX] 
0E2D    76 0E                     JBE         L$128 
0E2F                          L$126:
0E2F    BB 0A 00                  MOV         BX,0x000a 
0E32    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0E35    8C DA                     MOV         DX,DS 
0E37    E9 B6 04                  JMP         L$177 
0E3A                          L$127:
0E3A    E9 98 11                  JMP         L$342 
0E3D                          L$128:
0E3D    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0E40    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
0E43    0E                        PUSH        CS 
0E44    E8 00 00                  CALL        bool far HTTPRequest::SendPendingWrites() 
0E47    84 C0                     TEST        AL,AL 
0E49    75 65                     JNE         L$130 
0E4B    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0E4E    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0E51    80 7F 01 12               CMP         byte ptr 0x1[BX],0x12 
0E55    75 6A                     JNE         L$134 
0E57    89 D8                     MOV         AX,BX 
0E59    8C DA                     MOV         DX,DS 
0E5B    0E                        PUSH        CS 
0E5C    E8 00 00                  CALL        bool far HTTPRequest::SendRequestContent() 
0E5F    84 C0                     TEST        AL,AL 
0E61    75 5B                     JNE         L$133 
0E63    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0E66    80 3F 04                  CMP         byte ptr [BX],0x04 
0E69    74 53                     JE          L$133 
0E6B    C6 47 01 13               MOV         byte ptr 0x1[BX],0x13 
0E6F    89 D8                     MOV         AX,BX 
0E71    8C DA                     MOV         DX,DS 
0E73    0E                        PUSH        CS 
0E74    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0E77    EB 45                     JMP         L$133 
0E79                          L$129:
0E79    36 C5 36 00 00            LDS         SI,dword ptr SS:NetworkDriver far * far Platform::network 
0E7E    C4 3C                     LES         DI,dword ptr [SI] 
0E80    B8 01 00                  MOV         AX,0x0001 
0E83    50                        PUSH        AX 
0E84    8B 5E 7A                  MOV         BX,word ptr 0x7a[BP] 
0E87    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0E8A    05 52 04                  ADD         AX,0x0452 
0E8D    53                        PUSH        BX 
0E8E    50                        PUSH        AX 
0E8F    89 D9                     MOV         CX,BX 
0E91    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0E94    81 C3 02 02               ADD         BX,0x0202 
0E98    89 F0                     MOV         AX,SI 
0E9A    8C DA                     MOV         DX,DS 
0E9C    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0EA0    89 C2                     MOV         DX,AX 
0EA2    85 C0                     TEST        AX,AX 
0EA4    7E 0C                     JLE         L$131 
0EA6    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0EA9    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0EAC    C6 47 01 0D               MOV         byte ptr 0x1[BX],0x0d 
0EB0                          L$130:
0EB0    EB 0C                     JMP         L$133 
0EB2                          L$131:
0EB2    75 10                     JNE         L$135 
0EB4                          L$132:
0EB4    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0EB7    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0EBA    C6 47 01 0F               MOV         byte ptr 0x1[BX],0x0f 
0EBE                          L$133:
0EBE    E9 14 11                  JMP         L$342 
0EC1                          L$134:
0EC1    E9 9D 10                  JMP         L$337 
0EC4                          L$135:
0EC4    BB 0B 00                  MOV         BX,0x000b 
0EC7                          L$136:
0EC7    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0ECA    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
0ECD                          L$137:
0ECD    0E                        PUSH        CS 
0ECE    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0ED1    E9 97 10                  JMP         L$338 
0ED4                          L$138:
0ED4    36 C5 36 00 00            LDS         SI,dword ptr SS:NetworkDriver far * far Platform::network 
0ED9    C4 3C                     LES         DI,dword ptr [SI] 
0EDB    31 C0                     XOR         AX,AX 
0EDD    50                        PUSH        AX 
0EDE    8B 5E 7A                  MOV         BX,word ptr 0x7a[BP] 
0EE1    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0EE4    05 52 04                  ADD         AX,0x0452 
0EE7    53                        PUSH        BX 
0EE8    50                        PUSH        AX 
0EE9    89 D9                     MOV         CX,BX 
0EEB    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0EEE    81 C3 02 02               ADD         BX,0x0202 
0EF2    89 F0                     MOV         AX,SI 
0EF4    8C DA                     MOV         DX,DS 
0EF6    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0EFA    88 C4                     MOV         AH,AL 
0EFC    84 C0                     TEST        AL,AL 
0EFE    74 B4                     JE          L$132 
0F00    7C C2                     JL          L$135 
0F02    E9 66 10                  JMP         L$338 
0F05                          L$139:
0F05    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
0F0A    C4 37                     LES         SI,dword ptr [BX] 
0F0C    89 D8                     MOV         AX,BX 
0F0E    8C DA                     MOV         DX,DS 
0F10    26 FF 5C 1C               CALL        dword ptr ES:0x1c[SI] 
0F14    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0F17    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0F1A    89 87 58 04               MOV         word ptr 0x458[BX],AX 
0F1E    89 97 5A 04               MOV         word ptr 0x45a[BX],DX 
0F22    8B 8F 58 04               MOV         CX,word ptr 0x458[BX] 
0F26    31 DB                     XOR         BX,BX 
0F28    39 DA                     CMP         DX,BX 
0F2A    75 10                     JNE         L$140 
0F2C    39 D9                     CMP         CX,BX 
0F2E    75 0C                     JNE         L$140 
0F30    BB 03 00                  MOV         BX,0x0003 
0F33    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0F36    8C DA                     MOV         DX,DS 
0F38    0E                        PUSH        CS 
0F39    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0F3C                          L$140:
0F3C    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0F3F    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0F42    8B B4 58 04               MOV         SI,word ptr 0x458[SI] 
0F46    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0F49    8E 9F 5A 04               MOV         DS,word ptr 0x45a[BX] 
0F4D    8B 3C                     MOV         DI,word ptr [SI] 
0F4F    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0F52    89 86 AC 04               MOV         word ptr 0x4ac[BP],AX 
0F56    8E 46 7A                  MOV         ES,word ptr 0x7a[BP] 
0F59    26 FF B7 56 04            PUSH        word ptr ES:0x456[BX] 
0F5E    81 C3 52 04               ADD         BX,0x0452 
0F62    8C C1                     MOV         CX,ES 
0F64    89 F0                     MOV         AX,SI 
0F66    8C DA                     MOV         DX,DS 
0F68    8E 9E AC 04               MOV         DS,word ptr 0x4ac[BP] 
0F6C    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0F6F    85 C0                     TEST        AX,AX 
0F71    74 06                     JE          L$141 
0F73    BB 03 00                  MOV         BX,0x0003 
0F76    E9 4E FF                  JMP         L$136 
0F79                          L$141:
0F79    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0F7C    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0F7F    C6 47 01 10               MOV         byte ptr 0x1[BX],0x10 
0F83                          L$142:
0F83    89 D8                     MOV         AX,BX 
0F85    8C DA                     MOV         DX,DS 
0F87    0E                        PUSH        CS 
0F88    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0F8B    E9 DD 0F                  JMP         L$338 
0F8E                          L$143:
0F8E    8B 9F 58 04               MOV         BX,word ptr 0x458[BX] 
0F92    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0F95    8E 9C 5A 04               MOV         DS,word ptr 0x45a[SI] 
0F99    C4 37                     LES         SI,dword ptr [BX] 
0F9B    89 D8                     MOV         AX,BX 
0F9D    8C DA                     MOV         DX,DS 
0F9F    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0FA3    84 C0                     TEST        AL,AL 
0FA5    74 0C                     JE          L$144 
0FA7    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0FAA    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0FAD    C6 47 01 11               MOV         byte ptr 0x1[BX],0x11 
0FB1    EB D0                     JMP         L$142 
0FB3                          L$144:
0FB3    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0FB6    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0FB9    8B 9F 58 04               MOV         BX,word ptr 0x458[BX] 
0FBD    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0FC0    8E 9C 5A 04               MOV         DS,word ptr 0x45a[SI] 
0FC4    C4 37                     LES         SI,dword ptr [BX] 
0FC6    89 D8                     MOV         AX,BX 
0FC8    8C DA                     MOV         DX,DS 
0FCA    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0FCE    84 C0                     TEST        AL,AL 
0FD0    74 26                     JE          L$148 
0FD2    BB 04 00                  MOV         BX,0x0004 
0FD5    E9 EF FE                  JMP         L$136 
0FD8                          L$145:
0FD8    1E                        PUSH        DS 
0FD9    52                        PUSH        DX 
0FDA    B8 00 00                  MOV         AX,HTTP_DATA2 
0FDD    50                        PUSH        AX 
0FDE    B8 E2 00                  MOV         AX,offset L$401 
0FE1                          L$146:
0FE1    50                        PUSH        AX 
0FE2    1E                        PUSH        DS 
0FE3    53                        PUSH        BX 
0FE4    0E                        PUSH        CS 
0FE5    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0FE8    83 C4 0C                  ADD         SP,0x000c 
0FEB    EB 1E                     JMP         L$150 
0FED                          L$147:
0FED    1E                        PUSH        DS 
0FEE    52                        PUSH        DX 
0FEF    B8 00 00                  MOV         AX,HTTP_DATA2 
0FF2    50                        PUSH        AX 
0FF3    B8 F3 00                  MOV         AX,offset L$402 
0FF6    EB E9                     JMP         L$146 
0FF8                          L$148:
0FF8    E9 70 0F                  JMP         L$338 
0FFB                          L$149:
0FFB    8A 87 AE 08               MOV         AL,byte ptr 0x8ae[BX] 
0FFF    8D 97 52 02               LEA         DX,0x252[BX] 
1003    3C 01                     CMP         AL,0x01 
1005    74 D1                     JE          L$145 
1007    84 C0                     TEST        AL,AL 
1009    74 E2                     JE          L$147 
100B                          L$150:
100B    B8 00 00                  MOV         AX,HTTP_DATA2 
100E    50                        PUSH        AX 
100F    B8 03 01                  MOV         AX,offset L$403 
1012    50                        PUSH        AX 
1013    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1016    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
1019    0E                        PUSH        CS 
101A    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
101D    83 C4 08                  ADD         SP,0x0008 
1020    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1023    05 02 02                  ADD         AX,0x0202 
1026    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1029    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
102C    83 BF 56 04 50            CMP         word ptr 0x456[BX],0x0050 
1031    74 19                     JE          L$151 
1033    FF B7 56 04               PUSH        word ptr 0x456[BX] 
1037    1E                        PUSH        DS 
1038    50                        PUSH        AX 
1039    B8 00 00                  MOV         AX,HTTP_DATA2 
103C    50                        PUSH        AX 
103D    B8 1C 01                  MOV         AX,offset L$404 
1040    50                        PUSH        AX 
1041    1E                        PUSH        DS 
1042    53                        PUSH        BX 
1043    0E                        PUSH        CS 
1044    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1047    83 C4 0E                  ADD         SP,0x000e 
104A    EB 13                     JMP         L$152 
104C                          L$151:
104C    1E                        PUSH        DS 
104D    50                        PUSH        AX 
104E    B8 00 00                  MOV         AX,HTTP_DATA2 
1051    50                        PUSH        AX 
1052    B8 28 01                  MOV         AX,offset L$405 
1055    50                        PUSH        AX 
1056    1E                        PUSH        DS 
1057    53                        PUSH        BX 
1058    0E                        PUSH        CS 
1059    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
105C    83 C4 0C                  ADD         SP,0x000c 
105F                          L$152:
105F    B8 00 00                  MOV         AX,HTTP_DATA2 
1062    50                        PUSH        AX 
1063    B8 31 01                  MOV         AX,offset L$406 
1066    50                        PUSH        AX 
1067    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
106A    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
106D    0E                        PUSH        CS 
106E    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1071    83 C4 08                  ADD         SP,0x0008 
1074    B8 00 01                  MOV         AX,0x0100 
1077    50                        PUSH        AX 
1078    BB 00 00                  MOV         BX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
107B    8C D1                     MOV         CX,SS 
107D    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1080    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1083    0E                        PUSH        CS 
1084    E8 00 00                  CALL        bool far HTTPRequest::AppendMatchingCookies( char far *, int ) 
1087    84 C0                     TEST        AL,AL 
1089    74 02                     JE          L$153 
108B    B0 01                     MOV         AL,0x01 
108D                          L$153:
108D    36 8A 26 01 00            MOV         AH,byte ptr SS:AppConfig far App::config+0x1 
1092    D0 EC                     SHR         AH,0x01 
1094    D0 EC                     SHR         AH,0x01 
1096    80 E4 01                  AND         AH,0x01 
1099    36 80 3E 00 00 00         CMP         byte ptr SS:char far HTTPRequest::void far Update()::.1a::cookieHeader[],0x00 
109F    74 52                     JE          L$157 
10A1    84 E4                     TEST        AH,AH 
10A3    74 35                     JE          L$156 
10A5    16                        PUSH        SS 
10A6    BA 00 00                  MOV         DX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
10A9    52                        PUSH        DX 
10AA    84 C0                     TEST        AL,AL 
10AC    74 05                     JE          L$154 
10AE    B8 01 00                  MOV         AX,0x0001 
10B1    EB 02                     JMP         L$155 
10B3                          L$154:
10B3    30 E4                     XOR         AH,AH 
10B5                          L$155:
10B5    50                        PUSH        AX 
10B6    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
10B9    05 52 02                  ADD         AX,0x0252 
10BC    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
10BF    50                        PUSH        AX 
10C0    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
10C3    05 02 02                  ADD         AX,0x0202 
10C6    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
10C9    50                        PUSH        AX 
10CA    B8 00 00                  MOV         AX,HTTP_DATA2 
10CD    50                        PUSH        AX 
10CE    B8 4B 01                  MOV         AX,offset L$407 
10D1    50                        PUSH        AX 
10D2    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
10D7    83 C4 12                  ADD         SP,0x0012 
10DA                          L$156:
10DA    16                        PUSH        SS 
10DB    B8 00 00                  MOV         AX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
10DE    50                        PUSH        AX 
10DF    B8 00 00                  MOV         AX,HTTP_DATA2 
10E2    50                        PUSH        AX 
10E3    B8 8E 01                  MOV         AX,offset L$408 
10E6    50                        PUSH        AX 
10E7    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
10EA    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
10ED    0E                        PUSH        CS 
10EE    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
10F1    EB 29                     JMP         L$158 
10F3                          L$157:
10F3    84 E4                     TEST        AH,AH 
10F5    74 28                     JE          L$159 
10F7    84 C0                     TEST        AL,AL 
10F9    74 24                     JE          L$159 
10FB    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
10FE    05 52 02                  ADD         AX,0x0252 
1101    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1104    50                        PUSH        AX 
1105    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1108    05 02 02                  ADD         AX,0x0202 
110B    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
110E    50                        PUSH        AX 
110F    B8 00 00                  MOV         AX,HTTP_DATA2 
1112    50                        PUSH        AX 
1113    B8 99 01                  MOV         AX,offset L$409 
1116    50                        PUSH        AX 
1117    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
111C                          L$158:
111C    83 C4 0C                  ADD         SP,0x000c 
111F                          L$159:
111F    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1122    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1125    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
1129    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
112D    85 C0                     TEST        AX,AX 
112F    75 04                     JNE         L$160 
1131    85 D2                     TEST        DX,DX 
1133    74 1D                     JE          L$161 
1135                          L$160:
1135    89 D3                     MOV         BX,DX 
1137    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
113A    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
113E    80 7F 0C 00               CMP         byte ptr 0xc[BX],0x00 
1142    74 0E                     JE          L$161 
1144    B8 00 00                  MOV         AX,HTTP_DATA2 
1147    50                        PUSH        AX 
1148    B8 D5 01                  MOV         AX,offset L$410 
114B    50                        PUSH        AX 
114C    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
114F    56                        PUSH        SI 
1150    EB 0E                     JMP         L$162 
1152                          L$161:
1152    B8 00 00                  MOV         AX,HTTP_DATA2 
1155    50                        PUSH        AX 
1156    B8 EC 01                  MOV         AX,offset L$411 
1159    50                        PUSH        AX 
115A    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
115D    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
1160                          L$162:
1160    0E                        PUSH        CS 
1161    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1164    83 C4 08                  ADD         SP,0x0008 
1167    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
116A    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
116D    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
1171    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
1175    85 C0                     TEST        AX,AX 
1177    75 04                     JNE         L$163 
1179    85 D2                     TEST        DX,DX 
117B    74 2C                     JE          L$165 
117D                          L$163:
117D    89 D3                     MOV         BX,DX 
117F    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
1182    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
1186    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
1189    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
118C    85 C0                     TEST        AX,AX 
118E    75 04                     JNE         L$164 
1190    85 D2                     TEST        DX,DX 
1192    74 15                     JE          L$165 
1194                          L$164:
1194    50                        PUSH        AX 
1195    52                        PUSH        DX 
1196    B8 00 00                  MOV         AX,HTTP_DATA2 
1199    50                        PUSH        AX 
119A    B8 FE 01                  MOV         AX,offset L$412 
119D    50                        PUSH        AX 
119E    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
11A1    56                        PUSH        SI 
11A2    0E                        PUSH        CS 
11A3    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
11A6    83 C4 0C                  ADD         SP,0x000c 
11A9                          L$165:
11A9    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
11AC    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
11AF    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
11B3    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
11B7    85 C0                     TEST        AX,AX 
11B9    75 07                     JNE         L$166 
11BB    85 D2                     TEST        DX,DX 
11BD    75 03                     JNE         L$166 
11BF    E9 76 00                  JMP         L$169 
11C2                          L$166:
11C2    89 DE                     MOV         SI,BX 
11C4    8B B4 80 06               MOV         SI,word ptr 0x680[SI] 
11C8    8E D8                     MOV         DS,AX 
11CA    8B 14                     MOV         DX,word ptr [SI] 
11CC    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
11CF    85 C0                     TEST        AX,AX 
11D1    75 04                     JNE         L$167 
11D3    85 D2                     TEST        DX,DX 
11D5    74 61                     JE          L$169 
11D7                          L$167:
11D7    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
11DA    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
11DD    85 C0                     TEST        AX,AX 
11DF    75 04                     JNE         L$168 
11E1    85 D2                     TEST        DX,DX 
11E3    74 53                     JE          L$169 
11E5                          L$168:
11E5    FF 74 02                  PUSH        word ptr 0x2[SI] 
11E8    FF 34                     PUSH        word ptr [SI] 
11EA    B8 00 00                  MOV         AX,HTTP_DATA2 
11ED    50                        PUSH        AX 
11EE    B8 01 02                  MOV         AX,offset L$413 
11F1    50                        PUSH        AX 
11F2    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
11F5    53                        PUSH        BX 
11F6    0E                        PUSH        CS 
11F7    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
11FA    83 C4 0C                  ADD         SP,0x000c 
11FD    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1200    8B 9F 80 06               MOV         BX,word ptr 0x680[BX] 
1204    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
1207    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
120B    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
120E    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
1211    9A 00 00 00 00            CALL        strlen_ 
1216    50                        PUSH        AX 
1217    B8 00 00                  MOV         AX,HTTP_DATA2 
121A    50                        PUSH        AX 
121B    B8 12 02                  MOV         AX,offset L$414 
121E    50                        PUSH        AX 
121F    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1222    56                        PUSH        SI 
1223    0E                        PUSH        CS 
1224    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1227    83 C4 0A                  ADD         SP,0x000a 
122A    B8 00 00                  MOV         AX,HTTP_DATA2 
122D    50                        PUSH        AX 
122E    B8 25 02                  MOV         AX,offset L$415 
1231    50                        PUSH        AX 
1232    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1235    56                        PUSH        SI 
1236    EB 0E                     JMP         L$170 
1238                          L$169:
1238    B8 00 00                  MOV         AX,HTTP_DATA2 
123B    50                        PUSH        AX 
123C    B8 26 02                  MOV         AX,offset L$416 
123F    50                        PUSH        AX 
1240    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1243    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
1246                          L$170:
1246    0E                        PUSH        CS 
1247    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
124A    83 C4 08                  ADD         SP,0x0008 
124D    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1250    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1253    80 3F 04                  CMP         byte ptr [BX],0x04 
1256    74 50                     JE          L$174 
1258    C7 87 88 08 00 00         MOV         word ptr 0x888[BX],0x0000 
125E    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
1262    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
1266    85 C0                     TEST        AX,AX 
1268    75 04                     JNE         L$171 
126A    85 D2                     TEST        DX,DX 
126C    74 2D                     JE          L$173 
126E                          L$171:
126E    89 D3                     MOV         BX,DX 
1270    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
1273    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
1277    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
127A    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
127D    85 C0                     TEST        AX,AX 
127F    75 04                     JNE         L$172 
1281    85 D2                     TEST        DX,DX 
1283    74 16                     JE          L$173 
1285                          L$172:
1285    89 D6                     MOV         SI,DX 
1287    8E D8                     MOV         DS,AX 
1289    80 3C 00                  CMP         byte ptr [SI],0x00 
128C    74 0D                     JE          L$173 
128E    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1291    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1294    C6 47 01 12               MOV         byte ptr 0x1[BX],0x12 
1298    E9 3A 0D                  JMP         L$342 
129B                          L$173:
129B    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
129E    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
12A1    C6 47 01 13               MOV         byte ptr 0x1[BX],0x13 
12A5    E9 2D 0D                  JMP         L$342 
12A8                          L$174:
12A8    E9 C0 0C                  JMP         L$338 
12AB                          L$175:
12AB    89 D8                     MOV         AX,BX 
12AD    8C DA                     MOV         DX,DS 
12AF    0E                        PUSH        CS 
12B0    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
12B3    84 C0                     TEST        AL,AL 
12B5    74 F1                     JE          L$174 
12B7    B8 08 00                  MOV         AX,0x0008 
12BA    50                        PUSH        AX 
12BB    BB 27 02                  MOV         BX,offset L$417 
12BE    B9 00 00                  MOV         CX,HTTP_DATA2 
12C1    89 F0                     MOV         AX,SI 
12C3    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
12C6    9A 00 00 00 00            CALL        strncmp_ 
12CB    85 C0                     TEST        AX,AX 
12CD    74 28                     JE          L$178 
12CF    B8 08 00                  MOV         AX,0x0008 
12D2    50                        PUSH        AX 
12D3    BB 30 02                  MOV         BX,offset L$418 
12D6    B9 00 00                  MOV         CX,HTTP_DATA2 
12D9    89 F0                     MOV         AX,SI 
12DB    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
12DE    9A 00 00 00 00            CALL        strncmp_ 
12E3    85 C0                     TEST        AX,AX 
12E5    74 10                     JE          L$178 
12E7    BB 07 00                  MOV         BX,0x0007 
12EA                          L$176:
12EA    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
12ED    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
12F0                          L$177:
12F0    0E                        PUSH        CS 
12F1    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
12F4    E9 DE 0C                  JMP         L$342 
12F7                          L$178:
12F7    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
12FA    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
12FD    81 C6 8C 06               ADD         SI,0x068c 
1301    89 F0                     MOV         AX,SI 
1303    89 D3                     MOV         BX,DX 
1305    8E DA                     MOV         DS,DX 
1307                          L$179:
1307    80 3C 00                  CMP         byte ptr [SI],0x00 
130A    74 0D                     JE          L$181 
130C    80 3C 20                  CMP         byte ptr [SI],0x20 
130F    74 05                     JE          L$180 
1311    80 3C 09                  CMP         byte ptr [SI],0x09 
1314    75 03                     JNE         L$181 
1316                          L$180:
1316    46                        INC         SI 
1317    EB EE                     JMP         L$179 
1319                          L$181:
1319    39 DA                     CMP         DX,BX 
131B    75 04                     JNE         L$182 
131D    39 C6                     CMP         SI,AX 
131F    74 1A                     JE          L$183 
1321                          L$182:
1321    8E DA                     MOV         DS,DX 
1323    80 3C 00                  CMP         byte ptr [SI],0x00 
1326    74 13                     JE          L$183 
1328    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
132B    81 C3 5C 04               ADD         BX,0x045c 
132F    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1332    89 F0                     MOV         AX,SI 
1334    E8 00 00                  CALL        bool far ParseHTTPStatusCode( char const far *, int far & ) 
1337    84 C0                     TEST        AL,AL 
1339    75 05                     JNE         L$184 
133B                          L$183:
133B    BB 08 00                  MOV         BX,0x0008 
133E    EB AA                     JMP         L$176 
1340                          L$184:
1340    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1343    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1346    C6 47 01 14               MOV         byte ptr 0x1[BX],0x14 
134A    C7 87 92 08 FF FF         MOV         word ptr 0x892[BX],0xffff 
1350    C7 87 94 08 FF FF         MOV         word ptr 0x894[BX],0xffff 
1356    C6 87 A8 08 00            MOV         byte ptr 0x8a8[BX],0x00 
135B    C6 87 5F 06 00            MOV         byte ptr 0x65f[BX],0x00 
1360    E9 08 0C                  JMP         L$338 
1363                          L$185:
1363    89 D8                     MOV         AX,BX 
1365    8C DA                     MOV         DX,DS 
1367    0E                        PUSH        CS 
1368    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
136B    84 C0                     TEST        AL,AL 
136D    74 67                     JE          L$188 
136F    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1372    80 BF 84 06 00            CMP         byte ptr 0x684[BX],0x00 
1377    75 60                     JNE         L$189 
1379    80 BF 5E 04 00            CMP         byte ptr 0x45e[BX],0x00 
137E    74 5B                     JE          L$190 
1380    8C D9                     MOV         CX,DS 
1382    81 C3 5E 04               ADD         BX,0x045e 
1386    8C D2                     MOV         DX,SS 
1388    8D 86 7E 02               LEA         AX,0x27e[BP] 
138C    9A 00 00 00 00            CALL        strcpy_ 
1391    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1394    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1397    8A 9F 5E 06               MOV         BL,byte ptr 0x65e[BX] 
139B    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
139E    3A 9C AE 08               CMP         BL,byte ptr 0x8ae[SI] 
13A2    75 0D                     JNE         L$186 
13A4    8B B4 80 06               MOV         SI,word ptr 0x680[SI] 
13A8    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
13AB    8B 8D 82 06               MOV         CX,word ptr 0x682[DI] 
13AF    EB 04                     JMP         L$187 
13B1                          L$186:
13B1    31 F6                     XOR         SI,SI 
13B3    31 C9                     XOR         CX,CX 
13B5                          L$187:
13B5    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
13B8    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
13BB    0E                        PUSH        CS 
13BC    E8 00 00                  CALL        void far HTTPRequest::Stop() 
13BF    51                        PUSH        CX 
13C0    56                        PUSH        SI 
13C1    8D 96 7E 02               LEA         DX,0x27e[BP] 
13C5    16                        PUSH        SS 
13C6    52                        PUSH        DX 
13C7    88 D8                     MOV         AL,BL 
13C9    98                        CBW         
13CA    89 C3                     MOV         BX,AX 
13CC    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
13CF    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
13D2    0E                        PUSH        CS 
13D3    E8 00 00                  CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
13D6                          L$188:
13D6    E9 92 0B                  JMP         L$338 
13D9                          L$189:
13D9    EB 2A                     JMP         L$194 
13DB                          L$190:
13DB    8B 87 94 08               MOV         AX,word ptr 0x894[BX] 
13DF    0B 87 92 08               OR          AX,word ptr 0x892[BX] 
13E3    75 0B                     JNE         L$191 
13E5    BB 06 00                  MOV         BX,0x0006 
13E8    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
13EB    8C DA                     MOV         DX,DS 
13ED    E9 DD FA                  JMP         L$137 
13F0                          L$191:
13F0    80 BF A8 08 00            CMP         byte ptr 0x8a8[BX],0x00 
13F5    74 07                     JE          L$193 
13F7                          L$192:
13F7    C6 47 01 17               MOV         byte ptr 0x1[BX],0x17 
13FB    E9 97 0B                  JMP         L$340 
13FE                          L$193:
13FE    C7 07 02 15               MOV         word ptr [BX],0x1502 
1402    E9 D0 0B                  JMP         L$342 
1405                          L$194:
1405    B8 09 00                  MOV         AX,0x0009 
1408    50                        PUSH        AX 
1409    BB 39 02                  MOV         BX,offset L$419 
140C    B9 00 00                  MOV         CX,HTTP_DATA2 
140F    89 F0                     MOV         AX,SI 
1411    8C DA                     MOV         DX,DS 
1413    9A 00 00 00 00            CALL        strnicmp_ 
1418    85 C0                     TEST        AX,AX 
141A    74 03                     JE          L$195 
141C    E9 32 0A                  JMP         L$325 
141F                          L$195:
141F    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1422    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1425    0E                        PUSH        CS 
1426    E8 00 00                  CALL        bool far HTTPRequest::IsRedirectResponse() const 
1429    84 C0                     TEST        AL,AL 
142B    74 A9                     JE          L$188 
142D    89 F0                     MOV         AX,SI 
142F    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1432    E8 00 00                  CALL        char const far * far HeaderValue( char const far * ) 
1435    89 C7                     MOV         DI,AX 
1437    89 D6                     MOV         SI,DX 
1439    89 86 B8 04               MOV         word ptr 0x4b8[BP],AX 
143D    89 96 9E 04               MOV         word ptr 0x49e[BP],DX 
1441    85 D2                     TEST        DX,DX 
1443    75 04                     JNE         L$196 
1445    85 C0                     TEST        AX,AX 
1447    74 8D                     JE          L$188 
1449                          L$196:
1449    B8 08 00                  MOV         AX,0x0008 
144C    50                        PUSH        AX 
144D    BB 43 02                  MOV         BX,offset L$420 
1450    B9 00 00                  MOV         CX,HTTP_DATA2 
1453    89 F8                     MOV         AX,DI 
1455    9A 00 00 00 00            CALL        strnicmp_ 
145A    85 C0                     TEST        AX,AX 
145C    75 6E                     JNE         L$199 
145E    B8 07 00                  MOV         AX,0x0007 
1461    50                        PUSH        AX 
1462    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1465    40                        INC         AX 
1466    40                        INC         AX 
1467    BB 4C 02                  MOV         BX,offset L$421 
146A    B9 00 00                  MOV         CX,HTTP_DATA2 
146D    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1470    9A 00 00 00 00            CALL        strnicmp_ 
1475    85 C0                     TEST        AX,AX 
1477    75 53                     JNE         L$199 
1479    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
147C    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
147F    80 BF A2 08 00            CMP         byte ptr 0x8a2[BX],0x00 
1484    75 16                     JNE         L$197 
1486    8D 5D 08                  LEA         BX,0x8[DI] 
1489    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
148C    05 09 00                  ADD         AX,0x0009 
148F    89 F1                     MOV         CX,SI 
1491    8C DA                     MOV         DX,DS 
1493    9A 00 00 00 00            CALL        strcmp_ 
1498    85 C0                     TEST        AX,AX 
149A    75 21                     JNE         L$198 
149C                          L$197:
149C    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
149F    40                        INC         AX 
14A0    40                        INC         AX 
14A1    8B 9E B8 04               MOV         BX,word ptr 0x4b8[BP] 
14A5    8B 8E 9E 04               MOV         CX,word ptr 0x49e[BP] 
14A9    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
14AC    9A 00 00 00 00            CALL        strcpy_ 
14B1    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
14B4    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
14B7    C6 07 05                  MOV         byte ptr [BX],0x05 
14BA    E9 AE 0A                  JMP         L$338 
14BD                          L$198:
14BD    8D 5D 05                  LEA         BX,0x5[DI] 
14C0    8D 45 04                  LEA         AX,0x4[DI] 
14C3    89 F1                     MOV         CX,SI 
14C5    89 F2                     MOV         DX,SI 
14C7    9A 00 00 00 00            CALL        strcpy_ 
14CC                          L$199:
14CC    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
14CF    47                        INC         DI 
14D0    47                        INC         DI 
14D1    8B 46 7A                  MOV         AX,word ptr 0x7a[BP] 
14D4    89 86 A2 04               MOV         word ptr 0x4a2[BP],AX 
14D8    8B B6 B8 04               MOV         SI,word ptr 0x4b8[BP] 
14DC    8B 86 9E 04               MOV         AX,word ptr 0x49e[BP] 
14E0    89 86 BA 04               MOV         word ptr 0x4ba[BP],AX 
14E4    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
14EA    75 0C                     JNE         L$200 
14EC    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
14F2    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
14F8                          L$200:
14F8    BB 54 02                  MOV         BX,offset L$422 
14FB    B9 00 00                  MOV         CX,HTTP_DATA2 
14FE    89 F0                     MOV         AX,SI 
1500    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
1504    9A 00 00 00 00            CALL        strstr_ 
1509    89 C1                     MOV         CX,AX 
150B    85 D2                     TEST        DX,DX 
150D    75 04                     JNE         L$201 
150F    85 C0                     TEST        AX,AX 
1511    74 41                     JE          L$206 
1513                          L$201:
1513    BB 3F 00                  MOV         BX,0x003f 
1516    89 F0                     MOV         AX,SI 
1518    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
151C    9A 00 00 00 00            CALL        strchr_ 
1521    85 D2                     TEST        DX,DX 
1523    75 04                     JNE         L$202 
1525    85 C0                     TEST        AX,AX 
1527    74 04                     JE          L$203 
1529                          L$202:
1529    39 C1                     CMP         CX,AX 
152B    73 27                     JAE         L$206 
152D                          L$203:
152D    89 F3                     MOV         BX,SI 
152F    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1533    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1536    8C D2                     MOV         DX,SS 
1538    9A 00 00 00 00            CALL        strcpy_ 
153D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1540    16                        PUSH        SS 
1541    1F                        POP         DS 
1542    EB 01                     JMP         L$205 
1544                          L$204:
1544    43                        INC         BX 
1545                          L$205:
1545    8A 07                     MOV         AL,byte ptr [BX] 
1547    84 C0                     TEST        AL,AL 
1549    74 0C                     JE          L$207 
154B    3C 5C                     CMP         AL,0x5c 
154D    75 F5                     JNE         L$204 
154F    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1552    EB F0                     JMP         L$204 
1554                          L$206:
1554    E9 92 01                  JMP         L$227 
1557                          L$207:
1557    BB 58 02                  MOV         BX,offset L$423 
155A    B9 00 00                  MOV         CX,HTTP_DATA2 
155D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1560    8C D2                     MOV         DX,SS 
1562    9A 00 00 00 00            CALL        strstr_ 
1567    85 D2                     TEST        DX,DX 
1569    75 04                     JNE         L$208 
156B    85 C0                     TEST        AX,AX 
156D    74 0D                     JE          L$209 
156F                          L$208:
156F    89 C3                     MOV         BX,AX 
1571    43                        INC         BX 
1572    43                        INC         BX 
1573    89 D1                     MOV         CX,DX 
1575    9A 00 00 00 00            CALL        strcpy_ 
157A    EB DB                     JMP         L$207 
157C                          L$209:
157C    BB 5C 02                  MOV         BX,offset L$424 
157F    B9 00 00                  MOV         CX,HTTP_DATA2 
1582    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1585    8C D2                     MOV         DX,SS 
1587    9A 00 00 00 00            CALL        strstr_ 
158C    89 86 96 04               MOV         word ptr 0x496[BP],AX 
1590    89 D7                     MOV         DI,DX 
1592    BB 61 02                  MOV         BX,offset L$425 
1595    B9 00 00                  MOV         CX,HTTP_DATA2 
1598    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
159B    8C D2                     MOV         DX,SS 
159D    9A 00 00 00 00            CALL        strstr_ 
15A2    89 C6                     MOV         SI,AX 
15A4    89 86 B2 04               MOV         word ptr 0x4b2[BP],AX 
15A8    85 D2                     TEST        DX,DX 
15AA    75 04                     JNE         L$210 
15AC    85 C0                     TEST        AX,AX 
15AE    74 07                     JE          L$211 
15B0                          L$210:
15B0    83 C6 03                  ADD         SI,0x0003 
15B3    89 B6 B2 04               MOV         word ptr 0x4b2[BP],SI 
15B7                          L$211:
15B7    85 FF                     TEST        DI,DI 
15B9    75 07                     JNE         L$212 
15BB    83 BE 96 04 00            CMP         word ptr 0x496[BP],0x0000 
15C0    74 28                     JE          L$214 
15C2                          L$212:
15C2    8B 86 96 04               MOV         AX,word ptr 0x496[BP] 
15C6    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15C9    76 1F                     JBE         L$214 
15CB    89 BE A0 04               MOV         word ptr 0x4a0[BP],DI 
15CF    89 C6                     MOV         SI,AX 
15D1    4E                        DEC         SI 
15D2    8E 9E A0 04               MOV         DS,word ptr 0x4a0[BP] 
15D6                          L$213:
15D6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15DA    76 11                     JBE         L$215 
15DC    80 3C 2F                  CMP         byte ptr [SI],0x2f 
15DF    74 0C                     JE          L$215 
15E1    3B B6 B2 04               CMP         SI,word ptr 0x4b2[BP] 
15E5    76 06                     JBE         L$215 
15E7    4E                        DEC         SI 
15E8    EB EC                     JMP         L$213 
15EA                          L$214:
15EA    E9 72 00                  JMP         L$219 
15ED                          L$215:
15ED    8E 9E A0 04               MOV         DS,word ptr 0x4a0[BP] 
15F1    80 3C 2F                  CMP         byte ptr [SI],0x2f 
15F4    75 06                     JNE         L$216 
15F6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15FA    77 37                     JA          L$218 
15FC                          L$216:
15FC    85 FF                     TEST        DI,DI 
15FE    75 07                     JNE         L$217 
1600    83 BE 96 04 00            CMP         word ptr 0x496[BP],0x0000 
1605    74 58                     JE          L$219 
1607                          L$217:
1607    8B 9E 96 04               MOV         BX,word ptr 0x496[BP] 
160B    83 C3 03                  ADD         BX,0x0003 
160E    89 F9                     MOV         CX,DI 
1610    8B 86 96 04               MOV         AX,word ptr 0x496[BP] 
1614    89 FA                     MOV         DX,DI 
1616    9A 00 00 00 00            CALL        strcpy_ 
161B    BB 6A 02                  MOV         BX,offset L$427 
161E    B9 00 00                  MOV         CX,HTTP_DATA2 
1621    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1624    8C D2                     MOV         DX,SS 
1626    9A 00 00 00 00            CALL        strstr_ 
162B    89 86 96 04               MOV         word ptr 0x496[BP],AX 
162F    89 D7                     MOV         DI,DX 
1631    EB C9                     JMP         L$216 
1633                          L$218:
1633    8B 9E 96 04               MOV         BX,word ptr 0x496[BP] 
1637    83 C3 03                  ADD         BX,0x0003 
163A    89 F9                     MOV         CX,DI 
163C    89 F0                     MOV         AX,SI 
163E    8C DA                     MOV         DX,DS 
1640    9A 00 00 00 00            CALL        strcpy_ 
1645    BB 65 02                  MOV         BX,offset L$426 
1648    B9 00 00                  MOV         CX,HTTP_DATA2 
164B    89 F0                     MOV         AX,SI 
164D    8B 96 A0 04               MOV         DX,word ptr 0x4a0[BP] 
1651    9A 00 00 00 00            CALL        strstr_ 
1656    89 86 96 04               MOV         word ptr 0x496[BP],AX 
165A    89 D7                     MOV         DI,DX 
165C    E9 58 FF                  JMP         L$211 
165F                          L$219:
165F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1662    8C 96 AE 04               MOV         word ptr 0x4ae[BP],SS 
1666    16                        PUSH        SS 
1667    07                        POP         ES 
1668    EB 01                     JMP         L$221 
166A                          L$220:
166A    43                        INC         BX 
166B                          L$221:
166B    8E 9E AE 04               MOV         DS,word ptr 0x4ae[BP] 
166F    80 3F 00                  CMP         byte ptr [BX],0x00 
1672    74 4F                     JE          L$225 
1674    89 D9                     MOV         CX,BX 
1676    8C D8                     MOV         AX,DS 
1678    8C 9E C8 04               MOV         word ptr 0x4c8[BP],DS 
167C    8D BE 90 04               LEA         DI,0x490[BP] 
1680    16                        PUSH        SS 
1681    1F                        POP         DS 
1682    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1685    A5                        MOVSW       
1686    A5                        MOVSW       
1687    A4                        MOVSB       
1688    8E D8                     MOV         DS,AX 
168A    80 3F 26                  CMP         byte ptr [BX],0x26 
168D    75 DB                     JNE         L$220 
168F    31 F6                     XOR         SI,SI 
1691    8E 9E C8 04               MOV         DS,word ptr 0x4c8[BP] 
1695    EB 10                     JMP         L$224 
1697                          L$222:
1697    30 E4                     XOR         AH,AH 
1699    89 C2                     MOV         DX,AX 
169B                          L$223:
169B    3A 92 90 04               CMP         DL,byte ptr 0x490[BP+SI] 
169F    75 C9                     JNE         L$220 
16A1    46                        INC         SI 
16A2    83 FE 04                  CMP         SI,0x0004 
16A5    7D 1F                     JGE         L$226 
16A7                          L$224:
16A7    89 CF                     MOV         DI,CX 
16A9    01 F7                     ADD         DI,SI 
16AB    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
16AE    84 C0                     TEST        AL,AL 
16B0    74 B8                     JE          L$220 
16B2    3C 41                     CMP         AL,0x41 
16B4    72 E1                     JB          L$222 
16B6    3C 5A                     CMP         AL,0x5a 
16B8    77 DD                     JA          L$222 
16BA    30 E4                     XOR         AH,AH 
16BC    89 C2                     MOV         DX,AX 
16BE    83 C2 20                  ADD         DX,0x0020 
16C1    EB D8                     JMP         L$223 
16C3                          L$225:
16C3    E9 21 07                  JMP         L$322 
16C6                          L$226:
16C6    8D 77 05                  LEA         SI,0x5[BX] 
16C9    89 F0                     MOV         AX,SI 
16CB    8B 96 AE 04               MOV         DX,word ptr 0x4ae[BP] 
16CF    9A 00 00 00 00            CALL        strlen_ 
16D4    40                        INC         AX 
16D5    50                        PUSH        AX 
16D6    8D 47 01                  LEA         AX,0x1[BX] 
16D9    89 F3                     MOV         BX,SI 
16DB    8B 8E AE 04               MOV         CX,word ptr 0x4ae[BP] 
16DF    89 CA                     MOV         DX,CX 
16E1    9A 00 00 00 00            CALL        memmove_ 
16E6    E9 76 FF                  JMP         L$219 
16E9                          L$227:
16E9    BB 6F 02                  MOV         BX,offset L$428 
16EC    B9 00 00                  MOV         CX,HTTP_DATA2 
16EF    89 F0                     MOV         AX,SI 
16F1    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
16F5    9A 00 00 00 00            CALL        strstr_ 
16FA    3B 96 BA 04               CMP         DX,word ptr 0x4ba[BP] 
16FE    75 60                     JNE         L$232 
1700    39 F0                     CMP         AX,SI 
1702    75 5C                     JNE         L$232 
1704    BB 72 02                  MOV         BX,offset L$429 
1707    B9 00 00                  MOV         CX,HTTP_DATA2 
170A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
170D    8C D2                     MOV         DX,SS 
170F    9A 00 00 00 00            CALL        strcpy_ 
1714    89 F3                     MOV         BX,SI 
1716    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
171A    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
171D    8C D2                     MOV         DX,SS 
171F    9A 00 00 00 00            CALL        strcpy_ 
1724    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1727    16                        PUSH        SS 
1728    1F                        POP         DS 
1729    EB 01                     JMP         L$229 
172B                          L$228:
172B    43                        INC         BX 
172C                          L$229:
172C    8A 07                     MOV         AL,byte ptr [BX] 
172E    84 C0                     TEST        AL,AL 
1730    74 09                     JE          L$230 
1732    3C 5C                     CMP         AL,0x5c 
1734    75 F5                     JNE         L$228 
1736    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1739    EB F0                     JMP         L$228 
173B                          L$230:
173B    BB 58 02                  MOV         BX,offset L$423 
173E    B9 00 00                  MOV         CX,HTTP_DATA2 
1741    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1744    8C D2                     MOV         DX,SS 
1746    9A 00 00 00 00            CALL        strstr_ 
174B    85 D2                     TEST        DX,DX 
174D    75 04                     JNE         L$231 
174F    85 C0                     TEST        AX,AX 
1751    74 10                     JE          L$233 
1753                          L$231:
1753    89 C3                     MOV         BX,AX 
1755    43                        INC         BX 
1756    43                        INC         BX 
1757    89 D1                     MOV         CX,DX 
1759    9A 00 00 00 00            CALL        strcpy_ 
175E    EB DB                     JMP         L$230 
1760                          L$232:
1760    E9 6D 01                  JMP         L$251 
1763                          L$233:
1763    BB 5C 02                  MOV         BX,offset L$424 
1766    B9 00 00                  MOV         CX,HTTP_DATA2 
1769    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
176C    8C D2                     MOV         DX,SS 
176E    9A 00 00 00 00            CALL        strstr_ 
1773    89 86 BE 04               MOV         word ptr 0x4be[BP],AX 
1777    89 D7                     MOV         DI,DX 
1779    BB 61 02                  MOV         BX,offset L$425 
177C    B9 00 00                  MOV         CX,HTTP_DATA2 
177F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1782    8C D2                     MOV         DX,SS 
1784    9A 00 00 00 00            CALL        strstr_ 
1789    89 C6                     MOV         SI,AX 
178B    89 86 C0 04               MOV         word ptr 0x4c0[BP],AX 
178F    85 D2                     TEST        DX,DX 
1791    75 04                     JNE         L$234 
1793    85 C0                     TEST        AX,AX 
1795    74 07                     JE          L$235 
1797                          L$234:
1797    83 C6 03                  ADD         SI,0x0003 
179A    89 B6 C0 04               MOV         word ptr 0x4c0[BP],SI 
179E                          L$235:
179E    85 FF                     TEST        DI,DI 
17A0    75 07                     JNE         L$236 
17A2    83 BE BE 04 00            CMP         word ptr 0x4be[BP],0x0000 
17A7    74 28                     JE          L$238 
17A9                          L$236:
17A9    8B 86 BE 04               MOV         AX,word ptr 0x4be[BP] 
17AD    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17B0    76 1F                     JBE         L$238 
17B2    89 BE 98 04               MOV         word ptr 0x498[BP],DI 
17B6    89 C6                     MOV         SI,AX 
17B8    4E                        DEC         SI 
17B9    8E 9E 98 04               MOV         DS,word ptr 0x498[BP] 
17BD                          L$237:
17BD    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17C1    76 11                     JBE         L$239 
17C3    80 3C 2F                  CMP         byte ptr [SI],0x2f 
17C6    74 0C                     JE          L$239 
17C8    3B B6 C0 04               CMP         SI,word ptr 0x4c0[BP] 
17CC    76 06                     JBE         L$239 
17CE    4E                        DEC         SI 
17CF    EB EC                     JMP         L$237 
17D1                          L$238:
17D1    E9 72 00                  JMP         L$243 
17D4                          L$239:
17D4    8E 9E 98 04               MOV         DS,word ptr 0x498[BP] 
17D8    80 3C 2F                  CMP         byte ptr [SI],0x2f 
17DB    75 06                     JNE         L$240 
17DD    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17E1    77 37                     JA          L$242 
17E3                          L$240:
17E3    85 FF                     TEST        DI,DI 
17E5    75 07                     JNE         L$241 
17E7    83 BE BE 04 00            CMP         word ptr 0x4be[BP],0x0000 
17EC    74 58                     JE          L$243 
17EE                          L$241:
17EE    8B 9E BE 04               MOV         BX,word ptr 0x4be[BP] 
17F2    83 C3 03                  ADD         BX,0x0003 
17F5    89 F9                     MOV         CX,DI 
17F7    8B 86 BE 04               MOV         AX,word ptr 0x4be[BP] 
17FB    89 FA                     MOV         DX,DI 
17FD    9A 00 00 00 00            CALL        strcpy_ 
1802    BB 6A 02                  MOV         BX,offset L$427 
1805    B9 00 00                  MOV         CX,HTTP_DATA2 
1808    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
180B    8C D2                     MOV         DX,SS 
180D    9A 00 00 00 00            CALL        strstr_ 
1812    89 86 BE 04               MOV         word ptr 0x4be[BP],AX 
1816    89 D7                     MOV         DI,DX 
1818    EB C9                     JMP         L$240 
181A                          L$242:
181A    8B 9E BE 04               MOV         BX,word ptr 0x4be[BP] 
181E    83 C3 03                  ADD         BX,0x0003 
1821    89 F9                     MOV         CX,DI 
1823    89 F0                     MOV         AX,SI 
1825    8C DA                     MOV         DX,DS 
1827    9A 00 00 00 00            CALL        strcpy_ 
182C    BB 65 02                  MOV         BX,offset L$426 
182F    B9 00 00                  MOV         CX,HTTP_DATA2 
1832    89 F0                     MOV         AX,SI 
1834    8B 96 98 04               MOV         DX,word ptr 0x498[BP] 
1838    9A 00 00 00 00            CALL        strstr_ 
183D    89 86 BE 04               MOV         word ptr 0x4be[BP],AX 
1841    89 D7                     MOV         DI,DX 
1843    E9 58 FF                  JMP         L$235 
1846                          L$243:
1846    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1849    8C 96 9A 04               MOV         word ptr 0x49a[BP],SS 
184D    16                        PUSH        SS 
184E    07                        POP         ES 
184F    EB 01                     JMP         L$245 
1851                          L$244:
1851    43                        INC         BX 
1852                          L$245:
1852    8E 9E 9A 04               MOV         DS,word ptr 0x49a[BP] 
1856    80 3F 00                  CMP         byte ptr [BX],0x00 
1859    74 4F                     JE          L$249 
185B    89 D9                     MOV         CX,BX 
185D    8C D8                     MOV         AX,DS 
185F    8C 9E C6 04               MOV         word ptr 0x4c6[BP],DS 
1863    8D BE 8A 04               LEA         DI,0x48a[BP] 
1867    16                        PUSH        SS 
1868    1F                        POP         DS 
1869    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
186C    A5                        MOVSW       
186D    A5                        MOVSW       
186E    A4                        MOVSB       
186F    8E D8                     MOV         DS,AX 
1871    80 3F 26                  CMP         byte ptr [BX],0x26 
1874    75 DB                     JNE         L$244 
1876    31 F6                     XOR         SI,SI 
1878    8E 9E C6 04               MOV         DS,word ptr 0x4c6[BP] 
187C    EB 10                     JMP         L$248 
187E                          L$246:
187E    30 E4                     XOR         AH,AH 
1880    89 C2                     MOV         DX,AX 
1882                          L$247:
1882    3A 92 8A 04               CMP         DL,byte ptr 0x48a[BP+SI] 
1886    75 C9                     JNE         L$244 
1888    46                        INC         SI 
1889    83 FE 04                  CMP         SI,0x0004 
188C    7D 1F                     JGE         L$250 
188E                          L$248:
188E    89 CF                     MOV         DI,CX 
1890    01 F7                     ADD         DI,SI 
1892    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1895    84 C0                     TEST        AL,AL 
1897    74 B8                     JE          L$244 
1899    3C 41                     CMP         AL,0x41 
189B    72 E1                     JB          L$246 
189D    3C 5A                     CMP         AL,0x5a 
189F    77 DD                     JA          L$246 
18A1    30 E4                     XOR         AH,AH 
18A3    89 C2                     MOV         DX,AX 
18A5    83 C2 20                  ADD         DX,0x0020 
18A8    EB D8                     JMP         L$247 
18AA                          L$249:
18AA    E9 3A 05                  JMP         L$322 
18AD                          L$250:
18AD    8D 77 05                  LEA         SI,0x5[BX] 
18B0    89 F0                     MOV         AX,SI 
18B2    8B 96 9A 04               MOV         DX,word ptr 0x49a[BP] 
18B6    9A 00 00 00 00            CALL        strlen_ 
18BB    40                        INC         AX 
18BC    50                        PUSH        AX 
18BD    8D 47 01                  LEA         AX,0x1[BX] 
18C0    89 F3                     MOV         BX,SI 
18C2    8B 8E 9A 04               MOV         CX,word ptr 0x49a[BP] 
18C6    89 CA                     MOV         DX,CX 
18C8    9A 00 00 00 00            CALL        memmove_ 
18CD    E9 76 FF                  JMP         L$243 
18D0                          L$251:
18D0    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
18D4    80 3C 23                  CMP         byte ptr [SI],0x23 
18D7    75 5D                     JNE         L$256 
18D9    89 FB                     MOV         BX,DI 
18DB    8B 8E A2 04               MOV         CX,word ptr 0x4a2[BP] 
18DF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18E2    8C D2                     MOV         DX,SS 
18E4    9A 00 00 00 00            CALL        strcpy_ 
18E9    BB 23 00                  MOV         BX,0x0023 
18EC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18EF    8C D2                     MOV         DX,SS 
18F1    9A 00 00 00 00            CALL        strchr_ 
18F6    89 C3                     MOV         BX,AX 
18F8    85 D2                     TEST        DX,DX 
18FA    75 04                     JNE         L$252 
18FC    85 C0                     TEST        AX,AX 
18FE    74 05                     JE          L$253 
1900                          L$252:
1900    8E DA                     MOV         DS,DX 
1902    C6 07 00                  MOV         byte ptr [BX],0x00 
1905                          L$253:
1905    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1908    8C D2                     MOV         DX,SS 
190A    9A 00 00 00 00            CALL        strlen_ 
190F    8C D2                     MOV         DX,SS 
1911    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1914    89 F3                     MOV         BX,SI 
1916    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
191A    9A 00 00 00 00            CALL        strcpy_ 
191F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1922    16                        PUSH        SS 
1923    1F                        POP         DS 
1924    EB 01                     JMP         L$255 
1926                          L$254:
1926    43                        INC         BX 
1927                          L$255:
1927    8A 07                     MOV         AL,byte ptr [BX] 
1929    84 C0                     TEST        AL,AL 
192B    74 0C                     JE          L$257 
192D    3C 5C                     CMP         AL,0x5c 
192F    75 F5                     JNE         L$254 
1931    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1934    EB F0                     JMP         L$254 
1936                          L$256:
1936    E9 92 01                  JMP         L$277 
1939                          L$257:
1939    BB 58 02                  MOV         BX,offset L$423 
193C    B9 00 00                  MOV         CX,HTTP_DATA2 
193F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1942    8C D2                     MOV         DX,SS 
1944    9A 00 00 00 00            CALL        strstr_ 
1949    85 D2                     TEST        DX,DX 
194B    75 04                     JNE         L$258 
194D    85 C0                     TEST        AX,AX 
194F    74 0D                     JE          L$259 
1951                          L$258:
1951    89 C3                     MOV         BX,AX 
1953    43                        INC         BX 
1954    43                        INC         BX 
1955    89 D1                     MOV         CX,DX 
1957    9A 00 00 00 00            CALL        strcpy_ 
195C    EB DB                     JMP         L$257 
195E                          L$259:
195E    BB 5C 02                  MOV         BX,offset L$424 
1961    B9 00 00                  MOV         CX,HTTP_DATA2 
1964    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1967    8C D2                     MOV         DX,SS 
1969    9A 00 00 00 00            CALL        strstr_ 
196E    89 86 C2 04               MOV         word ptr 0x4c2[BP],AX 
1972    89 D7                     MOV         DI,DX 
1974    BB 61 02                  MOV         BX,offset L$425 
1977    B9 00 00                  MOV         CX,HTTP_DATA2 
197A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
197D    8C D2                     MOV         DX,SS 
197F    9A 00 00 00 00            CALL        strstr_ 
1984    89 C3                     MOV         BX,AX 
1986    89 86 B4 04               MOV         word ptr 0x4b4[BP],AX 
198A    85 D2                     TEST        DX,DX 
198C    75 04                     JNE         L$260 
198E    85 C0                     TEST        AX,AX 
1990    74 07                     JE          L$261 
1992                          L$260:
1992    83 C3 03                  ADD         BX,0x0003 
1995    89 9E B4 04               MOV         word ptr 0x4b4[BP],BX 
1999                          L$261:
1999    85 FF                     TEST        DI,DI 
199B    75 07                     JNE         L$262 
199D    83 BE C2 04 00            CMP         word ptr 0x4c2[BP],0x0000 
19A2    74 28                     JE          L$264 
19A4                          L$262:
19A4    8B 86 C2 04               MOV         AX,word ptr 0x4c2[BP] 
19A8    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19AB    76 1F                     JBE         L$264 
19AD    89 BE 9C 04               MOV         word ptr 0x49c[BP],DI 
19B1    89 C6                     MOV         SI,AX 
19B3    4E                        DEC         SI 
19B4    8E 9E 9C 04               MOV         DS,word ptr 0x49c[BP] 
19B8                          L$263:
19B8    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19BC    76 11                     JBE         L$265 
19BE    80 3C 2F                  CMP         byte ptr [SI],0x2f 
19C1    74 0C                     JE          L$265 
19C3    3B B6 B4 04               CMP         SI,word ptr 0x4b4[BP] 
19C7    76 06                     JBE         L$265 
19C9    4E                        DEC         SI 
19CA    EB EC                     JMP         L$263 
19CC                          L$264:
19CC    E9 72 00                  JMP         L$269 
19CF                          L$265:
19CF    8E 9E 9C 04               MOV         DS,word ptr 0x49c[BP] 
19D3    80 3C 2F                  CMP         byte ptr [SI],0x2f 
19D6    75 06                     JNE         L$266 
19D8    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19DC    77 37                     JA          L$268 
19DE                          L$266:
19DE    85 FF                     TEST        DI,DI 
19E0    75 07                     JNE         L$267 
19E2    83 BE C2 04 00            CMP         word ptr 0x4c2[BP],0x0000 
19E7    74 58                     JE          L$269 
19E9                          L$267:
19E9    8B 9E C2 04               MOV         BX,word ptr 0x4c2[BP] 
19ED    83 C3 03                  ADD         BX,0x0003 
19F0    89 F9                     MOV         CX,DI 
19F2    8B 86 C2 04               MOV         AX,word ptr 0x4c2[BP] 
19F6    89 FA                     MOV         DX,DI 
19F8    9A 00 00 00 00            CALL        strcpy_ 
19FD    BB 6A 02                  MOV         BX,offset L$427 
1A00    B9 00 00                  MOV         CX,HTTP_DATA2 
1A03    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A06    8C D2                     MOV         DX,SS 
1A08    9A 00 00 00 00            CALL        strstr_ 
1A0D    89 86 C2 04               MOV         word ptr 0x4c2[BP],AX 
1A11    89 D7                     MOV         DI,DX 
1A13    EB C9                     JMP         L$266 
1A15                          L$268:
1A15    8B 9E C2 04               MOV         BX,word ptr 0x4c2[BP] 
1A19    83 C3 03                  ADD         BX,0x0003 
1A1C    89 F9                     MOV         CX,DI 
1A1E    89 F0                     MOV         AX,SI 
1A20    8C DA                     MOV         DX,DS 
1A22    9A 00 00 00 00            CALL        strcpy_ 
1A27    BB 65 02                  MOV         BX,offset L$426 
1A2A    B9 00 00                  MOV         CX,HTTP_DATA2 
1A2D    89 F0                     MOV         AX,SI 
1A2F    8B 96 9C 04               MOV         DX,word ptr 0x49c[BP] 
1A33    9A 00 00 00 00            CALL        strstr_ 
1A38    89 86 C2 04               MOV         word ptr 0x4c2[BP],AX 
1A3C    89 D7                     MOV         DI,DX 
1A3E    E9 58 FF                  JMP         L$261 
1A41                          L$269:
1A41    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A44    8C 96 A6 04               MOV         word ptr 0x4a6[BP],SS 
1A48    16                        PUSH        SS 
1A49    07                        POP         ES 
1A4A    EB 01                     JMP         L$271 
1A4C                          L$270:
1A4C    43                        INC         BX 
1A4D                          L$271:
1A4D    8E 9E A6 04               MOV         DS,word ptr 0x4a6[BP] 
1A51    80 3F 00                  CMP         byte ptr [BX],0x00 
1A54    74 4F                     JE          L$275 
1A56    89 D9                     MOV         CX,BX 
1A58    8C D8                     MOV         AX,DS 
1A5A    8C 9E C4 04               MOV         word ptr 0x4c4[BP],DS 
1A5E    8D BE 84 04               LEA         DI,0x484[BP] 
1A62    16                        PUSH        SS 
1A63    1F                        POP         DS 
1A64    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1A67    A5                        MOVSW       
1A68    A5                        MOVSW       
1A69    A4                        MOVSB       
1A6A    8E D8                     MOV         DS,AX 
1A6C    80 3F 26                  CMP         byte ptr [BX],0x26 
1A6F    75 DB                     JNE         L$270 
1A71    31 F6                     XOR         SI,SI 
1A73    8E 9E C4 04               MOV         DS,word ptr 0x4c4[BP] 
1A77    EB 10                     JMP         L$274 
1A79                          L$272:
1A79    30 E4                     XOR         AH,AH 
1A7B    89 C2                     MOV         DX,AX 
1A7D                          L$273:
1A7D    3A 92 84 04               CMP         DL,byte ptr 0x484[BP+SI] 
1A81    75 C9                     JNE         L$270 
1A83    46                        INC         SI 
1A84    83 FE 04                  CMP         SI,0x0004 
1A87    7D 1F                     JGE         L$276 
1A89                          L$274:
1A89    89 CF                     MOV         DI,CX 
1A8B    01 F7                     ADD         DI,SI 
1A8D    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1A90    84 C0                     TEST        AL,AL 
1A92    74 B8                     JE          L$270 
1A94    3C 41                     CMP         AL,0x41 
1A96    72 E1                     JB          L$272 
1A98    3C 5A                     CMP         AL,0x5a 
1A9A    77 DD                     JA          L$272 
1A9C    30 E4                     XOR         AH,AH 
1A9E    89 C2                     MOV         DX,AX 
1AA0    83 C2 20                  ADD         DX,0x0020 
1AA3    EB D8                     JMP         L$273 
1AA5                          L$275:
1AA5    E9 3F 03                  JMP         L$322 
1AA8                          L$276:
1AA8    8D 77 05                  LEA         SI,0x5[BX] 
1AAB    89 F0                     MOV         AX,SI 
1AAD    8B 96 A6 04               MOV         DX,word ptr 0x4a6[BP] 
1AB1    9A 00 00 00 00            CALL        strlen_ 
1AB6    40                        INC         AX 
1AB7    50                        PUSH        AX 
1AB8    8D 47 01                  LEA         AX,0x1[BX] 
1ABB    89 F3                     MOV         BX,SI 
1ABD    8B 8E A6 04               MOV         CX,word ptr 0x4a6[BP] 
1AC1    89 CA                     MOV         DX,CX 
1AC3    9A 00 00 00 00            CALL        memmove_ 
1AC8    E9 76 FF                  JMP         L$269 
1ACB                          L$277:
1ACB    BB 3F 00                  MOV         BX,0x003f 
1ACE    89 F8                     MOV         AX,DI 
1AD0    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1AD4    9A 00 00 00 00            CALL        strchr_ 
1AD9    89 C1                     MOV         CX,AX 
1ADB    85 D2                     TEST        DX,DX 
1ADD    75 04                     JNE         L$278 
1ADF    85 C0                     TEST        AX,AX 
1AE1    74 43                     JE          L$282 
1AE3                          L$278:
1AE3    BB 2F 00                  MOV         BX,0x002f 
1AE6    89 F8                     MOV         AX,DI 
1AE8    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1AEC    9A 00 00 00 00            CALL        strchr_ 
1AF1                          L$279:
1AF1    89 86 A4 04               MOV         word ptr 0x4a4[BP],AX 
1AF5    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1AF9    83 BE B0 04 00            CMP         word ptr 0x4b0[BP],0x0000 
1AFE    75 07                     JNE         L$280 
1B00    83 BE A4 04 00            CMP         word ptr 0x4a4[BP],0x0000 
1B05    74 40                     JE          L$284 
1B07                          L$280:
1B07    8B 86 A4 04               MOV         AX,word ptr 0x4a4[BP] 
1B0B    40                        INC         AX 
1B0C    BB 2F 00                  MOV         BX,0x002f 
1B0F    8B 96 B0 04               MOV         DX,word ptr 0x4b0[BP] 
1B13    9A 00 00 00 00            CALL        strchr_ 
1B18    85 D2                     TEST        DX,DX 
1B1A    75 04                     JNE         L$281 
1B1C    85 C0                     TEST        AX,AX 
1B1E    74 68                     JE          L$287 
1B20                          L$281:
1B20    39 C8                     CMP         AX,CX 
1B22    73 64                     JAE         L$287 
1B24    EB CB                     JMP         L$279 
1B26                          L$282:
1B26    BB 78 02                  MOV         BX,offset L$430 
1B29    B9 00 00                  MOV         CX,HTTP_DATA2 
1B2C    89 F8                     MOV         AX,DI 
1B2E    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B32    9A 00 00 00 00            CALL        strstr_ 
1B37    85 D2                     TEST        DX,DX 
1B39    75 04                     JNE         L$283 
1B3B    85 C0                     TEST        AX,AX 
1B3D    74 0A                     JE          L$285 
1B3F                          L$283:
1B3F    05 03 00                  ADD         AX,0x0003 
1B42    BB 2F 00                  MOV         BX,0x002f 
1B45    EB 0B                     JMP         L$286 
1B47                          L$284:
1B47    EB 3F                     JMP         L$287 
1B49                          L$285:
1B49    BB 2F 00                  MOV         BX,0x002f 
1B4C    89 F8                     MOV         AX,DI 
1B4E    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B52                          L$286:
1B52    9A 00 00 00 00            CALL        strrchr_ 
1B57    89 86 A4 04               MOV         word ptr 0x4a4[BP],AX 
1B5B    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1B5F    83 BE B0 04 00            CMP         word ptr 0x4b0[BP],0x0000 
1B64    75 22                     JNE         L$287 
1B66    83 BE A4 04 00            CMP         word ptr 0x4a4[BP],0x0000 
1B6B    75 1B                     JNE         L$287 
1B6D    89 F8                     MOV         AX,DI 
1B6F    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B73    9A 00 00 00 00            CALL        strlen_ 
1B78    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B7C    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1B80    89 FA                     MOV         DX,DI 
1B82    01 C2                     ADD         DX,AX 
1B84    89 96 A4 04               MOV         word ptr 0x4a4[BP],DX 
1B88                          L$287:
1B88    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
1B8C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1B8F    75 40                     JNE         L$292 
1B91    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
1B95                          L$288:
1B95    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1B98    75 03                     JNE         L$289 
1B9A    46                        INC         SI 
1B9B    EB F8                     JMP         L$288 
1B9D                          L$289:
1B9D    BB 7C 02                  MOV         BX,offset L$431 
1BA0    B9 00 00                  MOV         CX,HTTP_DATA2 
1BA3    89 F8                     MOV         AX,DI 
1BA5    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1BA9    9A 00 00 00 00            CALL        strstr_ 
1BAE    85 D2                     TEST        DX,DX 
1BB0    75 04                     JNE         L$290 
1BB2    85 C0                     TEST        AX,AX 
1BB4    74 1B                     JE          L$292 
1BB6                          L$290:
1BB6    05 03 00                  ADD         AX,0x0003 
1BB9    BB 2F 00                  MOV         BX,0x002f 
1BBC    9A 00 00 00 00            CALL        strchr_ 
1BC1    85 D2                     TEST        DX,DX 
1BC3    75 04                     JNE         L$291 
1BC5    85 C0                     TEST        AX,AX 
1BC7    74 08                     JE          L$292 
1BC9                          L$291:
1BC9    89 86 A4 04               MOV         word ptr 0x4a4[BP],AX 
1BCD    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1BD1                          L$292:
1BD1    83 BE B0 04 00            CMP         word ptr 0x4b0[BP],0x0000 
1BD6    75 07                     JNE         L$293 
1BD8    83 BE A4 04 00            CMP         word ptr 0x4a4[BP],0x0000 
1BDD    74 40                     JE          L$298 
1BDF                          L$293:
1BDF    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1BE2    16                        PUSH        SS 
1BE3    1F                        POP         DS 
1BE4    8B 8E A2 04               MOV         CX,word ptr 0x4a2[BP] 
1BE8    8E C1                     MOV         ES,CX 
1BEA    EB 08                     JMP         L$295 
1BEC                          L$294:
1BEC    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1BEF    88 17                     MOV         byte ptr [BX],DL 
1BF1    89 C3                     MOV         BX,AX 
1BF3    47                        INC         DI 
1BF4                          L$295:
1BF4    8D 47 01                  LEA         AX,0x1[BX] 
1BF7    3B 8E B0 04               CMP         CX,word ptr 0x4b0[BP] 
1BFB    75 EF                     JNE         L$294 
1BFD    3B BE A4 04               CMP         DI,word ptr 0x4a4[BP] 
1C01    75 E9                     JNE         L$294 
1C03    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1C06    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
1C0A    89 C3                     MOV         BX,AX 
1C0C    8E C2                     MOV         ES,DX 
1C0E    EB 04                     JMP         L$297 
1C10                          L$296:
1C10    88 07                     MOV         byte ptr [BX],AL 
1C12    43                        INC         BX 
1C13    46                        INC         SI 
1C14                          L$297:
1C14    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1C17    84 C0                     TEST        AL,AL 
1C19    75 F5                     JNE         L$296 
1C1B    88 07                     MOV         byte ptr [BX],AL 
1C1D    EB 20                     JMP         L$299 
1C1F                          L$298:
1C1F    BB 80 02                  MOV         BX,offset L$432 
1C22    B9 00 00                  MOV         CX,HTTP_DATA2 
1C25    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C28    8C D2                     MOV         DX,SS 
1C2A    9A 00 00 00 00            CALL        strcpy_ 
1C2F    89 F3                     MOV         BX,SI 
1C31    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1C35    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
1C38    8C D2                     MOV         DX,SS 
1C3A    9A 00 00 00 00            CALL        strcpy_ 
1C3F                          L$299:
1C3F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C42    16                        PUSH        SS 
1C43    1F                        POP         DS 
1C44    EB 01                     JMP         L$301 
1C46                          L$300:
1C46    43                        INC         BX 
1C47                          L$301:
1C47    8A 07                     MOV         AL,byte ptr [BX] 
1C49    84 C0                     TEST        AL,AL 
1C4B    74 09                     JE          L$302 
1C4D    3C 5C                     CMP         AL,0x5c 
1C4F    75 F5                     JNE         L$300 
1C51    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1C54    EB F0                     JMP         L$300 
1C56                          L$302:
1C56    BB 58 02                  MOV         BX,offset L$423 
1C59    B9 00 00                  MOV         CX,HTTP_DATA2 
1C5C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C5F    8C D2                     MOV         DX,SS 
1C61    9A 00 00 00 00            CALL        strstr_ 
1C66    85 D2                     TEST        DX,DX 
1C68    75 04                     JNE         L$303 
1C6A    85 C0                     TEST        AX,AX 
1C6C    74 0D                     JE          L$304 
1C6E                          L$303:
1C6E    89 C3                     MOV         BX,AX 
1C70    43                        INC         BX 
1C71    43                        INC         BX 
1C72    89 D1                     MOV         CX,DX 
1C74    9A 00 00 00 00            CALL        strcpy_ 
1C79    EB DB                     JMP         L$302 
1C7B                          L$304:
1C7B    BB 5C 02                  MOV         BX,offset L$424 
1C7E    B9 00 00                  MOV         CX,HTTP_DATA2 
1C81    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C84    8C D2                     MOV         DX,SS 
1C86    9A 00 00 00 00            CALL        strstr_ 
1C8B    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1C8F    89 D7                     MOV         DI,DX 
1C91    BB 61 02                  MOV         BX,offset L$425 
1C94    B9 00 00                  MOV         CX,HTTP_DATA2 
1C97    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C9A    8C D2                     MOV         DX,SS 
1C9C    9A 00 00 00 00            CALL        strstr_ 
1CA1    89 C3                     MOV         BX,AX 
1CA3    89 86 BC 04               MOV         word ptr 0x4bc[BP],AX 
1CA7    85 D2                     TEST        DX,DX 
1CA9    75 04                     JNE         L$305 
1CAB    85 C0                     TEST        AX,AX 
1CAD    74 07                     JE          L$306 
1CAF                          L$305:
1CAF    83 C3 03                  ADD         BX,0x0003 
1CB2    89 9E BC 04               MOV         word ptr 0x4bc[BP],BX 
1CB6                          L$306:
1CB6    85 FF                     TEST        DI,DI 
1CB8    75 07                     JNE         L$307 
1CBA    83 BE A8 04 00            CMP         word ptr 0x4a8[BP],0x0000 
1CBF    74 28                     JE          L$309 
1CC1                          L$307:
1CC1    8B 86 A8 04               MOV         AX,word ptr 0x4a8[BP] 
1CC5    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CC8    76 1F                     JBE         L$309 
1CCA    89 BE AA 04               MOV         word ptr 0x4aa[BP],DI 
1CCE    89 C6                     MOV         SI,AX 
1CD0    4E                        DEC         SI 
1CD1    8E 9E AA 04               MOV         DS,word ptr 0x4aa[BP] 
1CD5                          L$308:
1CD5    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CD9    76 11                     JBE         L$310 
1CDB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1CDE    74 0C                     JE          L$310 
1CE0    3B B6 BC 04               CMP         SI,word ptr 0x4bc[BP] 
1CE4    76 06                     JBE         L$310 
1CE6    4E                        DEC         SI 
1CE7    EB EC                     JMP         L$308 
1CE9                          L$309:
1CE9    E9 72 00                  JMP         L$314 
1CEC                          L$310:
1CEC    8E 9E AA 04               MOV         DS,word ptr 0x4aa[BP] 
1CF0    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1CF3    75 06                     JNE         L$311 
1CF5    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CF9    77 37                     JA          L$313 
1CFB                          L$311:
1CFB    85 FF                     TEST        DI,DI 
1CFD    75 07                     JNE         L$312 
1CFF    83 BE A8 04 00            CMP         word ptr 0x4a8[BP],0x0000 
1D04    74 58                     JE          L$314 
1D06                          L$312:
1D06    8B 9E A8 04               MOV         BX,word ptr 0x4a8[BP] 
1D0A    83 C3 03                  ADD         BX,0x0003 
1D0D    89 F9                     MOV         CX,DI 
1D0F    8B 86 A8 04               MOV         AX,word ptr 0x4a8[BP] 
1D13    89 FA                     MOV         DX,DI 
1D15    9A 00 00 00 00            CALL        strcpy_ 
1D1A    BB 6A 02                  MOV         BX,offset L$427 
1D1D    B9 00 00                  MOV         CX,HTTP_DATA2 
1D20    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D23    8C D2                     MOV         DX,SS 
1D25    9A 00 00 00 00            CALL        strstr_ 
1D2A    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1D2E    89 D7                     MOV         DI,DX 
1D30    EB C9                     JMP         L$311 
1D32                          L$313:
1D32    8B 9E A8 04               MOV         BX,word ptr 0x4a8[BP] 
1D36    83 C3 03                  ADD         BX,0x0003 
1D39    89 F9                     MOV         CX,DI 
1D3B    89 F0                     MOV         AX,SI 
1D3D    8C DA                     MOV         DX,DS 
1D3F    9A 00 00 00 00            CALL        strcpy_ 
1D44    BB 65 02                  MOV         BX,offset L$426 
1D47    B9 00 00                  MOV         CX,HTTP_DATA2 
1D4A    89 F0                     MOV         AX,SI 
1D4C    8B 96 AA 04               MOV         DX,word ptr 0x4aa[BP] 
1D50    9A 00 00 00 00            CALL        strstr_ 
1D55    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1D59    89 D7                     MOV         DI,DX 
1D5B    E9 58 FF                  JMP         L$306 
1D5E                          L$314:
1D5E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D61    8C 96 B6 04               MOV         word ptr 0x4b6[BP],SS 
1D65    16                        PUSH        SS 
1D66    07                        POP         ES 
1D67    EB 01                     JMP         L$316 
1D69                          L$315:
1D69    43                        INC         BX 
1D6A                          L$316:
1D6A    8E 9E B6 04               MOV         DS,word ptr 0x4b6[BP] 
1D6E    80 3F 00                  CMP         byte ptr [BX],0x00 
1D71    74 4F                     JE          L$320 
1D73    89 D9                     MOV         CX,BX 
1D75    8C D8                     MOV         AX,DS 
1D77    8C 9E CA 04               MOV         word ptr 0x4ca[BP],DS 
1D7B    8D BE 7E 04               LEA         DI,0x47e[BP] 
1D7F    16                        PUSH        SS 
1D80    1F                        POP         DS 
1D81    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1D84    A5                        MOVSW       
1D85    A5                        MOVSW       
1D86    A4                        MOVSB       
1D87    8E D8                     MOV         DS,AX 
1D89    80 3F 26                  CMP         byte ptr [BX],0x26 
1D8C    75 DB                     JNE         L$315 
1D8E    31 F6                     XOR         SI,SI 
1D90    8E 9E CA 04               MOV         DS,word ptr 0x4ca[BP] 
1D94    EB 10                     JMP         L$319 
1D96                          L$317:
1D96    30 E4                     XOR         AH,AH 
1D98    89 C2                     MOV         DX,AX 
1D9A                          L$318:
1D9A    3A 92 7E 04               CMP         DL,byte ptr 0x47e[BP+SI] 
1D9E    75 C9                     JNE         L$315 
1DA0    46                        INC         SI 
1DA1    83 FE 04                  CMP         SI,0x0004 
1DA4    7D 1E                     JGE         L$321 
1DA6                          L$319:
1DA6    89 CF                     MOV         DI,CX 
1DA8    01 F7                     ADD         DI,SI 
1DAA    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1DAD    84 C0                     TEST        AL,AL 
1DAF    74 B8                     JE          L$315 
1DB1    3C 41                     CMP         AL,0x41 
1DB3    72 E1                     JB          L$317 
1DB5    3C 5A                     CMP         AL,0x5a 
1DB7    77 DD                     JA          L$317 
1DB9    30 E4                     XOR         AH,AH 
1DBB    89 C2                     MOV         DX,AX 
1DBD    83 C2 20                  ADD         DX,0x0020 
1DC0    EB D8                     JMP         L$318 
1DC2                          L$320:
1DC2    EB 23                     JMP         L$322 
1DC4                          L$321:
1DC4    8D 77 05                  LEA         SI,0x5[BX] 
1DC7    89 F0                     MOV         AX,SI 
1DC9    8B 96 B6 04               MOV         DX,word ptr 0x4b6[BP] 
1DCD    9A 00 00 00 00            CALL        strlen_ 
1DD2    40                        INC         AX 
1DD3    50                        PUSH        AX 
1DD4    8D 47 01                  LEA         AX,0x1[BX] 
1DD7    89 F3                     MOV         BX,SI 
1DD9    8B 8E B6 04               MOV         CX,word ptr 0x4b6[BP] 
1DDD    89 CA                     MOV         DX,CX 
1DDF    9A 00 00 00 00            CALL        memmove_ 
1DE4    E9 77 FF                  JMP         L$314 
1DE7                          L$322:
1DE7    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1DEA    8C D0                     MOV         AX,SS 
1DEC    89 F3                     MOV         BX,SI 
1DEE    89 C1                     MOV         CX,AX 
1DF0    8C D2                     MOV         DX,SS 
1DF2    8D 46 7E                  LEA         AX,0x7e[BP] 
1DF5    9A 00 00 00 00            CALL        strcpy_ 
1DFA    B8 00 02                  MOV         AX,0x0200 
1DFD    50                        PUSH        AX 
1DFE    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1E01    05 5E 04                  ADD         AX,0x045e 
1E04    8C D1                     MOV         CX,SS 
1E06    8D 5E 7E                  LEA         BX,0x7e[BP] 
1E09    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1E0C    9A 00 00 00 00            CALL        strncpy_ 
1E11    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1E14    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1E17    C6 87 5D 06 00            MOV         byte ptr 0x65d[BX],0x00 
1E1C    8A 87 AE 08               MOV         AL,byte ptr 0x8ae[BX] 
1E20    88 87 5E 06               MOV         byte ptr 0x65e[BX],AL 
1E24    8B 87 5C 04               MOV         AX,word ptr 0x45c[BX] 
1E28    3D 2F 01                  CMP         AX,0x012f 
1E2B    74 17                     JE          L$324 
1E2D    3D 2D 01                  CMP         AX,0x012d 
1E30    74 05                     JE          L$323 
1E32    3D 2E 01                  CMP         AX,0x012e 
1E35    75 66                     JNE         L$326 
1E37                          L$323:
1E37    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1E3A    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1E3D    80 BF AE 08 01            CMP         byte ptr 0x8ae[BX],0x01 
1E42    75 59                     JNE         L$326 
1E44                          L$324:
1E44    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1E47    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1E4A    C6 87 5E 06 00            MOV         byte ptr 0x65e[BX],0x00 
1E4F    EB 4C                     JMP         L$326 
1E51                          L$325:
1E51    B8 0F 00                  MOV         AX,0x000f 
1E54    50                        PUSH        AX 
1E55    BB 88 02                  MOV         BX,offset L$433 
1E58    B9 00 00                  MOV         CX,HTTP_DATA2 
1E5B    89 F0                     MOV         AX,SI 
1E5D    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1E60    9A 00 00 00 00            CALL        strnicmp_ 
1E65    85 C0                     TEST        AX,AX 
1E67    75 37                     JNE         L$327 
1E69    B8 0A 00                  MOV         AX,0x000a 
1E6C    50                        PUSH        AX 
1E6D    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1E70    05 93 06                  ADD         AX,0x0693 
1E73    31 DB                     XOR         BX,BX 
1E75    31 C9                     XOR         CX,CX 
1E77    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1E7A    9A 00 00 00 00            CALL        strtol_ 
1E7F    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1E82    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1E85    89 87 92 08               MOV         word ptr 0x892[BX],AX 
1E89    89 97 94 08               MOV         word ptr 0x894[BX],DX 
1E8D    8B 97 92 08               MOV         DX,word ptr 0x892[BX] 
1E91    8B 87 94 08               MOV         AX,word ptr 0x894[BX] 
1E95    89 97 96 08               MOV         word ptr 0x896[BX],DX 
1E99    89 87 98 08               MOV         word ptr 0x898[BX],AX 
1E9D                          L$326:
1E9D    E9 CB 00                  JMP         L$338 
1EA0                          L$327:
1EA0    BB 98 02                  MOV         BX,offset L$434 
1EA3    B9 00 00                  MOV         CX,HTTP_DATA2 
1EA6    89 F0                     MOV         AX,SI 
1EA8    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1EAB    9A 00 00 00 00            CALL        stricmp_ 
1EB0    85 C0                     TEST        AX,AX 
1EB2    75 0D                     JNE         L$328 
1EB4    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1EB7    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1EBA    C6 87 A8 08 01            MOV         byte ptr 0x8a8[BX],0x01 
1EBF    EB DC                     JMP         L$326 
1EC1                          L$328:
1EC1    B8 0D 00                  MOV         AX,0x000d 
1EC4    50                        PUSH        AX 
1EC5    BB B3 02                  MOV         BX,offset L$435 
1EC8    B9 00 00                  MOV         CX,HTTP_DATA2 
1ECB    89 F0                     MOV         AX,SI 
1ECD    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1ED0    9A 00 00 00 00            CALL        strnicmp_ 
1ED5    85 C0                     TEST        AX,AX 
1ED7    75 1D                     JNE         L$329 
1ED9    B8 20 00                  MOV         AX,0x0020 
1EDC    50                        PUSH        AX 
1EDD    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1EE0    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1EE3    81 C3 92 06               ADD         BX,0x0692 
1EE7    89 CA                     MOV         DX,CX 
1EE9    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1EEC    05 5F 06                  ADD         AX,0x065f 
1EEF    9A 00 00 00 00            CALL        strncpy_ 
1EF4    EB A7                     JMP         L$326 
1EF6                          L$329:
1EF6    B8 0B 00                  MOV         AX,0x000b 
1EF9    50                        PUSH        AX 
1EFA    BB C1 02                  MOV         BX,offset L$436 
1EFD    B9 00 00                  MOV         CX,HTTP_DATA2 
1F00    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1F03    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1F06    05 84 06                  ADD         AX,0x0684 
1F09    9A 00 00 00 00            CALL        strnicmp_ 
1F0E    85 C0                     TEST        AX,AX 
1F10    75 59                     JNE         L$338 
1F12    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1F15    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1F18    81 C3 8F 06               ADD         BX,0x068f 
1F1C    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1F1F    89 CA                     MOV         DX,CX 
1F21    0E                        PUSH        CS 
1F22    E8 00 00                  CALL        void far HTTPRequest::StoreCookie( char const far * ) 
1F25    EB 44                     JMP         L$338 
1F27                          L$330:
1F27    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
1F2A    3C 10                     CMP         AL,0x10 
1F2C    72 1E                     JB          L$334 
1F2E    77 03                     JA          L$331 
1F30    E9 5B F0                  JMP         L$143 
1F33                          L$331:
1F33    8D B7 84 06               LEA         SI,0x684[BX] 
1F37    3C 14                     CMP         AL,0x14 
1F39    75 03                     JNE         L$332 
1F3B    E9 25 F4                  JMP         L$185 
1F3E                          L$332:
1F3E    3C 13                     CMP         AL,0x13 
1F40    75 03                     JNE         L$333 
1F42    E9 66 F3                  JMP         L$175 
1F45                          L$333:
1F45    3C 11                     CMP         AL,0x11 
1F47    75 22                     JNE         L$338 
1F49    E9 AF F0                  JMP         L$149 
1F4C                          L$334:
1F4C    3C 0F                     CMP         AL,0x0f 
1F4E    75 03                     JNE         L$335 
1F50    E9 B2 EF                  JMP         L$139 
1F53                          L$335:
1F53    3C 0D                     CMP         AL,0x0d 
1F55    75 03                     JNE         L$336 
1F57    E9 7A EF                  JMP         L$138 
1F5A                          L$336:
1F5A    3C 0C                     CMP         AL,0x0c 
1F5C    75 0D                     JNE         L$338 
1F5E    E9 18 EF                  JMP         L$129 
1F61                          L$337:
1F61    8A 07                     MOV         AL,byte ptr [BX] 
1F63    3C 02                     CMP         AL,0x02 
1F65    74 04                     JE          L$338 
1F67    3C 01                     CMP         AL,0x01 
1F69    74 BC                     JE          L$330 
1F6B                          L$338:
1F6B    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1F6E    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1F71    80 7F 01 16               CMP         byte ptr 0x1[BX],0x16 
1F75    75 12                     JNE         L$339 
1F77    89 D8                     MOV         AX,BX 
1F79    8C DA                     MOV         DX,DS 
1F7B    0E                        PUSH        CS 
1F7C    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
1F7F    84 C0                     TEST        AL,AL 
1F81    74 06                     JE          L$339 
1F83    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1F86    E9 6E F4                  JMP         L$192 
1F89                          L$339:
1F89    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1F8C    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1F8F    80 7F 01 17               CMP         byte ptr 0x1[BX],0x17 
1F93    75 40                     JNE         L$342 
1F95                          L$340:
1F95    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1F98    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1F9B    0E                        PUSH        CS 
1F9C    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
1F9F    84 C0                     TEST        AL,AL 
1FA1    74 32                     JE          L$342 
1FA3    B8 10 00                  MOV         AX,0x0010 
1FA6    50                        PUSH        AX 
1FA7    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1FAA    05 84 06                  ADD         AX,0x0684 
1FAD    31 DB                     XOR         BX,BX 
1FAF    31 C9                     XOR         CX,CX 
1FB1    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1FB4    9A 00 00 00 00            CALL        strtol_ 
1FB9    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1FBC    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1FBF    89 87 A4 08               MOV         word ptr 0x8a4[BX],AX 
1FC3    89 97 A6 08               MOV         word ptr 0x8a6[BX],DX 
1FC7    89 D0                     MOV         AX,DX 
1FC9    0B 87 A4 08               OR          AX,word ptr 0x8a4[BX] 
1FCD    74 03                     JE          L$341 
1FCF    E9 2C F4                  JMP         L$193 
1FD2                          L$341:
1FD2    C6 07 03                  MOV         byte ptr [BX],0x03 
1FD5                          L$342:
1FD5    8D A6 CC 04               LEA         SP,0x4cc[BP] 
1FD9    E9 9C E3                  JMP         L$27 

Routine Size: 4585 bytes,    Routine Base: HTTP_TEXT + 0DF3

1FDC                          bool far HTTPRequest::ReadLine():
1FDC    53                        PUSH        BX 
1FDD    51                        PUSH        CX 
1FDE    56                        PUSH        SI 
1FDF    57                        PUSH        DI 
1FE0    55                        PUSH        BP 
1FE1    89 E5                     MOV         BP,SP 
1FE3    83 EC 08                  SUB         SP,0x0008 
1FE6    89 C6                     MOV         SI,AX 
1FE8    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1FEB    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1FEF    8E DA                     MOV         DS,DX 
1FF1    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
1FF5    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
1FF9    85 C0                     TEST        AX,AX 
1FFB    75 04                     JNE         L$343 
1FFD    85 D2                     TEST        DX,DX 
1FFF    74 53                     JE          L$346 
2001                          L$343:
2001    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2004    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
2008    8B 05                     MOV         AX,word ptr [DI] 
200A    89 46 F8                  MOV         word ptr -0x8[BP],AX 
200D    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2010    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2013    B8 01 00                  MOV         AX,0x0001 
2016    50                        PUSH        AX 
2017    8D 9C 84 06               LEA         BX,0x684[SI] 
201B    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
201E    26 03 9C 84 08            ADD         BX,word ptr ES:0x884[SI] 
2023    8C C1                     MOV         CX,ES 
2025    89 F8                     MOV         AX,DI 
2027    8C DA                     MOV         DX,DS 
2029    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
202C    FF 5D 04                  CALL        dword ptr 0x4[DI] 
202F    85 C0                     TEST        AX,AX 
2031    75 26                     JNE         L$347 
2033    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2036    C5 9C 58 04               LDS         BX,dword ptr 0x458[SI] 
203A    C4 3F                     LES         DI,dword ptr [BX] 
203C    89 D8                     MOV         AX,BX 
203E    8C DA                     MOV         DX,DS 
2040    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
2044    84 C0                     TEST        AL,AL 
2046    74 0C                     JE          L$346 
2048                          L$344:
2048    BB 06 00                  MOV         BX,0x0006 
204B    89 F0                     MOV         AX,SI 
204D    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2050                          L$345:
2050    0E                        PUSH        CS 
2051    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
2054                          L$346:
2054    30 C0                     XOR         AL,AL 
2056    E9 1D E3                  JMP         L$26 
2059                          L$347:
2059    7D 12                     JGE         L$348 
205B    B8 00 00                  MOV         AX,HTTP_DATA2 
205E    50                        PUSH        AX 
205F    B8 CD 02                  MOV         AX,offset L$437 
2062    50                        PUSH        AX 
2063    9A 00 00 00 00            CALL        printf_ 
2068    83 C4 04                  ADD         SP,0x0004 
206B    EB DB                     JMP         L$344 
206D                          L$348:
206D    9A 00 00 00 00            CALL        clock_ 
2072    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2075    89 84 8E 08               MOV         word ptr 0x88e[SI],AX 
2079    89 94 90 08               MOV         word ptr 0x890[SI],DX 
207D    89 F0                     MOV         AX,SI 
207F    8C DA                     MOV         DX,DS 
2081    0E                        PUSH        CS 
2082    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
2085    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2088    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
208C    3D 00 02                  CMP         AX,0x0200 
208F    7C 0E                     JL          L$349 
2091    C6 84 83 08 00            MOV         byte ptr 0x883[SI],0x00 
2096    BB 06 00                  MOV         BX,0x0006 
2099    89 F0                     MOV         AX,SI 
209B    8C DA                     MOV         DX,DS 
209D    EB B1                     JMP         L$345 
209F                          L$349:
209F    89 C3                     MOV         BX,AX 
20A1    01 F3                     ADD         BX,SI 
20A3    8A 87 84 06               MOV         AL,byte ptr 0x684[BX] 
20A7    3C 0A                     CMP         AL,0x0a 
20A9    75 2C                     JNE         L$352 
20AB    C6 87 84 06 00            MOV         byte ptr 0x684[BX],0x00 
20B0    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
20B4    3D 01 00                  CMP         AX,0x0001 
20B7    7C 10                     JL          L$350 
20B9    89 F3                     MOV         BX,SI 
20BB    01 C3                     ADD         BX,AX 
20BD    80 BF 83 06 0D            CMP         byte ptr 0x683[BX],0x0d 
20C2    75 05                     JNE         L$350 
20C4    C6 87 83 06 00            MOV         byte ptr 0x683[BX],0x00 
20C9                          L$350:
20C9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
20CC                          L$351:
20CC    C7 84 84 08 00 00         MOV         word ptr 0x884[SI],0x0000 
20D2    B0 01                     MOV         AL,0x01 
20D4    E9 9F E2                  JMP         L$26 
20D7                          L$352:
20D7    84 C0                     TEST        AL,AL 
20D9    74 F1                     JE          L$351 
20DB    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
20DF    74 0B                     JE          L$354 
20E1    81 BC 84 08 FF 01         CMP         word ptr 0x884[SI],0x01ff 
20E7    7C 03                     JL          L$354 
20E9                          L$353:
20E9    E9 15 FF                  JMP         L$343 
20EC                          L$354:
20EC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
20EF    FF 84 84 08               INC         word ptr 0x884[SI] 
20F3    EB F4                     JMP         L$353 
20F5                          L$355:
20F5    3B 21                                           DW	offset L$357
20F7    41 21                                           DW	offset L$358
20F9    47 21                                           DW	offset L$359
20FB    4D 21                                           DW	offset L$360
20FD    53 21                                           DW	offset L$361
20FF    59 21                                           DW	offset L$362
2101    5F 21                                           DW	offset L$363
2103    65 21                                           DW	offset L$364
2105    6B 21                                           DW	offset L$365
2107    77 21                                           DW	offset L$367
2109    71 21                                           DW	offset L$366
210B                          L$356:
210B    91 21                                           DW	offset L$369
210D    91 21                                           DW	offset L$369
210F    EF 21                                           DW	offset L$386
2111    9A 21                                           DW	offset L$372
2113    A1 21                                           DW	offset L$374
2115    A1 21                                           DW	offset L$374
2117    A1 21                                           DW	offset L$374
2119    A6 21                                           DW	offset L$375
211B    A6 21                                           DW	offset L$375
211D    AD 21                                           DW	offset L$377

Routine Size: 323 bytes,    Routine Base: HTTP_TEXT + 1FDC

211F                          char const far * far HTTPRequest::GetStatusString():
211F    53                        PUSH        BX 
2120    89 C3                     MOV         BX,AX 
2122    8E DA                     MOV         DS,DX 
2124    8A 07                     MOV         AL,byte ptr [BX] 
2126    3C 02                     CMP         AL,0x02 
2128    72 6C                     JB          L$370 
212A    76 6C                     JBE         L$371 
212C    3C 05                     CMP         AL,0x05 
212E    74 6F                     JE          L$373 
2130    3C 04                     CMP         AL,0x04 
2132    74 49                     JE          L$368 
2134    3C 03                     CMP         AL,0x03 
2136    74 73                     JE          L$376 
2138    E9 B4 00                  JMP         L$386 
213B                          L$357:
213B    B8 DC 02                  MOV         AX,offset L$438 
213E    E9 B1 00                  JMP         L$387 
2141                          L$358:
2141    B8 E9 02                  MOV         AX,offset L$439 
2144    E9 AB 00                  JMP         L$387 
2147                          L$359:
2147    B8 FA 02                  MOV         AX,offset L$440 
214A    E9 A5 00                  JMP         L$387 
214D                          L$360:
214D    B8 10 03                  MOV         AX,offset L$441 
2150    E9 9F 00                  JMP         L$387 
2153                          L$361:
2153    B8 28 03                  MOV         AX,offset L$442 
2156    E9 99 00                  JMP         L$387 
2159                          L$362:
2159    B8 42 03                  MOV         AX,offset L$443 
215C    E9 93 00                  JMP         L$387 
215F                          L$363:
215F    B8 5F 03                  MOV         AX,offset L$444 
2162    E9 8D 00                  JMP         L$387 
2165                          L$364:
2165    B8 78 03                  MOV         AX,offset L$445 
2168    E9 87 00                  JMP         L$387 
216B                          L$365:
216B    B8 94 03                  MOV         AX,offset L$446 
216E    E9 81 00                  JMP         L$387 
2171                          L$366:
2171    B8 AA 03                  MOV         AX,offset L$447 
2174    E9 7B 00                  JMP         L$387 
2177                          L$367:
2177    B8 C4 03                  MOV         AX,offset L$448 
217A    E9 75 00                  JMP         L$387 
217D                          L$368:
217D    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
2180    FE C8                     DEC         AL 
2182    3C 0A                     CMP         AL,0x0a 
2184    77 5F                     JA          L$384 
2186    30 E4                     XOR         AH,AH 
2188    89 C3                     MOV         BX,AX 
218A    D1 E3                     SHL         BX,0x01 
218C    2E FF A7 F5 20            JMP         word ptr CS:L$355[BX] 
2191                          L$369:
2191    B8 D9 03                  MOV         AX,offset L$449 
2194    EB 5C                     JMP         L$387 
2196                          L$370:
2196    EB 4F                     JMP         L$385 
2198                          L$371:
2198    EB 31                     JMP         L$380 
219A                          L$372:
219A    B8 F5 03                  MOV         AX,offset L$450 
219D    EB 53                     JMP         L$387 
219F                          L$373:
219F    EB 3F                     JMP         L$383 
21A1                          L$374:
21A1    B8 0A 04                  MOV         AX,offset L$451 
21A4    EB 4C                     JMP         L$387 
21A6                          L$375:
21A6    B8 1A 04                  MOV         AX,offset L$452 
21A9    EB 47                     JMP         L$387 
21AB                          L$376:
21AB    EB 2E                     JMP         L$382 
21AD                          L$377:
21AD    B8 2C 04                  MOV         AX,offset L$453 
21B0    EB 40                     JMP         L$387 
21B2                          L$378:
21B2    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
21B5    2C 0C                     SUB         AL,0x0c 
21B7    3C 09                     CMP         AL,0x09 
21B9    77 34                     JA          L$386 
21BB    30 E4                     XOR         AH,AH 
21BD    89 C3                     MOV         BX,AX 
21BF    D1 E3                     SHL         BX,0x01 
21C1    2E FF A7 0B 21            JMP         word ptr CS:L$356[BX] 
21C6                          L$379:
21C6    B8 3E 04                  MOV         AX,offset L$454 
21C9    EB 27                     JMP         L$387 
21CB                          L$380:
21CB    80 7F 01 15               CMP         byte ptr 0x1[BX],0x15 
21CF    75 05                     JNE         L$381 
21D1    B8 46 04                  MOV         AX,offset L$455 
21D4    EB 1C                     JMP         L$387 
21D6                          L$381:
21D6    B8 58 04                  MOV         AX,offset L$456 
21D9    EB 17                     JMP         L$387 
21DB                          L$382:
21DB    B8 65 04                  MOV         AX,offset L$457 
21DE    EB 12                     JMP         L$387 
21E0                          L$383:
21E0    B8 6E 04                  MOV         AX,offset L$458 
21E3    EB 0D                     JMP         L$387 
21E5                          L$384:
21E5    EB 08                     JMP         L$386 
21E7                          L$385:
21E7    3C 01                     CMP         AL,0x01 
21E9    74 C7                     JE          L$378 
21EB    84 C0                     TEST        AL,AL 
21ED    74 D7                     JE          L$379 
21EF                          L$386:
21EF    B8 80 04                  MOV         AX,offset L$459 
21F2                          L$387:
21F2    BA 00 00                  MOV         DX,HTTP_DATA2 
21F5    5B                        POP         BX 
21F6    CB                        RETF        

Routine Size: 216 bytes,    Routine Base: HTTP_TEXT + 211F

No disassembly errors

List of external references

SYMBOL
-------
__U4M			050C 
AppConfig far App::config
			0539 0860 1090 
atoi_			0B73 
bool far CookiePathMatches( char const far *, char const far * )
			0965 
bool far CookieTokenFits( char const far *, char const far *, int )
			05F5 060C 06A3 
bool far HTTPRequest::AppendMatchingCookies( char far *, int )
			1085 
bool far HTTPRequest::IsRedirectResponse() const
			1427 
bool far HTTPRequest::ReadLine()
			12B1 1369 1F7D 1F9D 
bool far HTTPRequest::SendPendingWrites()
			0E45 
bool far HTTPRequest::SendRequestContent()
			0E5D 
bool far IsRecentHTTPActivity( long unsigned )
			0467 04AC 
bool far ParseHTTPStatusCode( char const far *, int far & )
			1335 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			1683 186A 1A65 1D82 
char const far * far HeaderValue( char const far * )
			1433 
char const far * far SkipHeaderSpace( char const far * )
			0031 057F 064C 
char far HTTPRequest::void far Update()::.1a::cookieHeader[]
			1079 109C 10A7 10DC 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			14E7 14EF 
clock_			015E 0324 041C 09E8 0C5B 0E17 206E 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			14F5 1534 153E 155E 1583 1599 15C7 15D8 15F8 1622 1660 170B 171B 1725 1742 176A 1780 17AE 17BF 17DF 1809 1847 18E0 18ED 1906 1912 1920 1940 1965 197B 19A9 19BA 19DA 1A04 1A42 1BE0 1C26 1C36 1C40 1C5D 1C82 1C98 1CC6 1CD7 1CF7 1D21 1D5F 1DE8 
getenv_			0A68 
int far nextCookieSlot	07C8 07D0 07DB 
isdigit_		011A 
memmove_		16E2 18C9 1AC4 1DE0 
NetworkDriver far * far Platform::network
			0DA7 0E7C 0ED7 0F08 
printf_			2064 
StoredCookie far httpCookies[]
			0716 0723 07B8 07E9 0931 
strcat_			08E0 08F1 0901 0912 
strchr_			001D 058F 0A8F 0B61 151D 18F2 1AD5 1AED 1B14 1BBD 
strcmp_			1494 
strcpy_			0A22 138D 14AD 14C8 1539 1576 1617 1641 1710 1720 175A 17FE 1828 18E5 191B 1958 19F9 1A23 1C2B 1C3B 1C75 1D16 1D40 1DF6 
stricmp_		0733 094D 1EAC 
strlen_			00A6 03CA 0747 0771 0971 097F 098D 1212 16D0 18B7 190B 1AB2 1B74 1DCE 
strncmp_		00C0 075D 12C7 12DF 
strncpy_		080C 0AAF 0AD9 0B07 0B21 1E0D 1EF0 
strnicmp_		0663 0787 0A56 0BB1 1414 1456 1471 1E61 1ED1 1F0A 
strrchr_		1B53 
strstr_			0B3B 1505 1563 1588 159E 1627 1652 16F6 1747 176F 1785 180E 1839 1945 196A 1980 1A09 1A34 1B33 1BAA 1C62 1C87 1C9D 1D26 1D51 
strtol_			1E7B 1FB5 
void far App::LogNetworkStats( char const far *, ... )
			0562 08A0 10D3 1118 
void far CopyCookieToken( char far *, int, char const far *, char const far * )
			082A 0843 085C 
void far HTTPRequest::HandleClosedContentSocket()
			0D1C 
void far HTTPRequest::LogCookieRejected( char const far *, char const far * )
			05BD 
void far HTTPRequest::MarkError( HTTPRequest::InternalStatus )
			0276 035D 043D 0BCB 0C50 0D4E 0ECF 0F3A 12F2 2052 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			13D4 
void far HTTPRequest::Reset()
			0A44 
void far HTTPRequest::ResetTimeOutTimer()
			0B9D 0C70 0E75 0F89 2083 
void far HTTPRequest::Stop()
			0CD4 13BD 
void far HTTPRequest::StoreCookie( char const far * )
			1F23 
void far HTTPRequest::WriteLine( char const far *, ... )
			0FE6 101B 1045 105A 106F 10EF 1162 11A4 11F8 1225 1248 
vsnprintf_		0255 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 0000121A bytes
0000                          char far HTTPRequest::void far Update()::.1a::cookieHeader[]:
0100                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:
0108                          StoredCookie far httpCookies[]:
1218                          int far nextCookieSlot:

BSS Size: 4634 bytes

Segment: HTTP_DATA1 PARA USE16 00000000 bytes

Segment: HTTP_DATA2 BYTE USE16 0000048E bytes
0000                          L$388:
0000    63 6F 6F 6B 69 65 2D 72 65 6A 65 63 74 20 72 65 cookie-reject re
0010    61 73 6F 6E 3D 25 73 20 68 6F 73 74 3D 22 25 2E ason=%s host="%.
0020    38 30 73 22 20 70 61 74 68 3D 22 25 2E 38 30 73 80s" path="%.80s
0030    22 20 68 65 61 64 65 72 3D 22 25 2E 31 32 30 73 " header="%.120s
0040    22 00                                           ".
0042                          L$389:
0042    6D 61 6C 66 6F 72 6D 65 64 00                   malformed.
004C                          L$390:
004C    74 6F 6F 2D 6C 61 72 67 65 00                   too-large.
0056                          L$391:
0056    2F 00                                           /.
0058                          L$392:
0058    70 61 74 68 3D 00                               path=.
005E                          L$393:
005E    70 61 74 68 2D 74 6F 6F 2D 6C 61 72 67 65 00    path-too-large.
006D                          L$394:
006D    63 6F 6F 6B 69 65 2D 73 74 6F 72 65 20 73 6C 6F cookie-store slo
007D    74 3D 25 64 20 72 65 70 6C 61 63 65 64 3D 25 64 t=%d replaced=%d
008D    20 68 6F 73 74 3D 22 25 2E 38 30 73 22 20 70 61  host="%.80s" pa
009D    74 68 3D 22 25 2E 2A 73 22 20 6E 61 6D 65 3D 22 th="%.*s" name="
00AD    25 2E 2A 73 22 20 76 61 6C 75 65 4C 65 6E 3D 25 %.*s" valueLen=%
00BD    64 00                                           d.
00BF                          L$395:
00BF    3B 20 00                                        ; .
00C2                          L$396:
00C2    3D 00                                           =.
00C4                          L$397:
00C4    68 74 74 70 3A 2F 2F 00                         http://.
00CC                          L$398:
00CC    48 54 54 50 5F 50 52 4F 58 59 00                HTTP_PROXY.
00D7                          L$399:
00D7    23 00                                           #.
00D9                          L$400:
00D9    68 74 74 70 73 3A 2F 2F 00                      https://.
00E2                          L$401:
00E2    50 4F 53 54 20 25 73 20 48 54 54 50 2F 31 2E 31 POST %s HTTP/1.1
00F2    00                                              .
00F3                          L$402:
00F3    47 45 54 20 25 73 20 48 54 54 50 2F 31 2E 31 00 GET %s HTTP/1.1.
0103                          L$403:
0103    55 73 65 72 2D 41 67 65 6E 74 3A 20 4D 69 63 72 User-Agent: Micr
0113    6F 57 65 62 20 32 2E 31 00                      oWeb 2.1.
011C                          L$404:
011C    48 6F 73 74 3A 20 25 73 3A 25 75 00             Host: %s:%u.
0128                          L$405:
0128    48 6F 73 74 3A 20 25 73 00                      Host: %s.
0131                          L$406:
0131    41 63 63 65 70 74 2D 45 6E 63 6F 64 69 6E 67 3A Accept-Encoding:
0141    20 69 64 65 6E 74 69 74 79 00                    identity.
014B                          L$407:
014B    63 6F 6F 6B 69 65 2D 73 65 6E 64 20 68 6F 73 74 cookie-send host
015B    3D 22 25 2E 38 30 73 22 20 70 61 74 68 3D 22 25 ="%.80s" path="%
016B    2E 38 30 73 22 20 74 72 75 6E 63 61 74 65 64 3D .80s" truncated=
017B    25 64 20 68 65 61 64 65 72 3D 22 25 2E 31 38 30 %d header="%.180
018B    73 22 00                                        s".
018E                          L$408:
018E    43 6F 6F 6B 69 65 3A 20 25 73 00                Cookie: %s.
0199                          L$409:
0199    63 6F 6F 6B 69 65 2D 73 65 6E 64 20 68 6F 73 74 cookie-send host
01A9    3D 22 25 2E 38 30 73 22 20 70 61 74 68 3D 22 25 ="%.80s" path="%
01B9    2E 38 30 73 22 20 74 72 75 6E 63 61 74 65 64 3D .80s" truncated=
01C9    31 20 68 65 61 64 65 72 3D 22 22 00             1 header="".
01D5                          L$410:
01D5    43 6F 6E 6E 65 63 74 69 6F 6E 3A 20 6B 65 65 70 Connection: keep
01E5    2D 61 6C 69 76 65 00                            -alive.
01EC                          L$411:
01EC    43 6F 6E 6E 65 63 74 69 6F 6E 3A 20 63 6C 6F 73 Connection: clos
01FC    65 00                                           e.
01FE                          L$412:
01FE    25 73 00                                        %s.
0201                          L$413:
0201    43 6F 6E 74 65 6E 74 2D 54 79 70 65 3A 20 25 73 Content-Type: %s
0211    00                                              .
0212                          L$414:
0212    43 6F 6E 74 65 6E 74 2D 4C 65 6E 67 74 68 3A 20 Content-Length: 
0222    25 64 00                                        %d.
0225                          L$415:
0225    00                                              .
0226                          L$416:
0226    00                                              .
0227                          L$417:
0227    48 54 54 50 2F 31 2E 30 00                      HTTP/1.0.
0230                          L$418:
0230    48 54 54 50 2F 31 2E 31 00                      HTTP/1.1.
0239                          L$419:
0239    4C 6F 63 61 74 69 6F 6E 3A 00                   Location:.
0243                          L$420:
0243    68 74 74 70 73 3A 2F 2F 00                      https://.
024C                          L$421:
024C    68 74 74 70 3A 2F 2F 00                         http://.
0254                          L$422:
0254    3A 2F 2F 00                                     ://.
0258                          L$423:
0258    2F 2E 2F 00                                     /./.
025C                          L$424:
025C    2F 2E 2E 2F 00                                  /../.
0261                          L$425:
0261    3A 2F 2F 00                                     ://.
0265                          L$426:
0265    2F 2E 2E 2F 00                                  /../.
026A                          L$427:
026A    2F 2E 2E 2F 00                                  /../.
026F                          L$428:
026F    2F 2F 00                                        //.
0272                          L$429:
0272    68 74 74 70 3A 00                               http:.
0278                          L$430:
0278    3A 2F 2F 00                                     ://.
027C                          L$431:
027C    3A 2F 2F 00                                     ://.
0280                          L$432:
0280    68 74 74 70 3A 2F 2F 00                         http://.
0288                          L$433:
0288    43 6F 6E 74 65 6E 74 2D 4C 65 6E 67 74 68 3A 00 Content-Length:.
0298                          L$434:
0298    54 72 61 6E 73 66 65 72 2D 45 6E 63 6F 64 69 6E Transfer-Encodin
02A8    67 3A 20 63 68 75 6E 6B 65 64 00                g: chunked.
02B3                          L$435:
02B3    43 6F 6E 74 65 6E 74 2D 54 79 70 65 3A 00       Content-Type:.
02C1                          L$436:
02C1    53 65 74 2D 43 6F 6F 6B 69 65 3A 00             Set-Cookie:.
02CD                          L$437:
02CD    52 65 63 65 69 76 65 20 65 72 72 6F 72 0A 00    Receive error..
02DC                          L$438:
02DC    49 6E 76 61 6C 69 64 20 70 6F 72 74 00          Invalid port.
02E9                          L$439:
02E9    49 6E 76 61 6C 69 64 20 70 72 6F 74 6F 63 6F 6C Invalid protocol
02F9    00                                              .
02FA                          L$440:
02FA    53 6F 63 6B 65 74 20 63 72 65 61 74 69 6F 6E 20 Socket creation 
030A    65 72 72 6F 72 00                               error.
0310                          L$441:
0310    53 6F 63 6B 65 74 20 63 6F 6E 6E 65 63 74 69 6F Socket connectio
0320    6E 20 65 72 72 6F 72 00                         n error.
0328                          L$442:
0328    45 72 72 6F 72 20 73 65 6E 64 69 6E 67 20 48 54 Error sending HT
0338    54 50 20 68 65 61 64 65 72 00                   TP header.
0342                          L$443:
0342    45 72 72 6F 72 20 72 65 63 65 69 76 69 6E 67 20 Error receiving 
0352    48 54 54 50 20 63 6F 6E 74 65 6E 74 00          HTTP content.
035F                          L$444:
035F    55 6E 73 75 70 70 6F 72 74 65 64 20 48 54 54 50 Unsupported HTTP
036F    20 76 65 72 73 69 6F 6E 00                       version.
0378                          L$445:
0378    4D 61 6C 66 6F 72 6D 65 64 20 48 54 54 50 20 76 Malformed HTTP v
0388    65 72 73 69 6F 6E 20 6C 69 6E 65 00             ersion line.
0394                          L$446:
0394    45 72 72 6F 72 20 77 72 69 74 69 6E 67 20 68 65 Error writing he
03A4    61 64 65 72 73 00                               aders.
03AA                          L$447:
03AA    45 72 72 6F 72 20 72 65 73 6F 6C 76 69 6E 67 20 Error resolving 
03BA    68 6F 73 74 20 6E 61 6D 65 00                   host name.
03C4                          L$448:
03C4    43 6F 6E 6E 65 63 74 69 6F 6E 20 74 69 6D 65 64 Connection timed
03D4    20 6F 75 74 00                                   out.
03D9                          L$449:
03D9    52 65 73 6F 6C 76 69 6E 67 20 68 6F 73 74 20 6E Resolving host n
03E9    61 6D 65 20 76 69 61 20 44 4E 53 00             ame via DNS.
03F5                          L$450:
03F5    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
0405    72 76 65 72 00                                  rver.
040A                          L$451:
040A    53 65 6E 64 69 6E 67 20 68 65 61 64 65 72 73 00 Sending headers.
041A                          L$452:
041A    52 65 63 65 69 76 69 6E 67 20 68 65 61 64 65 72 Receiving header
042A    73 00                                           s.
042C                          L$453:
042C    52 65 63 65 69 76 69 6E 67 20 63 6F 6E 74 65 6E Receiving conten
043C    74 00                                           t.
043E                          L$454:
043E    53 74 6F 70 70 65 64 00                         Stopped.
0446                          L$455:
0446    52 65 63 65 69 76 69 6E 67 20 63 6F 6E 74 65 6E Receiving conten
0456    74 00                                           t.
0458                          L$456:
0458    44 6F 77 6E 6C 6F 61 64 69 6E 67 3F 00          Downloading?.
0465                          L$457:
0465    46 69 6E 69 73 68 65 64 00                      Finished.
046E                          L$458:
046E    55 6E 73 75 70 70 6F 72 74 65 64 20 48 54 54 50 Unsupported HTTP
047E    53 00                                           S.
0480                          L$459:
0480    55 6E 6B 6E 6F 77 6E 20 73 74 61 74 65 00       Unknown state.

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'HTTP_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$460 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$461 
0018                          L$460:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$462 
0026                          L$461:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$462:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'HTTP_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$463 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$464 
0018                          L$463:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$465 
0026                          L$464:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$465:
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
bool far HTTPRequest::AppendMatchingCookies( char far *, int )
			HTTP_TEXT		000008AD
bool far HTTPRequest::IsReceiving() const
			HTTP_TEXT		0000049B
bool far HTTPRequest::IsRedirectResponse() const
			HTTP_TEXT		000009B5
bool far HTTPRequest::IsSending() const
			HTTP_TEXT		00000456
bool far HTTPRequest::ReadLine()
			HTTP_TEXT		00001FDC
bool far HTTPRequest::SendPendingWrites()
			HTTP_TEXT		000002C6
bool far HTTPRequest::SendRequestContent()
			HTTP_TEXT		00000386
char const far * far HTTPRequest::GetStatusString()
			HTTP_TEXT		0000211F
far HTTPRequest::HTTPRequest()
			HTTP_TEXT		00000177
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			HTTP_TEXT		00000BD6
void far HTTPRequest::HandleClosedContentSocket()
			HTTP_TEXT		00000D23
void far HTTPRequest::LogCookieRejected( char const far *, char const far * )
			HTTP_TEXT		00000530
void far HTTPRequest::MarkError( HTTPRequest::InternalStatus )
			HTTP_TEXT		00000DE6
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			HTTP_TEXT		00000A05
void far HTTPRequest::Reset()
			HTTP_TEXT		000001BE
void far HTTPRequest::ResetTimeOutTimer()
			HTTP_TEXT		000009DF
void far HTTPRequest::SetRejectHTTPSRedirects( bool )
			HTTP_TEXT		0000051B
void far HTTPRequest::SetResponseTimeoutSeconds( int )
			HTTP_TEXT		000004EA
void far HTTPRequest::Stop()
			HTTP_TEXT		00000D75
void far HTTPRequest::StoreCookie( char const far * )
			HTTP_TEXT		0000056E
void far HTTPRequest::Update()
			HTTP_TEXT		00000DF3
void far HTTPRequest::WriteLine( char const far *, ... )
			HTTP_TEXT		00000219
