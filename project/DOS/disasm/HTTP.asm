Module: F:\DOS\MICROWEB\dev\src\HTTP.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: HTTP_TEXT BYTE USE16 00002222 bytes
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
055D    B8 00 00                  MOV         AX,offset L$390 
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
05AF    BB 42 00                  MOV         BX,offset L$391 
05B2                          L$50:
05B2    B9 00 00                  MOV         CX,HTTP_DATA2 
05B5    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
05B8    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
05BB    0E                        PUSH        CS 
05BC    E8 00 00                  CALL        void far HTTPRequest::LogCookieRejected( char const far *, char const far * ) 
05BF    E9 E4 02                  JMP         L$78 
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
05FB    B8 40 00                  MOV         AX,0x0040 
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
0618    BB 4C 00                  MOV         BX,offset L$392 
061B    EB 95                     JMP         L$50 
061D                          L$55:
061D    C7 46 F4 56 00            MOV         word ptr -0xc[BP],offset L$393 
0622    B8 00 00                  MOV         AX,HTTP_DATA2 
0625    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0628    89 46 FA                  MOV         word ptr -0x6[BP],AX 
062B    BF 56 00                  MOV         DI,offset L$393 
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
065A    BB 58 00                  MOV         BX,offset L$394 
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
0693    B8 20 00                  MOV         AX,0x0020 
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
06AF    BB 5E 00                  MOV         BX,offset L$395 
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
0700    83 7E EC 08               CMP         word ptr -0x14[BP],0x0008 
0704    7C 03                     JL          L$69 
0706    E9 93 00                  JMP         L$71 
0709                          L$69:
0709    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
070C    BA D1 00                  MOV         DX,0x00d1 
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
0768    05 71 00                  ADD         AX,0x0071 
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
07A7    83 FB 08                  CMP         BX,0x0008 
07AA    7D 14                     JGE         L$74 
07AC                          L$73:
07AC    89 D8                     MOV         AX,BX 
07AE    BA D1 00                  MOV         DX,0x00d1 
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
07D2    3D 08 00                  CMP         AX,0x0008 
07D5    7C 06                     JL          L$75 
07D7    31 C0                     XOR         AX,AX 
07D9    36 A3 00 00               MOV         word ptr SS:int far nextCookieSlot,AX 
07DD                          L$75:
07DD    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
07E0    BA D1 00                  MOV         DX,0x00d1 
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
0824    BB 20 00                  MOV         BX,0x0020 
0827    8C DA                     MOV         DX,DS 
0829    E8 00 00                  CALL        void far CopyCookieToken( char far *, int, char const far *, char const far * ) 
082C    FF 76 DE                  PUSH        word ptr -0x22[BP] 
082F    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
0832    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
0835    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0838    8D 44 71                  LEA         AX,0x71[SI] 
083B    BB 20 00                  MOV         BX,0x0020 
083E    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
0841    E8 00 00                  CALL        void far CopyCookieToken( char far *, int, char const far *, char const far * ) 
0844    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0847    FF 76 F8                  PUSH        word ptr -0x8[BP] 
084A    FF 76 D6                  PUSH        word ptr -0x2a[BP] 
084D    FF 76 E8                  PUSH        word ptr -0x18[BP] 
0850    8D 84 91 00               LEA         AX,0x91[SI] 
0854    BB 40 00                  MOV         BX,0x0040 
0857    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
085A    E8 00 00                  CALL        void far CopyCookieToken( char far *, int, char const far *, char const far * ) 
085D    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0861    D0 E8                     SHR         AL,0x01 
0863    D0 E8                     SHR         AL,0x01 
0865    24 01                     AND         AL,0x01 
0867    74 3D                     JE          L$78 
0869    FF 76 D4                  PUSH        word ptr -0x2c[BP] 
086C    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
086F    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0872    FF 76 D0                  PUSH        word ptr -0x30[BP] 
0875    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0878    FF 76 F4                  PUSH        word ptr -0xc[BP] 
087B    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
087E    FF 76 CC                  PUSH        word ptr -0x34[BP] 
0881    FF 76 DA                  PUSH        word ptr -0x26[BP] 
0884    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0887    84 C0                     TEST        AL,AL 
0889    74 05                     JE          L$76 
088B    B8 01 00                  MOV         AX,0x0001 
088E    EB 02                     JMP         L$77 
0890                          L$76:
0890    30 E4                     XOR         AH,AH 
0892                          L$77:
0892    50                        PUSH        AX 
0893    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0896    B8 00 00                  MOV         AX,HTTP_DATA2 
0899    50                        PUSH        AX 
089A    B8 6D 00                  MOV         AX,offset L$396 
089D    50                        PUSH        AX 
089E    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
08A3    83 C4 1A                  ADD         SP,0x001a 
08A6                          L$78:
08A6    89 EC                     MOV         SP,BP 
08A8    5D                        POP         BP 
08A9    5F                        POP         DI 
08AA    5E                        POP         SI 
08AB    CB                        RETF        

Routine Size: 830 bytes,    Routine Base: HTTP_TEXT + 056E

08AC                          bool far HTTPRequest::AppendMatchingCookies( char far *, int ):
08AC    56                        PUSH        SI 
08AD    57                        PUSH        DI 
08AE    55                        PUSH        BP 
08AF    89 E5                     MOV         BP,SP 
08B1    83 EC 0A                  SUB         SP,0x000a 
08B4    50                        PUSH        AX 
08B5    52                        PUSH        DX 
08B6    89 DE                     MOV         SI,BX 
08B8    89 4E F6                  MOV         word ptr -0xa[BP],CX 
08BB    8E D9                     MOV         DS,CX 
08BD    C6 04 00                  MOV         byte ptr [SI],0x00 
08C0    31 C0                     XOR         AX,AX 
08C2    89 46 F8                  MOV         word ptr -0x8[BP],AX 
08C5    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
08C8    89 46 FA                  MOV         word ptr -0x6[BP],AX 
08CB    EB 56                     JMP         L$82 
08CD                          L$79:
08CD    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
08D1    74 10                     JE          L$80 
08D3    BB BF 00                  MOV         BX,offset L$397 
08D6    B9 00 00                  MOV         CX,HTTP_DATA2 
08D9    89 F0                     MOV         AX,SI 
08DB    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
08DE    9A 00 00 00 00            CALL        strcat_ 
08E3                          L$80:
08E3    8D 5D 71                  LEA         BX,0x71[DI] 
08E6    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
08E9    89 F0                     MOV         AX,SI 
08EB    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
08EE    9A 00 00 00 00            CALL        strcat_ 
08F3    BB C2 00                  MOV         BX,offset L$398 
08F6    B9 00 00                  MOV         CX,HTTP_DATA2 
08F9    89 F0                     MOV         AX,SI 
08FB    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
08FE    9A 00 00 00 00            CALL        strcat_ 
0903    8D 9D 91 00               LEA         BX,0x91[DI] 
0907    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
090A    89 F0                     MOV         AX,SI 
090C    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
090F    9A 00 00 00 00            CALL        strcat_ 
0914    FF 46 F8                  INC         word ptr -0x8[BP] 
0917                          L$81:
0917    FF 46 FA                  INC         word ptr -0x6[BP] 
091A    83 7E FA 08               CMP         word ptr -0x6[BP],0x0008 
091E    7C 03                     JL          L$82 
0920    E9 84 00                  JMP         L$85 
0923                          L$82:
0923    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0926    BB D1 00                  MOV         BX,0x00d1 
0929    F7 EB                     IMUL        BX 
092B    8C 56 FC                  MOV         word ptr -0x4[BP],SS 
092E    BF 00 00                  MOV         DI,offset StoredCookie far httpCookies[] 
0931    01 C7                     ADD         DI,AX 
0933    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0936    80 3D 00                  CMP         byte ptr [DI],0x00 
0939    74 DC                     JE          L$81 
093B    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
093E    81 C3 02 02               ADD         BX,0x0202 
0942    8D 45 01                  LEA         AX,0x1[DI] 
0945    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0948    8C DA                     MOV         DX,DS 
094A    9A 00 00 00 00            CALL        stricmp_ 
094F    85 C0                     TEST        AX,AX 
0951    75 C4                     JNE         L$81 
0953    8D 5D 51                  LEA         BX,0x51[DI] 
0956    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0959    05 52 02                  ADD         AX,0x0252 
095C    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
095F    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
0962    E8 00 00                  CALL        bool far CookiePathMatches( char const far *, char const far * ) 
0965    84 C0                     TEST        AL,AL 
0967    74 AE                     JE          L$81 
0969    89 F0                     MOV         AX,SI 
096B    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
096E    9A 00 00 00 00            CALL        strlen_ 
0973    89 C3                     MOV         BX,AX 
0975    8D 45 71                  LEA         AX,0x71[DI] 
0978    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
097B    9A 00 00 00 00            CALL        strlen_ 
0980    01 C3                     ADD         BX,AX 
0982    8D 85 91 00               LEA         AX,0x91[DI] 
0986    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0989    9A 00 00 00 00            CALL        strlen_ 
098E    01 D8                     ADD         AX,BX 
0990    05 03 00                  ADD         AX,0x0003 
0993    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
0997    74 02                     JE          L$83 
0999    40                        INC         AX 
099A    40                        INC         AX 
099B                          L$83:
099B    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
099E    7D 03                     JGE         L$84 
09A0    E9 2A FF                  JMP         L$79 
09A3                          L$84:
09A3    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
09A7                          L$85:
09A7    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
09AA                          L$86:
09AA    89 EC                     MOV         SP,BP 
09AC    5D                        POP         BP 
09AD    5F                        POP         DI 
09AE    5E                        POP         SI 
09AF    CA 02 00                  RETF        0x0002 

Routine Size: 262 bytes,    Routine Base: HTTP_TEXT + 08AC

09B2                          bool far HTTPRequest::IsRedirectResponse() const:
09B2    53                        PUSH        BX 
09B3    89 C3                     MOV         BX,AX 
09B5    8E DA                     MOV         DS,DX 
09B7    8B 87 5C 04               MOV         AX,word ptr 0x45c[BX] 
09BB    3D 2D 01                  CMP         AX,0x012d 
09BE    74 14                     JE          L$87 
09C0    3D 2E 01                  CMP         AX,0x012e 
09C3    74 0F                     JE          L$87 
09C5    3D 2F 01                  CMP         AX,0x012f 
09C8    74 0A                     JE          L$87 
09CA    3D 33 01                  CMP         AX,0x0133 
09CD    74 05                     JE          L$87 
09CF    3D 34 01                  CMP         AX,0x0134 
09D2    75 04                     JNE         L$88 
09D4                          L$87:
09D4    B0 01                     MOV         AL,0x01 
09D6    5B                        POP         BX 
09D7    CB                        RETF        
09D8                          L$88:
09D8    30 C0                     XOR         AL,AL 
09DA    5B                        POP         BX 
09DB    CB                        RETF        

Routine Size: 42 bytes,    Routine Base: HTTP_TEXT + 09B2

09DC                          void far HTTPRequest::ResetTimeOutTimer():
09DC    53                        PUSH        BX 
09DD    51                        PUSH        CX 
09DE    56                        PUSH        SI 
09DF    57                        PUSH        DI 
09E0    89 C3                     MOV         BX,AX 
09E2    89 D7                     MOV         DI,DX 
09E4    9A 00 00 00 00            CALL        clock_ 
09E9    8E DF                     MOV         DS,DI 
09EB    8B 8F 9E 08               MOV         CX,word ptr 0x89e[BX] 
09EF    8B B7 A0 08               MOV         SI,word ptr 0x8a0[BX] 
09F3    01 C8                     ADD         AX,CX 
09F5    89 87 AA 08               MOV         word ptr 0x8aa[BX],AX 
09F9    11 F2                     ADC         DX,SI 
09FB    89 97 AC 08               MOV         word ptr 0x8ac[BX],DX 
09FF    E9 77 F9                  JMP         L$28 

Routine Size: 38 bytes,    Routine Base: HTTP_TEXT + 09DC

0A02                          void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ):
0A02    51                        PUSH        CX 
0A03    56                        PUSH        SI 
0A04    57                        PUSH        DI 
0A05    55                        PUSH        BP 
0A06    89 E5                     MOV         BP,SP 
0A08    83 EC 0C                  SUB         SP,0x000c 
0A0B    89 C6                     MOV         SI,AX 
0A0D    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0A10    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
0A13    8D 7C 02                  LEA         DI,0x2[SI] 
0A16    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0A19    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0A1C    89 F8                     MOV         AX,DI 
0A1E    9A 00 00 00 00            CALL        strcpy_ 
0A23    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0A26    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A29    88 84 AE 08               MOV         byte ptr 0x8ae[SI],AL 
0A2D    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0A30    89 84 80 06               MOV         word ptr 0x680[SI],AX 
0A34    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0A37    89 84 82 06               MOV         word ptr 0x682[SI],AX 
0A3B    89 F0                     MOV         AX,SI 
0A3D    8C DA                     MOV         DX,DS 
0A3F    0E                        PUSH        CS 
0A40    E8 00 00                  CALL        void far HTTPRequest::Reset() 
0A43    B8 07 00                  MOV         AX,0x0007 
0A46    50                        PUSH        AX 
0A47    BB C4 00                  MOV         BX,offset L$399 
0A4A    B9 00 00                  MOV         CX,HTTP_DATA2 
0A4D    89 F8                     MOV         AX,DI 
0A4F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0A52    9A 00 00 00 00            CALL        strnicmp_ 
0A57    85 C0                     TEST        AX,AX 
0A59    75 65                     JNE         L$89 
0A5B    8D 4C 09                  LEA         CX,0x9[SI] 
0A5E    B8 CC 00                  MOV         AX,offset L$400 
0A61    BA 00 00                  MOV         DX,HTTP_DATA2 
0A64    9A 00 00 00 00            CALL        getenv_ 
0A69    89 C3                     MOV         BX,AX 
0A6B    89 F0                     MOV         AX,SI 
0A6D    05 02 02                  ADD         AX,0x0202 
0A70    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0A73    89 F0                     MOV         AX,SI 
0A75    05 52 02                  ADD         AX,0x0252 
0A78    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0A7B    85 D2                     TEST        DX,DX 
0A7D    75 44                     JNE         L$90 
0A7F    85 DB                     TEST        BX,BX 
0A81    75 74                     JNE         L$92 
0A83    BB 2F 00                  MOV         BX,0x002f 
0A86    89 C8                     MOV         AX,CX 
0A88    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0A8B    9A 00 00 00 00            CALL        strchr_ 
0A90    89 C7                     MOV         DI,AX 
0A92    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0A95    85 D2                     TEST        DX,DX 
0A97    75 2C                     JNE         L$91 
0A99    85 C0                     TEST        AX,AX 
0A9B    75 28                     JNE         L$91 
0A9D    B8 50 00                  MOV         AX,0x0050 
0AA0    50                        PUSH        AX 
0AA1    89 CB                     MOV         BX,CX 
0AA3    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0AA6    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0AA9    89 CA                     MOV         DX,CX 
0AAB    9A 00 00 00 00            CALL        strncpy_ 
0AB0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0AB3    C7 84 51 02 00 2F         MOV         word ptr 0x251[SI],0x2f00 
0AB9    C6 84 53 02 00            MOV         byte ptr 0x253[SI],0x00 
0ABE    EB 6A                     JMP         L$94 
0AC0                          L$89:
0AC0    E9 DB 00                  JMP         L$100 
0AC3                          L$90:
0AC3    EB 32                     JMP         L$92 
0AC5                          L$91:
0AC5    29 C8                     SUB         AX,CX 
0AC7    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0ACA    50                        PUSH        AX 
0ACB    89 CB                     MOV         BX,CX 
0ACD    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0AD0    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0AD3    89 CA                     MOV         DX,CX 
0AD5    9A 00 00 00 00            CALL        strncpy_ 
0ADA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0ADD    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0AE0    01 F3                     ADD         BX,SI 
0AE2    C6 87 02 02 00            MOV         byte ptr 0x202[BX],0x00 
0AE7    C6 84 51 02 00            MOV         byte ptr 0x251[SI],0x00 
0AEC    B8 00 02                  MOV         AX,0x0200 
0AEF    50                        PUSH        AX 
0AF0    89 FB                     MOV         BX,DI 
0AF2    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0AF5    EB 21                     JMP         L$93 
0AF7                          L$92:
0AF7    B8 50 00                  MOV         AX,0x0050 
0AFA    50                        PUSH        AX 
0AFB    89 D1                     MOV         CX,DX 
0AFD    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0B00    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0B03    9A 00 00 00 00            CALL        strncpy_ 
0B08    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B0B    C6 84 51 02 00            MOV         byte ptr 0x251[SI],0x00 
0B10    B8 00 02                  MOV         AX,0x0200 
0B13    50                        PUSH        AX 
0B14    89 FB                     MOV         BX,DI 
0B16    8C D9                     MOV         CX,DS 
0B18                          L$93:
0B18    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0B1B    8C DA                     MOV         DX,DS 
0B1D    9A 00 00 00 00            CALL        strncpy_ 
0B22    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B25    C6 84 51 04 00            MOV         byte ptr 0x451[SI],0x00 
0B2A                          L$94:
0B2A    8D 84 52 02               LEA         AX,0x252[SI] 
0B2E    BB D7 00                  MOV         BX,offset L$401 
0B31    B9 00 00                  MOV         CX,HTTP_DATA2 
0B34    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0B37    9A 00 00 00 00            CALL        strstr_ 
0B3C    89 C3                     MOV         BX,AX 
0B3E    85 D2                     TEST        DX,DX 
0B40    75 04                     JNE         L$95 
0B42    85 C0                     TEST        AX,AX 
0B44    74 05                     JE          L$96 
0B46                          L$95:
0B46    8E DA                     MOV         DS,DX 
0B48    C6 07 00                  MOV         byte ptr [BX],0x00 
0B4B                          L$96:
0B4B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B4E    C7 84 56 04 50 00         MOV         word ptr 0x456[SI],0x0050 
0B54    8D 84 02 02               LEA         AX,0x202[SI] 
0B58    BB 3A 00                  MOV         BX,0x003a 
0B5B    8C DA                     MOV         DX,DS 
0B5D    9A 00 00 00 00            CALL        strchr_ 
0B62    89 C3                     MOV         BX,AX 
0B64    89 D1                     MOV         CX,DX 
0B66    85 D2                     TEST        DX,DX 
0B68    75 04                     JNE         L$97 
0B6A    85 C0                     TEST        AX,AX 
0B6C    74 1F                     JE          L$99 
0B6E                          L$97:
0B6E    40                        INC         AX 
0B6F    9A 00 00 00 00            CALL        atoi_ 
0B74    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B77    89 84 56 04               MOV         word ptr 0x456[SI],AX 
0B7B    85 C0                     TEST        AX,AX 
0B7D    75 09                     JNE         L$98 
0B7F    BB 01 00                  MOV         BX,0x0001 
0B82    89 F0                     MOV         AX,SI 
0B84    8C DA                     MOV         DX,DS 
0B86    EB 3E                     JMP         L$102 
0B88                          L$98:
0B88    8E D9                     MOV         DS,CX 
0B8A    C6 07 00                  MOV         byte ptr [BX],0x00 
0B8D                          L$99:
0B8D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B90    C7 04 01 0C               MOV         word ptr [SI],0x0c01 
0B94    89 F0                     MOV         AX,SI 
0B96    8C DA                     MOV         DX,DS 
0B98    0E                        PUSH        CS 
0B99    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0B9C    EB 2C                     JMP         L$103 
0B9E                          L$100:
0B9E    B8 08 00                  MOV         AX,0x0008 
0BA1    50                        PUSH        AX 
0BA2    BB D9 00                  MOV         BX,offset L$402 
0BA5    B9 00 00                  MOV         CX,HTTP_DATA2 
0BA8    89 F8                     MOV         AX,DI 
0BAA    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0BAD    9A 00 00 00 00            CALL        strnicmp_ 
0BB2    85 C0                     TEST        AX,AX 
0BB4    75 08                     JNE         L$101 
0BB6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0BB9    C6 04 05                  MOV         byte ptr [SI],0x05 
0BBC    EB 0C                     JMP         L$103 
0BBE                          L$101:
0BBE    BB 02 00                  MOV         BX,0x0002 
0BC1    89 F0                     MOV         AX,SI 
0BC3    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0BC6                          L$102:
0BC6    0E                        PUSH        CS 
0BC7    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0BCA                          L$103:
0BCA    89 EC                     MOV         SP,BP 
0BCC    5D                        POP         BP 
0BCD    5F                        POP         DI 
0BCE    5E                        POP         SI 
0BCF    59                        POP         CX 
0BD0    CA 08 00                  RETF        0x0008 

