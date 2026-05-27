Module: F:\DOS\MICROWEB\dev\src\HTTP.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: HTTP_TEXT BYTE USE16 00002225 bytes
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
089B    B8 6D 00                  MOV         AX,offset L$396 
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
08D4    BB BF 00                  MOV         BX,offset L$397 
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
08F5    BB C2 00                  MOV         BX,offset L$398 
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
0A4A    BB C4 00                  MOV         BX,offset L$399 
0A4D    B9 00 00                  MOV         CX,HTTP_DATA2 
0A50    89 F8                     MOV         AX,DI 
0A52    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0A55    9A 00 00 00 00            CALL        strnicmp_ 
0A5A    85 C0                     TEST        AX,AX 
0A5C    75 65                     JNE         L$89 
0A5E    8D 4C 09                  LEA         CX,0x9[SI] 
0A61    B8 CC 00                  MOV         AX,offset L$400 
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
0B31    BB D7 00                  MOV         BX,offset L$401 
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
0BA5    BB D9 00                  MOV         BX,offset L$402 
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

0D23                          void far HTTPRequest::RefreshReceiveWindow():
0D23    53                        PUSH        BX 
0D24    56                        PUSH        SI 
0D25    89 C3                     MOV         BX,AX 
0D27    8E DA                     MOV         DS,DX 
0D29    80 3F 02                  CMP         byte ptr [BX],0x02 
0D2C    75 20                     JNE         L$120 
0D2E    8B 87 58 04               MOV         AX,word ptr 0x458[BX] 
0D32    8B 97 5A 04               MOV         DX,word ptr 0x45a[BX] 
0D36    85 D2                     TEST        DX,DX 
0D38    75 04                     JNE         L$119 
0D3A    85 C0                     TEST        AX,AX 
0D3C    74 10                     JE          L$120 
0D3E                          L$119:
0D3E    80 7F 01 15               CMP         byte ptr 0x1[BX],0x15 
0D42    75 0A                     JNE         L$120 
0D44    89 C6                     MOV         SI,AX 
0D46    8E DA                     MOV         DS,DX 
0D48    C4 1C                     LES         BX,dword ptr [SI] 
0D4A    26 FF 5F 18               CALL        dword ptr ES:0x18[BX] 
0D4E                          L$120:
0D4E    5E                        POP         SI 
0D4F    5B                        POP         BX 
0D50    CB                        RETF        

Routine Size: 46 bytes,    Routine Base: HTTP_TEXT + 0D23

0D51                          void far HTTPRequest::HandleClosedContentSocket():
0D51    53                        PUSH        BX 
0D52    51                        PUSH        CX 
0D53    56                        PUSH        SI 
0D54    57                        PUSH        DI 
0D55    89 C6                     MOV         SI,AX 
0D57    89 D1                     MOV         CX,DX 
0D59    8E DA                     MOV         DS,DX 
0D5B    80 BC A8 08 00            CMP         byte ptr 0x8a8[SI],0x00 
0D60    75 11                     JNE         L$121 
0D62    8B 84 94 08               MOV         AX,word ptr 0x894[SI] 
0D66    85 C0                     TEST        AX,AX 
0D68    7F 09                     JG          L$121 
0D6A    75 15                     JNE         L$122 
0D6C    83 BC 92 08 00            CMP         word ptr 0x892[SI],0x0000 
0D71    76 0E                     JBE         L$122 
0D73                          L$121:
0D73    BB 06 00                  MOV         BX,0x0006 
0D76    89 F0                     MOV         AX,SI 
0D78    89 CA                     MOV         DX,CX 
0D7A    0E                        PUSH        CS 
0D7B    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0D7E    E9 F8 F5                  JMP         L$28 
0D81                          L$122:
0D81    8B 84 58 04               MOV         AX,word ptr 0x458[SI] 
0D85    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0D89    85 D2                     TEST        DX,DX 
0D8B    75 04                     JNE         L$123 
0D8D    85 C0                     TEST        AX,AX 
0D8F    74 0A                     JE          L$124 
0D91                          L$123:
0D91    89 C3                     MOV         BX,AX 
0D93    8E DA                     MOV         DS,DX 
0D95    C4 3F                     LES         DI,dword ptr [BX] 
0D97    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0D9B                          L$124:
0D9B    8E D9                     MOV         DS,CX 
0D9D    C6 04 03                  MOV         byte ptr [SI],0x03 
0DA0    E9 D6 F5                  JMP         L$28 

Routine Size: 82 bytes,    Routine Base: HTTP_TEXT + 0D51

0DA3                          void far HTTPRequest::Stop():
0DA3    53                        PUSH        BX 
0DA4    51                        PUSH        CX 
0DA5    56                        PUSH        SI 
0DA6    57                        PUSH        DI 
0DA7    55                        PUSH        BP 
0DA8    89 E5                     MOV         BP,SP 
0DAA    83 EC 06                  SUB         SP,0x0006 
0DAD    89 C6                     MOV         SI,AX 
0DAF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0DB2    8E DA                     MOV         DS,DX 
0DB4    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0DB8    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0DBC    85 C0                     TEST        AX,AX 
0DBE    75 04                     JNE         L$125 
0DC0    85 D2                     TEST        DX,DX 
0DC2    74 47                     JE          L$126 
0DC4                          L$125:
0DC4    89 D3                     MOV         BX,DX 
0DC6    8E D8                     MOV         DS,AX 
0DC8    C4 3F                     LES         DI,dword ptr [BX] 
0DCA    89 D0                     MOV         AX,DX 
0DCC    8C DA                     MOV         DX,DS 
0DCE    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0DD2    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
0DD7    8B 05                     MOV         AX,word ptr [DI] 
0DD9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0DDC    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0DDF    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0DE2    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0DE5    26 8B 9C 58 04            MOV         BX,word ptr ES:0x458[SI] 
0DEA    26 8B 8C 5A 04            MOV         CX,word ptr ES:0x45a[SI] 
0DEF    89 F8                     MOV         AX,DI 
0DF1    8C DA                     MOV         DX,DS 
0DF3    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0DF6    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0DF9    FF 5D 20                  CALL        dword ptr 0x20[DI] 
0DFC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DFF    C7 84 58 04 00 00         MOV         word ptr 0x458[SI],0x0000 
0E05    C7 84 5A 04 00 00         MOV         word ptr 0x45a[SI],0x0000 
0E0B                          L$126:
0E0B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E0E    C6 04 00                  MOV         byte ptr [SI],0x00 
0E11    E9 62 F5                  JMP         L$26 

Routine Size: 113 bytes,    Routine Base: HTTP_TEXT + 0DA3

0E14                          void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ):
0E14    56                        PUSH        SI 
0E15    89 C6                     MOV         SI,AX 
0E17    8E DA                     MOV         DS,DX 
0E19    C6 04 04                  MOV         byte ptr [SI],0x04 
0E1C    88 5C 01                  MOV         byte ptr 0x1[SI],BL 
0E1F    5E                        POP         SI 
0E20    CB                        RETF        

Routine Size: 13 bytes,    Routine Base: HTTP_TEXT + 0E14