Routine Size: 465 bytes,    Routine Base: HTTP_TEXT + 0A02

0BD3                          int unsigned far HTTPRequest::ReadData( char far *, int unsigned ):
0BD3    56                        PUSH        SI 
0BD4    57                        PUSH        DI 
0BD5    55                        PUSH        BP 
0BD6    89 E5                     MOV         BP,SP 
0BD8    50                        PUSH        AX 
0BD9    50                        PUSH        AX 
0BDA    89 C6                     MOV         SI,AX 
0BDC    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0BDF    8E DA                     MOV         DS,DX 
0BE1    80 3C 02                  CMP         byte ptr [SI],0x02 
0BE4    74 03                     JE          L$104 
0BE6    E9 32 01                  JMP         L$118 
0BE9                          L$104:
0BE9    8B 84 58 04               MOV         AX,word ptr 0x458[SI] 
0BED    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0BF1    85 D2                     TEST        DX,DX 
0BF3    75 04                     JNE         L$105 
0BF5    85 C0                     TEST        AX,AX 
0BF7    74 56                     JE          L$108 
0BF9                          L$105:
0BF9    80 7C 01 15               CMP         byte ptr 0x1[SI],0x15 
0BFD    75 50                     JNE         L$108 
0BFF    80 BC A8 08 00            CMP         byte ptr 0x8a8[SI],0x00 
0C04    74 1A                     JE          L$107 
0C06    8B 84 A6 08               MOV         AX,word ptr 0x8a6[SI] 
0C0A    85 C0                     TEST        AX,AX 
0C0C    7C 0B                     JL          L$106 
0C0E    75 10                     JNE         L$107 
0C10    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0C13    3B 84 A4 08               CMP         AX,word ptr 0x8a4[SI] 
0C17    76 07                     JBE         L$107 
0C19                          L$106:
0C19    8B 84 A4 08               MOV         AX,word ptr 0x8a4[SI] 
0C1D    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0C20                          L$107:
0C20    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C23    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
0C27    8B 05                     MOV         AX,word ptr [DI] 
0C29    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0C2C    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
0C2F    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C32    89 F8                     MOV         AX,DI 
0C34    8C DA                     MOV         DX,DS 
0C36    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0C39    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
0C3D    89 C3                     MOV         BX,AX 
0C3F    85 C0                     TEST        AX,AX 
0C41    7D 0F                     JGE         L$109 
0C43    BB 06 00                  MOV         BX,0x0006 
0C46    89 F0                     MOV         AX,SI 
0C48    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0C4B    0E                        PUSH        CS 
0C4C    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0C4F                          L$108:
0C4F    E9 C9 00                  JMP         L$118 
0C52                          L$109:
0C52    7F 03                     JG          L$110 
0C54    E9 A6 00                  JMP         L$117 
0C57                          L$110:
0C57    9A 00 00 00 00            CALL        clock_ 
0C5C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C5F    89 84 8E 08               MOV         word ptr 0x88e[SI],AX 
0C63    89 94 90 08               MOV         word ptr 0x890[SI],DX 
0C67    89 F0                     MOV         AX,SI 
0C69    8C DA                     MOV         DX,DS 
0C6B    0E                        PUSH        CS 
0C6C    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0C6F    89 D9                     MOV         CX,BX 
0C71    89 D8                     MOV         AX,BX 
0C73    99                        CWD         
0C74    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C77    01 84 9A 08               ADD         word ptr 0x89a[SI],AX 
0C7B    11 94 9C 08               ADC         word ptr 0x89c[SI],DX 
0C7F    83 BC 94 08 00            CMP         word ptr 0x894[SI],0x0000 
0C84    7F 09                     JG          L$111 
0C86    75 50                     JNE         L$116 
0C88    83 BC 92 08 00            CMP         word ptr 0x892[SI],0x0000 
0C8D    76 49                     JBE         L$116 
0C8F                          L$111:
0C8F    29 84 92 08               SUB         word ptr 0x892[SI],AX 
0C93    19 94 94 08               SBB         word ptr 0x894[SI],DX 
0C97    8B 84 94 08               MOV         AX,word ptr 0x894[SI] 
0C9B    85 C0                     TEST        AX,AX 
0C9D    7C 09                     JL          L$112 
0C9F    75 37                     JNE         L$116 
0CA1    83 BC 92 08 00            CMP         word ptr 0x892[SI],0x0000 
0CA6    77 30                     JA          L$116 
0CA8                          L$112:
0CA8    8B 84 80 06               MOV         AX,word ptr 0x680[SI] 
0CAC    8B 94 82 06               MOV         DX,word ptr 0x682[SI] 
0CB0    85 D2                     TEST        DX,DX 
0CB2    75 04                     JNE         L$113 
0CB4    85 C0                     TEST        AX,AX 
0CB6    74 12                     JE          L$114 
0CB8                          L$113:
0CB8    89 C3                     MOV         BX,AX 
0CBA    8E DA                     MOV         DS,DX 
0CBC    80 7F 0C 00               CMP         byte ptr 0xc[BX],0x00 
0CC0    74 08                     JE          L$114 
0CC2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CC5    C6 04 03                  MOV         byte ptr [SI],0x03 
0CC8    EB 09                     JMP         L$115 
0CCA                          L$114:
0CCA    89 F0                     MOV         AX,SI 
0CCC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0CCF    0E                        PUSH        CS 
0CD0    E8 00 00                  CALL        void far HTTPRequest::Stop() 
0CD3                          L$115:
0CD3    89 C8                     MOV         AX,CX 
0CD5    E9 D2 FC                  JMP         L$86 
0CD8                          L$116:
0CD8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CDB    80 BC A8 08 00            CMP         byte ptr 0x8a8[SI],0x00 
0CE0    74 F1                     JE          L$115 
0CE2    89 C8                     MOV         AX,CX 
0CE4    99                        CWD         
0CE5    29 84 A4 08               SUB         word ptr 0x8a4[SI],AX 
0CE9    19 94 A6 08               SBB         word ptr 0x8a6[SI],DX 
0CED    8B 84 A6 08               MOV         AX,word ptr 0x8a6[SI] 
0CF1    0B 84 A4 08               OR          AX,word ptr 0x8a4[SI] 
0CF5    75 DC                     JNE         L$115 
0CF7    C6 44 01 16               MOV         byte ptr 0x1[SI],0x16 
0CFB    EB D6                     JMP         L$115 
0CFD                          L$117:
0CFD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D00    C5 9C 58 04               LDS         BX,dword ptr 0x458[SI] 
0D04    C4 3F                     LES         DI,dword ptr [BX] 
0D06    89 D8                     MOV         AX,BX 
0D08    8C DA                     MOV         DX,DS 
0D0A    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
0D0E    84 C0                     TEST        AL,AL 
0D10    74 09                     JE          L$118 
0D12    89 F0                     MOV         AX,SI 
0D14    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0D17    0E                        PUSH        CS 
0D18    E8 00 00                  CALL        void far HTTPRequest::HandleClosedContentSocket() 
0D1B                          L$118:
0D1B    31 C0                     XOR         AX,AX 
0D1D    E9 8A FC                  JMP         L$86 

Routine Size: 333 bytes,    Routine Base: HTTP_TEXT + 0BD3

0D20                          void far HTTPRequest::RefreshReceiveWindow():
0D20    53                        PUSH        BX 
0D21    56                        PUSH        SI 
0D22    89 C3                     MOV         BX,AX 
0D24    8E DA                     MOV         DS,DX 
0D26    80 3F 02                  CMP         byte ptr [BX],0x02 
0D29    75 20                     JNE         L$120 
0D2B    8B 87 58 04               MOV         AX,word ptr 0x458[BX] 
0D2F    8B 97 5A 04               MOV         DX,word ptr 0x45a[BX] 
0D33    85 D2                     TEST        DX,DX 
0D35    75 04                     JNE         L$119 
0D37    85 C0                     TEST        AX,AX 
0D39    74 10                     JE          L$120 
0D3B                          L$119:
0D3B    80 7F 01 15               CMP         byte ptr 0x1[BX],0x15 
0D3F    75 0A                     JNE         L$120 
0D41    89 C6                     MOV         SI,AX 
0D43    8E DA                     MOV         DS,DX 
0D45    C4 1C                     LES         BX,dword ptr [SI] 
0D47    26 FF 5F 18               CALL        dword ptr ES:0x18[BX] 
0D4B                          L$120:
0D4B    5E                        POP         SI 
0D4C    5B                        POP         BX 
0D4D    CB                        RETF        

Routine Size: 46 bytes,    Routine Base: HTTP_TEXT + 0D20

0D4E                          void far HTTPRequest::HandleClosedContentSocket():
0D4E    53                        PUSH        BX 
0D4F    51                        PUSH        CX 
0D50    56                        PUSH        SI 
0D51    57                        PUSH        DI 
0D52    89 C6                     MOV         SI,AX 
0D54    89 D1                     MOV         CX,DX 
0D56    8E DA                     MOV         DS,DX 
0D58    80 BC A8 08 00            CMP         byte ptr 0x8a8[SI],0x00 
0D5D    75 11                     JNE         L$121 
0D5F    8B 84 94 08               MOV         AX,word ptr 0x894[SI] 
0D63    85 C0                     TEST        AX,AX 
0D65    7F 09                     JG          L$121 
0D67    75 15                     JNE         L$122 
0D69    83 BC 92 08 00            CMP         word ptr 0x892[SI],0x0000 
0D6E    76 0E                     JBE         L$122 
0D70                          L$121:
0D70    BB 06 00                  MOV         BX,0x0006 
0D73    89 F0                     MOV         AX,SI 
0D75    89 CA                     MOV         DX,CX 
0D77    0E                        PUSH        CS 
0D78    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0D7B    E9 FB F5                  JMP         L$28 
0D7E                          L$122:
0D7E    8B 84 58 04               MOV         AX,word ptr 0x458[SI] 
0D82    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0D86    85 D2                     TEST        DX,DX 
0D88    75 04                     JNE         L$123 
0D8A    85 C0                     TEST        AX,AX 
0D8C    74 0A                     JE          L$124 
0D8E                          L$123:
0D8E    89 C3                     MOV         BX,AX 
0D90    8E DA                     MOV         DS,DX 
0D92    C4 3F                     LES         DI,dword ptr [BX] 
0D94    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0D98                          L$124:
0D98    8E D9                     MOV         DS,CX 
0D9A    C6 04 03                  MOV         byte ptr [SI],0x03 
0D9D    E9 D9 F5                  JMP         L$28 

Routine Size: 82 bytes,    Routine Base: HTTP_TEXT + 0D4E

0DA0                          void far HTTPRequest::Stop():
0DA0    53                        PUSH        BX 
0DA1    51                        PUSH        CX 
0DA2    56                        PUSH        SI 
0DA3    57                        PUSH        DI 
0DA4    55                        PUSH        BP 
0DA5    89 E5                     MOV         BP,SP 
0DA7    83 EC 06                  SUB         SP,0x0006 
0DAA    89 C6                     MOV         SI,AX 
0DAC    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0DAF    8E DA                     MOV         DS,DX 
0DB1    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0DB5    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0DB9    85 C0                     TEST        AX,AX 
0DBB    75 04                     JNE         L$125 
0DBD    85 D2                     TEST        DX,DX 
0DBF    74 47                     JE          L$126 
0DC1                          L$125:
0DC1    89 D3                     MOV         BX,DX 
0DC3    8E D8                     MOV         DS,AX 
0DC5    C4 3F                     LES         DI,dword ptr [BX] 
0DC7    89 D0                     MOV         AX,DX 
0DC9    8C DA                     MOV         DX,DS 
0DCB    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0DCF    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
0DD4    8B 05                     MOV         AX,word ptr [DI] 
0DD6    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0DD9    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0DDC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0DDF    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0DE2    26 8B 9C 58 04            MOV         BX,word ptr ES:0x458[SI] 
0DE7    26 8B 8C 5A 04            MOV         CX,word ptr ES:0x45a[SI] 
0DEC    89 F8                     MOV         AX,DI 
0DEE    8C DA                     MOV         DX,DS 
0DF0    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0DF3    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0DF6    FF 5D 20                  CALL        dword ptr 0x20[DI] 
0DF9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DFC    C7 84 58 04 00 00         MOV         word ptr 0x458[SI],0x0000 
0E02    C7 84 5A 04 00 00         MOV         word ptr 0x45a[SI],0x0000 
0E08                          L$126:
0E08    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E0B    C6 04 00                  MOV         byte ptr [SI],0x00 
0E0E    E9 65 F5                  JMP         L$26 

Routine Size: 113 bytes,    Routine Base: HTTP_TEXT + 0DA0

0E11                          void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ):
0E11    56                        PUSH        SI 
0E12    89 C6                     MOV         SI,AX 
0E14    8E DA                     MOV         DS,DX 
0E16    C6 04 04                  MOV         byte ptr [SI],0x04 
0E19    88 5C 01                  MOV         byte ptr 0x1[SI],BL 
0E1C    5E                        POP         SI 
0E1D    CB                        RETF        

Routine Size: 13 bytes,    Routine Base: HTTP_TEXT + 0E11

0E1E                          void far HTTPRequest::Update():
0E1E    53                        PUSH        BX 
0E1F    51                        PUSH        CX 
0E20    56                        PUSH        SI 
0E21    57                        PUSH        DI 
0E22    55                        PUSH        BP 
0E23    89 E5                     MOV         BP,SP 
0E25    81 EC 4E 04               SUB         SP,0x044e 
0E29    50                        PUSH        AX 
0E2A    52                        PUSH        DX 
0E2B    81 ED CC 04               SUB         BP,0x04cc 
0E2F    8E DA                     MOV         DS,DX 
0E31    89 C3                     MOV         BX,AX 
0E33    8A 07                     MOV         AL,byte ptr [BX] 
0E35    84 C0                     TEST        AL,AL 
0E37    74 2C                     JE          L$129 
0E39    3C 01                     CMP         AL,0x01 
0E3B    74 04                     JE          L$127 
0E3D    3C 02                     CMP         AL,0x02 
0E3F    75 27                     JNE         L$130 
0E41                          L$127:
0E41    9A 00 00 00 00            CALL        clock_ 
0E46    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0E49    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0E4C    3B 97 AC 08               CMP         DX,word ptr 0x8ac[BX] 
0E50    77 08                     JA          L$128 
0E52    75 14                     JNE         L$130 
0E54    3B 87 AA 08               CMP         AX,word ptr 0x8aa[BX] 
0E58    76 0E                     JBE         L$130 
0E5A                          L$128:
0E5A    BB 0A 00                  MOV         BX,0x000a 
0E5D    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0E60    8C DA                     MOV         DX,DS 
0E62    E9 B6 04                  JMP         L$179 
0E65                          L$129:
0E65    E9 98 11                  JMP         L$344 
0E68                          L$130:
0E68    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0E6B    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
0E6E    0E                        PUSH        CS 
0E6F    E8 00 00                  CALL        bool far HTTPRequest::SendPendingWrites() 
0E72    84 C0                     TEST        AL,AL 
0E74    75 65                     JNE         L$132 
0E76    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0E79    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0E7C    80 7F 01 12               CMP         byte ptr 0x1[BX],0x12 
0E80    75 6A                     JNE         L$136 
0E82    89 D8                     MOV         AX,BX 
0E84    8C DA                     MOV         DX,DS 
0E86    0E                        PUSH        CS 
0E87    E8 00 00                  CALL        bool far HTTPRequest::SendRequestContent() 
0E8A    84 C0                     TEST        AL,AL 
0E8C    75 5B                     JNE         L$135 
0E8E    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0E91    80 3F 04                  CMP         byte ptr [BX],0x04 
0E94    74 53                     JE          L$135 
0E96    C6 47 01 13               MOV         byte ptr 0x1[BX],0x13 
0E9A    89 D8                     MOV         AX,BX 
0E9C    8C DA                     MOV         DX,DS 
0E9E    0E                        PUSH        CS 
0E9F    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0EA2    EB 45                     JMP         L$135 
0EA4                          L$131:
0EA4    36 C5 36 00 00            LDS         SI,dword ptr SS:NetworkDriver far * far Platform::network 
0EA9    C4 3C                     LES         DI,dword ptr [SI] 
0EAB    B8 01 00                  MOV         AX,0x0001 
0EAE    50                        PUSH        AX 
0EAF    8B 5E 7A                  MOV         BX,word ptr 0x7a[BP] 
0EB2    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0EB5    05 52 04                  ADD         AX,0x0452 
0EB8    53                        PUSH        BX 
0EB9    50                        PUSH        AX 
0EBA    89 D9                     MOV         CX,BX 
0EBC    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0EBF    81 C3 02 02               ADD         BX,0x0202 
0EC3    89 F0                     MOV         AX,SI 
0EC5    8C DA                     MOV         DX,DS 
0EC7    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0ECB    89 C2                     MOV         DX,AX 
0ECD    85 C0                     TEST        AX,AX 
0ECF    7E 0C                     JLE         L$133 
0ED1    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0ED4    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0ED7    C6 47 01 0D               MOV         byte ptr 0x1[BX],0x0d 
0EDB                          L$132:
0EDB    EB 0C                     JMP         L$135 
0EDD                          L$133:
0EDD    75 10                     JNE         L$137 
0EDF                          L$134:
0EDF    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0EE2    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0EE5    C6 47 01 0F               MOV         byte ptr 0x1[BX],0x0f 
0EE9                          L$135:
0EE9    E9 14 11                  JMP         L$344 
0EEC                          L$136:
0EEC    E9 9D 10                  JMP         L$339 
0EEF                          L$137:
0EEF    BB 0B 00                  MOV         BX,0x000b 
0EF2                          L$138:
0EF2    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0EF5    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
0EF8                          L$139:
0EF8    0E                        PUSH        CS 
0EF9    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0EFC    E9 97 10                  JMP         L$340 
0EFF                          L$140:
0EFF    36 C5 36 00 00            LDS         SI,dword ptr SS:NetworkDriver far * far Platform::network 
0F04    C4 3C                     LES         DI,dword ptr [SI] 
0F06    31 C0                     XOR         AX,AX 
0F08    50                        PUSH        AX 
0F09    8B 5E 7A                  MOV         BX,word ptr 0x7a[BP] 
0F0C    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0F0F    05 52 04                  ADD         AX,0x0452 
0F12    53                        PUSH        BX 
0F13    50                        PUSH        AX 
0F14    89 D9                     MOV         CX,BX 
0F16    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0F19    81 C3 02 02               ADD         BX,0x0202 
0F1D    89 F0                     MOV         AX,SI 
0F1F    8C DA                     MOV         DX,DS 
0F21    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0F25    88 C4                     MOV         AH,AL 
0F27    84 C0                     TEST        AL,AL 
0F29    74 B4                     JE          L$134 
0F2B    7C C2                     JL          L$137 
0F2D    E9 66 10                  JMP         L$340 
0F30                          L$141:
0F30    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
0F35    C4 37                     LES         SI,dword ptr [BX] 
0F37    89 D8                     MOV         AX,BX 
0F39    8C DA                     MOV         DX,DS 
0F3B    26 FF 5C 1C               CALL        dword ptr ES:0x1c[SI] 
0F3F    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0F42    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0F45    89 87 58 04               MOV         word ptr 0x458[BX],AX 
0F49    89 97 5A 04               MOV         word ptr 0x45a[BX],DX 
0F4D    8B 8F 58 04               MOV         CX,word ptr 0x458[BX] 
0F51    31 DB                     XOR         BX,BX 
0F53    39 DA                     CMP         DX,BX 
0F55    75 10                     JNE         L$142 
0F57    39 D9                     CMP         CX,BX 
0F59    75 0C                     JNE         L$142 
0F5B    BB 03 00                  MOV         BX,0x0003 
0F5E    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0F61    8C DA                     MOV         DX,DS 
0F63    0E                        PUSH        CS 
0F64    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0F67                          L$142:
0F67    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0F6A    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0F6D    8B B4 58 04               MOV         SI,word ptr 0x458[SI] 
0F71    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0F74    8E 9F 5A 04               MOV         DS,word ptr 0x45a[BX] 
0F78    8B 3C                     MOV         DI,word ptr [SI] 
0F7A    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0F7D    89 86 AC 04               MOV         word ptr 0x4ac[BP],AX 
0F81    8E 46 7A                  MOV         ES,word ptr 0x7a[BP] 
0F84    26 FF B7 56 04            PUSH        word ptr ES:0x456[BX] 
0F89    81 C3 52 04               ADD         BX,0x0452 
0F8D    8C C1                     MOV         CX,ES 
0F8F    89 F0                     MOV         AX,SI 
0F91    8C DA                     MOV         DX,DS 
0F93    8E 9E AC 04               MOV         DS,word ptr 0x4ac[BP] 
0F97    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0F9A    85 C0                     TEST        AX,AX 
0F9C    74 06                     JE          L$143 
0F9E    BB 03 00                  MOV         BX,0x0003 
0FA1    E9 4E FF                  JMP         L$138 
0FA4                          L$143:
0FA4    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0FA7    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0FAA    C6 47 01 10               MOV         byte ptr 0x1[BX],0x10 
0FAE                          L$144:
0FAE    89 D8                     MOV         AX,BX 
0FB0    8C DA                     MOV         DX,DS 
0FB2    0E                        PUSH        CS 
0FB3    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0FB6    E9 DD 0F                  JMP         L$340 
0FB9                          L$145:
0FB9    8B 9F 58 04               MOV         BX,word ptr 0x458[BX] 
0FBD    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0FC0    8E 9C 5A 04               MOV         DS,word ptr 0x45a[SI] 
0FC4    C4 37                     LES         SI,dword ptr [BX] 
0FC6    89 D8                     MOV         AX,BX 
0FC8    8C DA                     MOV         DX,DS 
0FCA    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0FCE    84 C0                     TEST        AL,AL 
0FD0    74 0C                     JE          L$146 
0FD2    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0FD5    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0FD8    C6 47 01 11               MOV         byte ptr 0x1[BX],0x11 
0FDC    EB D0                     JMP         L$144 
0FDE                          L$146:
0FDE    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0FE1    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0FE4    8B 9F 58 04               MOV         BX,word ptr 0x458[BX] 
0FE8    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0FEB    8E 9C 5A 04               MOV         DS,word ptr 0x45a[SI] 
0FEF    C4 37                     LES         SI,dword ptr [BX] 
0FF1    89 D8                     MOV         AX,BX 
0FF3    8C DA                     MOV         DX,DS 
0FF5    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0FF9    84 C0                     TEST        AL,AL 
0FFB    74 26                     JE          L$150 
0FFD    BB 04 00                  MOV         BX,0x0004 
1000    E9 EF FE                  JMP         L$138 
1003                          L$147:
1003    1E                        PUSH        DS 
1004    52                        PUSH        DX 
1005    B8 00 00                  MOV         AX,HTTP_DATA2 
1008    50                        PUSH        AX 
1009    B8 E2 00                  MOV         AX,offset L$403 
100C                          L$148:
100C    50                        PUSH        AX 
100D    1E                        PUSH        DS 
100E    53                        PUSH        BX 
100F    0E                        PUSH        CS 
1010    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1013    83 C4 0C                  ADD         SP,0x000c 
1016    EB 1E                     JMP         L$152 
1018                          L$149:
1018    1E                        PUSH        DS 
1019    52                        PUSH        DX 
101A    B8 00 00                  MOV         AX,HTTP_DATA2 
101D    50                        PUSH        AX 
101E    B8 F3 00                  MOV         AX,offset L$404 
1021    EB E9                     JMP         L$148 
1023                          L$150:
1023    E9 70 0F                  JMP         L$340 
1026                          L$151:
1026    8A 87 AE 08               MOV         AL,byte ptr 0x8ae[BX] 
102A    8D 97 52 02               LEA         DX,0x252[BX] 
102E    3C 01                     CMP         AL,0x01 
1030    74 D1                     JE          L$147 
1032    84 C0                     TEST        AL,AL 
1034    74 E2                     JE          L$149 
1036                          L$152:
1036    B8 00 00                  MOV         AX,HTTP_DATA2 
1039    50                        PUSH        AX 
103A    B8 03 01                  MOV         AX,offset L$405 
103D    50                        PUSH        AX 
103E    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1041    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
1044    0E                        PUSH        CS 
1045    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1048    83 C4 08                  ADD         SP,0x0008 
104B    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
104E    05 02 02                  ADD         AX,0x0202 
1051    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1054    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1057    83 BF 56 04 50            CMP         word ptr 0x456[BX],0x0050 
105C    74 19                     JE          L$153 
105E    FF B7 56 04               PUSH        word ptr 0x456[BX] 
1062    1E                        PUSH        DS 
1063    50                        PUSH        AX 
1064    B8 00 00                  MOV         AX,HTTP_DATA2 
1067    50                        PUSH        AX 
1068    B8 1C 01                  MOV         AX,offset L$406 
106B    50                        PUSH        AX 
106C    1E                        PUSH        DS 
106D    53                        PUSH        BX 
106E    0E                        PUSH        CS 
106F    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1072    83 C4 0E                  ADD         SP,0x000e 
1075    EB 13                     JMP         L$154 
1077                          L$153:
1077    1E                        PUSH        DS 
1078    50                        PUSH        AX 
1079    B8 00 00                  MOV         AX,HTTP_DATA2 
107C    50                        PUSH        AX 
107D    B8 28 01                  MOV         AX,offset L$407 
1080    50                        PUSH        AX 
1081    1E                        PUSH        DS 
1082    53                        PUSH        BX 
1083    0E                        PUSH        CS 
1084    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1087    83 C4 0C                  ADD         SP,0x000c 
108A                          L$154:
108A    B8 00 00                  MOV         AX,HTTP_DATA2 
108D    50                        PUSH        AX 
108E    B8 31 01                  MOV         AX,offset L$408 
1091    50                        PUSH        AX 
1092    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1095    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
1098    0E                        PUSH        CS 
1099    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
109C    83 C4 08                  ADD         SP,0x0008 
109F    B8 00 01                  MOV         AX,0x0100 
10A2    50                        PUSH        AX 
10A3    BB 00 00                  MOV         BX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
10A6    8C D1                     MOV         CX,SS 
10A8    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
10AB    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
10AE    0E                        PUSH        CS 
10AF    E8 00 00                  CALL        bool far HTTPRequest::AppendMatchingCookies( char far *, int ) 
10B2    84 C0                     TEST        AL,AL 
10B4    74 02                     JE          L$155 
10B6    B0 01                     MOV         AL,0x01 
10B8                          L$155:
10B8    36 8A 26 01 00            MOV         AH,byte ptr SS:AppConfig far App::config+0x1 
10BD    D0 EC                     SHR         AH,0x01 
10BF    D0 EC                     SHR         AH,0x01 
10C1    80 E4 01                  AND         AH,0x01 
10C4    36 80 3E 00 00 00         CMP         byte ptr SS:char far HTTPRequest::void far Update()::.1a::cookieHeader[],0x00 
10CA    74 52                     JE          L$159 
10CC    84 E4                     TEST        AH,AH 
10CE    74 35                     JE          L$158 
10D0    16                        PUSH        SS 
10D1    BA 00 00                  MOV         DX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
10D4    52                        PUSH        DX 
10D5    84 C0                     TEST        AL,AL 
10D7    74 05                     JE          L$156 
10D9    B8 01 00                  MOV         AX,0x0001 
10DC    EB 02                     JMP         L$157 
10DE                          L$156:
10DE    30 E4                     XOR         AH,AH 
10E0                          L$157:
10E0    50                        PUSH        AX 
10E1    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
10E4    05 52 02                  ADD         AX,0x0252 
10E7    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
10EA    50                        PUSH        AX 
10EB    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
10EE    05 02 02                  ADD         AX,0x0202 
10F1    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
10F4    50                        PUSH        AX 
10F5    B8 00 00                  MOV         AX,HTTP_DATA2 
10F8    50                        PUSH        AX 
10F9    B8 4B 01                  MOV         AX,offset L$409 
10FC    50                        PUSH        AX 
10FD    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
1102    83 C4 12                  ADD         SP,0x0012 
1105                          L$158:
1105    16                        PUSH        SS 
1106    B8 00 00                  MOV         AX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
1109    50                        PUSH        AX 
110A    B8 00 00                  MOV         AX,HTTP_DATA2 
110D    50                        PUSH        AX 
110E    B8 8E 01                  MOV         AX,offset L$410 
1111    50                        PUSH        AX 
1112    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1115    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
1118    0E                        PUSH        CS 
1119    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
111C    EB 29                     JMP         L$160 
111E                          L$159:
111E    84 E4                     TEST        AH,AH 
1120    74 28                     JE          L$161 
1122    84 C0                     TEST        AL,AL 
1124    74 24                     JE          L$161 
1126    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1129    05 52 02                  ADD         AX,0x0252 
112C    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
112F    50                        PUSH        AX 
1130    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1133    05 02 02                  ADD         AX,0x0202 
1136    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1139    50                        PUSH        AX 
113A    B8 00 00                  MOV         AX,HTTP_DATA2 
113D    50                        PUSH        AX 
113E    B8 99 01                  MOV         AX,offset L$411 
1141    50                        PUSH        AX 
1142    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
1147                          L$160:
1147    83 C4 0C                  ADD         SP,0x000c 
114A                          L$161:
114A    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
114D    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1150    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
1154    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
1158    85 C0                     TEST        AX,AX 
115A    75 04                     JNE         L$162 
115C    85 D2                     TEST        DX,DX 
115E    74 1D                     JE          L$163 
1160                          L$162:
1160    89 D3                     MOV         BX,DX 
1162    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
1165    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
1169    80 7F 0C 00               CMP         byte ptr 0xc[BX],0x00 
116D    74 0E                     JE          L$163 
116F    B8 00 00                  MOV         AX,HTTP_DATA2 
1172    50                        PUSH        AX 
1173    B8 D5 01                  MOV         AX,offset L$412 
1176    50                        PUSH        AX 
1177    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
117A    56                        PUSH        SI 
117B    EB 0E                     JMP         L$164 
117D                          L$163:
117D    B8 00 00                  MOV         AX,HTTP_DATA2 
1180    50                        PUSH        AX 
1181    B8 EC 01                  MOV         AX,offset L$413 
1184    50                        PUSH        AX 
1185    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1188    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
118B                          L$164:
118B    0E                        PUSH        CS 
118C    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
118F    83 C4 08                  ADD         SP,0x0008 
1192    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1195    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1198    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
119C    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
11A0    85 C0                     TEST        AX,AX 
11A2    75 04                     JNE         L$165 
11A4    85 D2                     TEST        DX,DX 
11A6    74 2C                     JE          L$167 
11A8                          L$165:
11A8    89 D3                     MOV         BX,DX 
11AA    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
11AD    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
11B1    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
11B4    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
11B7    85 C0                     TEST        AX,AX 
11B9    75 04                     JNE         L$166 
11BB    85 D2                     TEST        DX,DX 
11BD    74 15                     JE          L$167 
11BF                          L$166:
11BF    50                        PUSH        AX 
11C0    52                        PUSH        DX 
11C1    B8 00 00                  MOV         AX,HTTP_DATA2 
11C4    50                        PUSH        AX 
11C5    B8 FE 01                  MOV         AX,offset L$414 
11C8    50                        PUSH        AX 
11C9    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
11CC    56                        PUSH        SI 
11CD    0E                        PUSH        CS 
11CE    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
11D1    83 C4 0C                  ADD         SP,0x000c 
11D4                          L$167:
11D4    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
11D7    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
11DA    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
11DE    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
11E2    85 C0                     TEST        AX,AX 
11E4    75 07                     JNE         L$168 
11E6    85 D2                     TEST        DX,DX 
11E8    75 03                     JNE         L$168 
11EA    E9 76 00                  JMP         L$171 
11ED                          L$168:
11ED    89 DE                     MOV         SI,BX 
11EF    8B B4 80 06               MOV         SI,word ptr 0x680[SI] 
11F3    8E D8                     MOV         DS,AX 
11F5    8B 14                     MOV         DX,word ptr [SI] 
11F7    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
11FA    85 C0                     TEST        AX,AX 
11FC    75 04                     JNE         L$169 
11FE    85 D2                     TEST        DX,DX 
1200    74 61                     JE          L$171 
1202                          L$169:
1202    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
1205    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
1208    85 C0                     TEST        AX,AX 
120A    75 04                     JNE         L$170 
120C    85 D2                     TEST        DX,DX 
120E    74 53                     JE          L$171 
1210                          L$170:
1210    FF 74 02                  PUSH        word ptr 0x2[SI] 
1213    FF 34                     PUSH        word ptr [SI] 
1215    B8 00 00                  MOV         AX,HTTP_DATA2 
1218    50                        PUSH        AX 
1219    B8 01 02                  MOV         AX,offset L$415 
121C    50                        PUSH        AX 
121D    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1220    53                        PUSH        BX 
1221    0E                        PUSH        CS 
1222    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1225    83 C4 0C                  ADD         SP,0x000c 
1228    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
122B    8B 9F 80 06               MOV         BX,word ptr 0x680[BX] 
122F    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
1232    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
1236    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1239    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
123C    9A 00 00 00 00            CALL        strlen_ 
1241    50                        PUSH        AX 
1242    B8 00 00                  MOV         AX,HTTP_DATA2 
1245    50                        PUSH        AX 
1246    B8 12 02                  MOV         AX,offset L$416 
1249    50                        PUSH        AX 
124A    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
124D    56                        PUSH        SI 
124E    0E                        PUSH        CS 
124F    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1252    83 C4 0A                  ADD         SP,0x000a 
1255    B8 00 00                  MOV         AX,HTTP_DATA2 
1258    50                        PUSH        AX 
1259    B8 25 02                  MOV         AX,offset L$417 
125C    50                        PUSH        AX 
125D    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1260    56                        PUSH        SI 
1261    EB 0E                     JMP         L$172 
1263                          L$171:
1263    B8 00 00                  MOV         AX,HTTP_DATA2 
1266    50                        PUSH        AX 
1267    B8 26 02                  MOV         AX,offset L$418 
126A    50                        PUSH        AX 
126B    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
126E    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
1271                          L$172:
1271    0E                        PUSH        CS 
1272    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1275    83 C4 08                  ADD         SP,0x0008 
1278    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
127B    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
127E    80 3F 04                  CMP         byte ptr [BX],0x04 
1281    74 50                     JE          L$176 
1283    C7 87 88 08 00 00         MOV         word ptr 0x888[BX],0x0000 
1289    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
128D    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
1291    85 C0                     TEST        AX,AX 
1293    75 04                     JNE         L$173 
1295    85 D2                     TEST        DX,DX 
1297    74 2D                     JE          L$175 
1299                          L$173:
1299    89 D3                     MOV         BX,DX 
129B    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
129E    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
12A2    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
12A5    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
12A8    85 C0                     TEST        AX,AX 
12AA    75 04                     JNE         L$174 
12AC    85 D2                     TEST        DX,DX 
12AE    74 16                     JE          L$175 
12B0                          L$174:
12B0    89 D6                     MOV         SI,DX 
12B2    8E D8                     MOV         DS,AX 
12B4    80 3C 00                  CMP         byte ptr [SI],0x00 
12B7    74 0D                     JE          L$175 
12B9    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
12BC    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
12BF    C6 47 01 12               MOV         byte ptr 0x1[BX],0x12 
12C3    E9 3A 0D                  JMP         L$344 
12C6                          L$175:
12C6    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
12C9    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
12CC    C6 47 01 13               MOV         byte ptr 0x1[BX],0x13 
12D0    E9 2D 0D                  JMP         L$344 
12D3                          L$176:
12D3    E9 C0 0C                  JMP         L$340 
12D6                          L$177:
12D6    89 D8                     MOV         AX,BX 
12D8    8C DA                     MOV         DX,DS 
12DA    0E                        PUSH        CS 
12DB    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
12DE    84 C0                     TEST        AL,AL 
12E0    74 F1                     JE          L$176 
12E2    B8 08 00                  MOV         AX,0x0008 
12E5    50                        PUSH        AX 
12E6    BB 27 02                  MOV         BX,offset L$419 
12E9    B9 00 00                  MOV         CX,HTTP_DATA2 
12EC    89 F0                     MOV         AX,SI 
12EE    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
12F1    9A 00 00 00 00            CALL        strncmp_ 
12F6    85 C0                     TEST        AX,AX 
12F8    74 28                     JE          L$180 
12FA    B8 08 00                  MOV         AX,0x0008 
12FD    50                        PUSH        AX 
12FE    BB 30 02                  MOV         BX,offset L$420 
1301    B9 00 00                  MOV         CX,HTTP_DATA2 
1304    89 F0                     MOV         AX,SI 
1306    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1309    9A 00 00 00 00            CALL        strncmp_ 
130E    85 C0                     TEST        AX,AX 
1310    74 10                     JE          L$180 
1312    BB 07 00                  MOV         BX,0x0007 
1315                          L$178:
1315    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1318    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
131B                          L$179:
131B    0E                        PUSH        CS 
131C    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
131F    E9 DE 0C                  JMP         L$344 
1322                          L$180:
1322    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1325    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
1328    81 C6 8C 06               ADD         SI,0x068c 
132C    89 F0                     MOV         AX,SI 
132E    89 D3                     MOV         BX,DX 
1330    8E DA                     MOV         DS,DX 
1332                          L$181:
1332    80 3C 00                  CMP         byte ptr [SI],0x00 
1335    74 0D                     JE          L$183 
1337    80 3C 20                  CMP         byte ptr [SI],0x20 
133A    74 05                     JE          L$182 
133C    80 3C 09                  CMP         byte ptr [SI],0x09 
133F    75 03                     JNE         L$183 
1341                          L$182:
1341    46                        INC         SI 
1342    EB EE                     JMP         L$181 
1344                          L$183:
1344    39 DA                     CMP         DX,BX 
1346    75 04                     JNE         L$184 
1348    39 C6                     CMP         SI,AX 
134A    74 1A                     JE          L$185 
134C                          L$184:
134C    8E DA                     MOV         DS,DX 
134E    80 3C 00                  CMP         byte ptr [SI],0x00 
1351    74 13                     JE          L$185 
1353    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1356    81 C3 5C 04               ADD         BX,0x045c 
135A    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
135D    89 F0                     MOV         AX,SI 
135F    E8 00 00                  CALL        bool far ParseHTTPStatusCode( char const far *, int far & ) 
1362    84 C0                     TEST        AL,AL 
1364    75 05                     JNE         L$186 
1366                          L$185:
1366    BB 08 00                  MOV         BX,0x0008 
1369    EB AA                     JMP         L$178 
136B                          L$186:
136B    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
136E    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1371    C6 47 01 14               MOV         byte ptr 0x1[BX],0x14 
1375    C7 87 92 08 FF FF         MOV         word ptr 0x892[BX],0xffff 
137B    C7 87 94 08 FF FF         MOV         word ptr 0x894[BX],0xffff 
1381    C6 87 A8 08 00            MOV         byte ptr 0x8a8[BX],0x00 
1386    C6 87 5F 06 00            MOV         byte ptr 0x65f[BX],0x00 
138B    E9 08 0C                  JMP         L$340 
138E                          L$187:
138E    89 D8                     MOV         AX,BX 
1390    8C DA                     MOV         DX,DS 
1392    0E                        PUSH        CS 
1393    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
1396    84 C0                     TEST        AL,AL 
1398    74 67                     JE          L$190 
139A    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
139D    80 BF 84 06 00            CMP         byte ptr 0x684[BX],0x00 
13A2    75 60                     JNE         L$191 
13A4    80 BF 5E 04 00            CMP         byte ptr 0x45e[BX],0x00 
13A9    74 5B                     JE          L$192 
13AB    8C D9                     MOV         CX,DS 
13AD    81 C3 5E 04               ADD         BX,0x045e 
13B1    8C D2                     MOV         DX,SS 
13B3    8D 86 7E 02               LEA         AX,0x27e[BP] 
13B7    9A 00 00 00 00            CALL        strcpy_ 
13BC    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
13BF    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
13C2    8A 9F 5E 06               MOV         BL,byte ptr 0x65e[BX] 
13C6    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
13C9    3A 9C AE 08               CMP         BL,byte ptr 0x8ae[SI] 
13CD    75 0D                     JNE         L$188 
13CF    8B B4 80 06               MOV         SI,word ptr 0x680[SI] 
13D3    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
13D6    8B 8D 82 06               MOV         CX,word ptr 0x682[DI] 
13DA    EB 04                     JMP         L$189 
13DC                          L$188:
13DC    31 F6                     XOR         SI,SI 
13DE    31 C9                     XOR         CX,CX 
13E0                          L$189:
13E0    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
13E3    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
13E6    0E                        PUSH        CS 
13E7    E8 00 00                  CALL        void far HTTPRequest::Stop() 
13EA    51                        PUSH        CX 
13EB    56                        PUSH        SI 
13EC    8D 96 7E 02               LEA         DX,0x27e[BP] 
13F0    16                        PUSH        SS 
13F1    52                        PUSH        DX 
13F2    88 D8                     MOV         AL,BL 
13F4    98                        CBW         
13F5    89 C3                     MOV         BX,AX 
13F7    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
13FA    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
13FD    0E                        PUSH        CS 
13FE    E8 00 00                  CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
1401                          L$190:
1401    E9 92 0B                  JMP         L$340 
1404                          L$191:
1404    EB 2A                     JMP         L$196 
1406                          L$192:
1406    8B 87 94 08               MOV         AX,word ptr 0x894[BX] 
140A    0B 87 92 08               OR          AX,word ptr 0x892[BX] 
140E    75 0B                     JNE         L$193 
1410    BB 06 00                  MOV         BX,0x0006 
1413    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1416    8C DA                     MOV         DX,DS 
1418    E9 DD FA                  JMP         L$139 
141B                          L$193:
141B    80 BF A8 08 00            CMP         byte ptr 0x8a8[BX],0x00 
1420    74 07                     JE          L$195 
1422                          L$194:
1422    C6 47 01 17               MOV         byte ptr 0x1[BX],0x17 
1426    E9 97 0B                  JMP         L$342 
1429                          L$195:
1429    C7 07 02 15               MOV         word ptr [BX],0x1502 
142D    E9 D0 0B                  JMP         L$344 
1430                          L$196:
1430    B8 09 00                  MOV         AX,0x0009 
1433    50                        PUSH        AX 
1434    BB 39 02                  MOV         BX,offset L$421 
1437    B9 00 00                  MOV         CX,HTTP_DATA2 
143A    89 F0                     MOV         AX,SI 
143C    8C DA                     MOV         DX,DS 
143E    9A 00 00 00 00            CALL        strnicmp_ 
1443    85 C0                     TEST        AX,AX 
1445    74 03                     JE          L$197 
1447    E9 32 0A                  JMP         L$327 
144A                          L$197:
144A    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
144D    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1450    0E                        PUSH        CS 
1451    E8 00 00                  CALL        bool far HTTPRequest::IsRedirectResponse() const 
1454    84 C0                     TEST        AL,AL 
1456    74 A9                     JE          L$190 
1458    89 F0                     MOV         AX,SI 
145A    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
145D    E8 00 00                  CALL        char const far * far HeaderValue( char const far * ) 
1460    89 C7                     MOV         DI,AX 
1462    89 D6                     MOV         SI,DX 
1464    89 86 B8 04               MOV         word ptr 0x4b8[BP],AX 
1468    89 96 9E 04               MOV         word ptr 0x49e[BP],DX 
146C    85 D2                     TEST        DX,DX 
146E    75 04                     JNE         L$198 
1470    85 C0                     TEST        AX,AX 
1472    74 8D                     JE          L$190 
1474                          L$198:
1474    B8 08 00                  MOV         AX,0x0008 
1477    50                        PUSH        AX 
1478    BB 43 02                  MOV         BX,offset L$422 
147B    B9 00 00                  MOV         CX,HTTP_DATA2 
147E    89 F8                     MOV         AX,DI 
1480    9A 00 00 00 00            CALL        strnicmp_ 
1485    85 C0                     TEST        AX,AX 
1487    75 6E                     JNE         L$201 
1489    B8 07 00                  MOV         AX,0x0007 
148C    50                        PUSH        AX 
148D    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1490    40                        INC         AX 
1491    40                        INC         AX 
1492    BB 4C 02                  MOV         BX,offset L$423 
1495    B9 00 00                  MOV         CX,HTTP_DATA2 
1498    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
149B    9A 00 00 00 00            CALL        strnicmp_ 
14A0    85 C0                     TEST        AX,AX 
14A2    75 53                     JNE         L$201 
14A4    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
14A7    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
14AA    80 BF A2 08 00            CMP         byte ptr 0x8a2[BX],0x00 
14AF    75 16                     JNE         L$199 
14B1    8D 5D 08                  LEA         BX,0x8[DI] 
14B4    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
14B7    05 09 00                  ADD         AX,0x0009 
14BA    89 F1                     MOV         CX,SI 
14BC    8C DA                     MOV         DX,DS 
14BE    9A 00 00 00 00            CALL        strcmp_ 
14C3    85 C0                     TEST        AX,AX 
14C5    75 21                     JNE         L$200 
14C7                          L$199:
14C7    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
14CA    40                        INC         AX 
14CB    40                        INC         AX 
14CC    8B 9E B8 04               MOV         BX,word ptr 0x4b8[BP] 
14D0    8B 8E 9E 04               MOV         CX,word ptr 0x49e[BP] 
14D4    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
14D7    9A 00 00 00 00            CALL        strcpy_ 
14DC    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
14DF    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
14E2    C6 07 05                  MOV         byte ptr [BX],0x05 
14E5    E9 AE 0A                  JMP         L$340 
14E8                          L$200:
14E8    8D 5D 05                  LEA         BX,0x5[DI] 
14EB    8D 45 04                  LEA         AX,0x4[DI] 
14EE    89 F1                     MOV         CX,SI 
14F0    89 F2                     MOV         DX,SI 
14F2    9A 00 00 00 00            CALL        strcpy_ 
14F7                          L$201:
14F7    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
14FA    47                        INC         DI 
14FB    47                        INC         DI 
14FC    8B 46 7A                  MOV         AX,word ptr 0x7a[BP] 
14FF    89 86 A2 04               MOV         word ptr 0x4a2[BP],AX 
1503    8B B6 B8 04               MOV         SI,word ptr 0x4b8[BP] 
1507    8B 86 9E 04               MOV         AX,word ptr 0x49e[BP] 
150B    89 86 BA 04               MOV         word ptr 0x4ba[BP],AX 
150F    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
1515    75 0C                     JNE         L$202 
1517    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
151D    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
1523                          L$202:
1523    BB 54 02                  MOV         BX,offset L$424 
1526    B9 00 00                  MOV         CX,HTTP_DATA2 
1529    89 F0                     MOV         AX,SI 
152B    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
152F    9A 00 00 00 00            CALL        strstr_ 
1534    89 C1                     MOV         CX,AX 
1536    85 D2                     TEST        DX,DX 
1538    75 04                     JNE         L$203 
153A    85 C0                     TEST        AX,AX 
153C    74 41                     JE          L$208 
153E                          L$203:
153E    BB 3F 00                  MOV         BX,0x003f 
1541    89 F0                     MOV         AX,SI 
1543    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
1547    9A 00 00 00 00            CALL        strchr_ 
154C    85 D2                     TEST        DX,DX 
154E    75 04                     JNE         L$204 
1550    85 C0                     TEST        AX,AX 
1552    74 04                     JE          L$205 
1554                          L$204:
1554    39 C1                     CMP         CX,AX 
1556    73 27                     JAE         L$208 
1558                          L$205:
1558    89 F3                     MOV         BX,SI 
155A    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
155E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1561    8C D2                     MOV         DX,SS 
1563    9A 00 00 00 00            CALL        strcpy_ 
1568    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
156B    16                        PUSH        SS 
156C    1F                        POP         DS 
156D    EB 01                     JMP         L$207 
156F                          L$206:
156F    43                        INC         BX 
1570                          L$207:
1570    8A 07                     MOV         AL,byte ptr [BX] 
1572    84 C0                     TEST        AL,AL 
1574    74 0C                     JE          L$209 
1576    3C 5C                     CMP         AL,0x5c 
1578    75 F5                     JNE         L$206 
157A    C6 07 2F                  MOV         byte ptr [BX],0x2f 
157D    EB F0                     JMP         L$206 
157F                          L$208:
157F    E9 92 01                  JMP         L$229 
1582                          L$209:
1582    BB 58 02                  MOV         BX,offset L$425 
1585    B9 00 00                  MOV         CX,HTTP_DATA2 
1588    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
158B    8C D2                     MOV         DX,SS 
158D    9A 00 00 00 00            CALL        strstr_ 
1592    85 D2                     TEST        DX,DX 
1594    75 04                     JNE         L$210 
1596    85 C0                     TEST        AX,AX 
1598    74 0D                     JE          L$211 
159A                          L$210:
159A    89 C3                     MOV         BX,AX 
159C    43                        INC         BX 
159D    43                        INC         BX 
159E    89 D1                     MOV         CX,DX 
15A0    9A 00 00 00 00            CALL        strcpy_ 
15A5    EB DB                     JMP         L$209 
15A7                          L$211:
15A7    BB 5C 02                  MOV         BX,offset L$426 
15AA    B9 00 00                  MOV         CX,HTTP_DATA2 
15AD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15B0    8C D2                     MOV         DX,SS 
15B2    9A 00 00 00 00            CALL        strstr_ 
15B7    89 86 96 04               MOV         word ptr 0x496[BP],AX 
15BB    89 D7                     MOV         DI,DX 
15BD    BB 61 02                  MOV         BX,offset L$427 
15C0    B9 00 00                  MOV         CX,HTTP_DATA2 
15C3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15C6    8C D2                     MOV         DX,SS 
15C8    9A 00 00 00 00            CALL        strstr_ 
15CD    89 C6                     MOV         SI,AX 
15CF    89 86 B2 04               MOV         word ptr 0x4b2[BP],AX 
15D3    85 D2                     TEST        DX,DX 
15D5    75 04                     JNE         L$212 
15D7    85 C0                     TEST        AX,AX 
15D9    74 07                     JE          L$213 
15DB                          L$212:
15DB    83 C6 03                  ADD         SI,0x0003 
15DE    89 B6 B2 04               MOV         word ptr 0x4b2[BP],SI 
15E2                          L$213:
15E2    85 FF                     TEST        DI,DI 
15E4    75 07                     JNE         L$214 
15E6    83 BE 96 04 00            CMP         word ptr 0x496[BP],0x0000 
15EB    74 28                     JE          L$216 
15ED                          L$214:
15ED    8B 86 96 04               MOV         AX,word ptr 0x496[BP] 
15F1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15F4    76 1F                     JBE         L$216 
15F6    89 BE A0 04               MOV         word ptr 0x4a0[BP],DI 
15FA    89 C6                     MOV         SI,AX 
15FC    4E                        DEC         SI 
15FD    8E 9E A0 04               MOV         DS,word ptr 0x4a0[BP] 
1601                          L$215:
1601    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1605    76 11                     JBE         L$217 
1607    80 3C 2F                  CMP         byte ptr [SI],0x2f 
160A    74 0C                     JE          L$217 
160C    3B B6 B2 04               CMP         SI,word ptr 0x4b2[BP] 
1610    76 06                     JBE         L$217 
1612    4E                        DEC         SI 
1613    EB EC                     JMP         L$215 
1615                          L$216:
1615    E9 72 00                  JMP         L$221 
1618                          L$217:
1618    8E 9E A0 04               MOV         DS,word ptr 0x4a0[BP] 
161C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
161F    75 06                     JNE         L$218 
1621    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1625    77 37                     JA          L$220 
1627                          L$218:
1627    85 FF                     TEST        DI,DI 
1629    75 07                     JNE         L$219 
162B    83 BE 96 04 00            CMP         word ptr 0x496[BP],0x0000 
1630    74 58                     JE          L$221 
1632                          L$219:
1632    8B 9E 96 04               MOV         BX,word ptr 0x496[BP] 
1636    83 C3 03                  ADD         BX,0x0003 
1639    89 F9                     MOV         CX,DI 
163B    8B 86 96 04               MOV         AX,word ptr 0x496[BP] 
163F    89 FA                     MOV         DX,DI 
1641    9A 00 00 00 00            CALL        strcpy_ 
1646    BB 6A 02                  MOV         BX,offset L$429 
1649    B9 00 00                  MOV         CX,HTTP_DATA2 
164C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
164F    8C D2                     MOV         DX,SS 
1651    9A 00 00 00 00            CALL        strstr_ 
1656    89 86 96 04               MOV         word ptr 0x496[BP],AX 
165A    89 D7                     MOV         DI,DX 
165C    EB C9                     JMP         L$218 
165E                          L$220:
165E    8B 9E 96 04               MOV         BX,word ptr 0x496[BP] 
1662    83 C3 03                  ADD         BX,0x0003 
1665    89 F9                     MOV         CX,DI 
1667    89 F0                     MOV         AX,SI 
1669    8C DA                     MOV         DX,DS 
166B    9A 00 00 00 00            CALL        strcpy_ 
1670    BB 65 02                  MOV         BX,offset L$428 
1673    B9 00 00                  MOV         CX,HTTP_DATA2 
1676    89 F0                     MOV         AX,SI 
1678    8B 96 A0 04               MOV         DX,word ptr 0x4a0[BP] 
167C    9A 00 00 00 00            CALL        strstr_ 
1681    89 86 96 04               MOV         word ptr 0x496[BP],AX 
1685    89 D7                     MOV         DI,DX 
1687    E9 58 FF                  JMP         L$213 
168A                          L$221:
168A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
168D    8C 96 AE 04               MOV         word ptr 0x4ae[BP],SS 
1691    16                        PUSH        SS 
1692    07                        POP         ES 
1693    EB 01                     JMP         L$223 
1695                          L$222:
1695    43                        INC         BX 
1696                          L$223:
1696    8E 9E AE 04               MOV         DS,word ptr 0x4ae[BP] 
169A    80 3F 00                  CMP         byte ptr [BX],0x00 
169D    74 4F                     JE          L$227 
169F    89 D9                     MOV         CX,BX 
16A1    8C D8                     MOV         AX,DS 
16A3    8C 9E C8 04               MOV         word ptr 0x4c8[BP],DS 
16A7    8D BE 90 04               LEA         DI,0x490[BP] 
16AB    16                        PUSH        SS 
16AC    1F                        POP         DS 
16AD    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
16B0    A5                        MOVSW       
16B1    A5                        MOVSW       
16B2    A4                        MOVSB       
16B3    8E D8                     MOV         DS,AX 
16B5    80 3F 26                  CMP         byte ptr [BX],0x26 
16B8    75 DB                     JNE         L$222 
16BA    31 F6                     XOR         SI,SI 
16BC    8E 9E C8 04               MOV         DS,word ptr 0x4c8[BP] 
16C0    EB 10                     JMP         L$226 
16C2                          L$224:
16C2    30 E4                     XOR         AH,AH 
16C4    89 C2                     MOV         DX,AX 
16C6                          L$225:
16C6    3A 92 90 04               CMP         DL,byte ptr 0x490[BP+SI] 
16CA    75 C9                     JNE         L$222 
16CC    46                        INC         SI 
16CD    83 FE 04                  CMP         SI,0x0004 
16D0    7D 1F                     JGE         L$228 
16D2                          L$226:
16D2    89 CF                     MOV         DI,CX 
16D4    01 F7                     ADD         DI,SI 
16D6    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
16D9    84 C0                     TEST        AL,AL 
16DB    74 B8                     JE          L$222 
16DD    3C 41                     CMP         AL,0x41 
16DF    72 E1                     JB          L$224 
16E1    3C 5A                     CMP         AL,0x5a 
16E3    77 DD                     JA          L$224 
16E5    30 E4                     XOR         AH,AH 
16E7    89 C2                     MOV         DX,AX 
16E9    83 C2 20                  ADD         DX,0x0020 
16EC    EB D8                     JMP         L$225 
16EE                          L$227:
16EE    E9 21 07                  JMP         L$324 
16F1                          L$228:
16F1    8D 77 05                  LEA         SI,0x5[BX] 
16F4    89 F0                     MOV         AX,SI 
16F6    8B 96 AE 04               MOV         DX,word ptr 0x4ae[BP] 
16FA    9A 00 00 00 00            CALL        strlen_ 
16FF    40                        INC         AX 
1700    50                        PUSH        AX 
1701    8D 47 01                  LEA         AX,0x1[BX] 
1704    89 F3                     MOV         BX,SI 
1706    8B 8E AE 04               MOV         CX,word ptr 0x4ae[BP] 
170A    89 CA                     MOV         DX,CX 
170C    9A 00 00 00 00            CALL        memmove_ 
1711    E9 76 FF                  JMP         L$221 
1714                          L$229:
1714    BB 6F 02                  MOV         BX,offset L$430 
1717    B9 00 00                  MOV         CX,HTTP_DATA2 
171A    89 F0                     MOV         AX,SI 
171C    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
1720    9A 00 00 00 00            CALL        strstr_ 
1725    3B 96 BA 04               CMP         DX,word ptr 0x4ba[BP] 
1729    75 60                     JNE         L$234 
172B    39 F0                     CMP         AX,SI 
172D    75 5C                     JNE         L$234 
172F    BB 72 02                  MOV         BX,offset L$431 
1732    B9 00 00                  MOV         CX,HTTP_DATA2 
1735    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1738    8C D2                     MOV         DX,SS 
173A    9A 00 00 00 00            CALL        strcpy_ 
173F    89 F3                     MOV         BX,SI 
1741    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1745    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
1748    8C D2                     MOV         DX,SS 
174A    9A 00 00 00 00            CALL        strcpy_ 
174F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1752    16                        PUSH        SS 
1753    1F                        POP         DS 
1754    EB 01                     JMP         L$231 
1756                          L$230:
1756    43                        INC         BX 
1757                          L$231:
1757    8A 07                     MOV         AL,byte ptr [BX] 
1759    84 C0                     TEST        AL,AL 
175B    74 09                     JE          L$232 
175D    3C 5C                     CMP         AL,0x5c 
175F    75 F5                     JNE         L$230 
1761    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1764    EB F0                     JMP         L$230 
1766                          L$232:
1766    BB 58 02                  MOV         BX,offset L$425 
1769    B9 00 00                  MOV         CX,HTTP_DATA2 
176C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
176F    8C D2                     MOV         DX,SS 
1771    9A 00 00 00 00            CALL        strstr_ 
1776    85 D2                     TEST        DX,DX 
1778    75 04                     JNE         L$233 
177A    85 C0                     TEST        AX,AX 
177C    74 10                     JE          L$235 
177E                          L$233:
177E    89 C3                     MOV         BX,AX 
1780    43                        INC         BX 
1781    43                        INC         BX 
1782    89 D1                     MOV         CX,DX 
1784    9A 00 00 00 00            CALL        strcpy_ 
1789    EB DB                     JMP         L$232 
178B                          L$234:
178B    E9 6D 01                  JMP         L$253 
178E                          L$235:
178E    BB 5C 02                  MOV         BX,offset L$426 
1791    B9 00 00                  MOV         CX,HTTP_DATA2 
1794    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1797    8C D2                     MOV         DX,SS 
1799    9A 00 00 00 00            CALL        strstr_ 
179E    89 86 BE 04               MOV         word ptr 0x4be[BP],AX 
17A2    89 D7                     MOV         DI,DX 
17A4    BB 61 02                  MOV         BX,offset L$427 
17A7    B9 00 00                  MOV         CX,HTTP_DATA2 
17AA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17AD    8C D2                     MOV         DX,SS 
17AF    9A 00 00 00 00            CALL        strstr_ 
17B4    89 C6                     MOV         SI,AX 
17B6    89 86 C0 04               MOV         word ptr 0x4c0[BP],AX 
17BA    85 D2                     TEST        DX,DX 
17BC    75 04                     JNE         L$236 
17BE    85 C0                     TEST        AX,AX 
17C0    74 07                     JE          L$237 
17C2                          L$236:
17C2    83 C6 03                  ADD         SI,0x0003 
17C5    89 B6 C0 04               MOV         word ptr 0x4c0[BP],SI 
17C9                          L$237:
17C9    85 FF                     TEST        DI,DI 
17CB    75 07                     JNE         L$238 
17CD    83 BE BE 04 00            CMP         word ptr 0x4be[BP],0x0000 
17D2    74 28                     JE          L$240 
17D4                          L$238:
17D4    8B 86 BE 04               MOV         AX,word ptr 0x4be[BP] 
17D8    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17DB    76 1F                     JBE         L$240 
17DD    89 BE 98 04               MOV         word ptr 0x498[BP],DI 
17E1    89 C6                     MOV         SI,AX 
17E3    4E                        DEC         SI 
17E4    8E 9E 98 04               MOV         DS,word ptr 0x498[BP] 
17E8                          L$239:
17E8    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17EC    76 11                     JBE         L$241 
17EE    80 3C 2F                  CMP         byte ptr [SI],0x2f 
17F1    74 0C                     JE          L$241 
17F3    3B B6 C0 04               CMP         SI,word ptr 0x4c0[BP] 
17F7    76 06                     JBE         L$241 
17F9    4E                        DEC         SI 
17FA    EB EC                     JMP         L$239 
17FC                          L$240:
17FC    E9 72 00                  JMP         L$245 
17FF                          L$241:
17FF    8E 9E 98 04               MOV         DS,word ptr 0x498[BP] 
1803    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1806    75 06                     JNE         L$242 
1808    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
180C    77 37                     JA          L$244 
180E                          L$242:
180E    85 FF                     TEST        DI,DI 
1810    75 07                     JNE         L$243 
1812    83 BE BE 04 00            CMP         word ptr 0x4be[BP],0x0000 
1817    74 58                     JE          L$245 
1819                          L$243:
1819    8B 9E BE 04               MOV         BX,word ptr 0x4be[BP] 
181D    83 C3 03                  ADD         BX,0x0003 
1820    89 F9                     MOV         CX,DI 
1822    8B 86 BE 04               MOV         AX,word ptr 0x4be[BP] 
1826    89 FA                     MOV         DX,DI 
1828    9A 00 00 00 00            CALL        strcpy_ 
182D    BB 6A 02                  MOV         BX,offset L$429 
1830    B9 00 00                  MOV         CX,HTTP_DATA2 
1833    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1836    8C D2                     MOV         DX,SS 
1838    9A 00 00 00 00            CALL        strstr_ 
183D    89 86 BE 04               MOV         word ptr 0x4be[BP],AX 
1841    89 D7                     MOV         DI,DX 
1843    EB C9                     JMP         L$242 
1845                          L$244:
1845    8B 9E BE 04               MOV         BX,word ptr 0x4be[BP] 
1849    83 C3 03                  ADD         BX,0x0003 
184C    89 F9                     MOV         CX,DI 
184E    89 F0                     MOV         AX,SI 
1850    8C DA                     MOV         DX,DS 
1852    9A 00 00 00 00            CALL        strcpy_ 
1857    BB 65 02                  MOV         BX,offset L$428 
185A    B9 00 00                  MOV         CX,HTTP_DATA2 
185D    89 F0                     MOV         AX,SI 
185F    8B 96 98 04               MOV         DX,word ptr 0x498[BP] 
1863    9A 00 00 00 00            CALL        strstr_ 
1868    89 86 BE 04               MOV         word ptr 0x4be[BP],AX 
186C    89 D7                     MOV         DI,DX 
186E    E9 58 FF                  JMP         L$237 
1871                          L$245:
1871    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1874    8C 96 9A 04               MOV         word ptr 0x49a[BP],SS 
1878    16                        PUSH        SS 
1879    07                        POP         ES 
187A    EB 01                     JMP         L$247 
187C                          L$246:
187C    43                        INC         BX 
187D                          L$247:
187D    8E 9E 9A 04               MOV         DS,word ptr 0x49a[BP] 
1881    80 3F 00                  CMP         byte ptr [BX],0x00 
1884    74 4F                     JE          L$251 
1886    89 D9                     MOV         CX,BX 
1888    8C D8                     MOV         AX,DS 
188A    8C 9E C6 04               MOV         word ptr 0x4c6[BP],DS 
188E    8D BE 8A 04               LEA         DI,0x48a[BP] 
1892    16                        PUSH        SS 
1893    1F                        POP         DS 
1894    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1897    A5                        MOVSW       
1898    A5                        MOVSW       
1899    A4                        MOVSB       
189A    8E D8                     MOV         DS,AX 
189C    80 3F 26                  CMP         byte ptr [BX],0x26 
189F    75 DB                     JNE         L$246 
18A1    31 F6                     XOR         SI,SI 
18A3    8E 9E C6 04               MOV         DS,word ptr 0x4c6[BP] 
18A7    EB 10                     JMP         L$250 
18A9                          L$248:
18A9    30 E4                     XOR         AH,AH 
18AB    89 C2                     MOV         DX,AX 
18AD                          L$249:
18AD    3A 92 8A 04               CMP         DL,byte ptr 0x48a[BP+SI] 
18B1    75 C9                     JNE         L$246 
18B3    46                        INC         SI 
18B4    83 FE 04                  CMP         SI,0x0004 
18B7    7D 1F                     JGE         L$252 
18B9                          L$250:
18B9    89 CF                     MOV         DI,CX 
18BB    01 F7                     ADD         DI,SI 
18BD    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
18C0    84 C0                     TEST        AL,AL 
18C2    74 B8                     JE          L$246 
18C4    3C 41                     CMP         AL,0x41 
18C6    72 E1                     JB          L$248 
18C8    3C 5A                     CMP         AL,0x5a 
18CA    77 DD                     JA          L$248 
18CC    30 E4                     XOR         AH,AH 
18CE    89 C2                     MOV         DX,AX 
18D0    83 C2 20                  ADD         DX,0x0020 
18D3    EB D8                     JMP         L$249 
18D5                          L$251:
18D5    E9 3A 05                  JMP         L$324 
18D8                          L$252:
18D8    8D 77 05                  LEA         SI,0x5[BX] 
18DB    89 F0                     MOV         AX,SI 
18DD    8B 96 9A 04               MOV         DX,word ptr 0x49a[BP] 
18E1    9A 00 00 00 00            CALL        strlen_ 
18E6    40                        INC         AX 
18E7    50                        PUSH        AX 
18E8    8D 47 01                  LEA         AX,0x1[BX] 
18EB    89 F3                     MOV         BX,SI 
18ED    8B 8E 9A 04               MOV         CX,word ptr 0x49a[BP] 
18F1    89 CA                     MOV         DX,CX 
18F3    9A 00 00 00 00            CALL        memmove_ 
18F8    E9 76 FF                  JMP         L$245 
18FB                          L$253:
18FB    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
18FF    80 3C 23                  CMP         byte ptr [SI],0x23 
1902    75 5D                     JNE         L$258 
1904    89 FB                     MOV         BX,DI 
1906    8B 8E A2 04               MOV         CX,word ptr 0x4a2[BP] 
190A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
190D    8C D2                     MOV         DX,SS 
190F    9A 00 00 00 00            CALL        strcpy_ 
1914    BB 23 00                  MOV         BX,0x0023 
1917    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
191A    8C D2                     MOV         DX,SS 
191C    9A 00 00 00 00            CALL        strchr_ 
1921    89 C3                     MOV         BX,AX 
1923    85 D2                     TEST        DX,DX 
1925    75 04                     JNE         L$254 
1927    85 C0                     TEST        AX,AX 
1929    74 05                     JE          L$255 
192B                          L$254:
192B    8E DA                     MOV         DS,DX 
192D    C6 07 00                  MOV         byte ptr [BX],0x00 
1930                          L$255:
1930    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1933    8C D2                     MOV         DX,SS 
1935    9A 00 00 00 00            CALL        strlen_ 
193A    8C D2                     MOV         DX,SS 
193C    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
193F    89 F3                     MOV         BX,SI 
1941    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1945    9A 00 00 00 00            CALL        strcpy_ 
194A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
194D    16                        PUSH        SS 
194E    1F                        POP         DS 
194F    EB 01                     JMP         L$257 
1951                          L$256:
1951    43                        INC         BX 
1952                          L$257:
1952    8A 07                     MOV         AL,byte ptr [BX] 
1954    84 C0                     TEST        AL,AL 
1956    74 0C                     JE          L$259 
1958    3C 5C                     CMP         AL,0x5c 
195A    75 F5                     JNE         L$256 
195C    C6 07 2F                  MOV         byte ptr [BX],0x2f 
195F    EB F0                     JMP         L$256 
1961                          L$258:
1961    E9 92 01                  JMP         L$279 
1964                          L$259:
1964    BB 58 02                  MOV         BX,offset L$425 
1967    B9 00 00                  MOV         CX,HTTP_DATA2 
196A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
196D    8C D2                     MOV         DX,SS 
196F    9A 00 00 00 00            CALL        strstr_ 
1974    85 D2                     TEST        DX,DX 
1976    75 04                     JNE         L$260 
1978    85 C0                     TEST        AX,AX 
197A    74 0D                     JE          L$261 
197C                          L$260:
197C    89 C3                     MOV         BX,AX 
197E    43                        INC         BX 
197F    43                        INC         BX 
1980    89 D1                     MOV         CX,DX 
1982    9A 00 00 00 00            CALL        strcpy_ 
1987    EB DB                     JMP         L$259 
1989                          L$261:
1989    BB 5C 02                  MOV         BX,offset L$426 
198C    B9 00 00                  MOV         CX,HTTP_DATA2 
198F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1992    8C D2                     MOV         DX,SS 
1994    9A 00 00 00 00            CALL        strstr_ 
1999    89 86 C2 04               MOV         word ptr 0x4c2[BP],AX 
199D    89 D7                     MOV         DI,DX 
199F    BB 61 02                  MOV         BX,offset L$427 
19A2    B9 00 00                  MOV         CX,HTTP_DATA2 
19A5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19A8    8C D2                     MOV         DX,SS 
19AA    9A 00 00 00 00            CALL        strstr_ 
19AF    89 C3                     MOV         BX,AX 
19B1    89 86 B4 04               MOV         word ptr 0x4b4[BP],AX 
19B5    85 D2                     TEST        DX,DX 
19B7    75 04                     JNE         L$262 
19B9    85 C0                     TEST        AX,AX 
19BB    74 07                     JE          L$263 
19BD                          L$262:
19BD    83 C3 03                  ADD         BX,0x0003 
19C0    89 9E B4 04               MOV         word ptr 0x4b4[BP],BX 
19C4                          L$263:
19C4    85 FF                     TEST        DI,DI 
19C6    75 07                     JNE         L$264 
19C8    83 BE C2 04 00            CMP         word ptr 0x4c2[BP],0x0000 
19CD    74 28                     JE          L$266 
19CF                          L$264:
19CF    8B 86 C2 04               MOV         AX,word ptr 0x4c2[BP] 
19D3    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19D6    76 1F                     JBE         L$266 
19D8    89 BE 9C 04               MOV         word ptr 0x49c[BP],DI 
19DC    89 C6                     MOV         SI,AX 
19DE    4E                        DEC         SI 
19DF    8E 9E 9C 04               MOV         DS,word ptr 0x49c[BP] 
19E3                          L$265:
19E3    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19E7    76 11                     JBE         L$267 
19E9    80 3C 2F                  CMP         byte ptr [SI],0x2f 
19EC    74 0C                     JE          L$267 
19EE    3B B6 B4 04               CMP         SI,word ptr 0x4b4[BP] 
19F2    76 06                     JBE         L$267 
19F4    4E                        DEC         SI 
19F5    EB EC                     JMP         L$265 
19F7                          L$266:
19F7    E9 72 00                  JMP         L$271 
19FA                          L$267:
19FA    8E 9E 9C 04               MOV         DS,word ptr 0x49c[BP] 
19FE    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1A01    75 06                     JNE         L$268 
1A03    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A07    77 37                     JA          L$270 
1A09                          L$268:
1A09    85 FF                     TEST        DI,DI 
1A0B    75 07                     JNE         L$269 
1A0D    83 BE C2 04 00            CMP         word ptr 0x4c2[BP],0x0000 
1A12    74 58                     JE          L$271 
1A14                          L$269:
1A14    8B 9E C2 04               MOV         BX,word ptr 0x4c2[BP] 
1A18    83 C3 03                  ADD         BX,0x0003 
1A1B    89 F9                     MOV         CX,DI 
1A1D    8B 86 C2 04               MOV         AX,word ptr 0x4c2[BP] 
1A21    89 FA                     MOV         DX,DI 
1A23    9A 00 00 00 00            CALL        strcpy_ 
1A28    BB 6A 02                  MOV         BX,offset L$429 
1A2B    B9 00 00                  MOV         CX,HTTP_DATA2 
1A2E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A31    8C D2                     MOV         DX,SS 
1A33    9A 00 00 00 00            CALL        strstr_ 
1A38    89 86 C2 04               MOV         word ptr 0x4c2[BP],AX 
1A3C    89 D7                     MOV         DI,DX 
1A3E    EB C9                     JMP         L$268 
1A40                          L$270:
1A40    8B 9E C2 04               MOV         BX,word ptr 0x4c2[BP] 
1A44    83 C3 03                  ADD         BX,0x0003 
1A47    89 F9                     MOV         CX,DI 
1A49    89 F0                     MOV         AX,SI 
1A4B    8C DA                     MOV         DX,DS 
1A4D    9A 00 00 00 00            CALL        strcpy_ 
1A52    BB 65 02                  MOV         BX,offset L$428 
1A55    B9 00 00                  MOV         CX,HTTP_DATA2 
1A58    89 F0                     MOV         AX,SI 
1A5A    8B 96 9C 04               MOV         DX,word ptr 0x49c[BP] 
1A5E    9A 00 00 00 00            CALL        strstr_ 
1A63    89 86 C2 04               MOV         word ptr 0x4c2[BP],AX 
1A67    89 D7                     MOV         DI,DX 
1A69    E9 58 FF                  JMP         L$263 
1A6C                          L$271:
1A6C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A6F    8C 96 A6 04               MOV         word ptr 0x4a6[BP],SS 
1A73    16                        PUSH        SS 
1A74    07                        POP         ES 
1A75    EB 01                     JMP         L$273 
1A77                          L$272:
1A77    43                        INC         BX 
1A78                          L$273:
1A78    8E 9E A6 04               MOV         DS,word ptr 0x4a6[BP] 
1A7C    80 3F 00                  CMP         byte ptr [BX],0x00 
1A7F    74 4F                     JE          L$277 
1A81    89 D9                     MOV         CX,BX 
1A83    8C D8                     MOV         AX,DS 
1A85    8C 9E C4 04               MOV         word ptr 0x4c4[BP],DS 
1A89    8D BE 84 04               LEA         DI,0x484[BP] 
1A8D    16                        PUSH        SS 
1A8E    1F                        POP         DS 
1A8F    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1A92    A5                        MOVSW       
1A93    A5                        MOVSW       
1A94    A4                        MOVSB       
1A95    8E D8                     MOV         DS,AX 
1A97    80 3F 26                  CMP         byte ptr [BX],0x26 
1A9A    75 DB                     JNE         L$272 
1A9C    31 F6                     XOR         SI,SI 
1A9E    8E 9E C4 04               MOV         DS,word ptr 0x4c4[BP] 
1AA2    EB 10                     JMP         L$276 
1AA4                          L$274:
1AA4    30 E4                     XOR         AH,AH 
1AA6    89 C2                     MOV         DX,AX 
1AA8                          L$275:
1AA8    3A 92 84 04               CMP         DL,byte ptr 0x484[BP+SI] 
1AAC    75 C9                     JNE         L$272 
1AAE    46                        INC         SI 
1AAF    83 FE 04                  CMP         SI,0x0004 
1AB2    7D 1F                     JGE         L$278 
1AB4                          L$276:
1AB4    89 CF                     MOV         DI,CX 
1AB6    01 F7                     ADD         DI,SI 
1AB8    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1ABB    84 C0                     TEST        AL,AL 
1ABD    74 B8                     JE          L$272 
1ABF    3C 41                     CMP         AL,0x41 
1AC1    72 E1                     JB          L$274 
1AC3    3C 5A                     CMP         AL,0x5a 
1AC5    77 DD                     JA          L$274 
1AC7    30 E4                     XOR         AH,AH 
1AC9    89 C2                     MOV         DX,AX 
1ACB    83 C2 20                  ADD         DX,0x0020 
1ACE    EB D8                     JMP         L$275 
1AD0                          L$277:
1AD0    E9 3F 03                  JMP         L$324 
1AD3                          L$278:
1AD3    8D 77 05                  LEA         SI,0x5[BX] 
1AD6    89 F0                     MOV         AX,SI 
1AD8    8B 96 A6 04               MOV         DX,word ptr 0x4a6[BP] 
1ADC    9A 00 00 00 00            CALL        strlen_ 
1AE1    40                        INC         AX 
1AE2    50                        PUSH        AX 
1AE3    8D 47 01                  LEA         AX,0x1[BX] 
1AE6    89 F3                     MOV         BX,SI 
1AE8    8B 8E A6 04               MOV         CX,word ptr 0x4a6[BP] 
1AEC    89 CA                     MOV         DX,CX 
1AEE    9A 00 00 00 00            CALL        memmove_ 
1AF3    E9 76 FF                  JMP         L$271 
1AF6                          L$279:
1AF6    BB 3F 00                  MOV         BX,0x003f 
1AF9    89 F8                     MOV         AX,DI 
1AFB    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1AFF    9A 00 00 00 00            CALL        strchr_ 
1B04    89 C1                     MOV         CX,AX 
1B06    85 D2                     TEST        DX,DX 
1B08    75 04                     JNE         L$280 
1B0A    85 C0                     TEST        AX,AX 
1B0C    74 43                     JE          L$284 
1B0E                          L$280:
1B0E    BB 2F 00                  MOV         BX,0x002f 
1B11    89 F8                     MOV         AX,DI 
1B13    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B17    9A 00 00 00 00            CALL        strchr_ 
1B1C                          L$281:
1B1C    89 86 A4 04               MOV         word ptr 0x4a4[BP],AX 
1B20    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1B24    83 BE B0 04 00            CMP         word ptr 0x4b0[BP],0x0000 
1B29    75 07                     JNE         L$282 
1B2B    83 BE A4 04 00            CMP         word ptr 0x4a4[BP],0x0000 
1B30    74 40                     JE          L$286 
1B32                          L$282:
1B32    8B 86 A4 04               MOV         AX,word ptr 0x4a4[BP] 
1B36    40                        INC         AX 
1B37    BB 2F 00                  MOV         BX,0x002f 
1B3A    8B 96 B0 04               MOV         DX,word ptr 0x4b0[BP] 
1B3E    9A 00 00 00 00            CALL        strchr_ 
1B43    85 D2                     TEST        DX,DX 
1B45    75 04                     JNE         L$283 
1B47    85 C0                     TEST        AX,AX 
1B49    74 68                     JE          L$289 
1B4B                          L$283:
1B4B    39 C8                     CMP         AX,CX 
1B4D    73 64                     JAE         L$289 
1B4F    EB CB                     JMP         L$281 
1B51                          L$284:
1B51    BB 78 02                  MOV         BX,offset L$432 
1B54    B9 00 00                  MOV         CX,HTTP_DATA2 
1B57    89 F8                     MOV         AX,DI 
1B59    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B5D    9A 00 00 00 00            CALL        strstr_ 
1B62    85 D2                     TEST        DX,DX 
1B64    75 04                     JNE         L$285 
1B66    85 C0                     TEST        AX,AX 
1B68    74 0A                     JE          L$287 
1B6A                          L$285:
1B6A    05 03 00                  ADD         AX,0x0003 
1B6D    BB 2F 00                  MOV         BX,0x002f 
1B70    EB 0B                     JMP         L$288 
1B72                          L$286:
1B72    EB 3F                     JMP         L$289 
1B74                          L$287:
1B74    BB 2F 00                  MOV         BX,0x002f 
1B77    89 F8                     MOV         AX,DI 
1B79    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B7D                          L$288:
1B7D    9A 00 00 00 00            CALL        strrchr_ 
1B82    89 86 A4 04               MOV         word ptr 0x4a4[BP],AX 
1B86    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1B8A    83 BE B0 04 00            CMP         word ptr 0x4b0[BP],0x0000 
1B8F    75 22                     JNE         L$289 
1B91    83 BE A4 04 00            CMP         word ptr 0x4a4[BP],0x0000 
1B96    75 1B                     JNE         L$289 
1B98    89 F8                     MOV         AX,DI 
1B9A    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B9E    9A 00 00 00 00            CALL        strlen_ 
1BA3    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1BA7    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1BAB    89 FA                     MOV         DX,DI 
1BAD    01 C2                     ADD         DX,AX 
1BAF    89 96 A4 04               MOV         word ptr 0x4a4[BP],DX 
1BB3                          L$289:
1BB3    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
1BB7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1BBA    75 40                     JNE         L$294 
1BBC    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
1BC0                          L$290:
1BC0    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1BC3    75 03                     JNE         L$291 
1BC5    46                        INC         SI 
1BC6    EB F8                     JMP         L$290 
1BC8                          L$291:
1BC8    BB 7C 02                  MOV         BX,offset L$433 
1BCB    B9 00 00                  MOV         CX,HTTP_DATA2 
1BCE    89 F8                     MOV         AX,DI 
1BD0    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1BD4    9A 00 00 00 00            CALL        strstr_ 
1BD9    85 D2                     TEST        DX,DX 
1BDB    75 04                     JNE         L$292 
1BDD    85 C0                     TEST        AX,AX 
1BDF    74 1B                     JE          L$294 
1BE1                          L$292:
1BE1    05 03 00                  ADD         AX,0x0003 
1BE4    BB 2F 00                  MOV         BX,0x002f 
1BE7    9A 00 00 00 00            CALL        strchr_ 
1BEC    85 D2                     TEST        DX,DX 
1BEE    75 04                     JNE         L$293 
1BF0    85 C0                     TEST        AX,AX 
1BF2    74 08                     JE          L$294 
1BF4                          L$293:
1BF4    89 86 A4 04               MOV         word ptr 0x4a4[BP],AX 
1BF8    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1BFC                          L$294:
1BFC    83 BE B0 04 00            CMP         word ptr 0x4b0[BP],0x0000 
1C01    75 07                     JNE         L$295 
1C03    83 BE A4 04 00            CMP         word ptr 0x4a4[BP],0x0000 
1C08    74 40                     JE          L$300 
1C0A                          L$295:
1C0A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C0D    16                        PUSH        SS 
1C0E    1F                        POP         DS 
1C0F    8B 8E A2 04               MOV         CX,word ptr 0x4a2[BP] 
1C13    8E C1                     MOV         ES,CX 
1C15    EB 08                     JMP         L$297 
1C17                          L$296:
1C17    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1C1A    88 17                     MOV         byte ptr [BX],DL 
1C1C    89 C3                     MOV         BX,AX 
1C1E    47                        INC         DI 
1C1F                          L$297:
1C1F    8D 47 01                  LEA         AX,0x1[BX] 
1C22    3B 8E B0 04               CMP         CX,word ptr 0x4b0[BP] 
1C26    75 EF                     JNE         L$296 
1C28    3B BE A4 04               CMP         DI,word ptr 0x4a4[BP] 
1C2C    75 E9                     JNE         L$296 
1C2E    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1C31    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
1C35    89 C3                     MOV         BX,AX 
1C37    8E C2                     MOV         ES,DX 
1C39    EB 04                     JMP         L$299 
1C3B                          L$298:
1C3B    88 07                     MOV         byte ptr [BX],AL 
1C3D    43                        INC         BX 
1C3E    46                        INC         SI 
1C3F                          L$299:
1C3F    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1C42    84 C0                     TEST        AL,AL 
1C44    75 F5                     JNE         L$298 
1C46    88 07                     MOV         byte ptr [BX],AL 
1C48    EB 20                     JMP         L$301 
1C4A                          L$300:
1C4A    BB 80 02                  MOV         BX,offset L$434 
1C4D    B9 00 00                  MOV         CX,HTTP_DATA2 
1C50    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C53    8C D2                     MOV         DX,SS 
1C55    9A 00 00 00 00            CALL        strcpy_ 
1C5A    89 F3                     MOV         BX,SI 
1C5C    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1C60    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
1C63    8C D2                     MOV         DX,SS 
1C65    9A 00 00 00 00            CALL        strcpy_ 
1C6A                          L$301:
1C6A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C6D    16                        PUSH        SS 
1C6E    1F                        POP         DS 
1C6F    EB 01                     JMP         L$303 
1C71                          L$302:
1C71    43                        INC         BX 
1C72                          L$303:
1C72    8A 07                     MOV         AL,byte ptr [BX] 
1C74    84 C0                     TEST        AL,AL 
1C76    74 09                     JE          L$304 
1C78    3C 5C                     CMP         AL,0x5c 
1C7A    75 F5                     JNE         L$302 
1C7C    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1C7F    EB F0                     JMP         L$302 
1C81                          L$304:
1C81    BB 58 02                  MOV         BX,offset L$425 
1C84    B9 00 00                  MOV         CX,HTTP_DATA2 
1C87    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C8A    8C D2                     MOV         DX,SS 
1C8C    9A 00 00 00 00            CALL        strstr_ 
1C91    85 D2                     TEST        DX,DX 
1C93    75 04                     JNE         L$305 
1C95    85 C0                     TEST        AX,AX 
1C97    74 0D                     JE          L$306 
1C99                          L$305:
1C99    89 C3                     MOV         BX,AX 
1C9B    43                        INC         BX 
1C9C    43                        INC         BX 
1C9D    89 D1                     MOV         CX,DX 
1C9F    9A 00 00 00 00            CALL        strcpy_ 
1CA4    EB DB                     JMP         L$304 
1CA6                          L$306:
1CA6    BB 5C 02                  MOV         BX,offset L$426 
1CA9    B9 00 00                  MOV         CX,HTTP_DATA2 
1CAC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CAF    8C D2                     MOV         DX,SS 
1CB1    9A 00 00 00 00            CALL        strstr_ 
1CB6    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1CBA    89 D7                     MOV         DI,DX 
1CBC    BB 61 02                  MOV         BX,offset L$427 
1CBF    B9 00 00                  MOV         CX,HTTP_DATA2 
1CC2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CC5    8C D2                     MOV         DX,SS 
1CC7    9A 00 00 00 00            CALL        strstr_ 
1CCC    89 C3                     MOV         BX,AX 
1CCE    89 86 BC 04               MOV         word ptr 0x4bc[BP],AX 
1CD2    85 D2                     TEST        DX,DX 
1CD4    75 04                     JNE         L$307 
1CD6    85 C0                     TEST        AX,AX 
1CD8    74 07                     JE          L$308 
1CDA                          L$307:
1CDA    83 C3 03                  ADD         BX,0x0003 
1CDD    89 9E BC 04               MOV         word ptr 0x4bc[BP],BX 
1CE1                          L$308:
1CE1    85 FF                     TEST        DI,DI 
1CE3    75 07                     JNE         L$309 
1CE5    83 BE A8 04 00            CMP         word ptr 0x4a8[BP],0x0000 
1CEA    74 28                     JE          L$311 
1CEC                          L$309:
1CEC    8B 86 A8 04               MOV         AX,word ptr 0x4a8[BP] 
1CF0    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CF3    76 1F                     JBE         L$311 
1CF5    89 BE AA 04               MOV         word ptr 0x4aa[BP],DI 
1CF9    89 C6                     MOV         SI,AX 
1CFB    4E                        DEC         SI 
1CFC    8E 9E AA 04               MOV         DS,word ptr 0x4aa[BP] 
1D00                          L$310:
1D00    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D04    76 11                     JBE         L$312 
1D06    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1D09    74 0C                     JE          L$312 
1D0B    3B B6 BC 04               CMP         SI,word ptr 0x4bc[BP] 
1D0F    76 06                     JBE         L$312 
1D11    4E                        DEC         SI 
1D12    EB EC                     JMP         L$310 
1D14                          L$311:
1D14    E9 72 00                  JMP         L$316 
1D17                          L$312:
1D17    8E 9E AA 04               MOV         DS,word ptr 0x4aa[BP] 
1D1B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1D1E    75 06                     JNE         L$313 
1D20    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D24    77 37                     JA          L$315 
1D26                          L$313:
1D26    85 FF                     TEST        DI,DI 
1D28    75 07                     JNE         L$314 
1D2A    83 BE A8 04 00            CMP         word ptr 0x4a8[BP],0x0000 
1D2F    74 58                     JE          L$316 
1D31                          L$314:
1D31    8B 9E A8 04               MOV         BX,word ptr 0x4a8[BP] 
1D35    83 C3 03                  ADD         BX,0x0003 
1D38    89 F9                     MOV         CX,DI 
1D3A    8B 86 A8 04               MOV         AX,word ptr 0x4a8[BP] 
1D3E    89 FA                     MOV         DX,DI 
1D40    9A 00 00 00 00            CALL        strcpy_ 
1D45    BB 6A 02                  MOV         BX,offset L$429 
1D48    B9 00 00                  MOV         CX,HTTP_DATA2 
1D4B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D4E    8C D2                     MOV         DX,SS 
1D50    9A 00 00 00 00            CALL        strstr_ 
1D55    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1D59    89 D7                     MOV         DI,DX 
1D5B    EB C9                     JMP         L$313 
1D5D                          L$315:
1D5D    8B 9E A8 04               MOV         BX,word ptr 0x4a8[BP] 
1D61    83 C3 03                  ADD         BX,0x0003 
1D64    89 F9                     MOV         CX,DI 
1D66    89 F0                     MOV         AX,SI 
1D68    8C DA                     MOV         DX,DS 
1D6A    9A 00 00 00 00            CALL        strcpy_ 
1D6F    BB 65 02                  MOV         BX,offset L$428 
1D72    B9 00 00                  MOV         CX,HTTP_DATA2 
1D75    89 F0                     MOV         AX,SI 
1D77    8B 96 AA 04               MOV         DX,word ptr 0x4aa[BP] 
1D7B    9A 00 00 00 00            CALL        strstr_ 
1D80    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1D84    89 D7                     MOV         DI,DX 
1D86    E9 58 FF                  JMP         L$308 
1D89                          L$316:
1D89    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D8C    8C 96 B6 04               MOV         word ptr 0x4b6[BP],SS 
1D90    16                        PUSH        SS 
1D91    07                        POP         ES 
1D92    EB 01                     JMP         L$318 
1D94                          L$317:
1D94    43                        INC         BX 
1D95                          L$318:
1D95    8E 9E B6 04               MOV         DS,word ptr 0x4b6[BP] 
1D99    80 3F 00                  CMP         byte ptr [BX],0x00 
1D9C    74 4F                     JE          L$322 
1D9E    89 D9                     MOV         CX,BX 
1DA0    8C D8                     MOV         AX,DS 
1DA2    8C 9E CA 04               MOV         word ptr 0x4ca[BP],DS 
1DA6    8D BE 7E 04               LEA         DI,0x47e[BP] 
1DAA    16                        PUSH        SS 
1DAB    1F                        POP         DS 
1DAC    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1DAF    A5                        MOVSW       
1DB0    A5                        MOVSW       
1DB1    A4                        MOVSB       
1DB2    8E D8                     MOV         DS,AX 
1DB4    80 3F 26                  CMP         byte ptr [BX],0x26 
1DB7    75 DB                     JNE         L$317 
1DB9    31 F6                     XOR         SI,SI 
1DBB    8E 9E CA 04               MOV         DS,word ptr 0x4ca[BP] 
1DBF    EB 10                     JMP         L$321 
1DC1                          L$319:
1DC1    30 E4                     XOR         AH,AH 
1DC3    89 C2                     MOV         DX,AX 
1DC5                          L$320:
1DC5    3A 92 7E 04               CMP         DL,byte ptr 0x47e[BP+SI] 
1DC9    75 C9                     JNE         L$317 
1DCB    46                        INC         SI 
1DCC    83 FE 04                  CMP         SI,0x0004 
1DCF    7D 1E                     JGE         L$323 
1DD1                          L$321:
1DD1    89 CF                     MOV         DI,CX 
1DD3    01 F7                     ADD         DI,SI 
1DD5    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1DD8    84 C0                     TEST        AL,AL 
1DDA    74 B8                     JE          L$317 
1DDC    3C 41                     CMP         AL,0x41 
1DDE    72 E1                     JB          L$319 
1DE0    3C 5A                     CMP         AL,0x5a 
1DE2    77 DD                     JA          L$319 
1DE4    30 E4                     XOR         AH,AH 
1DE6    89 C2                     MOV         DX,AX 
1DE8    83 C2 20                  ADD         DX,0x0020 
1DEB    EB D8                     JMP         L$320 
1DED                          L$322:
1DED    EB 23                     JMP         L$324 
1DEF                          L$323:
1DEF    8D 77 05                  LEA         SI,0x5[BX] 
1DF2    89 F0                     MOV         AX,SI 
1DF4    8B 96 B6 04               MOV         DX,word ptr 0x4b6[BP] 
1DF8    9A 00 00 00 00            CALL        strlen_ 
1DFD    40                        INC         AX 
1DFE    50                        PUSH        AX 
1DFF    8D 47 01                  LEA         AX,0x1[BX] 
1E02    89 F3                     MOV         BX,SI 
1E04    8B 8E B6 04               MOV         CX,word ptr 0x4b6[BP] 
1E08    89 CA                     MOV         DX,CX 
1E0A    9A 00 00 00 00            CALL        memmove_ 
1E0F    E9 77 FF                  JMP         L$316 
1E12                          L$324:
1E12    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E15    8C D0                     MOV         AX,SS 
1E17    89 F3                     MOV         BX,SI 
1E19    89 C1                     MOV         CX,AX 
1E1B    8C D2                     MOV         DX,SS 
1E1D    8D 46 7E                  LEA         AX,0x7e[BP] 
1E20    9A 00 00 00 00            CALL        strcpy_ 
1E25    B8 00 02                  MOV         AX,0x0200 
1E28    50                        PUSH        AX 
1E29    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1E2C    05 5E 04                  ADD         AX,0x045e 
1E2F    8C D1                     MOV         CX,SS 
1E31    8D 5E 7E                  LEA         BX,0x7e[BP] 
1E34    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1E37    9A 00 00 00 00            CALL        strncpy_ 
1E3C    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1E3F    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1E42    C6 87 5D 06 00            MOV         byte ptr 0x65d[BX],0x00 
1E47    8A 87 AE 08               MOV         AL,byte ptr 0x8ae[BX] 
1E4B    88 87 5E 06               MOV         byte ptr 0x65e[BX],AL 
1E4F    8B 87 5C 04               MOV         AX,word ptr 0x45c[BX] 
1E53    3D 2F 01                  CMP         AX,0x012f 
1E56    74 17                     JE          L$326 
1E58    3D 2D 01                  CMP         AX,0x012d 
1E5B    74 05                     JE          L$325 
1E5D    3D 2E 01                  CMP         AX,0x012e 
1E60    75 66                     JNE         L$328 
1E62                          L$325:
1E62    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1E65    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1E68    80 BF AE 08 01            CMP         byte ptr 0x8ae[BX],0x01 
1E6D    75 59                     JNE         L$328 
1E6F                          L$326:
1E6F    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1E72    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1E75    C6 87 5E 06 00            MOV         byte ptr 0x65e[BX],0x00 
1E7A    EB 4C                     JMP         L$328 
1E7C                          L$327:
1E7C    B8 0F 00                  MOV         AX,0x000f 
1E7F    50                        PUSH        AX 
1E80    BB 88 02                  MOV         BX,offset L$435 
1E83    B9 00 00                  MOV         CX,HTTP_DATA2 
1E86    89 F0                     MOV         AX,SI 
1E88    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1E8B    9A 00 00 00 00            CALL        strnicmp_ 
1E90    85 C0                     TEST        AX,AX 
1E92    75 37                     JNE         L$329 
1E94    B8 0A 00                  MOV         AX,0x000a 
1E97    50                        PUSH        AX 
1E98    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1E9B    05 93 06                  ADD         AX,0x0693 
1E9E    31 DB                     XOR         BX,BX 
1EA0    31 C9                     XOR         CX,CX 
1EA2    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1EA5    9A 00 00 00 00            CALL        strtol_ 
1EAA    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1EAD    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1EB0    89 87 92 08               MOV         word ptr 0x892[BX],AX 
1EB4    89 97 94 08               MOV         word ptr 0x894[BX],DX 
1EB8    8B 97 92 08               MOV         DX,word ptr 0x892[BX] 
1EBC    8B 87 94 08               MOV         AX,word ptr 0x894[BX] 
1EC0    89 97 96 08               MOV         word ptr 0x896[BX],DX 
1EC4    89 87 98 08               MOV         word ptr 0x898[BX],AX 
1EC8                          L$328:
1EC8    E9 CB 00                  JMP         L$340 
1ECB                          L$329:
1ECB    BB 98 02                  MOV         BX,offset L$436 
1ECE    B9 00 00                  MOV         CX,HTTP_DATA2 
1ED1    89 F0                     MOV         AX,SI 
1ED3    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1ED6    9A 00 00 00 00            CALL        stricmp_ 
1EDB    85 C0                     TEST        AX,AX 
1EDD    75 0D                     JNE         L$330 
1EDF    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1EE2    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1EE5    C6 87 A8 08 01            MOV         byte ptr 0x8a8[BX],0x01 
1EEA    EB DC                     JMP         L$328 
1EEC                          L$330:
1EEC    B8 0D 00                  MOV         AX,0x000d 
1EEF    50                        PUSH        AX 
1EF0    BB B3 02                  MOV         BX,offset L$437 
1EF3    B9 00 00                  MOV         CX,HTTP_DATA2 
1EF6    89 F0                     MOV         AX,SI 
1EF8    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1EFB    9A 00 00 00 00            CALL        strnicmp_ 
1F00    85 C0                     TEST        AX,AX 
1F02    75 1D                     JNE         L$331 
1F04    B8 20 00                  MOV         AX,0x0020 
1F07    50                        PUSH        AX 
1F08    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1F0B    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1F0E    81 C3 92 06               ADD         BX,0x0692 
1F12    89 CA                     MOV         DX,CX 
1F14    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1F17    05 5F 06                  ADD         AX,0x065f 
1F1A    9A 00 00 00 00            CALL        strncpy_ 
1F1F    EB A7                     JMP         L$328 
1F21                          L$331:
1F21    B8 0B 00                  MOV         AX,0x000b 
1F24    50                        PUSH        AX 
1F25    BB C1 02                  MOV         BX,offset L$438 
1F28    B9 00 00                  MOV         CX,HTTP_DATA2 
1F2B    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1F2E    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1F31    05 84 06                  ADD         AX,0x0684 
1F34    9A 00 00 00 00            CALL        strnicmp_ 
1F39    85 C0                     TEST        AX,AX 
1F3B    75 59                     JNE         L$340 
1F3D    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1F40    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1F43    81 C3 8F 06               ADD         BX,0x068f 
1F47    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1F4A    89 CA                     MOV         DX,CX 
1F4C    0E                        PUSH        CS 
1F4D    E8 00 00                  CALL        void far HTTPRequest::StoreCookie( char const far * ) 
1F50    EB 44                     JMP         L$340 
1F52                          L$332:
1F52    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
1F55    3C 10                     CMP         AL,0x10 
1F57    72 1E                     JB          L$336 
1F59    77 03                     JA          L$333 
1F5B    E9 5B F0                  JMP         L$145 
1F5E                          L$333:
1F5E    8D B7 84 06               LEA         SI,0x684[BX] 
1F62    3C 14                     CMP         AL,0x14 
1F64    75 03                     JNE         L$334 
1F66    E9 25 F4                  JMP         L$187 
1F69                          L$334:
1F69    3C 13                     CMP         AL,0x13 
1F6B    75 03                     JNE         L$335 
1F6D    E9 66 F3                  JMP         L$177 
1F70                          L$335:
1F70    3C 11                     CMP         AL,0x11 
1F72    75 22                     JNE         L$340 
1F74    E9 AF F0                  JMP         L$151 
1F77                          L$336:
1F77    3C 0F                     CMP         AL,0x0f 
1F79    75 03                     JNE         L$337 
1F7B    E9 B2 EF                  JMP         L$141 
1F7E                          L$337:
1F7E    3C 0D                     CMP         AL,0x0d 
1F80    75 03                     JNE         L$338 
1F82    E9 7A EF                  JMP         L$140 
1F85                          L$338:
1F85    3C 0C                     CMP         AL,0x0c 
1F87    75 0D                     JNE         L$340 
1F89    E9 18 EF                  JMP         L$131 
1F8C                          L$339:
1F8C    8A 07                     MOV         AL,byte ptr [BX] 
1F8E    3C 02                     CMP         AL,0x02 
1F90    74 04                     JE          L$340 
1F92    3C 01                     CMP         AL,0x01 
1F94    74 BC                     JE          L$332 
1F96                          L$340:
1F96    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1F99    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1F9C    80 7F 01 16               CMP         byte ptr 0x1[BX],0x16 
1FA0    75 12                     JNE         L$341 
1FA2    89 D8                     MOV         AX,BX 
1FA4    8C DA                     MOV         DX,DS 
1FA6    0E                        PUSH        CS 
1FA7    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
1FAA    84 C0                     TEST        AL,AL 
1FAC    74 06                     JE          L$341 
1FAE    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1FB1    E9 6E F4                  JMP         L$194 
1FB4                          L$341:
1FB4    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1FB7    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1FBA    80 7F 01 17               CMP         byte ptr 0x1[BX],0x17 
1FBE    75 40                     JNE         L$344 
1FC0                          L$342:
1FC0    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1FC3    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1FC6    0E                        PUSH        CS 
1FC7    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
1FCA    84 C0                     TEST        AL,AL 
1FCC    74 32                     JE          L$344 
1FCE    B8 10 00                  MOV         AX,0x0010 
1FD1    50                        PUSH        AX 
1FD2    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1FD5    05 84 06                  ADD         AX,0x0684 
1FD8    31 DB                     XOR         BX,BX 
1FDA    31 C9                     XOR         CX,CX 
1FDC    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1FDF    9A 00 00 00 00            CALL        strtol_ 
1FE4    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1FE7    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1FEA    89 87 A4 08               MOV         word ptr 0x8a4[BX],AX 
1FEE    89 97 A6 08               MOV         word ptr 0x8a6[BX],DX 
1FF2    89 D0                     MOV         AX,DX 
1FF4    0B 87 A4 08               OR          AX,word ptr 0x8a4[BX] 
1FF8    74 03                     JE          L$343 
1FFA    E9 2C F4                  JMP         L$195 
1FFD                          L$343:
1FFD    C6 07 03                  MOV         byte ptr [BX],0x03 
2000                          L$344:
2000    8D A6 CC 04               LEA         SP,0x4cc[BP] 
2004    E9 71 E3                  JMP         L$27 