0E21                          void far HTTPRequest::Update():
0E21    53                        PUSH        BX 
0E22    51                        PUSH        CX 
0E23    56                        PUSH        SI 
0E24    57                        PUSH        DI 
0E25    55                        PUSH        BP 
0E26    89 E5                     MOV         BP,SP 
0E28    81 EC 4E 04               SUB         SP,0x044e 
0E2C    50                        PUSH        AX 
0E2D    52                        PUSH        DX 
0E2E    81 ED CC 04               SUB         BP,0x04cc 
0E32    8E DA                     MOV         DS,DX 
0E34    89 C3                     MOV         BX,AX 
0E36    8A 07                     MOV         AL,byte ptr [BX] 
0E38    84 C0                     TEST        AL,AL 
0E3A    74 2C                     JE          L$129 
0E3C    3C 01                     CMP         AL,0x01 
0E3E    74 04                     JE          L$127 
0E40    3C 02                     CMP         AL,0x02 
0E42    75 27                     JNE         L$130 
0E44                          L$127:
0E44    9A 00 00 00 00            CALL        clock_ 
0E49    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0E4C    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0E4F    3B 97 AC 08               CMP         DX,word ptr 0x8ac[BX] 
0E53    77 08                     JA          L$128 
0E55    75 14                     JNE         L$130 
0E57    3B 87 AA 08               CMP         AX,word ptr 0x8aa[BX] 
0E5B    76 0E                     JBE         L$130 
0E5D                          L$128:
0E5D    BB 0A 00                  MOV         BX,0x000a 
0E60    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0E63    8C DA                     MOV         DX,DS 
0E65    E9 B6 04                  JMP         L$179 
0E68                          L$129:
0E68    E9 98 11                  JMP         L$344 
0E6B                          L$130:
0E6B    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0E6E    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
0E71    0E                        PUSH        CS 
0E72    E8 00 00                  CALL        bool far HTTPRequest::SendPendingWrites() 
0E75    84 C0                     TEST        AL,AL 
0E77    75 65                     JNE         L$132 
0E79    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0E7C    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0E7F    80 7F 01 12               CMP         byte ptr 0x1[BX],0x12 
0E83    75 6A                     JNE         L$136 
0E85    89 D8                     MOV         AX,BX 
0E87    8C DA                     MOV         DX,DS 
0E89    0E                        PUSH        CS 
0E8A    E8 00 00                  CALL        bool far HTTPRequest::SendRequestContent() 
0E8D    84 C0                     TEST        AL,AL 
0E8F    75 5B                     JNE         L$135 
0E91    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0E94    80 3F 04                  CMP         byte ptr [BX],0x04 
0E97    74 53                     JE          L$135 
0E99    C6 47 01 13               MOV         byte ptr 0x1[BX],0x13 
0E9D    89 D8                     MOV         AX,BX 
0E9F    8C DA                     MOV         DX,DS 
0EA1    0E                        PUSH        CS 
0EA2    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0EA5    EB 45                     JMP         L$135 
0EA7                          L$131:
0EA7    36 C5 36 00 00            LDS         SI,dword ptr SS:NetworkDriver far * far Platform::network 
0EAC    C4 3C                     LES         DI,dword ptr [SI] 
0EAE    B8 01 00                  MOV         AX,0x0001 
0EB1    50                        PUSH        AX 
0EB2    8B 5E 7A                  MOV         BX,word ptr 0x7a[BP] 
0EB5    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0EB8    05 52 04                  ADD         AX,0x0452 
0EBB    53                        PUSH        BX 
0EBC    50                        PUSH        AX 
0EBD    89 D9                     MOV         CX,BX 
0EBF    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0EC2    81 C3 02 02               ADD         BX,0x0202 
0EC6    89 F0                     MOV         AX,SI 
0EC8    8C DA                     MOV         DX,DS 
0ECA    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0ECE    89 C2                     MOV         DX,AX 
0ED0    85 C0                     TEST        AX,AX 
0ED2    7E 0C                     JLE         L$133 
0ED4    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0ED7    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0EDA    C6 47 01 0D               MOV         byte ptr 0x1[BX],0x0d 
0EDE                          L$132:
0EDE    EB 0C                     JMP         L$135 
0EE0                          L$133:
0EE0    75 10                     JNE         L$137 
0EE2                          L$134:
0EE2    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0EE5    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0EE8    C6 47 01 0F               MOV         byte ptr 0x1[BX],0x0f 
0EEC                          L$135:
0EEC    E9 14 11                  JMP         L$344 
0EEF                          L$136:
0EEF    E9 9D 10                  JMP         L$339 
0EF2                          L$137:
0EF2    BB 0B 00                  MOV         BX,0x000b 
0EF5                          L$138:
0EF5    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0EF8    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
0EFB                          L$139:
0EFB    0E                        PUSH        CS 
0EFC    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0EFF    E9 97 10                  JMP         L$340 
0F02                          L$140:
0F02    36 C5 36 00 00            LDS         SI,dword ptr SS:NetworkDriver far * far Platform::network 
0F07    C4 3C                     LES         DI,dword ptr [SI] 
0F09    31 C0                     XOR         AX,AX 
0F0B    50                        PUSH        AX 
0F0C    8B 5E 7A                  MOV         BX,word ptr 0x7a[BP] 
0F0F    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0F12    05 52 04                  ADD         AX,0x0452 
0F15    53                        PUSH        BX 
0F16    50                        PUSH        AX 
0F17    89 D9                     MOV         CX,BX 
0F19    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0F1C    81 C3 02 02               ADD         BX,0x0202 
0F20    89 F0                     MOV         AX,SI 
0F22    8C DA                     MOV         DX,DS 
0F24    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0F28    88 C4                     MOV         AH,AL 
0F2A    84 C0                     TEST        AL,AL 
0F2C    74 B4                     JE          L$134 
0F2E    7C C2                     JL          L$137 
0F30    E9 66 10                  JMP         L$340 
0F33                          L$141:
0F33    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
0F38    C4 37                     LES         SI,dword ptr [BX] 
0F3A    89 D8                     MOV         AX,BX 
0F3C    8C DA                     MOV         DX,DS 
0F3E    26 FF 5C 1C               CALL        dword ptr ES:0x1c[SI] 
0F42    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0F45    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0F48    89 87 58 04               MOV         word ptr 0x458[BX],AX 
0F4C    89 97 5A 04               MOV         word ptr 0x45a[BX],DX 
0F50    8B 8F 58 04               MOV         CX,word ptr 0x458[BX] 
0F54    31 DB                     XOR         BX,BX 
0F56    39 DA                     CMP         DX,BX 
0F58    75 10                     JNE         L$142 
0F5A    39 D9                     CMP         CX,BX 
0F5C    75 0C                     JNE         L$142 
0F5E    BB 03 00                  MOV         BX,0x0003 
0F61    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0F64    8C DA                     MOV         DX,DS 
0F66    0E                        PUSH        CS 
0F67    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0F6A                          L$142:
0F6A    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0F6D    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0F70    8B B4 58 04               MOV         SI,word ptr 0x458[SI] 
0F74    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0F77    8E 9F 5A 04               MOV         DS,word ptr 0x45a[BX] 
0F7B    8B 3C                     MOV         DI,word ptr [SI] 
0F7D    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0F80    89 86 AC 04               MOV         word ptr 0x4ac[BP],AX 
0F84    8E 46 7A                  MOV         ES,word ptr 0x7a[BP] 
0F87    26 FF B7 56 04            PUSH        word ptr ES:0x456[BX] 
0F8C    81 C3 52 04               ADD         BX,0x0452 
0F90    8C C1                     MOV         CX,ES 
0F92    89 F0                     MOV         AX,SI 
0F94    8C DA                     MOV         DX,DS 
0F96    8E 9E AC 04               MOV         DS,word ptr 0x4ac[BP] 
0F9A    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0F9D    85 C0                     TEST        AX,AX 
0F9F    74 06                     JE          L$143 
0FA1    BB 03 00                  MOV         BX,0x0003 
0FA4    E9 4E FF                  JMP         L$138 
0FA7                          L$143:
0FA7    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0FAA    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0FAD    C6 47 01 10               MOV         byte ptr 0x1[BX],0x10 
0FB1                          L$144:
0FB1    89 D8                     MOV         AX,BX 
0FB3    8C DA                     MOV         DX,DS 
0FB5    0E                        PUSH        CS 
0FB6    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0FB9    E9 DD 0F                  JMP         L$340 
0FBC                          L$145:
0FBC    8B 9F 58 04               MOV         BX,word ptr 0x458[BX] 
0FC0    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0FC3    8E 9C 5A 04               MOV         DS,word ptr 0x45a[SI] 
0FC7    C4 37                     LES         SI,dword ptr [BX] 
0FC9    89 D8                     MOV         AX,BX 
0FCB    8C DA                     MOV         DX,DS 
0FCD    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0FD1    84 C0                     TEST        AL,AL 
0FD3    74 0C                     JE          L$146 
0FD5    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0FD8    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0FDB    C6 47 01 11               MOV         byte ptr 0x1[BX],0x11 
0FDF    EB D0                     JMP         L$144 
0FE1                          L$146:
0FE1    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0FE4    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0FE7    8B 9F 58 04               MOV         BX,word ptr 0x458[BX] 
0FEB    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0FEE    8E 9C 5A 04               MOV         DS,word ptr 0x45a[SI] 
0FF2    C4 37                     LES         SI,dword ptr [BX] 
0FF4    89 D8                     MOV         AX,BX 
0FF6    8C DA                     MOV         DX,DS 
0FF8    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0FFC    84 C0                     TEST        AL,AL 
0FFE    74 26                     JE          L$150 
1000    BB 04 00                  MOV         BX,0x0004 
1003    E9 EF FE                  JMP         L$138 
1006                          L$147:
1006    1E                        PUSH        DS 
1007    52                        PUSH        DX 
1008    B8 00 00                  MOV         AX,HTTP_DATA2 
100B    50                        PUSH        AX 
100C    B8 E2 00                  MOV         AX,offset L$403 
100F                          L$148:
100F    50                        PUSH        AX 
1010    1E                        PUSH        DS 
1011    53                        PUSH        BX 
1012    0E                        PUSH        CS 
1013    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1016    83 C4 0C                  ADD         SP,0x000c 
1019    EB 1E                     JMP         L$152 
101B                          L$149:
101B    1E                        PUSH        DS 
101C    52                        PUSH        DX 
101D    B8 00 00                  MOV         AX,HTTP_DATA2 
1020    50                        PUSH        AX 
1021    B8 F3 00                  MOV         AX,offset L$404 
1024    EB E9                     JMP         L$148 
1026                          L$150:
1026    E9 70 0F                  JMP         L$340 
1029                          L$151:
1029    8A 87 AE 08               MOV         AL,byte ptr 0x8ae[BX] 
102D    8D 97 52 02               LEA         DX,0x252[BX] 
1031    3C 01                     CMP         AL,0x01 
1033    74 D1                     JE          L$147 
1035    84 C0                     TEST        AL,AL 
1037    74 E2                     JE          L$149 
1039                          L$152:
1039    B8 00 00                  MOV         AX,HTTP_DATA2 
103C    50                        PUSH        AX 
103D    B8 03 01                  MOV         AX,offset L$405 
1040    50                        PUSH        AX 
1041    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1044    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
1047    0E                        PUSH        CS 
1048    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
104B    83 C4 08                  ADD         SP,0x0008 
104E    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1051    05 02 02                  ADD         AX,0x0202 
1054    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1057    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
105A    83 BF 56 04 50            CMP         word ptr 0x456[BX],0x0050 
105F    74 19                     JE          L$153 
1061    FF B7 56 04               PUSH        word ptr 0x456[BX] 
1065    1E                        PUSH        DS 
1066    50                        PUSH        AX 
1067    B8 00 00                  MOV         AX,HTTP_DATA2 
106A    50                        PUSH        AX 
106B    B8 1C 01                  MOV         AX,offset L$406 
106E    50                        PUSH        AX 
106F    1E                        PUSH        DS 
1070    53                        PUSH        BX 
1071    0E                        PUSH        CS 
1072    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1075    83 C4 0E                  ADD         SP,0x000e 
1078    EB 13                     JMP         L$154 
107A                          L$153:
107A    1E                        PUSH        DS 
107B    50                        PUSH        AX 
107C    B8 00 00                  MOV         AX,HTTP_DATA2 
107F    50                        PUSH        AX 
1080    B8 28 01                  MOV         AX,offset L$407 
1083    50                        PUSH        AX 
1084    1E                        PUSH        DS 
1085    53                        PUSH        BX 
1086    0E                        PUSH        CS 
1087    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
108A    83 C4 0C                  ADD         SP,0x000c 
108D                          L$154:
108D    B8 00 00                  MOV         AX,HTTP_DATA2 
1090    50                        PUSH        AX 
1091    B8 31 01                  MOV         AX,offset L$408 
1094    50                        PUSH        AX 
1095    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1098    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
109B    0E                        PUSH        CS 
109C    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
109F    83 C4 08                  ADD         SP,0x0008 
10A2    B8 00 01                  MOV         AX,0x0100 
10A5    50                        PUSH        AX 
10A6    BB 00 00                  MOV         BX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
10A9    8C D1                     MOV         CX,SS 
10AB    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
10AE    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
10B1    0E                        PUSH        CS 
10B2    E8 00 00                  CALL        bool far HTTPRequest::AppendMatchingCookies( char far *, int ) 
10B5    84 C0                     TEST        AL,AL 
10B7    74 02                     JE          L$155 
10B9    B0 01                     MOV         AL,0x01 
10BB                          L$155:
10BB    36 8A 26 01 00            MOV         AH,byte ptr SS:AppConfig far App::config+0x1 
10C0    D0 EC                     SHR         AH,0x01 
10C2    D0 EC                     SHR         AH,0x01 
10C4    80 E4 01                  AND         AH,0x01 
10C7    36 80 3E 00 00 00         CMP         byte ptr SS:char far HTTPRequest::void far Update()::.1a::cookieHeader[],0x00 
10CD    74 52                     JE          L$159 
10CF    84 E4                     TEST        AH,AH 
10D1    74 35                     JE          L$158 
10D3    16                        PUSH        SS 
10D4    BA 00 00                  MOV         DX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
10D7    52                        PUSH        DX 
10D8    84 C0                     TEST        AL,AL 
10DA    74 05                     JE          L$156 
10DC    B8 01 00                  MOV         AX,0x0001 
10DF    EB 02                     JMP         L$157 
10E1                          L$156:
10E1    30 E4                     XOR         AH,AH 
10E3                          L$157:
10E3    50                        PUSH        AX 
10E4    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
10E7    05 52 02                  ADD         AX,0x0252 
10EA    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
10ED    50                        PUSH        AX 
10EE    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
10F1    05 02 02                  ADD         AX,0x0202 
10F4    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
10F7    50                        PUSH        AX 
10F8    B8 00 00                  MOV         AX,HTTP_DATA2 
10FB    50                        PUSH        AX 
10FC    B8 4B 01                  MOV         AX,offset L$409 
10FF    50                        PUSH        AX 
1100    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
1105    83 C4 12                  ADD         SP,0x0012 
1108                          L$158:
1108    16                        PUSH        SS 
1109    B8 00 00                  MOV         AX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
110C    50                        PUSH        AX 
110D    B8 00 00                  MOV         AX,HTTP_DATA2 
1110    50                        PUSH        AX 
1111    B8 8E 01                  MOV         AX,offset L$410 
1114    50                        PUSH        AX 
1115    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1118    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
111B    0E                        PUSH        CS 
111C    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
111F    EB 29                     JMP         L$160 
1121                          L$159:
1121    84 E4                     TEST        AH,AH 
1123    74 28                     JE          L$161 
1125    84 C0                     TEST        AL,AL 
1127    74 24                     JE          L$161 
1129    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
112C    05 52 02                  ADD         AX,0x0252 
112F    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1132    50                        PUSH        AX 
1133    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1136    05 02 02                  ADD         AX,0x0202 
1139    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
113C    50                        PUSH        AX 
113D    B8 00 00                  MOV         AX,HTTP_DATA2 
1140    50                        PUSH        AX 
1141    B8 99 01                  MOV         AX,offset L$411 
1144    50                        PUSH        AX 
1145    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
114A                          L$160:
114A    83 C4 0C                  ADD         SP,0x000c 
114D                          L$161:
114D    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1150    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1153    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
1157    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
115B    85 C0                     TEST        AX,AX 
115D    75 04                     JNE         L$162 
115F    85 D2                     TEST        DX,DX 
1161    74 1D                     JE          L$163 
1163                          L$162:
1163    89 D3                     MOV         BX,DX 
1165    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
1168    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
116C    80 7F 0C 00               CMP         byte ptr 0xc[BX],0x00 
1170    74 0E                     JE          L$163 
1172    B8 00 00                  MOV         AX,HTTP_DATA2 
1175    50                        PUSH        AX 
1176    B8 D5 01                  MOV         AX,offset L$412 
1179    50                        PUSH        AX 
117A    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
117D    56                        PUSH        SI 
117E    EB 0E                     JMP         L$164 
1180                          L$163:
1180    B8 00 00                  MOV         AX,HTTP_DATA2 
1183    50                        PUSH        AX 
1184    B8 EC 01                  MOV         AX,offset L$413 
1187    50                        PUSH        AX 
1188    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
118B    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
118E                          L$164:
118E    0E                        PUSH        CS 
118F    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1192    83 C4 08                  ADD         SP,0x0008 
1195    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1198    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
119B    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
119F    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
11A3    85 C0                     TEST        AX,AX 
11A5    75 04                     JNE         L$165 
11A7    85 D2                     TEST        DX,DX 
11A9    74 2C                     JE          L$167 
11AB                          L$165:
11AB    89 D3                     MOV         BX,DX 
11AD    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
11B0    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
11B4    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
11B7    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
11BA    85 C0                     TEST        AX,AX 
11BC    75 04                     JNE         L$166 
11BE    85 D2                     TEST        DX,DX 
11C0    74 15                     JE          L$167 
11C2                          L$166:
11C2    50                        PUSH        AX 
11C3    52                        PUSH        DX 
11C4    B8 00 00                  MOV         AX,HTTP_DATA2 
11C7    50                        PUSH        AX 
11C8    B8 FE 01                  MOV         AX,offset L$414 
11CB    50                        PUSH        AX 
11CC    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
11CF    56                        PUSH        SI 
11D0    0E                        PUSH        CS 
11D1    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
11D4    83 C4 0C                  ADD         SP,0x000c 
11D7                          L$167:
11D7    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
11DA    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
11DD    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
11E1    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
11E5    85 C0                     TEST        AX,AX 
11E7    75 07                     JNE         L$168 
11E9    85 D2                     TEST        DX,DX 
11EB    75 03                     JNE         L$168 
11ED    E9 76 00                  JMP         L$171 
11F0                          L$168:
11F0    89 DE                     MOV         SI,BX 
11F2    8B B4 80 06               MOV         SI,word ptr 0x680[SI] 
11F6    8E D8                     MOV         DS,AX 
11F8    8B 14                     MOV         DX,word ptr [SI] 
11FA    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
11FD    85 C0                     TEST        AX,AX 
11FF    75 04                     JNE         L$169 
1201    85 D2                     TEST        DX,DX 
1203    74 61                     JE          L$171 
1205                          L$169:
1205    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
1208    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
120B    85 C0                     TEST        AX,AX 
120D    75 04                     JNE         L$170 
120F    85 D2                     TEST        DX,DX 
1211    74 53                     JE          L$171 
1213                          L$170:
1213    FF 74 02                  PUSH        word ptr 0x2[SI] 
1216    FF 34                     PUSH        word ptr [SI] 
1218    B8 00 00                  MOV         AX,HTTP_DATA2 
121B    50                        PUSH        AX 
121C    B8 01 02                  MOV         AX,offset L$415 
121F    50                        PUSH        AX 
1220    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1223    53                        PUSH        BX 
1224    0E                        PUSH        CS 
1225    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1228    83 C4 0C                  ADD         SP,0x000c 
122B    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
122E    8B 9F 80 06               MOV         BX,word ptr 0x680[BX] 
1232    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
1235    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
1239    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
123C    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
123F    9A 00 00 00 00            CALL        strlen_ 
1244    50                        PUSH        AX 
1245    B8 00 00                  MOV         AX,HTTP_DATA2 
1248    50                        PUSH        AX 
1249    B8 12 02                  MOV         AX,offset L$416 
124C    50                        PUSH        AX 
124D    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1250    56                        PUSH        SI 
1251    0E                        PUSH        CS 
1252    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1255    83 C4 0A                  ADD         SP,0x000a 
1258    B8 00 00                  MOV         AX,HTTP_DATA2 
125B    50                        PUSH        AX 
125C    B8 25 02                  MOV         AX,offset L$417 
125F    50                        PUSH        AX 
1260    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1263    56                        PUSH        SI 
1264    EB 0E                     JMP         L$172 
1266                          L$171:
1266    B8 00 00                  MOV         AX,HTTP_DATA2 
1269    50                        PUSH        AX 
126A    B8 26 02                  MOV         AX,offset L$418 
126D    50                        PUSH        AX 
126E    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1271    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
1274                          L$172:
1274    0E                        PUSH        CS 
1275    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1278    83 C4 08                  ADD         SP,0x0008 
127B    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
127E    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1281    80 3F 04                  CMP         byte ptr [BX],0x04 
1284    74 50                     JE          L$176 
1286    C7 87 88 08 00 00         MOV         word ptr 0x888[BX],0x0000 
128C    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
1290    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
1294    85 C0                     TEST        AX,AX 
1296    75 04                     JNE         L$173 
1298    85 D2                     TEST        DX,DX 
129A    74 2D                     JE          L$175 
129C                          L$173:
129C    89 D3                     MOV         BX,DX 
129E    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
12A1    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
12A5    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
12A8    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
12AB    85 C0                     TEST        AX,AX 
12AD    75 04                     JNE         L$174 
12AF    85 D2                     TEST        DX,DX 
12B1    74 16                     JE          L$175 
12B3                          L$174:
12B3    89 D6                     MOV         SI,DX 
12B5    8E D8                     MOV         DS,AX 
12B7    80 3C 00                  CMP         byte ptr [SI],0x00 
12BA    74 0D                     JE          L$175 
12BC    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
12BF    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
12C2    C6 47 01 12               MOV         byte ptr 0x1[BX],0x12 
12C6    E9 3A 0D                  JMP         L$344 
12C9                          L$175:
12C9    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
12CC    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
12CF    C6 47 01 13               MOV         byte ptr 0x1[BX],0x13 
12D3    E9 2D 0D                  JMP         L$344 
12D6                          L$176:
12D6    E9 C0 0C                  JMP         L$340 
12D9                          L$177:
12D9    89 D8                     MOV         AX,BX 
12DB    8C DA                     MOV         DX,DS 
12DD    0E                        PUSH        CS 
12DE    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
12E1    84 C0                     TEST        AL,AL 
12E3    74 F1                     JE          L$176 
12E5    B8 08 00                  MOV         AX,0x0008 
12E8    50                        PUSH        AX 
12E9    BB 27 02                  MOV         BX,offset L$419 
12EC    B9 00 00                  MOV         CX,HTTP_DATA2 
12EF    89 F0                     MOV         AX,SI 
12F1    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
12F4    9A 00 00 00 00            CALL        strncmp_ 
12F9    85 C0                     TEST        AX,AX 
12FB    74 28                     JE          L$180 
12FD    B8 08 00                  MOV         AX,0x0008 
1300    50                        PUSH        AX 
1301    BB 30 02                  MOV         BX,offset L$420 
1304    B9 00 00                  MOV         CX,HTTP_DATA2 
1307    89 F0                     MOV         AX,SI 
1309    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
130C    9A 00 00 00 00            CALL        strncmp_ 
1311    85 C0                     TEST        AX,AX 
1313    74 10                     JE          L$180 
1315    BB 07 00                  MOV         BX,0x0007 
1318                          L$178:
1318    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
131B    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
131E                          L$179:
131E    0E                        PUSH        CS 
131F    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
1322    E9 DE 0C                  JMP         L$344 
1325                          L$180:
1325    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1328    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
132B    81 C6 8C 06               ADD         SI,0x068c 
132F    89 F0                     MOV         AX,SI 
1331    89 D3                     MOV         BX,DX 
1333    8E DA                     MOV         DS,DX 
1335                          L$181:
1335    80 3C 00                  CMP         byte ptr [SI],0x00 
1338    74 0D                     JE          L$183 
133A    80 3C 20                  CMP         byte ptr [SI],0x20 
133D    74 05                     JE          L$182 
133F    80 3C 09                  CMP         byte ptr [SI],0x09 
1342    75 03                     JNE         L$183 
1344                          L$182:
1344    46                        INC         SI 
1345    EB EE                     JMP         L$181 
1347                          L$183:
1347    39 DA                     CMP         DX,BX 
1349    75 04                     JNE         L$184 
134B    39 C6                     CMP         SI,AX 
134D    74 1A                     JE          L$185 
134F                          L$184:
134F    8E DA                     MOV         DS,DX 
1351    80 3C 00                  CMP         byte ptr [SI],0x00 
1354    74 13                     JE          L$185 
1356    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1359    81 C3 5C 04               ADD         BX,0x045c 
135D    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1360    89 F0                     MOV         AX,SI 
1362    E8 00 00                  CALL        bool far ParseHTTPStatusCode( char const far *, int far & ) 
1365    84 C0                     TEST        AL,AL 
1367    75 05                     JNE         L$186 
1369                          L$185:
1369    BB 08 00                  MOV         BX,0x0008 
136C    EB AA                     JMP         L$178 
136E                          L$186:
136E    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1371    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1374    C6 47 01 14               MOV         byte ptr 0x1[BX],0x14 
1378    C7 87 92 08 FF FF         MOV         word ptr 0x892[BX],0xffff 
137E    C7 87 94 08 FF FF         MOV         word ptr 0x894[BX],0xffff 
1384    C6 87 A8 08 00            MOV         byte ptr 0x8a8[BX],0x00 
1389    C6 87 5F 06 00            MOV         byte ptr 0x65f[BX],0x00 
138E    E9 08 0C                  JMP         L$340 
1391                          L$187:
1391    89 D8                     MOV         AX,BX 
1393    8C DA                     MOV         DX,DS 
1395    0E                        PUSH        CS 
1396    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
1399    84 C0                     TEST        AL,AL 
139B    74 67                     JE          L$190 
139D    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
13A0    80 BF 84 06 00            CMP         byte ptr 0x684[BX],0x00 
13A5    75 60                     JNE         L$191 
13A7    80 BF 5E 04 00            CMP         byte ptr 0x45e[BX],0x00 
13AC    74 5B                     JE          L$192 
13AE    8C D9                     MOV         CX,DS 
13B0    81 C3 5E 04               ADD         BX,0x045e 
13B4    8C D2                     MOV         DX,SS 
13B6    8D 86 7E 02               LEA         AX,0x27e[BP] 
13BA    9A 00 00 00 00            CALL        strcpy_ 
13BF    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
13C2    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
13C5    8A 9F 5E 06               MOV         BL,byte ptr 0x65e[BX] 
13C9    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
13CC    3A 9C AE 08               CMP         BL,byte ptr 0x8ae[SI] 
13D0    75 0D                     JNE         L$188 
13D2    8B B4 80 06               MOV         SI,word ptr 0x680[SI] 
13D6    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
13D9    8B 8D 82 06               MOV         CX,word ptr 0x682[DI] 
13DD    EB 04                     JMP         L$189 
13DF                          L$188:
13DF    31 F6                     XOR         SI,SI 
13E1    31 C9                     XOR         CX,CX 
13E3                          L$189:
13E3    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
13E6    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
13E9    0E                        PUSH        CS 
13EA    E8 00 00                  CALL        void far HTTPRequest::Stop() 
13ED    51                        PUSH        CX 
13EE    56                        PUSH        SI 
13EF    8D 96 7E 02               LEA         DX,0x27e[BP] 
13F3    16                        PUSH        SS 
13F4    52                        PUSH        DX 
13F5    88 D8                     MOV         AL,BL 
13F7    98                        CBW         
13F8    89 C3                     MOV         BX,AX 
13FA    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
13FD    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1400    0E                        PUSH        CS 
1401    E8 00 00                  CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
1404                          L$190:
1404    E9 92 0B                  JMP         L$340 
1407                          L$191:
1407    EB 2A                     JMP         L$196 
1409                          L$192:
1409    8B 87 94 08               MOV         AX,word ptr 0x894[BX] 
140D    0B 87 92 08               OR          AX,word ptr 0x892[BX] 
1411    75 0B                     JNE         L$193 
1413    BB 06 00                  MOV         BX,0x0006 
1416    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1419    8C DA                     MOV         DX,DS 
141B    E9 DD FA                  JMP         L$139 
141E                          L$193:
141E    80 BF A8 08 00            CMP         byte ptr 0x8a8[BX],0x00 
1423    74 07                     JE          L$195 
1425                          L$194:
1425    C6 47 01 17               MOV         byte ptr 0x1[BX],0x17 
1429    E9 97 0B                  JMP         L$342 
142C                          L$195:
142C    C7 07 02 15               MOV         word ptr [BX],0x1502 
1430    E9 D0 0B                  JMP         L$344 
1433                          L$196:
1433    B8 09 00                  MOV         AX,0x0009 
1436    50                        PUSH        AX 
1437    BB 39 02                  MOV         BX,offset L$421 
143A    B9 00 00                  MOV         CX,HTTP_DATA2 
143D    89 F0                     MOV         AX,SI 
143F    8C DA                     MOV         DX,DS 
1441    9A 00 00 00 00            CALL        strnicmp_ 
1446    85 C0                     TEST        AX,AX 
1448    74 03                     JE          L$197 
144A    E9 32 0A                  JMP         L$327 
144D                          L$197:
144D    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1450    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1453    0E                        PUSH        CS 
1454    E8 00 00                  CALL        bool far HTTPRequest::IsRedirectResponse() const 
1457    84 C0                     TEST        AL,AL 
1459    74 A9                     JE          L$190 
145B    89 F0                     MOV         AX,SI 
145D    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1460    E8 00 00                  CALL        char const far * far HeaderValue( char const far * ) 
1463    89 C7                     MOV         DI,AX 
1465    89 D6                     MOV         SI,DX 
1467    89 86 B8 04               MOV         word ptr 0x4b8[BP],AX 
146B    89 96 9E 04               MOV         word ptr 0x49e[BP],DX 
146F    85 D2                     TEST        DX,DX 
1471    75 04                     JNE         L$198 
1473    85 C0                     TEST        AX,AX 
1475    74 8D                     JE          L$190 
1477                          L$198:
1477    B8 08 00                  MOV         AX,0x0008 
147A    50                        PUSH        AX 
147B    BB 43 02                  MOV         BX,offset L$422 
147E    B9 00 00                  MOV         CX,HTTP_DATA2 
1481    89 F8                     MOV         AX,DI 
1483    9A 00 00 00 00            CALL        strnicmp_ 
1488    85 C0                     TEST        AX,AX 
148A    75 6E                     JNE         L$201 
148C    B8 07 00                  MOV         AX,0x0007 
148F    50                        PUSH        AX 
1490    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1493    40                        INC         AX 
1494    40                        INC         AX 
1495    BB 4C 02                  MOV         BX,offset L$423 
1498    B9 00 00                  MOV         CX,HTTP_DATA2 
149B    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
149E    9A 00 00 00 00            CALL        strnicmp_ 
14A3    85 C0                     TEST        AX,AX 
14A5    75 53                     JNE         L$201 
14A7    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
14AA    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
14AD    80 BF A2 08 00            CMP         byte ptr 0x8a2[BX],0x00 
14B2    75 16                     JNE         L$199 
14B4    8D 5D 08                  LEA         BX,0x8[DI] 
14B7    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
14BA    05 09 00                  ADD         AX,0x0009 
14BD    89 F1                     MOV         CX,SI 
14BF    8C DA                     MOV         DX,DS 
14C1    9A 00 00 00 00            CALL        strcmp_ 
14C6    85 C0                     TEST        AX,AX 
14C8    75 21                     JNE         L$200 
14CA                          L$199:
14CA    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
14CD    40                        INC         AX 
14CE    40                        INC         AX 
14CF    8B 9E B8 04               MOV         BX,word ptr 0x4b8[BP] 
14D3    8B 8E 9E 04               MOV         CX,word ptr 0x49e[BP] 
14D7    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
14DA    9A 00 00 00 00            CALL        strcpy_ 
14DF    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
14E2    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
14E5    C6 07 05                  MOV         byte ptr [BX],0x05 
14E8    E9 AE 0A                  JMP         L$340 
14EB                          L$200:
14EB    8D 5D 05                  LEA         BX,0x5[DI] 
14EE    8D 45 04                  LEA         AX,0x4[DI] 
14F1    89 F1                     MOV         CX,SI 
14F3    89 F2                     MOV         DX,SI 
14F5    9A 00 00 00 00            CALL        strcpy_ 
14FA                          L$201:
14FA    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
14FD    47                        INC         DI 
14FE    47                        INC         DI 
14FF    8B 46 7A                  MOV         AX,word ptr 0x7a[BP] 
1502    89 86 A2 04               MOV         word ptr 0x4a2[BP],AX 
1506    8B B6 B8 04               MOV         SI,word ptr 0x4b8[BP] 
150A    8B 86 9E 04               MOV         AX,word ptr 0x49e[BP] 
150E    89 86 BA 04               MOV         word ptr 0x4ba[BP],AX 
1512    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
1518    75 0C                     JNE         L$202 
151A    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
1520    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
1526                          L$202:
1526    BB 54 02                  MOV         BX,offset L$424 
1529    B9 00 00                  MOV         CX,HTTP_DATA2 
152C    89 F0                     MOV         AX,SI 
152E    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
1532    9A 00 00 00 00            CALL        strstr_ 
1537    89 C1                     MOV         CX,AX 
1539    85 D2                     TEST        DX,DX 
153B    75 04                     JNE         L$203 
153D    85 C0                     TEST        AX,AX 
153F    74 41                     JE          L$208 
1541                          L$203:
1541    BB 3F 00                  MOV         BX,0x003f 
1544    89 F0                     MOV         AX,SI 
1546    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
154A    9A 00 00 00 00            CALL        strchr_ 
154F    85 D2                     TEST        DX,DX 
1551    75 04                     JNE         L$204 
1553    85 C0                     TEST        AX,AX 
1555    74 04                     JE          L$205 
1557                          L$204:
1557    39 C1                     CMP         CX,AX 
1559    73 27                     JAE         L$208 
155B                          L$205:
155B    89 F3                     MOV         BX,SI 
155D    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1561    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1564    8C D2                     MOV         DX,SS 
1566    9A 00 00 00 00            CALL        strcpy_ 
156B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
156E    16                        PUSH        SS 
156F    1F                        POP         DS 
1570    EB 01                     JMP         L$207 
1572                          L$206:
1572    43                        INC         BX 
1573                          L$207:
1573    8A 07                     MOV         AL,byte ptr [BX] 
1575    84 C0                     TEST        AL,AL 
1577    74 0C                     JE          L$209 
1579    3C 5C                     CMP         AL,0x5c 
157B    75 F5                     JNE         L$206 
157D    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1580    EB F0                     JMP         L$206 
1582                          L$208:
1582    E9 92 01                  JMP         L$229 
1585                          L$209:
1585    BB 58 02                  MOV         BX,offset L$425 
1588    B9 00 00                  MOV         CX,HTTP_DATA2 
158B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
158E    8C D2                     MOV         DX,SS 
1590    9A 00 00 00 00            CALL        strstr_ 
1595    85 D2                     TEST        DX,DX 
1597    75 04                     JNE         L$210 
1599    85 C0                     TEST        AX,AX 
159B    74 0D                     JE          L$211 
159D                          L$210:
159D    89 C3                     MOV         BX,AX 
159F    43                        INC         BX 
15A0    43                        INC         BX 
15A1    89 D1                     MOV         CX,DX 
15A3    9A 00 00 00 00            CALL        strcpy_ 
15A8    EB DB                     JMP         L$209 
15AA                          L$211:
15AA    BB 5C 02                  MOV         BX,offset L$426 
15AD    B9 00 00                  MOV         CX,HTTP_DATA2 
15B0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15B3    8C D2                     MOV         DX,SS 
15B5    9A 00 00 00 00            CALL        strstr_ 
15BA    89 86 96 04               MOV         word ptr 0x496[BP],AX 
15BE    89 D7                     MOV         DI,DX 
15C0    BB 61 02                  MOV         BX,offset L$427 
15C3    B9 00 00                  MOV         CX,HTTP_DATA2 
15C6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15C9    8C D2                     MOV         DX,SS 
15CB    9A 00 00 00 00            CALL        strstr_ 
15D0    89 C6                     MOV         SI,AX 
15D2    89 86 B2 04               MOV         word ptr 0x4b2[BP],AX 
15D6    85 D2                     TEST        DX,DX 
15D8    75 04                     JNE         L$212 
15DA    85 C0                     TEST        AX,AX 
15DC    74 07                     JE          L$213 
15DE                          L$212:
15DE    83 C6 03                  ADD         SI,0x0003 
15E1    89 B6 B2 04               MOV         word ptr 0x4b2[BP],SI 
15E5                          L$213:
15E5    85 FF                     TEST        DI,DI 
15E7    75 07                     JNE         L$214 
15E9    83 BE 96 04 00            CMP         word ptr 0x496[BP],0x0000 
15EE    74 28                     JE          L$216 
15F0                          L$214:
15F0    8B 86 96 04               MOV         AX,word ptr 0x496[BP] 
15F4    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15F7    76 1F                     JBE         L$216 
15F9    89 BE A0 04               MOV         word ptr 0x4a0[BP],DI 
15FD    89 C6                     MOV         SI,AX 
15FF    4E                        DEC         SI 
1600    8E 9E A0 04               MOV         DS,word ptr 0x4a0[BP] 
1604                          L$215:
1604    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1608    76 11                     JBE         L$217 
160A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
160D    74 0C                     JE          L$217 
160F    3B B6 B2 04               CMP         SI,word ptr 0x4b2[BP] 
1613    76 06                     JBE         L$217 
1615    4E                        DEC         SI 
1616    EB EC                     JMP         L$215 
1618                          L$216:
1618    E9 72 00                  JMP         L$221 
161B                          L$217:
161B    8E 9E A0 04               MOV         DS,word ptr 0x4a0[BP] 
161F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1622    75 06                     JNE         L$218 
1624    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1628    77 37                     JA          L$220 
162A                          L$218:
162A    85 FF                     TEST        DI,DI 
162C    75 07                     JNE         L$219 
162E    83 BE 96 04 00            CMP         word ptr 0x496[BP],0x0000 
1633    74 58                     JE          L$221 
1635                          L$219:
1635    8B 9E 96 04               MOV         BX,word ptr 0x496[BP] 
1639    83 C3 03                  ADD         BX,0x0003 
163C    89 F9                     MOV         CX,DI 
163E    8B 86 96 04               MOV         AX,word ptr 0x496[BP] 
1642    89 FA                     MOV         DX,DI 
1644    9A 00 00 00 00            CALL        strcpy_ 
1649    BB 6A 02                  MOV         BX,offset L$429 
164C    B9 00 00                  MOV         CX,HTTP_DATA2 
164F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1652    8C D2                     MOV         DX,SS 
1654    9A 00 00 00 00            CALL        strstr_ 
1659    89 86 96 04               MOV         word ptr 0x496[BP],AX 
165D    89 D7                     MOV         DI,DX 
165F    EB C9                     JMP         L$218 
1661                          L$220:
1661    8B 9E 96 04               MOV         BX,word ptr 0x496[BP] 
1665    83 C3 03                  ADD         BX,0x0003 
1668    89 F9                     MOV         CX,DI 
166A    89 F0                     MOV         AX,SI 
166C    8C DA                     MOV         DX,DS 
166E    9A 00 00 00 00            CALL        strcpy_ 
1673    BB 65 02                  MOV         BX,offset L$428 
1676    B9 00 00                  MOV         CX,HTTP_DATA2 
1679    89 F0                     MOV         AX,SI 
167B    8B 96 A0 04               MOV         DX,word ptr 0x4a0[BP] 
167F    9A 00 00 00 00            CALL        strstr_ 
1684    89 86 96 04               MOV         word ptr 0x496[BP],AX 
1688    89 D7                     MOV         DI,DX 
168A    E9 58 FF                  JMP         L$213 
168D                          L$221:
168D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1690    8C 96 AE 04               MOV         word ptr 0x4ae[BP],SS 
1694    16                        PUSH        SS 
1695    07                        POP         ES 
1696    EB 01                     JMP         L$223 
1698                          L$222:
1698    43                        INC         BX 
1699                          L$223:
1699    8E 9E AE 04               MOV         DS,word ptr 0x4ae[BP] 
169D    80 3F 00                  CMP         byte ptr [BX],0x00 
16A0    74 4F                     JE          L$227 
16A2    89 D9                     MOV         CX,BX 
16A4    8C D8                     MOV         AX,DS 
16A6    8C 9E C8 04               MOV         word ptr 0x4c8[BP],DS 
16AA    8D BE 90 04               LEA         DI,0x490[BP] 
16AE    16                        PUSH        SS 
16AF    1F                        POP         DS 
16B0    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
16B3    A5                        MOVSW       
16B4    A5                        MOVSW       
16B5    A4                        MOVSB       
16B6    8E D8                     MOV         DS,AX 
16B8    80 3F 26                  CMP         byte ptr [BX],0x26 
16BB    75 DB                     JNE         L$222 
16BD    31 F6                     XOR         SI,SI 
16BF    8E 9E C8 04               MOV         DS,word ptr 0x4c8[BP] 
16C3    EB 10                     JMP         L$226 
16C5                          L$224:
16C5    30 E4                     XOR         AH,AH 
16C7    89 C2                     MOV         DX,AX 
16C9                          L$225:
16C9    3A 92 90 04               CMP         DL,byte ptr 0x490[BP+SI] 
16CD    75 C9                     JNE         L$222 
16CF    46                        INC         SI 
16D0    83 FE 04                  CMP         SI,0x0004 
16D3    7D 1F                     JGE         L$228 
16D5                          L$226:
16D5    89 CF                     MOV         DI,CX 
16D7    01 F7                     ADD         DI,SI 
16D9    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
16DC    84 C0                     TEST        AL,AL 
16DE    74 B8                     JE          L$222 
16E0    3C 41                     CMP         AL,0x41 
16E2    72 E1                     JB          L$224 
16E4    3C 5A                     CMP         AL,0x5a 
16E6    77 DD                     JA          L$224 
16E8    30 E4                     XOR         AH,AH 
16EA    89 C2                     MOV         DX,AX 
16EC    83 C2 20                  ADD         DX,0x0020 
16EF    EB D8                     JMP         L$225 
16F1                          L$227:
16F1    E9 21 07                  JMP         L$324 
16F4                          L$228:
16F4    8D 77 05                  LEA         SI,0x5[BX] 
16F7    89 F0                     MOV         AX,SI 
16F9    8B 96 AE 04               MOV         DX,word ptr 0x4ae[BP] 
16FD    9A 00 00 00 00            CALL        strlen_ 
1702    40                        INC         AX 
1703    50                        PUSH        AX 
1704    8D 47 01                  LEA         AX,0x1[BX] 
1707    89 F3                     MOV         BX,SI 
1709    8B 8E AE 04               MOV         CX,word ptr 0x4ae[BP] 
170D    89 CA                     MOV         DX,CX 
170F    9A 00 00 00 00            CALL        memmove_ 
1714    E9 76 FF                  JMP         L$221 
1717                          L$229:
1717    BB 6F 02                  MOV         BX,offset L$430 
171A    B9 00 00                  MOV         CX,HTTP_DATA2 
171D    89 F0                     MOV         AX,SI 
171F    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
1723    9A 00 00 00 00            CALL        strstr_ 
1728    3B 96 BA 04               CMP         DX,word ptr 0x4ba[BP] 
172C    75 60                     JNE         L$234 
172E    39 F0                     CMP         AX,SI 
1730    75 5C                     JNE         L$234 
1732    BB 72 02                  MOV         BX,offset L$431 
1735    B9 00 00                  MOV         CX,HTTP_DATA2 
1738    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
173B    8C D2                     MOV         DX,SS 
173D    9A 00 00 00 00            CALL        strcpy_ 
1742    89 F3                     MOV         BX,SI 
1744    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1748    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
174B    8C D2                     MOV         DX,SS 
174D    9A 00 00 00 00            CALL        strcpy_ 
1752    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1755    16                        PUSH        SS 
1756    1F                        POP         DS 
1757    EB 01                     JMP         L$231 
1759                          L$230:
1759    43                        INC         BX 
175A                          L$231:
175A    8A 07                     MOV         AL,byte ptr [BX] 
175C    84 C0                     TEST        AL,AL 
175E    74 09                     JE          L$232 
1760    3C 5C                     CMP         AL,0x5c 
1762    75 F5                     JNE         L$230 
1764    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1767    EB F0                     JMP         L$230 
1769                          L$232:
1769    BB 58 02                  MOV         BX,offset L$425 
176C    B9 00 00                  MOV         CX,HTTP_DATA2 
176F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1772    8C D2                     MOV         DX,SS 
1774    9A 00 00 00 00            CALL        strstr_ 
1779    85 D2                     TEST        DX,DX 
177B    75 04                     JNE         L$233 
177D    85 C0                     TEST        AX,AX 
177F    74 10                     JE          L$235 
1781                          L$233:
1781    89 C3                     MOV         BX,AX 
1783    43                        INC         BX 
1784    43                        INC         BX 
1785    89 D1                     MOV         CX,DX 
1787    9A 00 00 00 00            CALL        strcpy_ 
178C    EB DB                     JMP         L$232 
178E                          L$234:
178E    E9 6D 01                  JMP         L$253 
1791                          L$235:
1791    BB 5C 02                  MOV         BX,offset L$426 
1794    B9 00 00                  MOV         CX,HTTP_DATA2 
1797    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
179A    8C D2                     MOV         DX,SS 
179C    9A 00 00 00 00            CALL        strstr_ 
17A1    89 86 BE 04               MOV         word ptr 0x4be[BP],AX 
17A5    89 D7                     MOV         DI,DX 
17A7    BB 61 02                  MOV         BX,offset L$427 
17AA    B9 00 00                  MOV         CX,HTTP_DATA2 
17AD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17B0    8C D2                     MOV         DX,SS 
17B2    9A 00 00 00 00            CALL        strstr_ 
17B7    89 C6                     MOV         SI,AX 
17B9    89 86 C0 04               MOV         word ptr 0x4c0[BP],AX 
17BD    85 D2                     TEST        DX,DX 
17BF    75 04                     JNE         L$236 
17C1    85 C0                     TEST        AX,AX 
17C3    74 07                     JE          L$237 
17C5                          L$236:
17C5    83 C6 03                  ADD         SI,0x0003 
17C8    89 B6 C0 04               MOV         word ptr 0x4c0[BP],SI 
17CC                          L$237:
17CC    85 FF                     TEST        DI,DI 
17CE    75 07                     JNE         L$238 
17D0    83 BE BE 04 00            CMP         word ptr 0x4be[BP],0x0000 
17D5    74 28                     JE          L$240 
17D7                          L$238:
17D7    8B 86 BE 04               MOV         AX,word ptr 0x4be[BP] 
17DB    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17DE    76 1F                     JBE         L$240 
17E0    89 BE 98 04               MOV         word ptr 0x498[BP],DI 
17E4    89 C6                     MOV         SI,AX 
17E6    4E                        DEC         SI 
17E7    8E 9E 98 04               MOV         DS,word ptr 0x498[BP] 
17EB                          L$239:
17EB    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17EF    76 11                     JBE         L$241 
17F1    80 3C 2F                  CMP         byte ptr [SI],0x2f 
17F4    74 0C                     JE          L$241 
17F6    3B B6 C0 04               CMP         SI,word ptr 0x4c0[BP] 
17FA    76 06                     JBE         L$241 
17FC    4E                        DEC         SI 
17FD    EB EC                     JMP         L$239 
17FF                          L$240:
17FF    E9 72 00                  JMP         L$245 
1802                          L$241:
1802    8E 9E 98 04               MOV         DS,word ptr 0x498[BP] 
1806    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1809    75 06                     JNE         L$242 
180B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
180F    77 37                     JA          L$244 
1811                          L$242:
1811    85 FF                     TEST        DI,DI 
1813    75 07                     JNE         L$243 
1815    83 BE BE 04 00            CMP         word ptr 0x4be[BP],0x0000 
181A    74 58                     JE          L$245 
181C                          L$243:
181C    8B 9E BE 04               MOV         BX,word ptr 0x4be[BP] 
1820    83 C3 03                  ADD         BX,0x0003 
1823    89 F9                     MOV         CX,DI 
1825    8B 86 BE 04               MOV         AX,word ptr 0x4be[BP] 
1829    89 FA                     MOV         DX,DI 
182B    9A 00 00 00 00            CALL        strcpy_ 
1830    BB 6A 02                  MOV         BX,offset L$429 
1833    B9 00 00                  MOV         CX,HTTP_DATA2 
1836    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1839    8C D2                     MOV         DX,SS 
183B    9A 00 00 00 00            CALL        strstr_ 
1840    89 86 BE 04               MOV         word ptr 0x4be[BP],AX 
1844    89 D7                     MOV         DI,DX 
1846    EB C9                     JMP         L$242 
1848                          L$244:
1848    8B 9E BE 04               MOV         BX,word ptr 0x4be[BP] 
184C    83 C3 03                  ADD         BX,0x0003 
184F    89 F9                     MOV         CX,DI 
1851    89 F0                     MOV         AX,SI 
1853    8C DA                     MOV         DX,DS 
1855    9A 00 00 00 00            CALL        strcpy_ 
185A    BB 65 02                  MOV         BX,offset L$428 
185D    B9 00 00                  MOV         CX,HTTP_DATA2 
1860    89 F0                     MOV         AX,SI 
1862    8B 96 98 04               MOV         DX,word ptr 0x498[BP] 
1866    9A 00 00 00 00            CALL        strstr_ 
186B    89 86 BE 04               MOV         word ptr 0x4be[BP],AX 
186F    89 D7                     MOV         DI,DX 
1871    E9 58 FF                  JMP         L$237 
1874                          L$245:
1874    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1877    8C 96 9A 04               MOV         word ptr 0x49a[BP],SS 
187B    16                        PUSH        SS 
187C    07                        POP         ES 
187D    EB 01                     JMP         L$247 
187F                          L$246:
187F    43                        INC         BX 
1880                          L$247:
1880    8E 9E 9A 04               MOV         DS,word ptr 0x49a[BP] 
1884    80 3F 00                  CMP         byte ptr [BX],0x00 
1887    74 4F                     JE          L$251 
1889    89 D9                     MOV         CX,BX 
188B    8C D8                     MOV         AX,DS 
188D    8C 9E C6 04               MOV         word ptr 0x4c6[BP],DS 
1891    8D BE 8A 04               LEA         DI,0x48a[BP] 
1895    16                        PUSH        SS 
1896    1F                        POP         DS 
1897    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
189A    A5                        MOVSW       
189B    A5                        MOVSW       
189C    A4                        MOVSB       
189D    8E D8                     MOV         DS,AX 
189F    80 3F 26                  CMP         byte ptr [BX],0x26 
18A2    75 DB                     JNE         L$246 
18A4    31 F6                     XOR         SI,SI 
18A6    8E 9E C6 04               MOV         DS,word ptr 0x4c6[BP] 
18AA    EB 10                     JMP         L$250 
18AC                          L$248:
18AC    30 E4                     XOR         AH,AH 
18AE    89 C2                     MOV         DX,AX 
18B0                          L$249:
18B0    3A 92 8A 04               CMP         DL,byte ptr 0x48a[BP+SI] 
18B4    75 C9                     JNE         L$246 
18B6    46                        INC         SI 
18B7    83 FE 04                  CMP         SI,0x0004 
18BA    7D 1F                     JGE         L$252 
18BC                          L$250:
18BC    89 CF                     MOV         DI,CX 
18BE    01 F7                     ADD         DI,SI 
18C0    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
18C3    84 C0                     TEST        AL,AL 
18C5    74 B8                     JE          L$246 
18C7    3C 41                     CMP         AL,0x41 
18C9    72 E1                     JB          L$248 
18CB    3C 5A                     CMP         AL,0x5a 
18CD    77 DD                     JA          L$248 
18CF    30 E4                     XOR         AH,AH 
18D1    89 C2                     MOV         DX,AX 
18D3    83 C2 20                  ADD         DX,0x0020 
18D6    EB D8                     JMP         L$249 
18D8                          L$251:
18D8    E9 3A 05                  JMP         L$324 
18DB                          L$252:
18DB    8D 77 05                  LEA         SI,0x5[BX] 
18DE    89 F0                     MOV         AX,SI 
18E0    8B 96 9A 04               MOV         DX,word ptr 0x49a[BP] 
18E4    9A 00 00 00 00            CALL        strlen_ 
18E9    40                        INC         AX 
18EA    50                        PUSH        AX 
18EB    8D 47 01                  LEA         AX,0x1[BX] 
18EE    89 F3                     MOV         BX,SI 
18F0    8B 8E 9A 04               MOV         CX,word ptr 0x49a[BP] 
18F4    89 CA                     MOV         DX,CX 
18F6    9A 00 00 00 00            CALL        memmove_ 
18FB    E9 76 FF                  JMP         L$245 
18FE                          L$253:
18FE    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
1902    80 3C 23                  CMP         byte ptr [SI],0x23 
1905    75 5D                     JNE         L$258 
1907    89 FB                     MOV         BX,DI 
1909    8B 8E A2 04               MOV         CX,word ptr 0x4a2[BP] 
190D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1910    8C D2                     MOV         DX,SS 
1912    9A 00 00 00 00            CALL        strcpy_ 
1917    BB 23 00                  MOV         BX,0x0023 
191A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
191D    8C D2                     MOV         DX,SS 
191F    9A 00 00 00 00            CALL        strchr_ 
1924    89 C3                     MOV         BX,AX 
1926    85 D2                     TEST        DX,DX 
1928    75 04                     JNE         L$254 
192A    85 C0                     TEST        AX,AX 
192C    74 05                     JE          L$255 
192E                          L$254:
192E    8E DA                     MOV         DS,DX 
1930    C6 07 00                  MOV         byte ptr [BX],0x00 
1933                          L$255:
1933    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1936    8C D2                     MOV         DX,SS 
1938    9A 00 00 00 00            CALL        strlen_ 
193D    8C D2                     MOV         DX,SS 
193F    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1942    89 F3                     MOV         BX,SI 
1944    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1948    9A 00 00 00 00            CALL        strcpy_ 
194D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1950    16                        PUSH        SS 
1951    1F                        POP         DS 
1952    EB 01                     JMP         L$257 
1954                          L$256:
1954    43                        INC         BX 
1955                          L$257:
1955    8A 07                     MOV         AL,byte ptr [BX] 
1957    84 C0                     TEST        AL,AL 
1959    74 0C                     JE          L$259 
195B    3C 5C                     CMP         AL,0x5c 
195D    75 F5                     JNE         L$256 
195F    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1962    EB F0                     JMP         L$256 
1964                          L$258:
1964    E9 92 01                  JMP         L$279 
1967                          L$259:
1967    BB 58 02                  MOV         BX,offset L$425 
196A    B9 00 00                  MOV         CX,HTTP_DATA2 
196D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1970    8C D2                     MOV         DX,SS 
1972    9A 00 00 00 00            CALL        strstr_ 
1977    85 D2                     TEST        DX,DX 
1979    75 04                     JNE         L$260 
197B    85 C0                     TEST        AX,AX 
197D    74 0D                     JE          L$261 
197F                          L$260:
197F    89 C3                     MOV         BX,AX 
1981    43                        INC         BX 
1982    43                        INC         BX 
1983    89 D1                     MOV         CX,DX 
1985    9A 00 00 00 00            CALL        strcpy_ 
198A    EB DB                     JMP         L$259 
198C                          L$261:
198C    BB 5C 02                  MOV         BX,offset L$426 
198F    B9 00 00                  MOV         CX,HTTP_DATA2 
1992    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1995    8C D2                     MOV         DX,SS 
1997    9A 00 00 00 00            CALL        strstr_ 
199C    89 86 C2 04               MOV         word ptr 0x4c2[BP],AX 
19A0    89 D7                     MOV         DI,DX 
19A2    BB 61 02                  MOV         BX,offset L$427 
19A5    B9 00 00                  MOV         CX,HTTP_DATA2 
19A8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19AB    8C D2                     MOV         DX,SS 
19AD    9A 00 00 00 00            CALL        strstr_ 
19B2    89 C3                     MOV         BX,AX 
19B4    89 86 B4 04               MOV         word ptr 0x4b4[BP],AX 
19B8    85 D2                     TEST        DX,DX 
19BA    75 04                     JNE         L$262 
19BC    85 C0                     TEST        AX,AX 
19BE    74 07                     JE          L$263 
19C0                          L$262:
19C0    83 C3 03                  ADD         BX,0x0003 
19C3    89 9E B4 04               MOV         word ptr 0x4b4[BP],BX 
19C7                          L$263:
19C7    85 FF                     TEST        DI,DI 
19C9    75 07                     JNE         L$264 
19CB    83 BE C2 04 00            CMP         word ptr 0x4c2[BP],0x0000 
19D0    74 28                     JE          L$266 
19D2                          L$264:
19D2    8B 86 C2 04               MOV         AX,word ptr 0x4c2[BP] 
19D6    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19D9    76 1F                     JBE         L$266 
19DB    89 BE 9C 04               MOV         word ptr 0x49c[BP],DI 
19DF    89 C6                     MOV         SI,AX 
19E1    4E                        DEC         SI 
19E2    8E 9E 9C 04               MOV         DS,word ptr 0x49c[BP] 
19E6                          L$265:
19E6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19EA    76 11                     JBE         L$267 
19EC    80 3C 2F                  CMP         byte ptr [SI],0x2f 
19EF    74 0C                     JE          L$267 
19F1    3B B6 B4 04               CMP         SI,word ptr 0x4b4[BP] 
19F5    76 06                     JBE         L$267 
19F7    4E                        DEC         SI 
19F8    EB EC                     JMP         L$265 
19FA                          L$266:
19FA    E9 72 00                  JMP         L$271 
19FD                          L$267:
19FD    8E 9E 9C 04               MOV         DS,word ptr 0x49c[BP] 
1A01    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1A04    75 06                     JNE         L$268 
1A06    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A0A    77 37                     JA          L$270 
1A0C                          L$268:
1A0C    85 FF                     TEST        DI,DI 
1A0E    75 07                     JNE         L$269 
1A10    83 BE C2 04 00            CMP         word ptr 0x4c2[BP],0x0000 
1A15    74 58                     JE          L$271 
1A17                          L$269:
1A17    8B 9E C2 04               MOV         BX,word ptr 0x4c2[BP] 
1A1B    83 C3 03                  ADD         BX,0x0003 
1A1E    89 F9                     MOV         CX,DI 
1A20    8B 86 C2 04               MOV         AX,word ptr 0x4c2[BP] 
1A24    89 FA                     MOV         DX,DI 
1A26    9A 00 00 00 00            CALL        strcpy_ 
1A2B    BB 6A 02                  MOV         BX,offset L$429 
1A2E    B9 00 00                  MOV         CX,HTTP_DATA2 
1A31    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A34    8C D2                     MOV         DX,SS 
1A36    9A 00 00 00 00            CALL        strstr_ 
1A3B    89 86 C2 04               MOV         word ptr 0x4c2[BP],AX 
1A3F    89 D7                     MOV         DI,DX 
1A41    EB C9                     JMP         L$268 
1A43                          L$270:
1A43    8B 9E C2 04               MOV         BX,word ptr 0x4c2[BP] 
1A47    83 C3 03                  ADD         BX,0x0003 
1A4A    89 F9                     MOV         CX,DI 
1A4C    89 F0                     MOV         AX,SI 
1A4E    8C DA                     MOV         DX,DS 
1A50    9A 00 00 00 00            CALL        strcpy_ 
1A55    BB 65 02                  MOV         BX,offset L$428 
1A58    B9 00 00                  MOV         CX,HTTP_DATA2 
1A5B    89 F0                     MOV         AX,SI 
1A5D    8B 96 9C 04               MOV         DX,word ptr 0x49c[BP] 
1A61    9A 00 00 00 00            CALL        strstr_ 
1A66    89 86 C2 04               MOV         word ptr 0x4c2[BP],AX 
1A6A    89 D7                     MOV         DI,DX 
1A6C    E9 58 FF                  JMP         L$263 
1A6F                          L$271:
1A6F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A72    8C 96 A6 04               MOV         word ptr 0x4a6[BP],SS 
1A76    16                        PUSH        SS 
1A77    07                        POP         ES 
1A78    EB 01                     JMP         L$273 
1A7A                          L$272:
1A7A    43                        INC         BX 
1A7B                          L$273:
1A7B    8E 9E A6 04               MOV         DS,word ptr 0x4a6[BP] 
1A7F    80 3F 00                  CMP         byte ptr [BX],0x00 
1A82    74 4F                     JE          L$277 
1A84    89 D9                     MOV         CX,BX 
1A86    8C D8                     MOV         AX,DS 
1A88    8C 9E C4 04               MOV         word ptr 0x4c4[BP],DS 
1A8C    8D BE 84 04               LEA         DI,0x484[BP] 
1A90    16                        PUSH        SS 
1A91    1F                        POP         DS 
1A92    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1A95    A5                        MOVSW       
1A96    A5                        MOVSW       
1A97    A4                        MOVSB       
1A98    8E D8                     MOV         DS,AX 
1A9A    80 3F 26                  CMP         byte ptr [BX],0x26 
1A9D    75 DB                     JNE         L$272 
1A9F    31 F6                     XOR         SI,SI 
1AA1    8E 9E C4 04               MOV         DS,word ptr 0x4c4[BP] 
1AA5    EB 10                     JMP         L$276 
1AA7                          L$274:
1AA7    30 E4                     XOR         AH,AH 
1AA9    89 C2                     MOV         DX,AX 
1AAB                          L$275:
1AAB    3A 92 84 04               CMP         DL,byte ptr 0x484[BP+SI] 
1AAF    75 C9                     JNE         L$272 
1AB1    46                        INC         SI 
1AB2    83 FE 04                  CMP         SI,0x0004 
1AB5    7D 1F                     JGE         L$278 
1AB7                          L$276:
1AB7    89 CF                     MOV         DI,CX 
1AB9    01 F7                     ADD         DI,SI 
1ABB    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1ABE    84 C0                     TEST        AL,AL 
1AC0    74 B8                     JE          L$272 
1AC2    3C 41                     CMP         AL,0x41 
1AC4    72 E1                     JB          L$274 
1AC6    3C 5A                     CMP         AL,0x5a 
1AC8    77 DD                     JA          L$274 
1ACA    30 E4                     XOR         AH,AH 
1ACC    89 C2                     MOV         DX,AX 
1ACE    83 C2 20                  ADD         DX,0x0020 
1AD1    EB D8                     JMP         L$275 
1AD3                          L$277:
1AD3    E9 3F 03                  JMP         L$324 
1AD6                          L$278:
1AD6    8D 77 05                  LEA         SI,0x5[BX] 
1AD9    89 F0                     MOV         AX,SI 
1ADB    8B 96 A6 04               MOV         DX,word ptr 0x4a6[BP] 
1ADF    9A 00 00 00 00            CALL        strlen_ 
1AE4    40                        INC         AX 
1AE5    50                        PUSH        AX 
1AE6    8D 47 01                  LEA         AX,0x1[BX] 
1AE9    89 F3                     MOV         BX,SI 
1AEB    8B 8E A6 04               MOV         CX,word ptr 0x4a6[BP] 
1AEF    89 CA                     MOV         DX,CX 
1AF1    9A 00 00 00 00            CALL        memmove_ 
1AF6    E9 76 FF                  JMP         L$271 
1AF9                          L$279:
1AF9    BB 3F 00                  MOV         BX,0x003f 
1AFC    89 F8                     MOV         AX,DI 
1AFE    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B02    9A 00 00 00 00            CALL        strchr_ 
1B07    89 C1                     MOV         CX,AX 
1B09    85 D2                     TEST        DX,DX 
1B0B    75 04                     JNE         L$280 
1B0D    85 C0                     TEST        AX,AX 
1B0F    74 43                     JE          L$284 
1B11                          L$280:
1B11    BB 2F 00                  MOV         BX,0x002f 
1B14    89 F8                     MOV         AX,DI 
1B16    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B1A    9A 00 00 00 00            CALL        strchr_ 
1B1F                          L$281:
1B1F    89 86 A4 04               MOV         word ptr 0x4a4[BP],AX 
1B23    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1B27    83 BE B0 04 00            CMP         word ptr 0x4b0[BP],0x0000 
1B2C    75 07                     JNE         L$282 
1B2E    83 BE A4 04 00            CMP         word ptr 0x4a4[BP],0x0000 
1B33    74 40                     JE          L$286 
1B35                          L$282:
1B35    8B 86 A4 04               MOV         AX,word ptr 0x4a4[BP] 
1B39    40                        INC         AX 
1B3A    BB 2F 00                  MOV         BX,0x002f 
1B3D    8B 96 B0 04               MOV         DX,word ptr 0x4b0[BP] 
1B41    9A 00 00 00 00            CALL        strchr_ 
1B46    85 D2                     TEST        DX,DX 
1B48    75 04                     JNE         L$283 
1B4A    85 C0                     TEST        AX,AX 
1B4C    74 68                     JE          L$289 
1B4E                          L$283:
1B4E    39 C8                     CMP         AX,CX 
1B50    73 64                     JAE         L$289 
1B52    EB CB                     JMP         L$281 
1B54                          L$284:
1B54    BB 78 02                  MOV         BX,offset L$432 
1B57    B9 00 00                  MOV         CX,HTTP_DATA2 
1B5A    89 F8                     MOV         AX,DI 
1B5C    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B60    9A 00 00 00 00            CALL        strstr_ 
1B65    85 D2                     TEST        DX,DX 
1B67    75 04                     JNE         L$285 
1B69    85 C0                     TEST        AX,AX 
1B6B    74 0A                     JE          L$287 
1B6D                          L$285:
1B6D    05 03 00                  ADD         AX,0x0003 
1B70    BB 2F 00                  MOV         BX,0x002f 
1B73    EB 0B                     JMP         L$288 
1B75                          L$286:
1B75    EB 3F                     JMP         L$289 
1B77                          L$287:
1B77    BB 2F 00                  MOV         BX,0x002f 
1B7A    89 F8                     MOV         AX,DI 
1B7C    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1B80                          L$288:
1B80    9A 00 00 00 00            CALL        strrchr_ 
1B85    89 86 A4 04               MOV         word ptr 0x4a4[BP],AX 
1B89    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1B8D    83 BE B0 04 00            CMP         word ptr 0x4b0[BP],0x0000 
1B92    75 22                     JNE         L$289 
1B94    83 BE A4 04 00            CMP         word ptr 0x4a4[BP],0x0000 
1B99    75 1B                     JNE         L$289 
1B9B    89 F8                     MOV         AX,DI 
1B9D    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1BA1    9A 00 00 00 00            CALL        strlen_ 
1BA6    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1BAA    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1BAE    89 FA                     MOV         DX,DI 
1BB0    01 C2                     ADD         DX,AX 
1BB2    89 96 A4 04               MOV         word ptr 0x4a4[BP],DX 
1BB6                          L$289:
1BB6    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
1BBA    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1BBD    75 40                     JNE         L$294 
1BBF    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
1BC3                          L$290:
1BC3    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1BC6    75 03                     JNE         L$291 
1BC8    46                        INC         SI 
1BC9    EB F8                     JMP         L$290 
1BCB                          L$291:
1BCB    BB 7C 02                  MOV         BX,offset L$433 
1BCE    B9 00 00                  MOV         CX,HTTP_DATA2 
1BD1    89 F8                     MOV         AX,DI 
1BD3    8B 96 A2 04               MOV         DX,word ptr 0x4a2[BP] 
1BD7    9A 00 00 00 00            CALL        strstr_ 
1BDC    85 D2                     TEST        DX,DX 
1BDE    75 04                     JNE         L$292 
1BE0    85 C0                     TEST        AX,AX 
1BE2    74 1B                     JE          L$294 
1BE4                          L$292:
1BE4    05 03 00                  ADD         AX,0x0003 
1BE7    BB 2F 00                  MOV         BX,0x002f 
1BEA    9A 00 00 00 00            CALL        strchr_ 
1BEF    85 D2                     TEST        DX,DX 
1BF1    75 04                     JNE         L$293 
1BF3    85 C0                     TEST        AX,AX 
1BF5    74 08                     JE          L$294 
1BF7                          L$293:
1BF7    89 86 A4 04               MOV         word ptr 0x4a4[BP],AX 
1BFB    89 96 B0 04               MOV         word ptr 0x4b0[BP],DX 
1BFF                          L$294:
1BFF    83 BE B0 04 00            CMP         word ptr 0x4b0[BP],0x0000 
1C04    75 07                     JNE         L$295 
1C06    83 BE A4 04 00            CMP         word ptr 0x4a4[BP],0x0000 
1C0B    74 40                     JE          L$300 
1C0D                          L$295:
1C0D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C10    16                        PUSH        SS 
1C11    1F                        POP         DS 
1C12    8B 8E A2 04               MOV         CX,word ptr 0x4a2[BP] 
1C16    8E C1                     MOV         ES,CX 
1C18    EB 08                     JMP         L$297 
1C1A                          L$296:
1C1A    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1C1D    88 17                     MOV         byte ptr [BX],DL 
1C1F    89 C3                     MOV         BX,AX 
1C21    47                        INC         DI 
1C22                          L$297:
1C22    8D 47 01                  LEA         AX,0x1[BX] 
1C25    3B 8E B0 04               CMP         CX,word ptr 0x4b0[BP] 
1C29    75 EF                     JNE         L$296 
1C2B    3B BE A4 04               CMP         DI,word ptr 0x4a4[BP] 
1C2F    75 E9                     JNE         L$296 
1C31    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1C34    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
1C38    89 C3                     MOV         BX,AX 
1C3A    8E C2                     MOV         ES,DX 
1C3C    EB 04                     JMP         L$299 
1C3E                          L$298:
1C3E    88 07                     MOV         byte ptr [BX],AL 
1C40    43                        INC         BX 
1C41    46                        INC         SI 
1C42                          L$299:
1C42    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1C45    84 C0                     TEST        AL,AL 
1C47    75 F5                     JNE         L$298 
1C49    88 07                     MOV         byte ptr [BX],AL 
1C4B    EB 20                     JMP         L$301 
1C4D                          L$300:
1C4D    BB 80 02                  MOV         BX,offset L$434 
1C50    B9 00 00                  MOV         CX,HTTP_DATA2 
1C53    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C56    8C D2                     MOV         DX,SS 
1C58    9A 00 00 00 00            CALL        strcpy_ 
1C5D    89 F3                     MOV         BX,SI 
1C5F    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1C63    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
1C66    8C D2                     MOV         DX,SS 
1C68    9A 00 00 00 00            CALL        strcpy_ 
1C6D                          L$301:
1C6D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C70    16                        PUSH        SS 
1C71    1F                        POP         DS 
1C72    EB 01                     JMP         L$303 
1C74                          L$302:
1C74    43                        INC         BX 
1C75                          L$303:
1C75    8A 07                     MOV         AL,byte ptr [BX] 
1C77    84 C0                     TEST        AL,AL 
1C79    74 09                     JE          L$304 
1C7B    3C 5C                     CMP         AL,0x5c 
1C7D    75 F5                     JNE         L$302 
1C7F    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1C82    EB F0                     JMP         L$302 
1C84                          L$304:
1C84    BB 58 02                  MOV         BX,offset L$425 
1C87    B9 00 00                  MOV         CX,HTTP_DATA2 
1C8A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C8D    8C D2                     MOV         DX,SS 
1C8F    9A 00 00 00 00            CALL        strstr_ 
1C94    85 D2                     TEST        DX,DX 
1C96    75 04                     JNE         L$305 
1C98    85 C0                     TEST        AX,AX 
1C9A    74 0D                     JE          L$306 
1C9C                          L$305:
1C9C    89 C3                     MOV         BX,AX 
1C9E    43                        INC         BX 
1C9F    43                        INC         BX 
1CA0    89 D1                     MOV         CX,DX 
1CA2    9A 00 00 00 00            CALL        strcpy_ 
1CA7    EB DB                     JMP         L$304 
1CA9                          L$306:
1CA9    BB 5C 02                  MOV         BX,offset L$426 
1CAC    B9 00 00                  MOV         CX,HTTP_DATA2 
1CAF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CB2    8C D2                     MOV         DX,SS 
1CB4    9A 00 00 00 00            CALL        strstr_ 
1CB9    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1CBD    89 D7                     MOV         DI,DX 
1CBF    BB 61 02                  MOV         BX,offset L$427 
1CC2    B9 00 00                  MOV         CX,HTTP_DATA2 
1CC5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CC8    8C D2                     MOV         DX,SS 
1CCA    9A 00 00 00 00            CALL        strstr_ 
1CCF    89 C3                     MOV         BX,AX 
1CD1    89 86 BC 04               MOV         word ptr 0x4bc[BP],AX 
1CD5    85 D2                     TEST        DX,DX 
1CD7    75 04                     JNE         L$307 
1CD9    85 C0                     TEST        AX,AX 
1CDB    74 07                     JE          L$308 
1CDD                          L$307:
1CDD    83 C3 03                  ADD         BX,0x0003 
1CE0    89 9E BC 04               MOV         word ptr 0x4bc[BP],BX 
1CE4                          L$308:
1CE4    85 FF                     TEST        DI,DI 
1CE6    75 07                     JNE         L$309 
1CE8    83 BE A8 04 00            CMP         word ptr 0x4a8[BP],0x0000 
1CED    74 28                     JE          L$311 
1CEF                          L$309:
1CEF    8B 86 A8 04               MOV         AX,word ptr 0x4a8[BP] 
1CF3    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CF6    76 1F                     JBE         L$311 
1CF8    89 BE AA 04               MOV         word ptr 0x4aa[BP],DI 
1CFC    89 C6                     MOV         SI,AX 
1CFE    4E                        DEC         SI 
1CFF    8E 9E AA 04               MOV         DS,word ptr 0x4aa[BP] 
1D03                          L$310:
1D03    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D07    76 11                     JBE         L$312 
1D09    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1D0C    74 0C                     JE          L$312 
1D0E    3B B6 BC 04               CMP         SI,word ptr 0x4bc[BP] 
1D12    76 06                     JBE         L$312 
1D14    4E                        DEC         SI 
1D15    EB EC                     JMP         L$310 
1D17                          L$311:
1D17    E9 72 00                  JMP         L$316 
1D1A                          L$312:
1D1A    8E 9E AA 04               MOV         DS,word ptr 0x4aa[BP] 
1D1E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1D21    75 06                     JNE         L$313 
1D23    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D27    77 37                     JA          L$315 
1D29                          L$313:
1D29    85 FF                     TEST        DI,DI 
1D2B    75 07                     JNE         L$314 
1D2D    83 BE A8 04 00            CMP         word ptr 0x4a8[BP],0x0000 
1D32    74 58                     JE          L$316 
1D34                          L$314:
1D34    8B 9E A8 04               MOV         BX,word ptr 0x4a8[BP] 
1D38    83 C3 03                  ADD         BX,0x0003 
1D3B    89 F9                     MOV         CX,DI 
1D3D    8B 86 A8 04               MOV         AX,word ptr 0x4a8[BP] 
1D41    89 FA                     MOV         DX,DI 
1D43    9A 00 00 00 00            CALL        strcpy_ 
1D48    BB 6A 02                  MOV         BX,offset L$429 
1D4B    B9 00 00                  MOV         CX,HTTP_DATA2 
1D4E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D51    8C D2                     MOV         DX,SS 
1D53    9A 00 00 00 00            CALL        strstr_ 
1D58    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1D5C    89 D7                     MOV         DI,DX 
1D5E    EB C9                     JMP         L$313 
1D60                          L$315:
1D60    8B 9E A8 04               MOV         BX,word ptr 0x4a8[BP] 
1D64    83 C3 03                  ADD         BX,0x0003 
1D67    89 F9                     MOV         CX,DI 
1D69    89 F0                     MOV         AX,SI 
1D6B    8C DA                     MOV         DX,DS 
1D6D    9A 00 00 00 00            CALL        strcpy_ 
1D72    BB 65 02                  MOV         BX,offset L$428 
1D75    B9 00 00                  MOV         CX,HTTP_DATA2 
1D78    89 F0                     MOV         AX,SI 
1D7A    8B 96 AA 04               MOV         DX,word ptr 0x4aa[BP] 
1D7E    9A 00 00 00 00            CALL        strstr_ 
1D83    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1D87    89 D7                     MOV         DI,DX 
1D89    E9 58 FF                  JMP         L$308 
1D8C                          L$316:
1D8C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D8F    8C 96 B6 04               MOV         word ptr 0x4b6[BP],SS 
1D93    16                        PUSH        SS 
1D94    07                        POP         ES 
1D95    EB 01                     JMP         L$318 
1D97                          L$317:
1D97    43                        INC         BX 
1D98                          L$318:
1D98    8E 9E B6 04               MOV         DS,word ptr 0x4b6[BP] 
1D9C    80 3F 00                  CMP         byte ptr [BX],0x00 
1D9F    74 4F                     JE          L$322 
1DA1    89 D9                     MOV         CX,BX 
1DA3    8C D8                     MOV         AX,DS 
1DA5    8C 9E CA 04               MOV         word ptr 0x4ca[BP],DS 
1DA9    8D BE 7E 04               LEA         DI,0x47e[BP] 
1DAD    16                        PUSH        SS 
1DAE    1F                        POP         DS 
1DAF    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1DB2    A5                        MOVSW       
1DB3    A5                        MOVSW       
1DB4    A4                        MOVSB       
1DB5    8E D8                     MOV         DS,AX 
1DB7    80 3F 26                  CMP         byte ptr [BX],0x26 
1DBA    75 DB                     JNE         L$317 
1DBC    31 F6                     XOR         SI,SI 
1DBE    8E 9E CA 04               MOV         DS,word ptr 0x4ca[BP] 
1DC2    EB 10                     JMP         L$321 
1DC4                          L$319:
1DC4    30 E4                     XOR         AH,AH 
1DC6    89 C2                     MOV         DX,AX 
1DC8                          L$320:
1DC8    3A 92 7E 04               CMP         DL,byte ptr 0x47e[BP+SI] 
1DCC    75 C9                     JNE         L$317 
1DCE    46                        INC         SI 
1DCF    83 FE 04                  CMP         SI,0x0004 
1DD2    7D 1E                     JGE         L$323 
1DD4                          L$321:
1DD4    89 CF                     MOV         DI,CX 
1DD6    01 F7                     ADD         DI,SI 
1DD8    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1DDB    84 C0                     TEST        AL,AL 
1DDD    74 B8                     JE          L$317 
1DDF    3C 41                     CMP         AL,0x41 
1DE1    72 E1                     JB          L$319 
1DE3    3C 5A                     CMP         AL,0x5a 
1DE5    77 DD                     JA          L$319 
1DE7    30 E4                     XOR         AH,AH 
1DE9    89 C2                     MOV         DX,AX 
1DEB    83 C2 20                  ADD         DX,0x0020 
1DEE    EB D8                     JMP         L$320 
1DF0                          L$322:
1DF0    EB 23                     JMP         L$324 
1DF2                          L$323:
1DF2    8D 77 05                  LEA         SI,0x5[BX] 
1DF5    89 F0                     MOV         AX,SI 
1DF7    8B 96 B6 04               MOV         DX,word ptr 0x4b6[BP] 
1DFB    9A 00 00 00 00            CALL        strlen_ 
1E00    40                        INC         AX 
1E01    50                        PUSH        AX 
1E02    8D 47 01                  LEA         AX,0x1[BX] 
1E05    89 F3                     MOV         BX,SI 
1E07    8B 8E B6 04               MOV         CX,word ptr 0x4b6[BP] 
1E0B    89 CA                     MOV         DX,CX 
1E0D    9A 00 00 00 00            CALL        memmove_ 
1E12    E9 77 FF                  JMP         L$316 
1E15                          L$324:
1E15    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E18    8C D0                     MOV         AX,SS 
1E1A    89 F3                     MOV         BX,SI 
1E1C    89 C1                     MOV         CX,AX 
1E1E    8C D2                     MOV         DX,SS 
1E20    8D 46 7E                  LEA         AX,0x7e[BP] 
1E23    9A 00 00 00 00            CALL        strcpy_ 
1E28    B8 00 02                  MOV         AX,0x0200 
1E2B    50                        PUSH        AX 
1E2C    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1E2F    05 5E 04                  ADD         AX,0x045e 
1E32    8C D1                     MOV         CX,SS 
1E34    8D 5E 7E                  LEA         BX,0x7e[BP] 
1E37    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1E3A    9A 00 00 00 00            CALL        strncpy_ 
1E3F    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1E42    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1E45    C6 87 5D 06 00            MOV         byte ptr 0x65d[BX],0x00 
1E4A    8A 87 AE 08               MOV         AL,byte ptr 0x8ae[BX] 
1E4E    88 87 5E 06               MOV         byte ptr 0x65e[BX],AL 
1E52    8B 87 5C 04               MOV         AX,word ptr 0x45c[BX] 
1E56    3D 2F 01                  CMP         AX,0x012f 
1E59    74 17                     JE          L$326 
1E5B    3D 2D 01                  CMP         AX,0x012d 
1E5E    74 05                     JE          L$325 
1E60    3D 2E 01                  CMP         AX,0x012e 
1E63    75 66                     JNE         L$328 
1E65                          L$325:
1E65    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1E68    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1E6B    80 BF AE 08 01            CMP         byte ptr 0x8ae[BX],0x01 
1E70    75 59                     JNE         L$328 
1E72                          L$326:
1E72    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1E75    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1E78    C6 87 5E 06 00            MOV         byte ptr 0x65e[BX],0x00 
1E7D    EB 4C                     JMP         L$328 
1E7F                          L$327:
1E7F    B8 0F 00                  MOV         AX,0x000f 
1E82    50                        PUSH        AX 
1E83    BB 88 02                  MOV         BX,offset L$435 
1E86    B9 00 00                  MOV         CX,HTTP_DATA2 
1E89    89 F0                     MOV         AX,SI 
1E8B    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1E8E    9A 00 00 00 00            CALL        strnicmp_ 
1E93    85 C0                     TEST        AX,AX 
1E95    75 37                     JNE         L$329 
1E97    B8 0A 00                  MOV         AX,0x000a 
1E9A    50                        PUSH        AX 
1E9B    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1E9E    05 93 06                  ADD         AX,0x0693 
1EA1    31 DB                     XOR         BX,BX 
1EA3    31 C9                     XOR         CX,CX 
1EA5    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1EA8    9A 00 00 00 00            CALL        strtol_ 
1EAD    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1EB0    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1EB3    89 87 92 08               MOV         word ptr 0x892[BX],AX 
1EB7    89 97 94 08               MOV         word ptr 0x894[BX],DX 
1EBB    8B 97 92 08               MOV         DX,word ptr 0x892[BX] 
1EBF    8B 87 94 08               MOV         AX,word ptr 0x894[BX] 
1EC3    89 97 96 08               MOV         word ptr 0x896[BX],DX 
1EC7    89 87 98 08               MOV         word ptr 0x898[BX],AX 
1ECB                          L$328:
1ECB    E9 CB 00                  JMP         L$340 
1ECE                          L$329:
1ECE    BB 98 02                  MOV         BX,offset L$436 
1ED1    B9 00 00                  MOV         CX,HTTP_DATA2 
1ED4    89 F0                     MOV         AX,SI 
1ED6    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1ED9    9A 00 00 00 00            CALL        stricmp_ 
1EDE    85 C0                     TEST        AX,AX 
1EE0    75 0D                     JNE         L$330 
1EE2    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1EE5    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1EE8    C6 87 A8 08 01            MOV         byte ptr 0x8a8[BX],0x01 
1EED    EB DC                     JMP         L$328 
1EEF                          L$330:
1EEF    B8 0D 00                  MOV         AX,0x000d 
1EF2    50                        PUSH        AX 
1EF3    BB B3 02                  MOV         BX,offset L$437 
1EF6    B9 00 00                  MOV         CX,HTTP_DATA2 
1EF9    89 F0                     MOV         AX,SI 
1EFB    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1EFE    9A 00 00 00 00            CALL        strnicmp_ 
1F03    85 C0                     TEST        AX,AX 
1F05    75 1D                     JNE         L$331 
1F07    B8 20 00                  MOV         AX,0x0020 
1F0A    50                        PUSH        AX 
1F0B    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1F0E    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1F11    81 C3 92 06               ADD         BX,0x0692 
1F15    89 CA                     MOV         DX,CX 
1F17    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1F1A    05 5F 06                  ADD         AX,0x065f 
1F1D    9A 00 00 00 00            CALL        strncpy_ 
1F22    EB A7                     JMP         L$328 
1F24                          L$331:
1F24    B8 0B 00                  MOV         AX,0x000b 
1F27    50                        PUSH        AX 
1F28    BB C1 02                  MOV         BX,offset L$438 
1F2B    B9 00 00                  MOV         CX,HTTP_DATA2 
1F2E    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1F31    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1F34    05 84 06                  ADD         AX,0x0684 
1F37    9A 00 00 00 00            CALL        strnicmp_ 
1F3C    85 C0                     TEST        AX,AX 
1F3E    75 59                     JNE         L$340 
1F40    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1F43    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1F46    81 C3 8F 06               ADD         BX,0x068f 
1F4A    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1F4D    89 CA                     MOV         DX,CX 
1F4F    0E                        PUSH        CS 
1F50    E8 00 00                  CALL        void far HTTPRequest::StoreCookie( char const far * ) 
1F53    EB 44                     JMP         L$340 
1F55                          L$332:
1F55    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
1F58    3C 10                     CMP         AL,0x10 
1F5A    72 1E                     JB          L$336 
1F5C    77 03                     JA          L$333 
1F5E    E9 5B F0                  JMP         L$145 
1F61                          L$333:
1F61    8D B7 84 06               LEA         SI,0x684[BX] 
1F65    3C 14                     CMP         AL,0x14 
1F67    75 03                     JNE         L$334 
1F69    E9 25 F4                  JMP         L$187 
1F6C                          L$334:
1F6C    3C 13                     CMP         AL,0x13 
1F6E    75 03                     JNE         L$335 
1F70    E9 66 F3                  JMP         L$177 
1F73                          L$335:
1F73    3C 11                     CMP         AL,0x11 
1F75    75 22                     JNE         L$340 
1F77    E9 AF F0                  JMP         L$151 
1F7A                          L$336:
1F7A    3C 0F                     CMP         AL,0x0f 
1F7C    75 03                     JNE         L$337 
1F7E    E9 B2 EF                  JMP         L$141 
1F81                          L$337:
1F81    3C 0D                     CMP         AL,0x0d 
1F83    75 03                     JNE         L$338 
1F85    E9 7A EF                  JMP         L$140 
1F88                          L$338:
1F88    3C 0C                     CMP         AL,0x0c 
1F8A    75 0D                     JNE         L$340 
1F8C    E9 18 EF                  JMP         L$131 
1F8F                          L$339:
1F8F    8A 07                     MOV         AL,byte ptr [BX] 
1F91    3C 02                     CMP         AL,0x02 
1F93    74 04                     JE          L$340 
1F95    3C 01                     CMP         AL,0x01 
1F97    74 BC                     JE          L$332 
1F99                          L$340:
1F99    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1F9C    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1F9F    80 7F 01 16               CMP         byte ptr 0x1[BX],0x16 
1FA3    75 12                     JNE         L$341 
1FA5    89 D8                     MOV         AX,BX 
1FA7    8C DA                     MOV         DX,DS 
1FA9    0E                        PUSH        CS 
1FAA    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
1FAD    84 C0                     TEST        AL,AL 
1FAF    74 06                     JE          L$341 
1FB1    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1FB4    E9 6E F4                  JMP         L$194 
1FB7                          L$341:
1FB7    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1FBA    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1FBD    80 7F 01 17               CMP         byte ptr 0x1[BX],0x17 
1FC1    75 40                     JNE         L$344 
1FC3                          L$342:
1FC3    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1FC6    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1FC9    0E                        PUSH        CS 
1FCA    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
1FCD    84 C0                     TEST        AL,AL 
1FCF    74 32                     JE          L$344 
1FD1    B8 10 00                  MOV         AX,0x0010 
1FD4    50                        PUSH        AX 
1FD5    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1FD8    05 84 06                  ADD         AX,0x0684 
1FDB    31 DB                     XOR         BX,BX 
1FDD    31 C9                     XOR         CX,CX 
1FDF    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1FE2    9A 00 00 00 00            CALL        strtol_ 
1FE7    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1FEA    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1FED    89 87 A4 08               MOV         word ptr 0x8a4[BX],AX 
1FF1    89 97 A6 08               MOV         word ptr 0x8a6[BX],DX 
1FF5    89 D0                     MOV         AX,DX 
1FF7    0B 87 A4 08               OR          AX,word ptr 0x8a4[BX] 
1FFB    74 03                     JE          L$343 
1FFD    E9 2C F4                  JMP         L$195 
2000                          L$343:
2000    C6 07 03                  MOV         byte ptr [BX],0x03 
2003                          L$344:
2003    8D A6 CC 04               LEA         SP,0x4cc[BP] 
2007    E9 6E E3                  JMP         L$27 