Routine Size: 4585 bytes,    Routine Base: HTTP_TEXT + 0E1E

2007                          bool far HTTPRequest::ReadLine():
2007    53                        PUSH        BX 
2008    51                        PUSH        CX 
2009    56                        PUSH        SI 
200A    57                        PUSH        DI 
200B    55                        PUSH        BP 
200C    89 E5                     MOV         BP,SP 
200E    83 EC 08                  SUB         SP,0x0008 
2011    89 C6                     MOV         SI,AX 
2013    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2016    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
201A    8E DA                     MOV         DS,DX 
201C    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
2020    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
2024    85 C0                     TEST        AX,AX 
2026    75 04                     JNE         L$345 
2028    85 D2                     TEST        DX,DX 
202A    74 53                     JE          L$348 
202C                          L$345:
202C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
202F    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
2033    8B 05                     MOV         AX,word ptr [DI] 
2035    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2038    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
203B    89 46 FA                  MOV         word ptr -0x6[BP],AX 
203E    B8 01 00                  MOV         AX,0x0001 
2041    50                        PUSH        AX 
2042    8D 9C 84 06               LEA         BX,0x684[SI] 
2046    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
2049    26 03 9C 84 08            ADD         BX,word ptr ES:0x884[SI] 
204E    8C C1                     MOV         CX,ES 
2050    89 F8                     MOV         AX,DI 
2052    8C DA                     MOV         DX,DS 
2054    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
2057    FF 5D 04                  CALL        dword ptr 0x4[DI] 
205A    85 C0                     TEST        AX,AX 
205C    75 26                     JNE         L$349 
205E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2061    C5 9C 58 04               LDS         BX,dword ptr 0x458[SI] 
2065    C4 3F                     LES         DI,dword ptr [BX] 
2067    89 D8                     MOV         AX,BX 
2069    8C DA                     MOV         DX,DS 
206B    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
206F    84 C0                     TEST        AL,AL 
2071    74 0C                     JE          L$348 
2073                          L$346:
2073    BB 06 00                  MOV         BX,0x0006 
2076    89 F0                     MOV         AX,SI 
2078    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
207B                          L$347:
207B    0E                        PUSH        CS 
207C    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
207F                          L$348:
207F    30 C0                     XOR         AL,AL 
2081    E9 F2 E2                  JMP         L$26 
2084                          L$349:
2084    7D 12                     JGE         L$350 
2086    B8 00 00                  MOV         AX,HTTP_DATA2 
2089    50                        PUSH        AX 
208A    B8 CD 02                  MOV         AX,offset L$439 
208D    50                        PUSH        AX 
208E    9A 00 00 00 00            CALL        printf_ 
2093    83 C4 04                  ADD         SP,0x0004 
2096    EB DB                     JMP         L$346 
2098                          L$350:
2098    9A 00 00 00 00            CALL        clock_ 
209D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
20A0    89 84 8E 08               MOV         word ptr 0x88e[SI],AX 
20A4    89 94 90 08               MOV         word ptr 0x890[SI],DX 
20A8    89 F0                     MOV         AX,SI 
20AA    8C DA                     MOV         DX,DS 
20AC    0E                        PUSH        CS 
20AD    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
20B0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
20B3    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
20B7    3D 00 02                  CMP         AX,0x0200 
20BA    7C 0E                     JL          L$351 
20BC    C6 84 83 08 00            MOV         byte ptr 0x883[SI],0x00 
20C1    BB 06 00                  MOV         BX,0x0006 
20C4    89 F0                     MOV         AX,SI 
20C6    8C DA                     MOV         DX,DS 
20C8    EB B1                     JMP         L$347 
20CA                          L$351:
20CA    89 C3                     MOV         BX,AX 
20CC    01 F3                     ADD         BX,SI 
20CE    8A 87 84 06               MOV         AL,byte ptr 0x684[BX] 
20D2    3C 0A                     CMP         AL,0x0a 
20D4    75 2C                     JNE         L$354 
20D6    C6 87 84 06 00            MOV         byte ptr 0x684[BX],0x00 
20DB    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
20DF    3D 01 00                  CMP         AX,0x0001 
20E2    7C 10                     JL          L$352 
20E4    89 F3                     MOV         BX,SI 
20E6    01 C3                     ADD         BX,AX 
20E8    80 BF 83 06 0D            CMP         byte ptr 0x683[BX],0x0d 
20ED    75 05                     JNE         L$352 
20EF    C6 87 83 06 00            MOV         byte ptr 0x683[BX],0x00 
20F4                          L$352:
20F4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
20F7                          L$353:
20F7    C7 84 84 08 00 00         MOV         word ptr 0x884[SI],0x0000 
20FD    B0 01                     MOV         AL,0x01 
20FF    E9 74 E2                  JMP         L$26 
2102                          L$354:
2102    84 C0                     TEST        AL,AL 
2104    74 F1                     JE          L$353 
2106    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
210A    74 0B                     JE          L$356 
210C    81 BC 84 08 FF 01         CMP         word ptr 0x884[SI],0x01ff 
2112    7C 03                     JL          L$356 
2114                          L$355:
2114    E9 15 FF                  JMP         L$345 
2117                          L$356:
2117    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
211A    FF 84 84 08               INC         word ptr 0x884[SI] 
211E    EB F4                     JMP         L$355 
2120                          L$357:
2120    66 21                                           DW	offset L$359
2122    6C 21                                           DW	offset L$360
2124    72 21                                           DW	offset L$361
2126    78 21                                           DW	offset L$362
2128    7E 21                                           DW	offset L$363
212A    84 21                                           DW	offset L$364
212C    8A 21                                           DW	offset L$365
212E    90 21                                           DW	offset L$366
2130    96 21                                           DW	offset L$367
2132    A2 21                                           DW	offset L$369
2134    9C 21                                           DW	offset L$368
2136                          L$358:
2136    BC 21                                           DW	offset L$371
2138    BC 21                                           DW	offset L$371
213A    1A 22                                           DW	offset L$388
213C    C5 21                                           DW	offset L$374
213E    CC 21                                           DW	offset L$376
2140    CC 21                                           DW	offset L$376
2142    CC 21                                           DW	offset L$376
2144    D1 21                                           DW	offset L$377
2146    D1 21                                           DW	offset L$377
2148    D8 21                                           DW	offset L$379