Routine Size: 4585 bytes,    Routine Base: HTTP_TEXT + 0E21

200A                          bool far HTTPRequest::ReadLine():
200A    53                        PUSH        BX 
200B    51                        PUSH        CX 
200C    56                        PUSH        SI 
200D    57                        PUSH        DI 
200E    55                        PUSH        BP 
200F    89 E5                     MOV         BP,SP 
2011    83 EC 08                  SUB         SP,0x0008 
2014    89 C6                     MOV         SI,AX 
2016    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2019    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
201D    8E DA                     MOV         DS,DX 
201F    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
2023    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
2027    85 C0                     TEST        AX,AX 
2029    75 04                     JNE         L$345 
202B    85 D2                     TEST        DX,DX 
202D    74 53                     JE          L$348 
202F                          L$345:
202F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2032    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
2036    8B 05                     MOV         AX,word ptr [DI] 
2038    89 46 F8                  MOV         word ptr -0x8[BP],AX 
203B    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
203E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2041    B8 01 00                  MOV         AX,0x0001 
2044    50                        PUSH        AX 
2045    8D 9C 84 06               LEA         BX,0x684[SI] 
2049    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
204C    26 03 9C 84 08            ADD         BX,word ptr ES:0x884[SI] 
2051    8C C1                     MOV         CX,ES 
2053    89 F8                     MOV         AX,DI 
2055    8C DA                     MOV         DX,DS 
2057    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
205A    FF 5D 04                  CALL        dword ptr 0x4[DI] 
205D    85 C0                     TEST        AX,AX 
205F    75 26                     JNE         L$349 
2061    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2064    C5 9C 58 04               LDS         BX,dword ptr 0x458[SI] 
2068    C4 3F                     LES         DI,dword ptr [BX] 
206A    89 D8                     MOV         AX,BX 
206C    8C DA                     MOV         DX,DS 
206E    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
2072    84 C0                     TEST        AL,AL 
2074    74 0C                     JE          L$348 
2076                          L$346:
2076    BB 06 00                  MOV         BX,0x0006 
2079    89 F0                     MOV         AX,SI 
207B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
207E                          L$347:
207E    0E                        PUSH        CS 
207F    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
2082                          L$348:
2082    30 C0                     XOR         AL,AL 
2084    E9 EF E2                  JMP         L$26 
2087                          L$349:
2087    7D 12                     JGE         L$350 
2089    B8 00 00                  MOV         AX,HTTP_DATA2 
208C    50                        PUSH        AX 
208D    B8 CD 02                  MOV         AX,offset L$439 
2090    50                        PUSH        AX 
2091    9A 00 00 00 00            CALL        printf_ 
2096    83 C4 04                  ADD         SP,0x0004 
2099    EB DB                     JMP         L$346 
209B                          L$350:
209B    9A 00 00 00 00            CALL        clock_ 
20A0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
20A3    89 84 8E 08               MOV         word ptr 0x88e[SI],AX 
20A7    89 94 90 08               MOV         word ptr 0x890[SI],DX 
20AB    89 F0                     MOV         AX,SI 
20AD    8C DA                     MOV         DX,DS 
20AF    0E                        PUSH        CS 
20B0    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
20B3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
20B6    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
20BA    3D 00 02                  CMP         AX,0x0200 
20BD    7C 0E                     JL          L$351 
20BF    C6 84 83 08 00            MOV         byte ptr 0x883[SI],0x00 
20C4    BB 06 00                  MOV         BX,0x0006 
20C7    89 F0                     MOV         AX,SI 
20C9    8C DA                     MOV         DX,DS 
20CB    EB B1                     JMP         L$347 
20CD                          L$351:
20CD    89 C3                     MOV         BX,AX 
20CF    01 F3                     ADD         BX,SI 
20D1    8A 87 84 06               MOV         AL,byte ptr 0x684[BX] 
20D5    3C 0A                     CMP         AL,0x0a 
20D7    75 2C                     JNE         L$354 
20D9    C6 87 84 06 00            MOV         byte ptr 0x684[BX],0x00 
20DE    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
20E2    3D 01 00                  CMP         AX,0x0001 
20E5    7C 10                     JL          L$352 
20E7    89 F3                     MOV         BX,SI 
20E9    01 C3                     ADD         BX,AX 
20EB    80 BF 83 06 0D            CMP         byte ptr 0x683[BX],0x0d 
20F0    75 05                     JNE         L$352 
20F2    C6 87 83 06 00            MOV         byte ptr 0x683[BX],0x00 
20F7                          L$352:
20F7    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
20FA                          L$353:
20FA    C7 84 84 08 00 00         MOV         word ptr 0x884[SI],0x0000 
2100    B0 01                     MOV         AL,0x01 
2102    E9 71 E2                  JMP         L$26 
2105                          L$354:
2105    84 C0                     TEST        AL,AL 
2107    74 F1                     JE          L$353 
2109    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
210D    74 0B                     JE          L$356 
210F    81 BC 84 08 FF 01         CMP         word ptr 0x884[SI],0x01ff 
2115    7C 03                     JL          L$356 
2117                          L$355:
2117    E9 15 FF                  JMP         L$345 
211A                          L$356:
211A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
211D    FF 84 84 08               INC         word ptr 0x884[SI] 
2121    EB F4                     JMP         L$355 
2123                          L$357:
2123    69 21                                           DW	offset L$359
2125    6F 21                                           DW	offset L$360
2127    75 21                                           DW	offset L$361
2129    7B 21                                           DW	offset L$362
212B    81 21                                           DW	offset L$363
212D    87 21                                           DW	offset L$364
212F    8D 21                                           DW	offset L$365
2131    93 21                                           DW	offset L$366
2133    99 21                                           DW	offset L$367
2135    A5 21                                           DW	offset L$369
2137    9F 21                                           DW	offset L$368
2139                          L$358:
2139    BF 21                                           DW	offset L$371
213B    BF 21                                           DW	offset L$371
213D    1D 22                                           DW	offset L$388
213F    C8 21                                           DW	offset L$374
2141    CF 21                                           DW	offset L$376
2143    CF 21                                           DW	offset L$376
2145    CF 21                                           DW	offset L$376
2147    D4 21                                           DW	offset L$377
2149    D4 21                                           DW	offset L$377
214B    DB 21                                           DW	offset L$379

Routine Size: 323 bytes,    Routine Base: HTTP_TEXT + 200A

214D                          char const far * far HTTPRequest::GetStatusString():
214D    53                        PUSH        BX 
214E    89 C3                     MOV         BX,AX 
2150    8E DA                     MOV         DS,DX 
2152    8A 07                     MOV         AL,byte ptr [BX] 
2154    3C 02                     CMP         AL,0x02 
2156    72 6C                     JB          L$372 
2158    76 6C                     JBE         L$373 
215A    3C 05                     CMP         AL,0x05 
215C    74 6F                     JE          L$375 
215E    3C 04                     CMP         AL,0x04 
2160    74 49                     JE          L$370 
2162    3C 03                     CMP         AL,0x03 
2164    74 73                     JE          L$378 
2166    E9 B4 00                  JMP         L$388 
2169                          L$359:
2169    B8 DC 02                  MOV         AX,offset L$440 
216C    E9 B1 00                  JMP         L$389 
216F                          L$360:
216F    B8 E9 02                  MOV         AX,offset L$441 
2172    E9 AB 00                  JMP         L$389 
2175                          L$361:
2175    B8 FA 02                  MOV         AX,offset L$442 
2178    E9 A5 00                  JMP         L$389 
217B                          L$362:
217B    B8 10 03                  MOV         AX,offset L$443 
217E    E9 9F 00                  JMP         L$389 
2181                          L$363:
2181    B8 28 03                  MOV         AX,offset L$444 
2184    E9 99 00                  JMP         L$389 
2187                          L$364:
2187    B8 42 03                  MOV         AX,offset L$445 
218A    E9 93 00                  JMP         L$389 
218D                          L$365:
218D    B8 5F 03                  MOV         AX,offset L$446 
2190    E9 8D 00                  JMP         L$389 
2193                          L$366:
2193    B8 78 03                  MOV         AX,offset L$447 
2196    E9 87 00                  JMP         L$389 
2199                          L$367:
2199    B8 94 03                  MOV         AX,offset L$448 
219C    E9 81 00                  JMP         L$389 
219F                          L$368:
219F    B8 AA 03                  MOV         AX,offset L$449 
21A2    E9 7B 00                  JMP         L$389 
21A5                          L$369:
21A5    B8 C4 03                  MOV         AX,offset L$450 
21A8    E9 75 00                  JMP         L$389 
21AB                          L$370:
21AB    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
21AE    FE C8                     DEC         AL 
21B0    3C 0A                     CMP         AL,0x0a 
21B2    77 5F                     JA          L$386 
21B4    30 E4                     XOR         AH,AH 
21B6    89 C3                     MOV         BX,AX 
21B8    D1 E3                     SHL         BX,0x01 
21BA    2E FF A7 23 21            JMP         word ptr CS:L$357[BX] 
21BF                          L$371:
21BF    B8 D9 03                  MOV         AX,offset L$451 
21C2    EB 5C                     JMP         L$389 
21C4                          L$372:
21C4    EB 4F                     JMP         L$387 
21C6                          L$373:
21C6    EB 31                     JMP         L$382 
21C8                          L$374:
21C8    B8 F5 03                  MOV         AX,offset L$452 
21CB    EB 53                     JMP         L$389 
21CD                          L$375:
21CD    EB 3F                     JMP         L$385 
21CF                          L$376:
21CF    B8 0A 04                  MOV         AX,offset L$453 
21D2    EB 4C                     JMP         L$389 
21D4                          L$377:
21D4    B8 1A 04                  MOV         AX,offset L$454 
21D7    EB 47                     JMP         L$389 
21D9                          L$378:
21D9    EB 2E                     JMP         L$384 
21DB                          L$379:
21DB    B8 2C 04                  MOV         AX,offset L$455 
21DE    EB 40                     JMP         L$389 
21E0                          L$380:
21E0    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
21E3    2C 0C                     SUB         AL,0x0c 
21E5    3C 09                     CMP         AL,0x09 
21E7    77 34                     JA          L$388 
21E9    30 E4                     XOR         AH,AH 
21EB    89 C3                     MOV         BX,AX 
21ED    D1 E3                     SHL         BX,0x01 
21EF    2E FF A7 39 21            JMP         word ptr CS:L$358[BX] 
21F4                          L$381:
21F4    B8 3E 04                  MOV         AX,offset L$456 
21F7    EB 27                     JMP         L$389 
21F9                          L$382:
21F9    80 7F 01 15               CMP         byte ptr 0x1[BX],0x15 
21FD    75 05                     JNE         L$383 
21FF    B8 46 04                  MOV         AX,offset L$457 
2202    EB 1C                     JMP         L$389 
2204                          L$383:
2204    B8 58 04                  MOV         AX,offset L$458 
2207    EB 17                     JMP         L$389 
2209                          L$384:
2209    B8 65 04                  MOV         AX,offset L$459 
220C    EB 12                     JMP         L$389 
220E                          L$385:
220E    B8 6E 04                  MOV         AX,offset L$460 
2211    EB 0D                     JMP         L$389 
2213                          L$386:
2213    EB 08                     JMP         L$388 
2215                          L$387:
2215    3C 01                     CMP         AL,0x01 
2217    74 C7                     JE          L$380 
2219    84 C0                     TEST        AL,AL 
221B    74 D7                     JE          L$381 
221D                          L$388:
221D    B8 80 04                  MOV         AX,offset L$461 
2220                          L$389:
2220    BA 00 00                  MOV         DX,HTTP_DATA2 
2223    5B                        POP         BX 
2224    CB                        RETF        