Routine Size: 323 bytes,    Routine Base: HTTP_TEXT + 2007

214A                          char const far * far HTTPRequest::GetStatusString():
214A    53                        PUSH        BX 
214B    89 C3                     MOV         BX,AX 
214D    8E DA                     MOV         DS,DX 
214F    8A 07                     MOV         AL,byte ptr [BX] 
2151    3C 02                     CMP         AL,0x02 
2153    72 6C                     JB          L$372 
2155    76 6C                     JBE         L$373 
2157    3C 05                     CMP         AL,0x05 
2159    74 6F                     JE          L$375 
215B    3C 04                     CMP         AL,0x04 
215D    74 49                     JE          L$370 
215F    3C 03                     CMP         AL,0x03 
2161    74 73                     JE          L$378 
2163    E9 B4 00                  JMP         L$388 
2166                          L$359:
2166    B8 DC 02                  MOV         AX,offset L$440 
2169    E9 B1 00                  JMP         L$389 
216C                          L$360:
216C    B8 E9 02                  MOV         AX,offset L$441 
216F    E9 AB 00                  JMP         L$389 
2172                          L$361:
2172    B8 FA 02                  MOV         AX,offset L$442 
2175    E9 A5 00                  JMP         L$389 
2178                          L$362:
2178    B8 10 03                  MOV         AX,offset L$443 
217B    E9 9F 00                  JMP         L$389 
217E                          L$363:
217E    B8 28 03                  MOV         AX,offset L$444 
2181    E9 99 00                  JMP         L$389 
2184                          L$364:
2184    B8 42 03                  MOV         AX,offset L$445 
2187    E9 93 00                  JMP         L$389 
218A                          L$365:
218A    B8 5F 03                  MOV         AX,offset L$446 
218D    E9 8D 00                  JMP         L$389 
2190                          L$366:
2190    B8 78 03                  MOV         AX,offset L$447 
2193    E9 87 00                  JMP         L$389 
2196                          L$367:
2196    B8 94 03                  MOV         AX,offset L$448 
2199    E9 81 00                  JMP         L$389 
219C                          L$368:
219C    B8 AA 03                  MOV         AX,offset L$449 
219F    E9 7B 00                  JMP         L$389 
21A2                          L$369:
21A2    B8 C4 03                  MOV         AX,offset L$450 
21A5    E9 75 00                  JMP         L$389 
21A8                          L$370:
21A8    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
21AB    FE C8                     DEC         AL 
21AD    3C 0A                     CMP         AL,0x0a 
21AF    77 5F                     JA          L$386 
21B1    30 E4                     XOR         AH,AH 
21B3    89 C3                     MOV         BX,AX 
21B5    D1 E3                     SHL         BX,0x01 
21B7    2E FF A7 20 21            JMP         word ptr CS:L$357[BX] 
21BC                          L$371:
21BC    B8 D9 03                  MOV         AX,offset L$451 
21BF    EB 5C                     JMP         L$389 
21C1                          L$372:
21C1    EB 4F                     JMP         L$387 
21C3                          L$373:
21C3    EB 31                     JMP         L$382 
21C5                          L$374:
21C5    B8 F5 03                  MOV         AX,offset L$452 
21C8    EB 53                     JMP         L$389 
21CA                          L$375:
21CA    EB 3F                     JMP         L$385 
21CC                          L$376:
21CC    B8 0A 04                  MOV         AX,offset L$453 
21CF    EB 4C                     JMP         L$389 
21D1                          L$377:
21D1    B8 1A 04                  MOV         AX,offset L$454 
21D4    EB 47                     JMP         L$389 
21D6                          L$378:
21D6    EB 2E                     JMP         L$384 
21D8                          L$379:
21D8    B8 2C 04                  MOV         AX,offset L$455 
21DB    EB 40                     JMP         L$389 
21DD                          L$380:
21DD    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
21E0    2C 0C                     SUB         AL,0x0c 
21E2    3C 09                     CMP         AL,0x09 
21E4    77 34                     JA          L$388 
21E6    30 E4                     XOR         AH,AH 
21E8    89 C3                     MOV         BX,AX 
21EA    D1 E3                     SHL         BX,0x01 
21EC    2E FF A7 36 21            JMP         word ptr CS:L$358[BX] 
21F1                          L$381:
21F1    B8 3E 04                  MOV         AX,offset L$456 
21F4    EB 27                     JMP         L$389 
21F6                          L$382:
21F6    80 7F 01 15               CMP         byte ptr 0x1[BX],0x15 
21FA    75 05                     JNE         L$383 
21FC    B8 46 04                  MOV         AX,offset L$457 
21FF    EB 1C                     JMP         L$389 
2201                          L$383:
2201    B8 58 04                  MOV         AX,offset L$458 
2204    EB 17                     JMP         L$389 
2206                          L$384:
2206    B8 65 04                  MOV         AX,offset L$459 
2209    EB 12                     JMP         L$389 
220B                          L$385:
220B    B8 6E 04                  MOV         AX,offset L$460 
220E    EB 0D                     JMP         L$389 
2210                          L$386:
2210    EB 08                     JMP         L$388 
2212                          L$387:
2212    3C 01                     CMP         AL,0x01 
2214    74 C7                     JE          L$380 
2216    84 C0                     TEST        AL,AL 
2218    74 D7                     JE          L$381 
221A                          L$388:
221A    B8 80 04                  MOV         AX,offset L$461 
221D                          L$389:
221D    BA 00 00                  MOV         DX,HTTP_DATA2 
2220    5B                        POP         BX 
2221    CB                        RETF        