Routine Size: 216 bytes,    Routine Base: HTTP_TEXT + 214D

No disassembly errors

List of external references

SYMBOL
-------
__U4M			050C 
AppConfig far App::config
			0539 0860 10BE 
atoi_			0B73 
bool far CookiePathMatches( char const far *, char const far * )
			0965 
bool far CookieTokenFits( char const far *, char const far *, int )
			05F5 060C 06A3 
bool far HTTPRequest::AppendMatchingCookies( char far *, int )
			10B3 
bool far HTTPRequest::IsRedirectResponse() const
			1455 
bool far HTTPRequest::ReadLine()
			12DF 1397 1FAB 1FCB 
bool far HTTPRequest::SendPendingWrites()
			0E73 
bool far HTTPRequest::SendRequestContent()
			0E8B 
bool far IsRecentHTTPActivity( long unsigned )
			0467 04AC 
bool far ParseHTTPStatusCode( char const far *, int far & )
			1363 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			16B1 1898 1A93 1DB0 
char const far * far HeaderValue( char const far * )
			1461 
char const far * far SkipHeaderSpace( char const far * )
			0031 057F 064C 
char far HTTPRequest::void far Update()::.1a::cookieHeader[]
			10A7 10CA 10D5 110A 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			1515 151D 
clock_			015E 0324 041C 09E8 0C5B 0E45 209C 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			1523 1562 156C 158C 15B1 15C7 15F5 1606 1626 1650 168E 1739 1749 1753 1770 1798 17AE 17DC 17ED 180D 1837 1875 190E 191B 1934 1940 194E 196E 1993 19A9 19D7 19E8 1A08 1A32 1A70 1C0E 1C54 1C64 1C6E 1C8B 1CB0 1CC6 1CF4 1D05 1D25 1D4F 1D8D 1E16 
getenv_			0A68 
int far nextCookieSlot	07C8 07D0 07DB 
isdigit_		011A 
memmove_		1710 18F7 1AF2 1E0E 
NetworkDriver far * far Platform::network
			0DD5 0EAA 0F05 0F36 