Routine Size: 216 bytes,    Routine Base: HTTP_TEXT + 214A

No disassembly errors

List of external references

SYMBOL
-------
__U4M			050C 
AppConfig far App::config
			0539 085F 10BB 
atoi_			0B70 
bool far CookiePathMatches( char const far *, char const far * )
			0963 
bool far CookieTokenFits( char const far *, char const far *, int )
			05F5 060C 06A3 
bool far HTTPRequest::AppendMatchingCookies( char far *, int )
			10B0 
bool far HTTPRequest::IsRedirectResponse() const
			1452 
bool far HTTPRequest::ReadLine()
			12DC 1394 1FA8 1FC8 
bool far HTTPRequest::SendPendingWrites()
			0E70 
bool far HTTPRequest::SendRequestContent()
			0E88 
bool far IsRecentHTTPActivity( long unsigned )
			0467 04AC 
bool far ParseHTTPStatusCode( char const far *, int far & )
			1360 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			16AE 1895 1A90 1DAD 
char const far * far HeaderValue( char const far * )
			145E 
char const far * far SkipHeaderSpace( char const far * )
			0031 057F 064C 
char far HTTPRequest::void far Update()::.1a::cookieHeader[]
			10A4 10C7 10D2 1107 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			1512 151A 
clock_			015E 0324 041C 09E5 0C58 0E42 2099 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			1520 155F 1569 1589 15AE 15C4 15F2 1603 1623 164D 168B 1736 1746 1750 176D 1795 17AB 17D9 17EA 180A 1834 1872 190B 1918 1931 193D 194B 196B 1990 19A6 19D4 19E5 1A05 1A2F 1A6D 1C0B 1C51 1C61 1C6B 1C88 1CAD 1CC3 1CF1 1D02 1D22 1D4C 1D8A 1E13 
getenv_			0A65 
int far nextCookieSlot	07C8 07D0 07DB 
isdigit_		011A 
memmove_		170D 18F4 1AEF 1E0B 
NetworkDriver far * far Platform::network
			0DD2 0EA7 0F02 0F33 
printf_			208F 
StoredCookie far httpCookies[]
			0716 0723 07B8 07E9 092F 
strcat_			08DF 08EF 08FF 0910 
strchr_			001D 058F 0A8C 0B5E 1548 191D 1B00 1B18 1B3F 1BE8 
strcmp_			14BF 
strcpy_			0A1F 13B8 14D8 14F3 1564 15A1 1642 166C 173B 174B 1785 1829 1853 1910 1946 1983 1A24 1A4E 1C56 1C66 1CA0 1D41 1D6B 1E21 
stricmp_		0733 094B 1ED7 
strlen_			00A6 03CA 0747 0771 096F 097C 098A 123D 16FB 18E2 1936 1ADD 1B9F 1DF9 
strncmp_		00C0 075D 12F2 130A 
strncpy_		080C 0AAC 0AD6 0B04 0B1E 1E38 1F1B 
strnicmp_		0663 0787 0A53 0BAE 143F 1481 149C 1E8C 1EFC 1F35 
strrchr_		1B7E 
strstr_			0B38 1530 158E 15B3 15C9 1652 167D 1721 1772 179A 17B0 1839 1864 1970 1995 19AB 1A34 1A5F 1B5E 1BD5 1C8D 1CB2 1CC8 1D51 1D7C 
strtol_			1EA6 1FE0 
void far App::LogNetworkStats( char const far *, ... )
			0562 089F 10FE 1143 