printf_			2092 
StoredCookie far httpCookies[]
			0716 0723 07B8 07E9 0931 
strcat_			08E0 08F1 0901 0912 
strchr_			001D 058F 0A8F 0B61 154B 1920 1B03 1B1B 1B42 1BEB 
strcmp_			14C2 
strcpy_			0A22 13BB 14DB 14F6 1567 15A4 1645 166F 173E 174E 1788 182C 1856 1913 1949 1986 1A27 1A51 1C59 1C69 1CA3 1D44 1D6E 1E24 
stricmp_		0733 094D 1EDA 
strlen_			00A6 03CA 0747 0771 0971 097F 098D 1240 16FE 18E5 1939 1AE0 1BA2 1DFC 
strncmp_		00C0 075D 12F5 130D 
strncpy_		080C 0AAF 0AD9 0B07 0B21 1E3B 1F1E 
strnicmp_		0663 0787 0A56 0BB1 1442 1484 149F 1E8F 1EFF 1F38 
strrchr_		1B81 
strstr_			0B3B 1533 1591 15B6 15CC 1655 1680 1724 1775 179D 17B3 183C 1867 1973 1998 19AE 1A37 1A62 1B61 1BD8 1C90 1CB5 1CCB 1D54 1D7F 
strtol_			1EA9 1FE3 
void far App::LogNetworkStats( char const far *, ... )
			0562 08A0 1101 1146 