void far CopyCookieToken( char far *, int, char const far *, char const far * )
			082A 0842 085B 
void far HTTPRequest::HandleClosedContentSocket()
			0D19 
void far HTTPRequest::LogCookieRejected( char const far *, char const far * )
			05BD 
void far HTTPRequest::MarkError( HTTPRequest::InternalStatus )
			0276 035D 043D 0BC8 0C4D 0D79 0EFA 0F65 131D 207D 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			13FF 
void far HTTPRequest::Reset()
			0A41 
void far HTTPRequest::ResetTimeOutTimer()
			0B9A 0C6D 0EA0 0FB4 20AE 
void far HTTPRequest::Stop()
			0CD1 13E8 
void far HTTPRequest::StoreCookie( char const far * )
			1F4E 
void far HTTPRequest::WriteLine( char const far *, ... )
			1011 1046 1070 1085 109A 111A 118D 11CF 1223 1250 1273 
vsnprintf_		0255 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000792 bytes
0000                          char far HTTPRequest::void far Update()::.1a::cookieHeader[]:
0100                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:
0108                          StoredCookie far httpCookies[]:
0790                          int far nextCookieSlot:

BSS Size: 1938 bytes

Segment: HTTP_DATA1 PARA USE16 00000000 bytes

Segment: HTTP_DATA2 BYTE USE16 0000048E bytes
0000                          L$390:
0000    63 6F 6F 6B 69 65 2D 72 65 6A 65 63 74 20 72 65 cookie-reject re
0010    61 73 6F 6E 3D 25 73 20 68 6F 73 74 3D 22 25 2E ason=%s host="%.
0020    38 30 73 22 20 70 61 74 68 3D 22 25 2E 38 30 73 80s" path="%.80s
0030    22 20 68 65 61 64 65 72 3D 22 25 2E 31 32 30 73 " header="%.120s
0040    22 00                                           ".
0042                          L$391:
0042    6D 61 6C 66 6F 72 6D 65 64 00                   malformed.
004C                          L$392:
004C    74 6F 6F 2D 6C 61 72 67 65 00                   too-large.
0056                          L$393:
0056    2F 00                                           /.
0058                          L$394:
0058    70 61 74 68 3D 00                               path=.
005E                          L$395:
005E    70 61 74 68 2D 74 6F 6F 2D 6C 61 72 67 65 00    path-too-large.
006D                          L$396:
006D    63 6F 6F 6B 69 65 2D 73 74 6F 72 65 20 73 6C 6F cookie-store slo
007D    74 3D 25 64 20 72 65 70 6C 61 63 65 64 3D 25 64 t=%d replaced=%d
008D    20 68 6F 73 74 3D 22 25 2E 38 30 73 22 20 70 61  host="%.80s" pa
009D    74 68 3D 22 25 2E 2A 73 22 20 6E 61 6D 65 3D 22 th="%.*s" name="
00AD    25 2E 2A 73 22 20 76 61 6C 75 65 4C 65 6E 3D 25 %.*s" valueLen=%
00BD    64 00                                           d.
00BF                          L$397:
00BF    3B 20 00                                        ; .
00C2                          L$398:
00C2    3D 00                                           =.
00C4                          L$399:
00C4    68 74 74 70 3A 2F 2F 00                         http://.
00CC                          L$400:
00CC    48 54 54 50 5F 50 52 4F 58 59 00                HTTP_PROXY.
00D7                          L$401:
00D7    23 00                                           #.
00D9                          L$402:
00D9    68 74 74 70 73 3A 2F 2F 00                      https://.
00E2                          L$403:
00E2    50 4F 53 54 20 25 73 20 48 54 54 50 2F 31 2E 31 POST %s HTTP/1.1
00F2    00                                              .
00F3                          L$404:
00F3    47 45 54 20 25 73 20 48 54 54 50 2F 31 2E 31 00 GET %s HTTP/1.1.
0103                          L$405:
0103    55 73 65 72 2D 41 67 65 6E 74 3A 20 4D 69 63 72 User-Agent: Micr
0113    6F 57 65 62 20 32 2E 31 00                      oWeb 2.1.
011C                          L$406:
011C    48 6F 73 74 3A 20 25 73 3A 25 75 00             Host: %s:%u.
0128                          L$407:
0128    48 6F 73 74 3A 20 25 73 00                      Host: %s.
0131                          L$408:
0131    41 63 63 65 70 74 2D 45 6E 63 6F 64 69 6E 67 3A Accept-Encoding:
0141    20 69 64 65 6E 74 69 74 79 00                    identity.
014B                          L$409:
014B    63 6F 6F 6B 69 65 2D 73 65 6E 64 20 68 6F 73 74 cookie-send host
015B    3D 22 25 2E 38 30 73 22 20 70 61 74 68 3D 22 25 ="%.80s" path="%
016B    2E 38 30 73 22 20 74 72 75 6E 63 61 74 65 64 3D .80s" truncated=
017B    25 64 20 68 65 61 64 65 72 3D 22 25 2E 31 38 30 %d header="%.180
018B    73 22 00                                        s".
018E                          L$410:
018E    43 6F 6F 6B 69 65 3A 20 25 73 00                Cookie: %s.
0199                          L$411:
0199    63 6F 6F 6B 69 65 2D 73 65 6E 64 20 68 6F 73 74 cookie-send host
01A9    3D 22 25 2E 38 30 73 22 20 70 61 74 68 3D 22 25 ="%.80s" path="%
01B9    2E 38 30 73 22 20 74 72 75 6E 63 61 74 65 64 3D .80s" truncated=
01C9    31 20 68 65 61 64 65 72 3D 22 22 00             1 header="".
01D5                          L$412:
01D5    43 6F 6E 6E 65 63 74 69 6F 6E 3A 20 6B 65 65 70 Connection: keep
01E5    2D 61 6C 69 76 65 00                            -alive.
01EC                          L$413:
01EC    43 6F 6E 6E 65 63 74 69 6F 6E 3A 20 63 6C 6F 73 Connection: clos
01FC    65 00                                           e.
01FE                          L$414:
01FE    25 73 00                                        %s.
0201                          L$415:
0201    43 6F 6E 74 65 6E 74 2D 54 79 70 65 3A 20 25 73 Content-Type: %s
0211    00                                              .
0212                          L$416:
0212    43 6F 6E 74 65 6E 74 2D 4C 65 6E 67 74 68 3A 20 Content-Length: 
0222    25 64 00                                        %d.
0225                          L$417:
0225    00                                              .
0226                          L$418:
0226    00                                              .
0227                          L$419:
0227    48 54 54 50 2F 31 2E 30 00                      HTTP/1.0.
0230                          L$420:
0230    48 54 54 50 2F 31 2E 31 00                      HTTP/1.1.
0239                          L$421:
0239    4C 6F 63 61 74 69 6F 6E 3A 00                   Location:.
0243                          L$422:
0243    68 74 74 70 73 3A 2F 2F 00                      https://.
024C                          L$423:
024C    68 74 74 70 3A 2F 2F 00                         http://.
0254                          L$424:
0254    3A 2F 2F 00                                     ://.
0258                          L$425:
0258    2F 2E 2F 00                                     /./.
025C                          L$426:
025C    2F 2E 2E 2F 00                                  /../.
0261                          L$427:
0261    3A 2F 2F 00                                     ://.
0265                          L$428:
0265    2F 2E 2E 2F 00                                  /../.
026A                          L$429:
026A    2F 2E 2E 2F 00                                  /../.
026F                          L$430:
026F    2F 2F 00                                        //.
0272                          L$431:
0272    68 74 74 70 3A 00                               http:.
0278                          L$432:
0278    3A 2F 2F 00                                     ://.
027C                          L$433:
027C    3A 2F 2F 00                                     ://.
0280                          L$434:
0280    68 74 74 70 3A 2F 2F 00                         http://.
0288                          L$435:
0288    43 6F 6E 74 65 6E 74 2D 4C 65 6E 67 74 68 3A 00 Content-Length:.
0298                          L$436:
0298    54 72 61 6E 73 66 65 72 2D 45 6E 63 6F 64 69 6E Transfer-Encodin
02A8    67 3A 20 63 68 75 6E 6B 65 64 00                g: chunked.
02B3                          L$437:
02B3    43 6F 6E 74 65 6E 74 2D 54 79 70 65 3A 00       Content-Type:.
02C1                          L$438:
02C1    53 65 74 2D 43 6F 6F 6B 69 65 3A 00             Set-Cookie:.
02CD                          L$439:
02CD    52 65 63 65 69 76 65 20 65 72 72 6F 72 0A 00    Receive error..
02DC                          L$440:
02DC    49 6E 76 61 6C 69 64 20 70 6F 72 74 00          Invalid port.
02E9                          L$441:
02E9    49 6E 76 61 6C 69 64 20 70 72 6F 74 6F 63 6F 6C Invalid protocol
02F9    00                                              .
02FA                          L$442:
02FA    53 6F 63 6B 65 74 20 63 72 65 61 74 69 6F 6E 20 Socket creation 
030A    65 72 72 6F 72 00                               error.
0310                          L$443:
0310    53 6F 63 6B 65 74 20 63 6F 6E 6E 65 63 74 69 6F Socket connectio
0320    6E 20 65 72 72 6F 72 00                         n error.
0328                          L$444:
0328    45 72 72 6F 72 20 73 65 6E 64 69 6E 67 20 48 54 Error sending HT
0338    54 50 20 68 65 61 64 65 72 00                   TP header.
0342                          L$445:
0342    45 72 72 6F 72 20 72 65 63 65 69 76 69 6E 67 20 Error receiving 
0352    48 54 54 50 20 63 6F 6E 74 65 6E 74 00          HTTP content.
035F                          L$446:
035F    55 6E 73 75 70 70 6F 72 74 65 64 20 48 54 54 50 Unsupported HTTP
036F    20 76 65 72 73 69 6F 6E 00                       version.
0378                          L$447:
0378    4D 61 6C 66 6F 72 6D 65 64 20 48 54 54 50 20 76 Malformed HTTP v
0388    65 72 73 69 6F 6E 20 6C 69 6E 65 00             ersion line.
0394                          L$448:
0394    45 72 72 6F 72 20 77 72 69 74 69 6E 67 20 68 65 Error writing he
03A4    61 64 65 72 73 00                               aders.
03AA                          L$449:
03AA    45 72 72 6F 72 20 72 65 73 6F 6C 76 69 6E 67 20 Error resolving 
03BA    68 6F 73 74 20 6E 61 6D 65 00                   host name.
03C4                          L$450:
03C4    43 6F 6E 6E 65 63 74 69 6F 6E 20 74 69 6D 65 64 Connection timed
03D4    20 6F 75 74 00                                   out.
03D9                          L$451:
03D9    52 65 73 6F 6C 76 69 6E 67 20 68 6F 73 74 20 6E Resolving host n
03E9    61 6D 65 20 76 69 61 20 44 4E 53 00             ame via DNS.
03F5                          L$452:
03F5    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
0405    72 76 65 72 00                                  rver.
040A                          L$453:
040A    53 65 6E 64 69 6E 67 20 68 65 61 64 65 72 73 00 Sending headers.
041A                          L$454:
041A    52 65 63 65 69 76 69 6E 67 20 68 65 61 64 65 72 Receiving header
042A    73 00                                           s.
042C                          L$455:
042C    52 65 63 65 69 76 69 6E 67 20 63 6F 6E 74 65 6E Receiving conten
043C    74 00                                           t.
043E                          L$456:
043E    53 74 6F 70 70 65 64 00                         Stopped.
0446                          L$457:
0446    52 65 63 65 69 76 69 6E 67 20 63 6F 6E 74 65 6E Receiving conten
0456    74 00                                           t.
0458                          L$458:
0458    44 6F 77 6E 6C 6F 61 64 69 6E 67 3F 00          Downloading?.
0465                          L$459:
0465    46 69 6E 69 73 68 65 64 00                      Finished.
046E                          L$460:
046E    55 6E 73 75 70 70 6F 72 74 65 64 20 48 54 54 50 Unsupported HTTP
047E    53 00                                           S.
0480                          L$461:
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
0012    75 04                     JNE         L$462 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$463 
0018                          L$462:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$464 
0026                          L$463:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$464:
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
0012    75 04                     JNE         L$465 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$466 
0018                          L$465:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$467 
0026                          L$466:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$467:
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
			HTTP_TEXT		000008AC
bool far HTTPRequest::IsReceiving() const
			HTTP_TEXT		0000049B
bool far HTTPRequest::IsRedirectResponse() const
			HTTP_TEXT		000009B2
bool far HTTPRequest::IsSending() const
			HTTP_TEXT		00000456
bool far HTTPRequest::ReadLine()
			HTTP_TEXT		00002007
bool far HTTPRequest::SendPendingWrites()
			HTTP_TEXT		000002C6
bool far HTTPRequest::SendRequestContent()
			HTTP_TEXT		00000386
char const far * far HTTPRequest::GetStatusString()
			HTTP_TEXT		0000214A
far HTTPRequest::HTTPRequest()
			HTTP_TEXT		00000177
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			HTTP_TEXT		00000BD3
void far HTTPRequest::HandleClosedContentSocket()
			HTTP_TEXT		00000D4E
void far HTTPRequest::LogCookieRejected( char const far *, char const far * )
			HTTP_TEXT		00000530
void far HTTPRequest::MarkError( HTTPRequest::InternalStatus )
			HTTP_TEXT		00000E11
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			HTTP_TEXT		00000A02
void far HTTPRequest::RefreshReceiveWindow()
			HTTP_TEXT		00000D20
void far HTTPRequest::Reset()
			HTTP_TEXT		000001BE
void far HTTPRequest::ResetTimeOutTimer()
			HTTP_TEXT		000009DC
void far HTTPRequest::SetRejectHTTPSRedirects( bool )
			HTTP_TEXT		0000051B
void far HTTPRequest::SetResponseTimeoutSeconds( int )
			HTTP_TEXT		000004EA
void far HTTPRequest::Stop()
			HTTP_TEXT		00000DA0
void far HTTPRequest::StoreCookie( char const far * )
			HTTP_TEXT		0000056E
void far HTTPRequest::Update()
			HTTP_TEXT		00000E1E
void far HTTPRequest::WriteLine( char const far *, ... )
			HTTP_TEXT		00000219