void far CopyCookieToken( char far *, int, char const far *, char const far * )
			082A 0843 085C 
void far HTTPRequest::HandleClosedContentSocket()
			0D1C 
void far HTTPRequest::LogCookieRejected( char const far *, char const far * )
			05BD 
void far HTTPRequest::MarkError( HTTPRequest::InternalStatus )
			0276 035D 043D 0BCB 0C50 0D7C 0EFD 0F68 1320 2080 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			1402 
void far HTTPRequest::Reset()
			0A44 
void far HTTPRequest::ResetTimeOutTimer()
			0B9D 0C70 0EA3 0FB7 20B1 
void far HTTPRequest::Stop()
			0CD4 13EB 
void far HTTPRequest::StoreCookie( char const far * )
			1F51 
void far HTTPRequest::WriteLine( char const far *, ... )
			1014 1049 1073 1088 109D 111D 1190 11D2 1226 1253 1276 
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
			HTTP_TEXT		000008AD
bool far HTTPRequest::IsReceiving() const
			HTTP_TEXT		0000049B
bool far HTTPRequest::IsRedirectResponse() const
			HTTP_TEXT		000009B5
bool far HTTPRequest::IsSending() const
			HTTP_TEXT		00000456
bool far HTTPRequest::ReadLine()
			HTTP_TEXT		0000200A
bool far HTTPRequest::SendPendingWrites()
			HTTP_TEXT		000002C6
bool far HTTPRequest::SendRequestContent()
			HTTP_TEXT		00000386
char const far * far HTTPRequest::GetStatusString()
			HTTP_TEXT		0000214D
far HTTPRequest::HTTPRequest()
			HTTP_TEXT		00000177
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			HTTP_TEXT		00000BD6
void far HTTPRequest::HandleClosedContentSocket()
			HTTP_TEXT		00000D51
void far HTTPRequest::LogCookieRejected( char const far *, char const far * )
			HTTP_TEXT		00000530
void far HTTPRequest::MarkError( HTTPRequest::InternalStatus )
			HTTP_TEXT		00000E14
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			HTTP_TEXT		00000A05
void far HTTPRequest::RefreshReceiveWindow()
			HTTP_TEXT		00000D23
void far HTTPRequest::Reset()
			HTTP_TEXT		000001BE
void far HTTPRequest::ResetTimeOutTimer()
			HTTP_TEXT		000009DF
void far HTTPRequest::SetRejectHTTPSRedirects( bool )
			HTTP_TEXT		0000051B
void far HTTPRequest::SetResponseTimeoutSeconds( int )
			HTTP_TEXT		000004EA
void far HTTPRequest::Stop()
			HTTP_TEXT		00000DA3
void far HTTPRequest::StoreCookie( char const far * )
			HTTP_TEXT		0000056E
void far HTTPRequest::Update()
			HTTP_TEXT		00000E21
void far HTTPRequest::WriteLine( char const far *, ... )
			HTTP_TEXT		00000219
