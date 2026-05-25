Module: F:\DOS\MICROWEB\dev\src\HTTP.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: HTTP_TEXT BYTE USE16 00001FF1 bytes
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

Routine Size: 337 bytes,    Routine Base: HTTP_TEXT + 0000

0151                          far HTTPRequest::HTTPRequest():
0151    53                        PUSH        BX 
0152    89 C3                     MOV         BX,AX 
0154    8E DA                     MOV         DS,DX 
0156    C7 07 00 00               MOV         word ptr [BX],0x0000 
015A    43                        INC         BX 
015B    43                        INC         BX 
015C    C6 07 00                  MOV         byte ptr [BX],0x00 
015F    4B                        DEC         BX 
0160    4B                        DEC         BX 
0161    C7 87 58 04 00 00         MOV         word ptr 0x458[BX],0x0000 
0167    C7 87 5A 04 00 00         MOV         word ptr 0x45a[BX],0x0000 
016D    C7 87 80 06 00 00         MOV         word ptr 0x680[BX],0x0000 
0173    C7 87 82 06 00 00         MOV         word ptr 0x682[BX],0x0000 
0179    C6 87 A0 08 00            MOV         byte ptr 0x8a0[BX],0x00 
017E    C6 87 5F 06 00            MOV         byte ptr 0x65f[BX],0x00 
0183    89 D8                     MOV         AX,BX 
0185    5B                        POP         BX 
0186    CB                        RETF        

Routine Size: 54 bytes,    Routine Base: HTTP_TEXT + 0151

0187                          void far HTTPRequest::Reset():
0187    53                        PUSH        BX 
0188    89 C3                     MOV         BX,AX 
018A    8E DA                     MOV         DS,DX 
018C    C7 87 84 08 00 00         MOV         word ptr 0x884[BX],0x0000 
0192    C7 87 86 08 FF FF         MOV         word ptr 0x886[BX],0xffff 
0198    C7 87 88 08 00 00         MOV         word ptr 0x888[BX],0x0000 
019E    C6 87 5E 04 00            MOV         byte ptr 0x45e[BX],0x00 
01A3    8A 87 A0 08               MOV         AL,byte ptr 0x8a0[BX] 
01A7    88 87 5E 06               MOV         byte ptr 0x65e[BX],AL 
01AB    C6 87 5F 06 00            MOV         byte ptr 0x65f[BX],0x00 
01B0    C7 87 8E 08 00 00         MOV         word ptr 0x88e[BX],0x0000 
01B6    C7 87 90 08 00 00         MOV         word ptr 0x890[BX],0x0000 
01BC    C7 87 92 08 00 00         MOV         word ptr 0x892[BX],0x0000 
01C2    C7 87 94 08 00 00         MOV         word ptr 0x894[BX],0x0000 
01C8    5B                        POP         BX 
01C9    CB                        RETF        

Routine Size: 67 bytes,    Routine Base: HTTP_TEXT + 0187

01CA                          void far HTTPRequest::WriteLine( char const far *, ... ):
01CA    53                        PUSH        BX 
01CB    51                        PUSH        CX 
01CC    52                        PUSH        DX 
01CD    56                        PUSH        SI 
01CE    57                        PUSH        DI 
01CF    55                        PUSH        BP 
01D0    89 E5                     MOV         BP,SP 
01D2    50                        PUSH        AX 
01D3    50                        PUSH        AX 
01D4    8B 76 10                  MOV         SI,word ptr 0x10[BP] 
01D7    8B 7E 12                  MOV         DI,word ptr 0x12[BP] 
01DA    8D 5E 18                  LEA         BX,0x18[BP] 
01DD    89 5E FC                  MOV         word ptr -0x4[BP],BX 
01E0    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
01E3    B9 00 02                  MOV         CX,0x0200 
01E6    8E DF                     MOV         DS,DI 
01E8    2B 8C 84 08               SUB         CX,word ptr 0x884[SI] 
01EC    49                        DEC         CX 
01ED    49                        DEC         CX 
01EE    8D 5E FC                  LEA         BX,-0x4[BP] 
01F1    16                        PUSH        SS 
01F2    53                        PUSH        BX 
01F3    FF 76 16                  PUSH        word ptr 0x16[BP] 
01F6    FF 76 14                  PUSH        word ptr 0x14[BP] 
01F9    8D 84 84 06               LEA         AX,0x684[SI] 
01FD    03 84 84 08               ADD         AX,word ptr 0x884[SI] 
0201    89 CB                     MOV         BX,CX 
0203    89 FA                     MOV         DX,DI 
0205    9A 00 00 00 00            CALL        vsnprintf_ 
020A    89 C3                     MOV         BX,AX 
020C    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0211    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
0216    85 C0                     TEST        AX,AX 
0218    7C 04                     JL          L$16 
021A    39 C8                     CMP         AX,CX 
021C    7C 15                     JL          L$17 
021E                          L$16:
021E    BB 09 00                  MOV         BX,0x0009 
0221    89 F0                     MOV         AX,SI 
0223    89 FA                     MOV         DX,DI 
0225    0E                        PUSH        CS 
0226    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0229    8E DF                     MOV         DS,DI 
022B    C7 84 86 08 FF FF         MOV         word ptr 0x886[SI],0xffff 
0231    EB 3B                     JMP         L$19 
0233                          L$17:
0233    8E DF                     MOV         DS,DI 
0235    83 BC 86 08 FF            CMP         word ptr 0x886[SI],0xffff 
023A    75 06                     JNE         L$18 
023C    C7 84 86 08 00 00         MOV         word ptr 0x886[SI],0x0000 
0242                          L$18:
0242    8E DF                     MOV         DS,DI 
0244    01 9C 84 08               ADD         word ptr 0x884[SI],BX 
0248    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
024C    89 C3                     MOV         BX,AX 
024E    43                        INC         BX 
024F    89 9C 84 08               MOV         word ptr 0x884[SI],BX 
0253    89 F3                     MOV         BX,SI 
0255    01 C3                     ADD         BX,AX 
0257    C6 87 84 06 0D            MOV         byte ptr 0x684[BX],0x0d 
025C    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
0260    89 C3                     MOV         BX,AX 
0262    43                        INC         BX 
0263    89 9C 84 08               MOV         word ptr 0x884[SI],BX 
0267    01 C6                     ADD         SI,AX 
0269    C6 84 84 06 0A            MOV         byte ptr 0x684[SI],0x0a 
026E                          L$19:
026E    89 EC                     MOV         SP,BP 
0270    5D                        POP         BP 
0271    5F                        POP         DI 
0272    5E                        POP         SI 
0273    5A                        POP         DX 
0274    59                        POP         CX 
0275    5B                        POP         BX 
0276    CB                        RETF        

Routine Size: 173 bytes,    Routine Base: HTTP_TEXT + 01CA

0277                          bool far HTTPRequest::SendPendingWrites():
0277    53                        PUSH        BX 
0278    51                        PUSH        CX 
0279    56                        PUSH        SI 
027A    57                        PUSH        DI 
027B    55                        PUSH        BP 
027C    89 E5                     MOV         BP,SP 
027E    83 EC 06                  SUB         SP,0x0006 
0281    89 C6                     MOV         SI,AX 
0283    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0286    8E DA                     MOV         DS,DX 
0288    8B 84 58 04               MOV         AX,word ptr 0x458[SI] 
028C    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0290    85 D2                     TEST        DX,DX 
0292    75 04                     JNE         L$20 
0294    85 C0                     TEST        AX,AX 
0296    74 59                     JE          L$21 
0298                          L$20:
0298    83 BC 86 08 00            CMP         word ptr 0x886[SI],0x0000 
029D    7C 52                     JL          L$21 
029F    89 C7                     MOV         DI,AX 
02A1    8E DA                     MOV         DS,DX 
02A3    8B 05                     MOV         AX,word ptr [DI] 
02A5    89 46 FA                  MOV         word ptr -0x6[BP],AX 
02A8    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
02AB    89 46 FC                  MOV         word ptr -0x4[BP],AX 
02AE    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
02B1    26 8B 84 84 08            MOV         AX,word ptr ES:0x884[SI] 
02B6    26 2B 84 86 08            SUB         AX,word ptr ES:0x886[SI] 
02BB    50                        PUSH        AX 
02BC    8D 9C 84 06               LEA         BX,0x684[SI] 
02C0    26 03 9C 86 08            ADD         BX,word ptr ES:0x886[SI] 
02C5    8C C1                     MOV         CX,ES 
02C7    89 F8                     MOV         AX,DI 
02C9    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
02CC    FF 1D                     CALL        dword ptr [DI] 
02CE    85 C0                     TEST        AX,AX 
02D0    7E 21                     JLE         L$22 
02D2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02D5    01 84 86 08               ADD         word ptr 0x886[SI],AX 
02D9    8B 84 86 08               MOV         AX,word ptr 0x886[SI] 
02DD    3B 84 84 08               CMP         AX,word ptr 0x884[SI] 
02E1    7C 29                     JL          L$23 
02E3    C7 84 86 08 FF FF         MOV         word ptr 0x886[SI],0xffff 
02E9    C7 84 84 08 00 00         MOV         word ptr 0x884[SI],0x0000 
02EF    EB 1B                     JMP         L$23 
02F1                          L$21:
02F1    EB 31                     JMP         L$28 
02F3                          L$22:
02F3    7D 17                     JGE         L$23 
02F5    BB 09 00                  MOV         BX,0x0009 
02F8    89 F0                     MOV         AX,SI 
02FA    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02FD    0E                        PUSH        CS 
02FE    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0301    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0304    C7 84 86 08 FF FF         MOV         word ptr 0x886[SI],0xffff 
030A    EB 14                     JMP         L$27 
030C                          L$23:
030C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
030F    83 BC 86 08 00            CMP         word ptr 0x886[SI],0x0000 
0314    7C 0A                     JL          L$27 
0316                          L$24:
0316    B0 01                     MOV         AL,0x01 
0318                          L$25:
0318    89 EC                     MOV         SP,BP 
031A                          L$26:
031A    5D                        POP         BP 
031B    5F                        POP         DI 
031C    5E                        POP         SI 
031D    59                        POP         CX 
031E    5B                        POP         BX 
031F    CB                        RETF        
0320                          L$27:
0320    30 C0                     XOR         AL,AL 
0322    EB F4                     JMP         L$25 
0324                          L$28:
0324    30 C0                     XOR         AL,AL 
0326    EB F0                     JMP         L$25 

Routine Size: 177 bytes,    Routine Base: HTTP_TEXT + 0277

0328                          bool far HTTPRequest::SendRequestContent():
0328    53                        PUSH        BX 
0329    51                        PUSH        CX 
032A    56                        PUSH        SI 
032B    57                        PUSH        DI 
032C    55                        PUSH        BP 
032D    89 E5                     MOV         BP,SP 
032F    83 EC 08                  SUB         SP,0x0008 
0332    89 C6                     MOV         SI,AX 
0334    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0337    8E DA                     MOV         DS,DX 
0339    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
033D    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0341    85 C0                     TEST        AX,AX 
0343    75 04                     JNE         L$29 
0345    85 D2                     TEST        DX,DX 
0347    74 DB                     JE          L$28 
0349                          L$29:
0349    8B 94 80 06               MOV         DX,word ptr 0x680[SI] 
034D    8B 84 82 06               MOV         AX,word ptr 0x682[SI] 
0351    85 C0                     TEST        AX,AX 
0353    75 04                     JNE         L$30 
0355    85 D2                     TEST        DX,DX 
0357    74 CB                     JE          L$28 
0359                          L$30:
0359    89 D3                     MOV         BX,DX 
035B    8E D8                     MOV         DS,AX 
035D    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0360    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0363    85 C0                     TEST        AX,AX 
0365    75 04                     JNE         L$31 
0367    85 D2                     TEST        DX,DX 
0369    74 B9                     JE          L$28 
036B                          L$31:
036B    89 D0                     MOV         AX,DX 
036D    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0370    9A 00 00 00 00            CALL        strlen_ 
0375    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0378    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
037B    3B 84 88 08               CMP         AX,word ptr 0x888[SI] 
037F    7E A3                     JLE         L$28 
0381    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
0385    8B 15                     MOV         DX,word ptr [DI] 
0387    89 56 F8                  MOV         word ptr -0x8[BP],DX 
038A    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
038D    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0390    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0393    26 2B 84 88 08            SUB         AX,word ptr ES:0x888[SI] 
0398    50                        PUSH        AX 
0399    26 C4 9C 80 06            LES         BX,dword ptr ES:0x680[SI] 
039E    26 8B 47 04               MOV         AX,word ptr ES:0x4[BX] 
03A2    26 8B 4F 06               MOV         CX,word ptr ES:0x6[BX] 
03A6    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
03A9    89 C3                     MOV         BX,AX 
03AB    26 03 9C 88 08            ADD         BX,word ptr ES:0x888[SI] 
03B0    89 F8                     MOV         AX,DI 
03B2    8C DA                     MOV         DX,DS 
03B4    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
03B7    FF 1D                     CALL        dword ptr [DI] 
03B9    85 C0                     TEST        AX,AX 
03BB    7E 09                     JLE         L$32 
03BD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03C0    01 84 88 08               ADD         word ptr 0x888[SI],AX 
03C4    EB 0E                     JMP         L$33 
03C6                          L$32:
03C6    7D 0C                     JGE         L$33 
03C8    BB 09 00                  MOV         BX,0x0009 
03CB    89 F0                     MOV         AX,SI 
03CD    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
03D0    0E                        PUSH        CS 
03D1    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
03D4                          L$33:
03D4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03D7    80 3C 04                  CMP         byte ptr [SI],0x04 
03DA    75 03                     JNE         L$35 
03DC                          L$34:
03DC    E9 45 FF                  JMP         L$28 
03DF                          L$35:
03DF    8B 84 88 08               MOV         AX,word ptr 0x888[SI] 
03E3    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
03E6    7D F4                     JGE         L$34 
03E8    E9 2B FF                  JMP         L$24 

Routine Size: 195 bytes,    Routine Base: HTTP_TEXT + 0328

03EB                          void far HTTPRequest::LogCookieRejected( char const far *, char const far * ):
03EB    56                        PUSH        SI 
03EC    55                        PUSH        BP 
03ED    89 E5                     MOV         BP,SP 
03EF    89 CE                     MOV         SI,CX 
03F1    36 8A 0E 01 00            MOV         CL,byte ptr SS:AppConfig far App::config+0x1 
03F6    D0 E9                     SHR         CL,0x01 
03F8    D0 E9                     SHR         CL,0x01 
03FA    80 E1 01                  AND         CL,0x01 
03FD    74 25                     JE          L$36 
03FF    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0402    FF 76 08                  PUSH        word ptr 0x8[BP] 
0405    89 C1                     MOV         CX,AX 
0407    81 C1 52 02               ADD         CX,0x0252 
040B    52                        PUSH        DX 
040C    51                        PUSH        CX 
040D    05 02 02                  ADD         AX,0x0202 
0410    52                        PUSH        DX 
0411    50                        PUSH        AX 
0412    56                        PUSH        SI 
0413    53                        PUSH        BX 
0414    B8 00 00                  MOV         AX,HTTP_DATA2 
0417    50                        PUSH        AX 
0418    B8 00 00                  MOV         AX,offset L$371 
041B    50                        PUSH        AX 
041C    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0421    83 C4 14                  ADD         SP,0x0014 
0424                          L$36:
0424    5D                        POP         BP 
0425    5E                        POP         SI 
0426    CA 04 00                  RETF        0x0004 

Routine Size: 62 bytes,    Routine Base: HTTP_TEXT + 03EB

0429                          void far HTTPRequest::StoreCookie( char const far * ):
0429    56                        PUSH        SI 
042A    57                        PUSH        DI 
042B    55                        PUSH        BP 
042C    89 E5                     MOV         BP,SP 
042E    83 EC 30                  SUB         SP,0x0030 
0431    50                        PUSH        AX 
0432    52                        PUSH        DX 
0433    53                        PUSH        BX 
0434    51                        PUSH        CX 
0435    89 D8                     MOV         AX,BX 
0437    89 CA                     MOV         DX,CX 
0439    E8 00 00                  CALL        char const far * far SkipHeaderSpace( char const far * ) 
043C    89 C6                     MOV         SI,AX 
043E    89 D1                     MOV         CX,DX 
0440    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0443    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
0446    BB 3D 00                  MOV         BX,0x003d 
0449    9A 00 00 00 00            CALL        strchr_ 
044E    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0451    89 56 DE                  MOV         word ptr -0x22[BP],DX 
0454    85 D2                     TEST        DX,DX 
0456    75 04                     JNE         L$37 
0458    85 C0                     TEST        AX,AX 
045A    74 08                     JE          L$38 
045C                          L$37:
045C    39 CA                     CMP         DX,CX 
045E    75 1D                     JNE         L$40 
0460    39 F0                     CMP         AX,SI 
0462    75 19                     JNE         L$40 
0464                          L$38:
0464    FF 76 C8                  PUSH        word ptr -0x38[BP] 
0467    FF 76 CA                  PUSH        word ptr -0x36[BP] 
046A    BB 42 00                  MOV         BX,offset L$372 
046D                          L$39:
046D    B9 00 00                  MOV         CX,HTTP_DATA2 
0470    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0473    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
0476    0E                        PUSH        CS 
0477    E8 00 00                  CALL        void far HTTPRequest::LogCookieRejected( char const far *, char const far * ) 
047A    E9 E5 02                  JMP         L$67 
047D                          L$40:
047D    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
0480    40                        INC         AX 
0481    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0484    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0487    89 56 F2                  MOV         word ptr -0xe[BP],DX 
048A    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
048D                          L$41:
048D    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0490    8A 07                     MOV         AL,byte ptr [BX] 
0492    84 C0                     TEST        AL,AL 
0494    74 09                     JE          L$42 
0496    3C 3B                     CMP         AL,0x3b 
0498    74 05                     JE          L$42 
049A    FF 46 F8                  INC         word ptr -0x8[BP] 
049D    EB EE                     JMP         L$41 
049F                          L$42:
049F    B8 20 00                  MOV         AX,0x0020 
04A2    50                        PUSH        AX 
04A3    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
04A6    8B 4E DE                  MOV         CX,word ptr -0x22[BP] 
04A9    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
04AC    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
04AF    E8 00 00                  CALL        bool far CookieTokenFits( char const far *, char const far *, int ) 
04B2    84 C0                     TEST        AL,AL 
04B4    74 17                     JE          L$43 
04B6    B8 60 00                  MOV         AX,0x0060 
04B9    50                        PUSH        AX 
04BA    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
04BD    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
04C0    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
04C3    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
04C6    E8 00 00                  CALL        bool far CookieTokenFits( char const far *, char const far *, int ) 
04C9    84 C0                     TEST        AL,AL 
04CB    75 0B                     JNE         L$44 
04CD                          L$43:
04CD    FF 76 C8                  PUSH        word ptr -0x38[BP] 
04D0    FF 76 CA                  PUSH        word ptr -0x36[BP] 
04D3    BB 4C 00                  MOV         BX,offset L$373 
04D6    EB 95                     JMP         L$39 
04D8                          L$44:
04D8    C7 46 F4 56 00            MOV         word ptr -0xc[BP],offset L$374 
04DD    B8 00 00                  MOV         AX,HTTP_DATA2 
04E0    89 46 F0                  MOV         word ptr -0x10[BP],AX 
04E3    89 46 FA                  MOV         word ptr -0x6[BP],AX 
04E6    BF 56 00                  MOV         DI,offset L$374 
04E9    47                        INC         DI 
04EA    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
04ED    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
04F0                          L$45:
04F0    89 46 FC                  MOV         word ptr -0x4[BP],AX 
04F3                          L$46:
04F3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
04F6    8A 04                     MOV         AL,byte ptr [SI] 
04F8    84 C0                     TEST        AL,AL 
04FA    74 50                     JE          L$49 
04FC    3C 3B                     CMP         AL,0x3b 
04FE    75 01                     JNE         L$47 
0500    46                        INC         SI 
0501                          L$47:
0501    89 F0                     MOV         AX,SI 
0503    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0506    E8 00 00                  CALL        char const far * far SkipHeaderSpace( char const far * ) 
0509    89 56 EA                  MOV         word ptr -0x16[BP],DX 
050C    89 C6                     MOV         SI,AX 
050E    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0511    B8 05 00                  MOV         AX,0x0005 
0514    50                        PUSH        AX 
0515    BB 58 00                  MOV         BX,offset L$375 
0518    B9 00 00                  MOV         CX,HTTP_DATA2 
051B    89 F0                     MOV         AX,SI 
051D    9A 00 00 00 00            CALL        strnicmp_ 
0522    85 C0                     TEST        AX,AX 
0524    75 52                     JNE         L$52 
0526    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0529    89 46 F0                  MOV         word ptr -0x10[BP],AX 
052C    89 F0                     MOV         AX,SI 
052E    05 05 00                  ADD         AX,0x0005 
0531    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0534    89 C7                     MOV         DI,AX 
0536    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0539    89 46 FA                  MOV         word ptr -0x6[BP],AX 
053C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
053F                          L$48:
053F    8A 05                     MOV         AL,byte ptr [DI] 
0541    84 C0                     TEST        AL,AL 
0543    74 09                     JE          L$50 
0545    3C 3B                     CMP         AL,0x3b 
0547    74 05                     JE          L$50 
0549    47                        INC         DI 
054A    EB F3                     JMP         L$48 
054C                          L$49:
054C    EB 3D                     JMP         L$56 
054E                          L$50:
054E    B8 40 00                  MOV         AX,0x0040 
0551    50                        PUSH        AX 
0552    89 FB                     MOV         BX,DI 
0554    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0557    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
055A    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
055D    E8 00 00                  CALL        bool far CookieTokenFits( char const far *, char const far *, int ) 
0560    84 C0                     TEST        AL,AL 
0562    75 0C                     JNE         L$51 
0564    FF 76 C8                  PUSH        word ptr -0x38[BP] 
0567    FF 76 CA                  PUSH        word ptr -0x36[BP] 
056A    BB 5E 00                  MOV         BX,offset L$376 
056D    E9 FD FE                  JMP         L$39 
0570                          L$51:
0570    89 FE                     MOV         SI,DI 
0572    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0575    E9 78 FF                  JMP         L$45 
0578                          L$52:
0578    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
057B                          L$53:
057B    8A 04                     MOV         AL,byte ptr [SI] 
057D    84 C0                     TEST        AL,AL 
057F    75 03                     JNE         L$55 
0581                          L$54:
0581    E9 6F FF                  JMP         L$46 
0584                          L$55:
0584    3C 3B                     CMP         AL,0x3b 
0586    74 F9                     JE          L$54 
0588    46                        INC         SI 
0589    EB F0                     JMP         L$53 
058B                          L$56:
058B    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
058E    2B 46 EE                  SUB         AX,word ptr -0x12[BP] 
0591    89 46 D0                  MOV         word ptr -0x30[BP],AX 
0594    89 F8                     MOV         AX,DI 
0596    2B 46 F4                  SUB         AX,word ptr -0xc[BP] 
0599    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
059C    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
059F    2B 5E E8                  SUB         BX,word ptr -0x18[BP] 
05A2    89 5E D4                  MOV         word ptr -0x2c[BP],BX 
05A5    C7 46 F6 FF FF            MOV         word ptr -0xa[BP],0xffff 
05AA    30 C0                     XOR         AL,AL 
05AC    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
05AF    30 E4                     XOR         AH,AH 
05B1    89 46 EC                  MOV         word ptr -0x14[BP],AX 
05B4    8C D6                     MOV         SI,SS 
05B6    EB 0C                     JMP         L$58 
05B8                          L$57:
05B8    FF 46 EC                  INC         word ptr -0x14[BP] 
05BB    83 7E EC 10               CMP         word ptr -0x14[BP],0x0010 
05BF    7C 03                     JL          L$58 
05C1    E9 93 00                  JMP         L$60 
05C4                          L$58:
05C4    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
05C7    BA 11 01                  MOV         DX,0x0111 
05CA    F7 EA                     IMUL        DX 
05CC    89 C3                     MOV         BX,AX 
05CE    36 80 BF 00 00 00         CMP         byte ptr SS:StoredCookie far httpCookies[][BX],0x00 
05D4    74 E2                     JE          L$57 
05D6    8B 56 CE                  MOV         DX,word ptr -0x32[BP] 
05D9    81 C2 02 02               ADD         DX,0x0202 
05DD    B8 00 00                  MOV         AX,offset StoredCookie far httpCookies[] 
05E0    01 D8                     ADD         AX,BX 
05E2    89 46 E0                  MOV         word ptr -0x20[BP],AX 
05E5    40                        INC         AX 
05E6    89 D3                     MOV         BX,DX 
05E8    8B 4E CC                  MOV         CX,word ptr -0x34[BP] 
05EB    8C D2                     MOV         DX,SS 
05ED    9A 00 00 00 00            CALL        stricmp_ 
05F2    85 C0                     TEST        AX,AX 
05F4    75 C2                     JNE         L$57 
05F6    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
05F9    05 51 00                  ADD         AX,0x0051 
05FC    89 46 D8                  MOV         word ptr -0x28[BP],AX 
05FF    8C D2                     MOV         DX,SS 
0601    9A 00 00 00 00            CALL        strlen_ 
0606    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
0609    75 AD                     JNE         L$57 
060B    50                        PUSH        AX 
060C    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
060F    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
0612    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
0615    8C D2                     MOV         DX,SS 
0617    9A 00 00 00 00            CALL        strncmp_ 
061C    85 C0                     TEST        AX,AX 
061E    75 98                     JNE         L$57 
0620    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
0623    05 91 00                  ADD         AX,0x0091 
0626    89 46 DC                  MOV         word ptr -0x24[BP],AX 
0629    8C D2                     MOV         DX,SS 
062B    9A 00 00 00 00            CALL        strlen_ 
0630    3B 46 D0                  CMP         AX,word ptr -0x30[BP] 
0633    75 83                     JNE         L$57 
0635    50                        PUSH        AX 
0636    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0639    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
063C    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
063F    8C D2                     MOV         DX,SS 
0641    9A 00 00 00 00            CALL        strnicmp_ 
0646    85 C0                     TEST        AX,AX 
0648    74 03                     JE          L$59 
064A    E9 6B FF                  JMP         L$57 
064D                          L$59:
064D    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0650    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0653    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0657                          L$60:
0657    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
065B    7D 1E                     JGE         L$63 
065D    31 DB                     XOR         BX,BX 
065F    EB 06                     JMP         L$62 
0661                          L$61:
0661    43                        INC         BX 
0662    83 FB 10                  CMP         BX,0x0010 
0665    7D 14                     JGE         L$63 
0667                          L$62:
0667    89 D8                     MOV         AX,BX 
0669    BA 11 01                  MOV         DX,0x0111 
066C    F7 EA                     IMUL        DX 
066E    89 C6                     MOV         SI,AX 
0670    36 80 BC 00 00 00         CMP         byte ptr SS:StoredCookie far httpCookies[][SI],0x00 
0676    75 E9                     JNE         L$61 
0678    89 5E F6                  MOV         word ptr -0xa[BP],BX 
067B                          L$63:
067B    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
067F    7D 17                     JGE         L$64 
0681    36 A1 00 00               MOV         AX,word ptr SS:int far nextCookieSlot 
0685    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0688    40                        INC         AX 
0689    36 A3 00 00               MOV         word ptr SS:int far nextCookieSlot,AX 
068D    3D 10 00                  CMP         AX,0x0010 
0690    7C 06                     JL          L$64 
0692    31 C0                     XOR         AX,AX 
0694    36 A3 00 00               MOV         word ptr SS:int far nextCookieSlot,AX 
0698                          L$64:
0698    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
069B    BA 11 01                  MOV         DX,0x0111 
069E    F7 EA                     IMUL        DX 
06A0    8C 56 D2                  MOV         word ptr -0x2e[BP],SS 
06A3    BE 00 00                  MOV         SI,offset StoredCookie far httpCookies[] 
06A6    01 C6                     ADD         SI,AX 
06A8    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
06AB    C6 04 01                  MOV         byte ptr [SI],0x01 
06AE    B8 50 00                  MOV         AX,0x0050 
06B1    50                        PUSH        AX 
06B2    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
06B5    05 02 02                  ADD         AX,0x0202 
06B8    89 46 DA                  MOV         word ptr -0x26[BP],AX 
06BB    8D 44 01                  LEA         AX,0x1[SI] 
06BE    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
06C1    8B 4E CC                  MOV         CX,word ptr -0x34[BP] 
06C4    8C DA                     MOV         DX,DS 
06C6    9A 00 00 00 00            CALL        strncpy_ 
06CB    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
06CE    C6 44 50 00               MOV         byte ptr 0x50[SI],0x00 
06D2    FF 76 FA                  PUSH        word ptr -0x6[BP] 
06D5    57                        PUSH        DI 
06D6    FF 76 F0                  PUSH        word ptr -0x10[BP] 
06D9    FF 76 F4                  PUSH        word ptr -0xc[BP] 
06DC    8D 44 51                  LEA         AX,0x51[SI] 
06DF    BB 40 00                  MOV         BX,0x0040 
06E2    8C DA                     MOV         DX,DS 
06E4    E8 00 00                  CALL        void far CopyCookieToken( char far *, int, char const far *, char const far * ) 
06E7    FF 76 DE                  PUSH        word ptr -0x22[BP] 
06EA    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
06ED    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
06F0    FF 76 EE                  PUSH        word ptr -0x12[BP] 
06F3    8D 84 91 00               LEA         AX,0x91[SI] 
06F7    BB 20 00                  MOV         BX,0x0020 
06FA    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
06FD    E8 00 00                  CALL        void far CopyCookieToken( char far *, int, char const far *, char const far * ) 
0700    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0703    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0706    FF 76 D6                  PUSH        word ptr -0x2a[BP] 
0709    FF 76 E8                  PUSH        word ptr -0x18[BP] 
070C    8D 84 B1 00               LEA         AX,0xb1[SI] 
0710    BB 60 00                  MOV         BX,0x0060 
0713    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
0716    E8 00 00                  CALL        void far CopyCookieToken( char far *, int, char const far *, char const far * ) 
0719    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
071D    D0 E8                     SHR         AL,0x01 
071F    D0 E8                     SHR         AL,0x01 
0721    24 01                     AND         AL,0x01 
0723    74 3D                     JE          L$67 
0725    FF 76 D4                  PUSH        word ptr -0x2c[BP] 
0728    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
072B    FF 76 EE                  PUSH        word ptr -0x12[BP] 
072E    FF 76 D0                  PUSH        word ptr -0x30[BP] 
0731    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0734    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0737    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
073A    FF 76 CC                  PUSH        word ptr -0x34[BP] 
073D    FF 76 DA                  PUSH        word ptr -0x26[BP] 
0740    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0743    84 C0                     TEST        AL,AL 
0745    74 05                     JE          L$65 
0747    B8 01 00                  MOV         AX,0x0001 
074A    EB 02                     JMP         L$66 
074C                          L$65:
074C    30 E4                     XOR         AH,AH 
074E                          L$66:
074E    50                        PUSH        AX 
074F    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0752    B8 00 00                  MOV         AX,HTTP_DATA2 
0755    50                        PUSH        AX 
0756    B8 6D 00                  MOV         AX,offset L$377 
0759    50                        PUSH        AX 
075A    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
075F    83 C4 1A                  ADD         SP,0x001a 
0762                          L$67:
0762    89 EC                     MOV         SP,BP 
0764    5D                        POP         BP 
0765    5F                        POP         DI 
0766    5E                        POP         SI 
0767    CB                        RETF        

Routine Size: 831 bytes,    Routine Base: HTTP_TEXT + 0429

0768                          bool far HTTPRequest::AppendMatchingCookies( char far *, int ):
0768    56                        PUSH        SI 
0769    57                        PUSH        DI 
076A    55                        PUSH        BP 
076B    89 E5                     MOV         BP,SP 
076D    83 EC 0A                  SUB         SP,0x000a 
0770    50                        PUSH        AX 
0771    52                        PUSH        DX 
0772    89 DE                     MOV         SI,BX 
0774    89 4E F6                  MOV         word ptr -0xa[BP],CX 
0777    8E D9                     MOV         DS,CX 
0779    C6 04 00                  MOV         byte ptr [SI],0x00 
077C    31 C0                     XOR         AX,AX 
077E    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0781    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0784    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0787    EB 57                     JMP         L$71 
0789                          L$68:
0789    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
078D    74 10                     JE          L$69 
078F    BB BF 00                  MOV         BX,offset L$378 
0792    B9 00 00                  MOV         CX,HTTP_DATA2 
0795    89 F0                     MOV         AX,SI 
0797    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
079A    9A 00 00 00 00            CALL        strcat_ 
079F                          L$69:
079F    8D 9D 91 00               LEA         BX,0x91[DI] 
07A3    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
07A6    89 F0                     MOV         AX,SI 
07A8    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
07AB    9A 00 00 00 00            CALL        strcat_ 
07B0    BB C2 00                  MOV         BX,offset L$379 
07B3    B9 00 00                  MOV         CX,HTTP_DATA2 
07B6    89 F0                     MOV         AX,SI 
07B8    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
07BB    9A 00 00 00 00            CALL        strcat_ 
07C0    8D 9D B1 00               LEA         BX,0xb1[DI] 
07C4    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
07C7    89 F0                     MOV         AX,SI 
07C9    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
07CC    9A 00 00 00 00            CALL        strcat_ 
07D1    FF 46 F8                  INC         word ptr -0x8[BP] 
07D4                          L$70:
07D4    FF 46 FA                  INC         word ptr -0x6[BP] 
07D7    83 7E FA 10               CMP         word ptr -0x6[BP],0x0010 
07DB    7C 03                     JL          L$71 
07DD    E9 85 00                  JMP         L$74 
07E0                          L$71:
07E0    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
07E3    BB 11 01                  MOV         BX,0x0111 
07E6    F7 EB                     IMUL        BX 
07E8    8C 56 FC                  MOV         word ptr -0x4[BP],SS 
07EB    BF 00 00                  MOV         DI,offset StoredCookie far httpCookies[] 
07EE    01 C7                     ADD         DI,AX 
07F0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
07F3    80 3D 00                  CMP         byte ptr [DI],0x00 
07F6    74 DC                     JE          L$70 
07F8    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
07FB    81 C3 02 02               ADD         BX,0x0202 
07FF    8D 45 01                  LEA         AX,0x1[DI] 
0802    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0805    8C DA                     MOV         DX,DS 
0807    9A 00 00 00 00            CALL        stricmp_ 
080C    85 C0                     TEST        AX,AX 
080E    75 C4                     JNE         L$70 
0810    8D 5D 51                  LEA         BX,0x51[DI] 
0813    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0816    05 52 02                  ADD         AX,0x0252 
0819    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
081C    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
081F    E8 00 00                  CALL        bool far CookiePathMatches( char const far *, char const far * ) 
0822    84 C0                     TEST        AL,AL 
0824    74 AE                     JE          L$70 
0826    89 F0                     MOV         AX,SI 
0828    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
082B    9A 00 00 00 00            CALL        strlen_ 
0830    89 C3                     MOV         BX,AX 
0832    8D 85 91 00               LEA         AX,0x91[DI] 
0836    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0839    9A 00 00 00 00            CALL        strlen_ 
083E    01 C3                     ADD         BX,AX 
0840    8D 85 B1 00               LEA         AX,0xb1[DI] 
0844    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0847    9A 00 00 00 00            CALL        strlen_ 
084C    01 D8                     ADD         AX,BX 
084E    05 03 00                  ADD         AX,0x0003 
0851    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
0855    74 02                     JE          L$72 
0857    40                        INC         AX 
0858    40                        INC         AX 
0859                          L$72:
0859    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
085C    7D 03                     JGE         L$73 
085E    E9 28 FF                  JMP         L$68 
0861                          L$73:
0861    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0865                          L$74:
0865    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0868                          L$75:
0868    89 EC                     MOV         SP,BP 
086A    5D                        POP         BP 
086B    5F                        POP         DI 
086C    5E                        POP         SI 
086D    CA 02 00                  RETF        0x0002 

Routine Size: 264 bytes,    Routine Base: HTTP_TEXT + 0768

0870                          bool far HTTPRequest::IsRedirectResponse() const:
0870    53                        PUSH        BX 
0871    89 C3                     MOV         BX,AX 
0873    8E DA                     MOV         DS,DX 
0875    8B 87 5C 04               MOV         AX,word ptr 0x45c[BX] 
0879    3D 2D 01                  CMP         AX,0x012d 
087C    74 14                     JE          L$76 
087E    3D 2E 01                  CMP         AX,0x012e 
0881    74 0F                     JE          L$76 
0883    3D 2F 01                  CMP         AX,0x012f 
0886    74 0A                     JE          L$76 
0888    3D 33 01                  CMP         AX,0x0133 
088B    74 05                     JE          L$76 
088D    3D 34 01                  CMP         AX,0x0134 
0890    75 04                     JNE         L$77 
0892                          L$76:
0892    B0 01                     MOV         AL,0x01 
0894    5B                        POP         BX 
0895    CB                        RETF        
0896                          L$77:
0896    30 C0                     XOR         AL,AL 
0898    5B                        POP         BX 
0899    CB                        RETF        

Routine Size: 42 bytes,    Routine Base: HTTP_TEXT + 0870

089A                          void far HTTPRequest::ResetTimeOutTimer():
089A    53                        PUSH        BX 
089B    51                        PUSH        CX 
089C    89 C3                     MOV         BX,AX 
089E    89 D1                     MOV         CX,DX 
08A0    9A 00 00 00 00            CALL        clock_ 
08A5    05 20 4E                  ADD         AX,0x4e20 
08A8    8E D9                     MOV         DS,CX 
08AA    89 87 9C 08               MOV         word ptr 0x89c[BX],AX 
08AE    83 D2 00                  ADC         DX,0x0000 
08B1    89 97 9E 08               MOV         word ptr 0x89e[BX],DX 
08B5    59                        POP         CX 
08B6    5B                        POP         BX 
08B7    CB                        RETF        

Routine Size: 30 bytes,    Routine Base: HTTP_TEXT + 089A

08B8                          void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ):
08B8    51                        PUSH        CX 
08B9    56                        PUSH        SI 
08BA    57                        PUSH        DI 
08BB    55                        PUSH        BP 
08BC    89 E5                     MOV         BP,SP 
08BE    83 EC 0C                  SUB         SP,0x000c 
08C1    89 C6                     MOV         SI,AX 
08C3    89 56 FC                  MOV         word ptr -0x4[BP],DX 
08C6    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
08C9    8D 7C 02                  LEA         DI,0x2[SI] 
08CC    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
08CF    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
08D2    89 F8                     MOV         AX,DI 
08D4    9A 00 00 00 00            CALL        strcpy_ 
08D9    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
08DC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
08DF    88 84 A0 08               MOV         byte ptr 0x8a0[SI],AL 
08E3    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
08E6    89 84 80 06               MOV         word ptr 0x680[SI],AX 
08EA    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
08ED    89 84 82 06               MOV         word ptr 0x682[SI],AX 
08F1    89 F0                     MOV         AX,SI 
08F3    8C DA                     MOV         DX,DS 
08F5    0E                        PUSH        CS 
08F6    E8 00 00                  CALL        void far HTTPRequest::Reset() 
08F9    B8 07 00                  MOV         AX,0x0007 
08FC    50                        PUSH        AX 
08FD    BB C4 00                  MOV         BX,offset L$380 
0900    B9 00 00                  MOV         CX,HTTP_DATA2 
0903    89 F8                     MOV         AX,DI 
0905    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0908    9A 00 00 00 00            CALL        strnicmp_ 
090D    85 C0                     TEST        AX,AX 
090F    75 65                     JNE         L$78 
0911    8D 4C 09                  LEA         CX,0x9[SI] 
0914    B8 CC 00                  MOV         AX,offset L$381 
0917    BA 00 00                  MOV         DX,HTTP_DATA2 
091A    9A 00 00 00 00            CALL        getenv_ 
091F    89 C3                     MOV         BX,AX 
0921    89 F0                     MOV         AX,SI 
0923    05 02 02                  ADD         AX,0x0202 
0926    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0929    89 F0                     MOV         AX,SI 
092B    05 52 02                  ADD         AX,0x0252 
092E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0931    85 D2                     TEST        DX,DX 
0933    75 44                     JNE         L$79 
0935    85 DB                     TEST        BX,BX 
0937    75 74                     JNE         L$81 
0939    BB 2F 00                  MOV         BX,0x002f 
093C    89 C8                     MOV         AX,CX 
093E    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0941    9A 00 00 00 00            CALL        strchr_ 
0946    89 C7                     MOV         DI,AX 
0948    89 56 FA                  MOV         word ptr -0x6[BP],DX 
094B    85 D2                     TEST        DX,DX 
094D    75 2C                     JNE         L$80 
094F    85 C0                     TEST        AX,AX 
0951    75 28                     JNE         L$80 
0953    B8 50 00                  MOV         AX,0x0050 
0956    50                        PUSH        AX 
0957    89 CB                     MOV         BX,CX 
0959    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
095C    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
095F    89 CA                     MOV         DX,CX 
0961    9A 00 00 00 00            CALL        strncpy_ 
0966    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0969    C7 84 51 02 00 2F         MOV         word ptr 0x251[SI],0x2f00 
096F    C6 84 53 02 00            MOV         byte ptr 0x253[SI],0x00 
0974    EB 6A                     JMP         L$83 
0976                          L$78:
0976    E9 DB 00                  JMP         L$89 
0979                          L$79:
0979    EB 32                     JMP         L$81 
097B                          L$80:
097B    29 C8                     SUB         AX,CX 
097D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0980    50                        PUSH        AX 
0981    89 CB                     MOV         BX,CX 
0983    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0986    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0989    89 CA                     MOV         DX,CX 
098B    9A 00 00 00 00            CALL        strncpy_ 
0990    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0993    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0996    01 F3                     ADD         BX,SI 
0998    C6 87 02 02 00            MOV         byte ptr 0x202[BX],0x00 
099D    C6 84 51 02 00            MOV         byte ptr 0x251[SI],0x00 
09A2    B8 00 02                  MOV         AX,0x0200 
09A5    50                        PUSH        AX 
09A6    89 FB                     MOV         BX,DI 
09A8    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
09AB    EB 21                     JMP         L$82 
09AD                          L$81:
09AD    B8 50 00                  MOV         AX,0x0050 
09B0    50                        PUSH        AX 
09B1    89 D1                     MOV         CX,DX 
09B3    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
09B6    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
09B9    9A 00 00 00 00            CALL        strncpy_ 
09BE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
09C1    C6 84 51 02 00            MOV         byte ptr 0x251[SI],0x00 
09C6    B8 00 02                  MOV         AX,0x0200 
09C9    50                        PUSH        AX 
09CA    89 FB                     MOV         BX,DI 
09CC    8C D9                     MOV         CX,DS 
09CE                          L$82:
09CE    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
09D1    8C DA                     MOV         DX,DS 
09D3    9A 00 00 00 00            CALL        strncpy_ 
09D8    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
09DB    C6 84 51 04 00            MOV         byte ptr 0x451[SI],0x00 
09E0                          L$83:
09E0    8D 84 52 02               LEA         AX,0x252[SI] 
09E4    BB D7 00                  MOV         BX,offset L$382 
09E7    B9 00 00                  MOV         CX,HTTP_DATA2 
09EA    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
09ED    9A 00 00 00 00            CALL        strstr_ 
09F2    89 C3                     MOV         BX,AX 
09F4    85 D2                     TEST        DX,DX 
09F6    75 04                     JNE         L$84 
09F8    85 C0                     TEST        AX,AX 
09FA    74 05                     JE          L$85 
09FC                          L$84:
09FC    8E DA                     MOV         DS,DX 
09FE    C6 07 00                  MOV         byte ptr [BX],0x00 
0A01                          L$85:
0A01    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A04    C7 84 56 04 50 00         MOV         word ptr 0x456[SI],0x0050 
0A0A    8D 84 02 02               LEA         AX,0x202[SI] 
0A0E    BB 3A 00                  MOV         BX,0x003a 
0A11    8C DA                     MOV         DX,DS 
0A13    9A 00 00 00 00            CALL        strchr_ 
0A18    89 C3                     MOV         BX,AX 
0A1A    89 D1                     MOV         CX,DX 
0A1C    85 D2                     TEST        DX,DX 
0A1E    75 04                     JNE         L$86 
0A20    85 C0                     TEST        AX,AX 
0A22    74 1F                     JE          L$88 
0A24                          L$86:
0A24    40                        INC         AX 
0A25    9A 00 00 00 00            CALL        atoi_ 
0A2A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A2D    89 84 56 04               MOV         word ptr 0x456[SI],AX 
0A31    85 C0                     TEST        AX,AX 
0A33    75 09                     JNE         L$87 
0A35    BB 01 00                  MOV         BX,0x0001 
0A38    89 F0                     MOV         AX,SI 
0A3A    8C DA                     MOV         DX,DS 
0A3C    EB 3E                     JMP         L$91 
0A3E                          L$87:
0A3E    8E D9                     MOV         DS,CX 
0A40    C6 07 00                  MOV         byte ptr [BX],0x00 
0A43                          L$88:
0A43    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A46    C7 04 01 0C               MOV         word ptr [SI],0x0c01 
0A4A    89 F0                     MOV         AX,SI 
0A4C    8C DA                     MOV         DX,DS 
0A4E    0E                        PUSH        CS 
0A4F    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0A52    EB 2C                     JMP         L$92 
0A54                          L$89:
0A54    B8 08 00                  MOV         AX,0x0008 
0A57    50                        PUSH        AX 
0A58    BB D9 00                  MOV         BX,offset L$383 
0A5B    B9 00 00                  MOV         CX,HTTP_DATA2 
0A5E    89 F8                     MOV         AX,DI 
0A60    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0A63    9A 00 00 00 00            CALL        strnicmp_ 
0A68    85 C0                     TEST        AX,AX 
0A6A    75 08                     JNE         L$90 
0A6C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A6F    C6 04 05                  MOV         byte ptr [SI],0x05 
0A72    EB 0C                     JMP         L$92 
0A74                          L$90:
0A74    BB 02 00                  MOV         BX,0x0002 
0A77    89 F0                     MOV         AX,SI 
0A79    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0A7C                          L$91:
0A7C    0E                        PUSH        CS 
0A7D    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0A80                          L$92:
0A80    89 EC                     MOV         SP,BP 
0A82    5D                        POP         BP 
0A83    5F                        POP         DI 
0A84    5E                        POP         SI 
0A85    59                        POP         CX 
0A86    CA 08 00                  RETF        0x0008 

Routine Size: 465 bytes,    Routine Base: HTTP_TEXT + 08B8

0A89                          int unsigned far HTTPRequest::ReadData( char far *, int unsigned ):
0A89    56                        PUSH        SI 
0A8A    57                        PUSH        DI 
0A8B    55                        PUSH        BP 
0A8C    89 E5                     MOV         BP,SP 
0A8E    50                        PUSH        AX 
0A8F    50                        PUSH        AX 
0A90    89 C6                     MOV         SI,AX 
0A92    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0A95    8E DA                     MOV         DS,DX 
0A97    80 3C 02                  CMP         byte ptr [SI],0x02 
0A9A    74 03                     JE          L$93 
0A9C    E9 02 01                  JMP         L$105 
0A9F                          L$93:
0A9F    8B 84 58 04               MOV         AX,word ptr 0x458[SI] 
0AA3    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0AA7    85 D2                     TEST        DX,DX 
0AA9    75 04                     JNE         L$94 
0AAB    85 C0                     TEST        AX,AX 
0AAD    74 56                     JE          L$97 
0AAF                          L$94:
0AAF    80 7C 01 15               CMP         byte ptr 0x1[SI],0x15 
0AB3    75 50                     JNE         L$97 
0AB5    80 BC 9A 08 00            CMP         byte ptr 0x89a[SI],0x00 
0ABA    74 1A                     JE          L$96 
0ABC    8B 84 98 08               MOV         AX,word ptr 0x898[SI] 
0AC0    85 C0                     TEST        AX,AX 
0AC2    7C 0B                     JL          L$95 
0AC4    75 10                     JNE         L$96 
0AC6    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0AC9    3B 84 96 08               CMP         AX,word ptr 0x896[SI] 
0ACD    76 07                     JBE         L$96 
0ACF                          L$95:
0ACF    8B 84 96 08               MOV         AX,word ptr 0x896[SI] 
0AD3    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0AD6                          L$96:
0AD6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0AD9    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
0ADD    8B 05                     MOV         AX,word ptr [DI] 
0ADF    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0AE2    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
0AE5    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0AE8    89 F8                     MOV         AX,DI 
0AEA    8C DA                     MOV         DX,DS 
0AEC    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0AEF    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
0AF3    89 C3                     MOV         BX,AX 
0AF5    85 C0                     TEST        AX,AX 
0AF7    7D 0F                     JGE         L$98 
0AF9    BB 06 00                  MOV         BX,0x0006 
0AFC    89 F0                     MOV         AX,SI 
0AFE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B01    0E                        PUSH        CS 
0B02    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0B05                          L$97:
0B05    E9 99 00                  JMP         L$105 
0B08                          L$98:
0B08    7E FB                     JLE         L$97 
0B0A    89 F0                     MOV         AX,SI 
0B0C    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B0F    0E                        PUSH        CS 
0B10    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0B13    89 D9                     MOV         CX,BX 
0B15    89 D8                     MOV         AX,BX 
0B17    99                        CWD         
0B18    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B1B    01 84 92 08               ADD         word ptr 0x892[SI],AX 
0B1F    11 94 94 08               ADC         word ptr 0x894[SI],DX 
0B23    83 BC 8C 08 00            CMP         word ptr 0x88c[SI],0x0000 
0B28    7F 09                     JG          L$99 
0B2A    75 50                     JNE         L$104 
0B2C    83 BC 8A 08 00            CMP         word ptr 0x88a[SI],0x0000 
0B31    76 49                     JBE         L$104 
0B33                          L$99:
0B33    29 84 8A 08               SUB         word ptr 0x88a[SI],AX 
0B37    19 94 8C 08               SBB         word ptr 0x88c[SI],DX 
0B3B    8B 84 8C 08               MOV         AX,word ptr 0x88c[SI] 
0B3F    85 C0                     TEST        AX,AX 
0B41    7C 09                     JL          L$100 
0B43    75 37                     JNE         L$104 
0B45    83 BC 8A 08 00            CMP         word ptr 0x88a[SI],0x0000 
0B4A    77 30                     JA          L$104 
0B4C                          L$100:
0B4C    8B 84 80 06               MOV         AX,word ptr 0x680[SI] 
0B50    8B 94 82 06               MOV         DX,word ptr 0x682[SI] 
0B54    85 D2                     TEST        DX,DX 
0B56    75 04                     JNE         L$101 
0B58    85 C0                     TEST        AX,AX 
0B5A    74 12                     JE          L$102 
0B5C                          L$101:
0B5C    89 C3                     MOV         BX,AX 
0B5E    8E DA                     MOV         DS,DX 
0B60    80 7F 0C 00               CMP         byte ptr 0xc[BX],0x00 
0B64    74 08                     JE          L$102 
0B66    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B69    C6 04 03                  MOV         byte ptr [SI],0x03 
0B6C    EB 09                     JMP         L$103 
0B6E                          L$102:
0B6E    89 F0                     MOV         AX,SI 
0B70    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B73    0E                        PUSH        CS 
0B74    E8 00 00                  CALL        void far HTTPRequest::Stop() 
0B77                          L$103:
0B77    89 C8                     MOV         AX,CX 
0B79    E9 EC FC                  JMP         L$75 
0B7C                          L$104:
0B7C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B7F    80 BC 9A 08 00            CMP         byte ptr 0x89a[SI],0x00 
0B84    74 F1                     JE          L$103 
0B86    89 C8                     MOV         AX,CX 
0B88    99                        CWD         
0B89    29 84 96 08               SUB         word ptr 0x896[SI],AX 
0B8D    19 94 98 08               SBB         word ptr 0x898[SI],DX 
0B91    8B 84 98 08               MOV         AX,word ptr 0x898[SI] 
0B95    0B 84 96 08               OR          AX,word ptr 0x896[SI] 
0B99    75 DC                     JNE         L$103 
0B9B    C6 44 01 16               MOV         byte ptr 0x1[SI],0x16 
0B9F    EB D6                     JMP         L$103 
0BA1                          L$105:
0BA1    31 C0                     XOR         AX,AX 
0BA3    E9 C2 FC                  JMP         L$75 

Routine Size: 285 bytes,    Routine Base: HTTP_TEXT + 0A89

0BA6                          void far HTTPRequest::Stop():
0BA6    53                        PUSH        BX 
0BA7    51                        PUSH        CX 
0BA8    56                        PUSH        SI 
0BA9    57                        PUSH        DI 
0BAA    55                        PUSH        BP 
0BAB    89 E5                     MOV         BP,SP 
0BAD    83 EC 06                  SUB         SP,0x0006 
0BB0    89 C6                     MOV         SI,AX 
0BB2    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0BB5    8E DA                     MOV         DS,DX 
0BB7    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0BBB    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0BBF    85 C0                     TEST        AX,AX 
0BC1    75 04                     JNE         L$106 
0BC3    85 D2                     TEST        DX,DX 
0BC5    74 47                     JE          L$107 
0BC7                          L$106:
0BC7    89 D3                     MOV         BX,DX 
0BC9    8E D8                     MOV         DS,AX 
0BCB    C4 3F                     LES         DI,dword ptr [BX] 
0BCD    89 D0                     MOV         AX,DX 
0BCF    8C DA                     MOV         DX,DS 
0BD1    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0BD5    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
0BDA    8B 05                     MOV         AX,word ptr [DI] 
0BDC    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0BDF    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0BE2    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0BE5    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0BE8    26 8B 9C 58 04            MOV         BX,word ptr ES:0x458[SI] 
0BED    26 8B 8C 5A 04            MOV         CX,word ptr ES:0x45a[SI] 
0BF2    89 F8                     MOV         AX,DI 
0BF4    8C DA                     MOV         DX,DS 
0BF6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0BF9    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0BFC    FF 5D 20                  CALL        dword ptr 0x20[DI] 
0BFF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C02    C7 84 58 04 00 00         MOV         word ptr 0x458[SI],0x0000 
0C08    C7 84 5A 04 00 00         MOV         word ptr 0x45a[SI],0x0000 
0C0E                          L$107:
0C0E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C11    C6 04 00                  MOV         byte ptr [SI],0x00 
0C14    E9 01 F7                  JMP         L$25 

Routine Size: 113 bytes,    Routine Base: HTTP_TEXT + 0BA6

0C17                          void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ):
0C17    56                        PUSH        SI 
0C18    89 C6                     MOV         SI,AX 
0C1A    8E DA                     MOV         DS,DX 
0C1C    C6 04 04                  MOV         byte ptr [SI],0x04 
0C1F    88 5C 01                  MOV         byte ptr 0x1[SI],BL 
0C22    5E                        POP         SI 
0C23    CB                        RETF        

Routine Size: 13 bytes,    Routine Base: HTTP_TEXT + 0C17

0C24                          void far HTTPRequest::Update():
0C24    53                        PUSH        BX 
0C25    51                        PUSH        CX 
0C26    56                        PUSH        SI 
0C27    57                        PUSH        DI 
0C28    55                        PUSH        BP 
0C29    89 E5                     MOV         BP,SP 
0C2B    81 EC 50 04               SUB         SP,0x0450 
0C2F    50                        PUSH        AX 
0C30    52                        PUSH        DX 
0C31    81 ED CE 04               SUB         BP,0x04ce 
0C35    8E DA                     MOV         DS,DX 
0C37    89 C3                     MOV         BX,AX 
0C39    8A 07                     MOV         AL,byte ptr [BX] 
0C3B    84 C0                     TEST        AL,AL 
0C3D    74 2C                     JE          L$110 
0C3F    3C 01                     CMP         AL,0x01 
0C41    74 04                     JE          L$108 
0C43    3C 02                     CMP         AL,0x02 
0C45    75 27                     JNE         L$111 
0C47                          L$108:
0C47    9A 00 00 00 00            CALL        clock_ 
0C4C    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0C4F    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0C52    3B 97 9E 08               CMP         DX,word ptr 0x89e[BX] 
0C56    77 08                     JA          L$109 
0C58    75 14                     JNE         L$111 
0C5A    3B 87 9C 08               CMP         AX,word ptr 0x89c[BX] 
0C5E    76 0E                     JBE         L$111 
0C60                          L$109:
0C60    BB 0A 00                  MOV         BX,0x000a 
0C63    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0C66    8C DA                     MOV         DX,DS 
0C68    E9 BB 04                  JMP         L$160 
0C6B                          L$110:
0C6B    E9 8F 11                  JMP         L$325 
0C6E                          L$111:
0C6E    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0C71    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
0C74    0E                        PUSH        CS 
0C75    E8 00 00                  CALL        bool far HTTPRequest::SendPendingWrites() 
0C78    84 C0                     TEST        AL,AL 
0C7A    75 65                     JNE         L$113 
0C7C    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0C7F    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0C82    80 7F 01 12               CMP         byte ptr 0x1[BX],0x12 
0C86    75 6A                     JNE         L$117 
0C88    89 D8                     MOV         AX,BX 
0C8A    8C DA                     MOV         DX,DS 
0C8C    0E                        PUSH        CS 
0C8D    E8 00 00                  CALL        bool far HTTPRequest::SendRequestContent() 
0C90    84 C0                     TEST        AL,AL 
0C92    75 5B                     JNE         L$116 
0C94    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0C97    80 3F 04                  CMP         byte ptr [BX],0x04 
0C9A    74 53                     JE          L$116 
0C9C    C6 47 01 13               MOV         byte ptr 0x1[BX],0x13 
0CA0    89 D8                     MOV         AX,BX 
0CA2    8C DA                     MOV         DX,DS 
0CA4    0E                        PUSH        CS 
0CA5    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0CA8    EB 45                     JMP         L$116 
0CAA                          L$112:
0CAA    36 C5 36 00 00            LDS         SI,dword ptr SS:NetworkDriver far * far Platform::network 
0CAF    C4 3C                     LES         DI,dword ptr [SI] 
0CB1    B8 01 00                  MOV         AX,0x0001 
0CB4    50                        PUSH        AX 
0CB5    8B 5E 7A                  MOV         BX,word ptr 0x7a[BP] 
0CB8    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0CBB    05 52 04                  ADD         AX,0x0452 
0CBE    53                        PUSH        BX 
0CBF    50                        PUSH        AX 
0CC0    89 D9                     MOV         CX,BX 
0CC2    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0CC5    81 C3 02 02               ADD         BX,0x0202 
0CC9    89 F0                     MOV         AX,SI 
0CCB    8C DA                     MOV         DX,DS 
0CCD    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0CD1    89 C2                     MOV         DX,AX 
0CD3    85 C0                     TEST        AX,AX 
0CD5    7E 0C                     JLE         L$114 
0CD7    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0CDA    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0CDD    C6 47 01 0D               MOV         byte ptr 0x1[BX],0x0d 
0CE1                          L$113:
0CE1    EB 0C                     JMP         L$116 
0CE3                          L$114:
0CE3    75 10                     JNE         L$118 
0CE5                          L$115:
0CE5    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0CE8    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0CEB    C6 47 01 0F               MOV         byte ptr 0x1[BX],0x0f 
0CEF                          L$116:
0CEF    E9 0B 11                  JMP         L$325 
0CF2                          L$117:
0CF2    E9 94 10                  JMP         L$320 
0CF5                          L$118:
0CF5    BB 0B 00                  MOV         BX,0x000b 
0CF8                          L$119:
0CF8    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0CFB    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
0CFE                          L$120:
0CFE    0E                        PUSH        CS 
0CFF    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0D02    E9 8E 10                  JMP         L$321 
0D05                          L$121:
0D05    36 C5 36 00 00            LDS         SI,dword ptr SS:NetworkDriver far * far Platform::network 
0D0A    C4 3C                     LES         DI,dword ptr [SI] 
0D0C    31 C0                     XOR         AX,AX 
0D0E    50                        PUSH        AX 
0D0F    8B 5E 7A                  MOV         BX,word ptr 0x7a[BP] 
0D12    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0D15    05 52 04                  ADD         AX,0x0452 
0D18    53                        PUSH        BX 
0D19    50                        PUSH        AX 
0D1A    89 D9                     MOV         CX,BX 
0D1C    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0D1F    81 C3 02 02               ADD         BX,0x0202 
0D23    89 F0                     MOV         AX,SI 
0D25    8C DA                     MOV         DX,DS 
0D27    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0D2B    88 C4                     MOV         AH,AL 
0D2D    84 C0                     TEST        AL,AL 
0D2F    74 B4                     JE          L$115 
0D31    7C C2                     JL          L$118 
0D33    E9 5D 10                  JMP         L$321 
0D36                          L$122:
0D36    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
0D3B    C4 37                     LES         SI,dword ptr [BX] 
0D3D    89 D8                     MOV         AX,BX 
0D3F    8C DA                     MOV         DX,DS 
0D41    26 FF 5C 1C               CALL        dword ptr ES:0x1c[SI] 
0D45    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0D48    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0D4B    89 87 58 04               MOV         word ptr 0x458[BX],AX 
0D4F    89 97 5A 04               MOV         word ptr 0x45a[BX],DX 
0D53    8B 97 58 04               MOV         DX,word ptr 0x458[BX] 
0D57    8B 9F 5A 04               MOV         BX,word ptr 0x45a[BX] 
0D5B    31 C9                     XOR         CX,CX 
0D5D    39 CB                     CMP         BX,CX 
0D5F    75 10                     JNE         L$123 
0D61    39 CA                     CMP         DX,CX 
0D63    75 0C                     JNE         L$123 
0D65    BB 03 00                  MOV         BX,0x0003 
0D68    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0D6B    8C DA                     MOV         DX,DS 
0D6D    0E                        PUSH        CS 
0D6E    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0D71                          L$123:
0D71    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0D74    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0D77    8B B4 58 04               MOV         SI,word ptr 0x458[SI] 
0D7B    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0D7E    8E 9F 5A 04               MOV         DS,word ptr 0x45a[BX] 
0D82    8B 3C                     MOV         DI,word ptr [SI] 
0D84    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0D87    89 86 C0 04               MOV         word ptr 0x4c0[BP],AX 
0D8B    8E 46 7A                  MOV         ES,word ptr 0x7a[BP] 
0D8E    26 FF B7 56 04            PUSH        word ptr ES:0x456[BX] 
0D93    81 C3 52 04               ADD         BX,0x0452 
0D97    8C C1                     MOV         CX,ES 
0D99    89 F0                     MOV         AX,SI 
0D9B    8C DA                     MOV         DX,DS 
0D9D    8E 9E C0 04               MOV         DS,word ptr 0x4c0[BP] 
0DA1    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0DA4    85 C0                     TEST        AX,AX 
0DA6    74 06                     JE          L$124 
0DA8    BB 03 00                  MOV         BX,0x0003 
0DAB    E9 4A FF                  JMP         L$119 
0DAE                          L$124:
0DAE    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0DB1    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0DB4    C6 47 01 10               MOV         byte ptr 0x1[BX],0x10 
0DB8                          L$125:
0DB8    89 D8                     MOV         AX,BX 
0DBA    8C DA                     MOV         DX,DS 
0DBC    0E                        PUSH        CS 
0DBD    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0DC0    E9 D0 0F                  JMP         L$321 
0DC3                          L$126:
0DC3    8B 9F 58 04               MOV         BX,word ptr 0x458[BX] 
0DC7    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0DCA    8E 9C 5A 04               MOV         DS,word ptr 0x45a[SI] 
0DCE    C4 37                     LES         SI,dword ptr [BX] 
0DD0    89 D8                     MOV         AX,BX 
0DD2    8C DA                     MOV         DX,DS 
0DD4    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0DD8    84 C0                     TEST        AL,AL 
0DDA    74 0C                     JE          L$127 
0DDC    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0DDF    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0DE2    C6 47 01 11               MOV         byte ptr 0x1[BX],0x11 
0DE6    EB D0                     JMP         L$125 
0DE8                          L$127:
0DE8    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0DEB    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0DEE    8B 9F 58 04               MOV         BX,word ptr 0x458[BX] 
0DF2    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0DF5    8E 9C 5A 04               MOV         DS,word ptr 0x45a[SI] 
0DF9    C4 37                     LES         SI,dword ptr [BX] 
0DFB    89 D8                     MOV         AX,BX 
0DFD    8C DA                     MOV         DX,DS 
0DFF    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0E03    84 C0                     TEST        AL,AL 
0E05    74 26                     JE          L$131 
0E07    BB 04 00                  MOV         BX,0x0004 
0E0A    E9 EB FE                  JMP         L$119 
0E0D                          L$128:
0E0D    1E                        PUSH        DS 
0E0E    50                        PUSH        AX 
0E0F    B8 00 00                  MOV         AX,HTTP_DATA2 
0E12    50                        PUSH        AX 
0E13    B8 E2 00                  MOV         AX,offset L$384 
0E16                          L$129:
0E16    50                        PUSH        AX 
0E17    1E                        PUSH        DS 
0E18    53                        PUSH        BX 
0E19    0E                        PUSH        CS 
0E1A    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0E1D    83 C4 0C                  ADD         SP,0x000c 
0E20    EB 1F                     JMP         L$133 
0E22                          L$130:
0E22    1E                        PUSH        DS 
0E23    50                        PUSH        AX 
0E24    B8 00 00                  MOV         AX,HTTP_DATA2 
0E27    50                        PUSH        AX 
0E28    B8 F3 00                  MOV         AX,offset L$385 
0E2B    EB E9                     JMP         L$129 
0E2D                          L$131:
0E2D    E9 63 0F                  JMP         L$321 
0E30                          L$132:
0E30    8A 97 A0 08               MOV         DL,byte ptr 0x8a0[BX] 
0E34    8D 87 52 02               LEA         AX,0x252[BX] 
0E38    80 FA 01                  CMP         DL,0x01 
0E3B    74 D0                     JE          L$128 
0E3D    84 D2                     TEST        DL,DL 
0E3F    74 E1                     JE          L$130 
0E41                          L$133:
0E41    B8 00 00                  MOV         AX,HTTP_DATA2 
0E44    50                        PUSH        AX 
0E45    B8 03 01                  MOV         AX,offset L$386 
0E48    50                        PUSH        AX 
0E49    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
0E4C    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
0E4F    0E                        PUSH        CS 
0E50    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0E53    83 C4 08                  ADD         SP,0x0008 
0E56    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0E59    05 02 02                  ADD         AX,0x0202 
0E5C    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0E5F    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0E62    83 BF 56 04 50            CMP         word ptr 0x456[BX],0x0050 
0E67    74 19                     JE          L$134 
0E69    FF B7 56 04               PUSH        word ptr 0x456[BX] 
0E6D    1E                        PUSH        DS 
0E6E    50                        PUSH        AX 
0E6F    B8 00 00                  MOV         AX,HTTP_DATA2 
0E72    50                        PUSH        AX 
0E73    B8 1C 01                  MOV         AX,offset L$387 
0E76    50                        PUSH        AX 
0E77    1E                        PUSH        DS 
0E78    53                        PUSH        BX 
0E79    0E                        PUSH        CS 
0E7A    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0E7D    83 C4 0E                  ADD         SP,0x000e 
0E80    EB 13                     JMP         L$135 
0E82                          L$134:
0E82    1E                        PUSH        DS 
0E83    50                        PUSH        AX 
0E84    B8 00 00                  MOV         AX,HTTP_DATA2 
0E87    50                        PUSH        AX 
0E88    B8 28 01                  MOV         AX,offset L$388 
0E8B    50                        PUSH        AX 
0E8C    1E                        PUSH        DS 
0E8D    53                        PUSH        BX 
0E8E    0E                        PUSH        CS 
0E8F    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0E92    83 C4 0C                  ADD         SP,0x000c 
0E95                          L$135:
0E95    B8 00 00                  MOV         AX,HTTP_DATA2 
0E98    50                        PUSH        AX 
0E99    B8 31 01                  MOV         AX,offset L$389 
0E9C    50                        PUSH        AX 
0E9D    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
0EA0    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
0EA3    0E                        PUSH        CS 
0EA4    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0EA7    83 C4 08                  ADD         SP,0x0008 
0EAA    B8 00 01                  MOV         AX,0x0100 
0EAD    50                        PUSH        AX 
0EAE    BB 00 00                  MOV         BX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
0EB1    8C D1                     MOV         CX,SS 
0EB3    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0EB6    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
0EB9    0E                        PUSH        CS 
0EBA    E8 00 00                  CALL        bool far HTTPRequest::AppendMatchingCookies( char far *, int ) 
0EBD    84 C0                     TEST        AL,AL 
0EBF    74 02                     JE          L$136 
0EC1    B0 01                     MOV         AL,0x01 
0EC3                          L$136:
0EC3    36 8A 26 01 00            MOV         AH,byte ptr SS:AppConfig far App::config+0x1 
0EC8    D0 EC                     SHR         AH,0x01 
0ECA    D0 EC                     SHR         AH,0x01 
0ECC    80 E4 01                  AND         AH,0x01 
0ECF    36 80 3E 00 00 00         CMP         byte ptr SS:char far HTTPRequest::void far Update()::.1a::cookieHeader[],0x00 
0ED5    74 52                     JE          L$140 
0ED7    84 E4                     TEST        AH,AH 
0ED9    74 35                     JE          L$139 
0EDB    16                        PUSH        SS 
0EDC    BA 00 00                  MOV         DX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
0EDF    52                        PUSH        DX 
0EE0    84 C0                     TEST        AL,AL 
0EE2    74 05                     JE          L$137 
0EE4    B8 01 00                  MOV         AX,0x0001 
0EE7    EB 02                     JMP         L$138 
0EE9                          L$137:
0EE9    30 E4                     XOR         AH,AH 
0EEB                          L$138:
0EEB    50                        PUSH        AX 
0EEC    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0EEF    05 52 02                  ADD         AX,0x0252 
0EF2    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
0EF5    50                        PUSH        AX 
0EF6    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0EF9    05 02 02                  ADD         AX,0x0202 
0EFC    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
0EFF    50                        PUSH        AX 
0F00    B8 00 00                  MOV         AX,HTTP_DATA2 
0F03    50                        PUSH        AX 
0F04    B8 4B 01                  MOV         AX,offset L$390 
0F07    50                        PUSH        AX 
0F08    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0F0D    83 C4 12                  ADD         SP,0x0012 
0F10                          L$139:
0F10    16                        PUSH        SS 
0F11    B8 00 00                  MOV         AX,offset char far HTTPRequest::void far Update()::.1a::cookieHeader[] 
0F14    50                        PUSH        AX 
0F15    B8 00 00                  MOV         AX,HTTP_DATA2 
0F18    50                        PUSH        AX 
0F19    B8 8E 01                  MOV         AX,offset L$391 
0F1C    50                        PUSH        AX 
0F1D    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
0F20    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
0F23    0E                        PUSH        CS 
0F24    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0F27    EB 29                     JMP         L$141 
0F29                          L$140:
0F29    84 E4                     TEST        AH,AH 
0F2B    74 28                     JE          L$142 
0F2D    84 C0                     TEST        AL,AL 
0F2F    74 24                     JE          L$142 
0F31    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0F34    05 52 02                  ADD         AX,0x0252 
0F37    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
0F3A    50                        PUSH        AX 
0F3B    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
0F3E    05 02 02                  ADD         AX,0x0202 
0F41    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
0F44    50                        PUSH        AX 
0F45    B8 00 00                  MOV         AX,HTTP_DATA2 
0F48    50                        PUSH        AX 
0F49    B8 99 01                  MOV         AX,offset L$392 
0F4C    50                        PUSH        AX 
0F4D    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0F52                          L$141:
0F52    83 C4 0C                  ADD         SP,0x000c 
0F55                          L$142:
0F55    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0F58    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0F5B    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
0F5F    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
0F63    85 C0                     TEST        AX,AX 
0F65    75 04                     JNE         L$143 
0F67    85 D2                     TEST        DX,DX 
0F69    74 1D                     JE          L$144 
0F6B                          L$143:
0F6B    89 D3                     MOV         BX,DX 
0F6D    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0F70    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
0F74    80 7F 0C 00               CMP         byte ptr 0xc[BX],0x00 
0F78    74 0E                     JE          L$144 
0F7A    B8 00 00                  MOV         AX,HTTP_DATA2 
0F7D    50                        PUSH        AX 
0F7E    B8 D5 01                  MOV         AX,offset L$393 
0F81    50                        PUSH        AX 
0F82    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
0F85    56                        PUSH        SI 
0F86    EB 0E                     JMP         L$145 
0F88                          L$144:
0F88    B8 00 00                  MOV         AX,HTTP_DATA2 
0F8B    50                        PUSH        AX 
0F8C    B8 EC 01                  MOV         AX,offset L$394 
0F8F    50                        PUSH        AX 
0F90    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
0F93    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
0F96                          L$145:
0F96    0E                        PUSH        CS 
0F97    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0F9A    83 C4 08                  ADD         SP,0x0008 
0F9D    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0FA0    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0FA3    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
0FA7    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
0FAB    85 C0                     TEST        AX,AX 
0FAD    75 04                     JNE         L$146 
0FAF    85 D2                     TEST        DX,DX 
0FB1    74 2C                     JE          L$148 
0FB3                          L$146:
0FB3    89 D3                     MOV         BX,DX 
0FB5    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
0FB8    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
0FBC    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
0FBF    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0FC2    85 C0                     TEST        AX,AX 
0FC4    75 04                     JNE         L$147 
0FC6    85 D2                     TEST        DX,DX 
0FC8    74 15                     JE          L$148 
0FCA                          L$147:
0FCA    50                        PUSH        AX 
0FCB    52                        PUSH        DX 
0FCC    B8 00 00                  MOV         AX,HTTP_DATA2 
0FCF    50                        PUSH        AX 
0FD0    B8 FE 01                  MOV         AX,offset L$395 
0FD3    50                        PUSH        AX 
0FD4    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
0FD7    56                        PUSH        SI 
0FD8    0E                        PUSH        CS 
0FD9    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0FDC    83 C4 0C                  ADD         SP,0x000c 
0FDF                          L$148:
0FDF    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
0FE2    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
0FE5    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
0FE9    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
0FED    85 C0                     TEST        AX,AX 
0FEF    75 07                     JNE         L$149 
0FF1    85 D2                     TEST        DX,DX 
0FF3    75 03                     JNE         L$149 
0FF5    E9 76 00                  JMP         L$152 
0FF8                          L$149:
0FF8    89 DE                     MOV         SI,BX 
0FFA    8B B4 80 06               MOV         SI,word ptr 0x680[SI] 
0FFE    8E D8                     MOV         DS,AX 
1000    8B 14                     MOV         DX,word ptr [SI] 
1002    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
1005    85 C0                     TEST        AX,AX 
1007    75 04                     JNE         L$150 
1009    85 D2                     TEST        DX,DX 
100B    74 61                     JE          L$152 
100D                          L$150:
100D    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
1010    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
1013    85 C0                     TEST        AX,AX 
1015    75 04                     JNE         L$151 
1017    85 D2                     TEST        DX,DX 
1019    74 53                     JE          L$152 
101B                          L$151:
101B    FF 74 02                  PUSH        word ptr 0x2[SI] 
101E    FF 34                     PUSH        word ptr [SI] 
1020    B8 00 00                  MOV         AX,HTTP_DATA2 
1023    50                        PUSH        AX 
1024    B8 01 02                  MOV         AX,offset L$396 
1027    50                        PUSH        AX 
1028    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
102B    53                        PUSH        BX 
102C    0E                        PUSH        CS 
102D    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1030    83 C4 0C                  ADD         SP,0x000c 
1033    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1036    8B 9F 80 06               MOV         BX,word ptr 0x680[BX] 
103A    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
103D    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
1041    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1044    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
1047    9A 00 00 00 00            CALL        strlen_ 
104C    50                        PUSH        AX 
104D    B8 00 00                  MOV         AX,HTTP_DATA2 
1050    50                        PUSH        AX 
1051    B8 12 02                  MOV         AX,offset L$397 
1054    50                        PUSH        AX 
1055    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1058    56                        PUSH        SI 
1059    0E                        PUSH        CS 
105A    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
105D    83 C4 0A                  ADD         SP,0x000a 
1060    B8 00 00                  MOV         AX,HTTP_DATA2 
1063    50                        PUSH        AX 
1064    B8 25 02                  MOV         AX,offset L$398 
1067    50                        PUSH        AX 
1068    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
106B    56                        PUSH        SI 
106C    EB 0E                     JMP         L$153 
106E                          L$152:
106E    B8 00 00                  MOV         AX,HTTP_DATA2 
1071    50                        PUSH        AX 
1072    B8 26 02                  MOV         AX,offset L$399 
1075    50                        PUSH        AX 
1076    FF 76 7A                  PUSH        word ptr 0x7a[BP] 
1079    FF 76 7C                  PUSH        word ptr 0x7c[BP] 
107C                          L$153:
107C    0E                        PUSH        CS 
107D    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
1080    83 C4 08                  ADD         SP,0x0008 
1083    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1086    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1089    80 3F 04                  CMP         byte ptr [BX],0x04 
108C    74 50                     JE          L$157 
108E    C7 87 88 08 00 00         MOV         word ptr 0x888[BX],0x0000 
1094    8B 97 80 06               MOV         DX,word ptr 0x680[BX] 
1098    8B 87 82 06               MOV         AX,word ptr 0x682[BX] 
109C    85 C0                     TEST        AX,AX 
109E    75 04                     JNE         L$154 
10A0    85 D2                     TEST        DX,DX 
10A2    74 2D                     JE          L$156 
10A4                          L$154:
10A4    89 D3                     MOV         BX,DX 
10A6    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
10A9    8E 9C 82 06               MOV         DS,word ptr 0x682[SI] 
10AD    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
10B0    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
10B3    85 C0                     TEST        AX,AX 
10B5    75 04                     JNE         L$155 
10B7    85 D2                     TEST        DX,DX 
10B9    74 16                     JE          L$156 
10BB                          L$155:
10BB    89 D6                     MOV         SI,DX 
10BD    8E D8                     MOV         DS,AX 
10BF    80 3C 00                  CMP         byte ptr [SI],0x00 
10C2    74 0D                     JE          L$156 
10C4    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
10C7    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
10CA    C6 47 01 12               MOV         byte ptr 0x1[BX],0x12 
10CE    E9 2C 0D                  JMP         L$325 
10D1                          L$156:
10D1    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
10D4    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
10D7    C6 47 01 13               MOV         byte ptr 0x1[BX],0x13 
10DB    E9 1F 0D                  JMP         L$325 
10DE                          L$157:
10DE    E9 B2 0C                  JMP         L$321 
10E1                          L$158:
10E1    89 D8                     MOV         AX,BX 
10E3    8C DA                     MOV         DX,DS 
10E5    0E                        PUSH        CS 
10E6    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
10E9    84 C0                     TEST        AL,AL 
10EB    74 F1                     JE          L$157 
10ED    B8 08 00                  MOV         AX,0x0008 
10F0    50                        PUSH        AX 
10F1    BB 27 02                  MOV         BX,offset L$400 
10F4    B9 00 00                  MOV         CX,HTTP_DATA2 
10F7    89 F0                     MOV         AX,SI 
10F9    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
10FC    9A 00 00 00 00            CALL        strncmp_ 
1101    85 C0                     TEST        AX,AX 
1103    74 28                     JE          L$161 
1105    B8 08 00                  MOV         AX,0x0008 
1108    50                        PUSH        AX 
1109    BB 30 02                  MOV         BX,offset L$401 
110C    B9 00 00                  MOV         CX,HTTP_DATA2 
110F    89 F0                     MOV         AX,SI 
1111    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1114    9A 00 00 00 00            CALL        strncmp_ 
1119    85 C0                     TEST        AX,AX 
111B    74 10                     JE          L$161 
111D    BB 07 00                  MOV         BX,0x0007 
1120                          L$159:
1120    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1123    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1126                          L$160:
1126    0E                        PUSH        CS 
1127    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
112A    E9 D0 0C                  JMP         L$325 
112D                          L$161:
112D    8B 7E 7A                  MOV         DI,word ptr 0x7a[BP] 
1130    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
1133    81 C6 8C 06               ADD         SI,0x068c 
1137    89 F0                     MOV         AX,SI 
1139    89 FA                     MOV         DX,DI 
113B    8E DF                     MOV         DS,DI 
113D                          L$162:
113D    80 3C 00                  CMP         byte ptr [SI],0x00 
1140    74 0D                     JE          L$164 
1142    80 3C 20                  CMP         byte ptr [SI],0x20 
1145    74 05                     JE          L$163 
1147    80 3C 09                  CMP         byte ptr [SI],0x09 
114A    75 03                     JNE         L$164 
114C                          L$163:
114C    46                        INC         SI 
114D    EB EE                     JMP         L$162 
114F                          L$164:
114F    39 D7                     CMP         DI,DX 
1151    75 04                     JNE         L$165 
1153    39 C6                     CMP         SI,AX 
1155    74 1C                     JE          L$166 
1157                          L$165:
1157    8E DF                     MOV         DS,DI 
1159    80 3C 00                  CMP         byte ptr [SI],0x00 
115C    74 15                     JE          L$166 
115E    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1161    81 C3 5C 04               ADD         BX,0x045c 
1165    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1168    89 F0                     MOV         AX,SI 
116A    89 FA                     MOV         DX,DI 
116C    E8 00 00                  CALL        bool far ParseHTTPStatusCode( char const far *, int far & ) 
116F    84 C0                     TEST        AL,AL 
1171    75 05                     JNE         L$167 
1173                          L$166:
1173    BB 08 00                  MOV         BX,0x0008 
1176    EB A8                     JMP         L$159 
1178                          L$167:
1178    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
117B    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
117E    C6 47 01 14               MOV         byte ptr 0x1[BX],0x14 
1182    C7 87 8A 08 FF FF         MOV         word ptr 0x88a[BX],0xffff 
1188    C7 87 8C 08 FF FF         MOV         word ptr 0x88c[BX],0xffff 
118E    C6 87 9A 08 00            MOV         byte ptr 0x89a[BX],0x00 
1193    C6 87 5F 06 00            MOV         byte ptr 0x65f[BX],0x00 
1198    E9 F8 0B                  JMP         L$321 
119B                          L$168:
119B    89 D8                     MOV         AX,BX 
119D    8C DA                     MOV         DX,DS 
119F    0E                        PUSH        CS 
11A0    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
11A3    84 C0                     TEST        AL,AL 
11A5    74 62                     JE          L$171 
11A7    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
11AA    80 BF 84 06 00            CMP         byte ptr 0x684[BX],0x00 
11AF    75 70                     JNE         L$173 
11B1    80 BF 5E 04 00            CMP         byte ptr 0x45e[BX],0x00 
11B6    74 54                     JE          L$172 
11B8    8C D9                     MOV         CX,DS 
11BA    81 C3 5E 04               ADD         BX,0x045e 
11BE    8C D2                     MOV         DX,SS 
11C0    8D 46 7E                  LEA         AX,0x7e[BP] 
11C3    9A 00 00 00 00            CALL        strcpy_ 
11C8    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
11CB    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
11CE    8A 9F 5E 06               MOV         BL,byte ptr 0x65e[BX] 
11D2    8B 76 7C                  MOV         SI,word ptr 0x7c[BP] 
11D5    3A 9C A0 08               CMP         BL,byte ptr 0x8a0[SI] 
11D9    75 0A                     JNE         L$169 
11DB    8B 8C 80 06               MOV         CX,word ptr 0x680[SI] 
11DF    8B B4 82 06               MOV         SI,word ptr 0x682[SI] 
11E3    EB 04                     JMP         L$170 
11E5                          L$169:
11E5    31 C9                     XOR         CX,CX 
11E7    31 F6                     XOR         SI,SI 
11E9                          L$170:
11E9    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
11EC    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
11EF    0E                        PUSH        CS 
11F0    E8 00 00                  CALL        void far HTTPRequest::Stop() 
11F3    56                        PUSH        SI 
11F4    51                        PUSH        CX 
11F5    8D 56 7E                  LEA         DX,0x7e[BP] 
11F8    16                        PUSH        SS 
11F9    52                        PUSH        DX 
11FA    88 D8                     MOV         AL,BL 
11FC    98                        CBW         
11FD    89 C3                     MOV         BX,AX 
11FF    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1202    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1205    0E                        PUSH        CS 
1206    E8 00 00                  CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
1209                          L$171:
1209    E9 87 0B                  JMP         L$321 
120C                          L$172:
120C    8B 87 8C 08               MOV         AX,word ptr 0x88c[BX] 
1210    0B 87 8A 08               OR          AX,word ptr 0x88a[BX] 
1214    75 0D                     JNE         L$174 
1216    BB 06 00                  MOV         BX,0x0006 
1219    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
121C    8C DA                     MOV         DX,DS 
121E    E9 DD FA                  JMP         L$120 
1221                          L$173:
1221    EB 15                     JMP         L$177 
1223                          L$174:
1223    80 BF 9A 08 00            CMP         byte ptr 0x89a[BX],0x00 
1228    74 07                     JE          L$176 
122A                          L$175:
122A    C6 47 01 17               MOV         byte ptr 0x1[BX],0x17 
122E    E9 8C 0B                  JMP         L$323 
1231                          L$176:
1231    C7 07 02 15               MOV         word ptr [BX],0x1502 
1235    E9 C5 0B                  JMP         L$325 
1238                          L$177:
1238    B8 09 00                  MOV         AX,0x0009 
123B    50                        PUSH        AX 
123C    BB 39 02                  MOV         BX,offset L$402 
123F    B9 00 00                  MOV         CX,HTTP_DATA2 
1242    89 F0                     MOV         AX,SI 
1244    8C DA                     MOV         DX,DS 
1246    9A 00 00 00 00            CALL        strnicmp_ 
124B    85 C0                     TEST        AX,AX 
124D    74 03                     JE          L$178 
124F    E9 27 0A                  JMP         L$308 
1252                          L$178:
1252    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1255    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1258    0E                        PUSH        CS 
1259    E8 00 00                  CALL        bool far HTTPRequest::IsRedirectResponse() const 
125C    84 C0                     TEST        AL,AL 
125E    74 A9                     JE          L$171 
1260    89 F0                     MOV         AX,SI 
1262    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1265    E8 00 00                  CALL        char const far * far HeaderValue( char const far * ) 
1268    89 C7                     MOV         DI,AX 
126A    89 D6                     MOV         SI,DX 
126C    89 86 C8 04               MOV         word ptr 0x4c8[BP],AX 
1270    89 96 CC 04               MOV         word ptr 0x4cc[BP],DX 
1274    85 D2                     TEST        DX,DX 
1276    75 04                     JNE         L$179 
1278    85 C0                     TEST        AX,AX 
127A    74 64                     JE          L$180 
127C                          L$179:
127C    B8 08 00                  MOV         AX,0x0008 
127F    50                        PUSH        AX 
1280    BB 43 02                  MOV         BX,offset L$403 
1283    B9 00 00                  MOV         CX,HTTP_DATA2 
1286    89 F8                     MOV         AX,DI 
1288    9A 00 00 00 00            CALL        strnicmp_ 
128D    85 C0                     TEST        AX,AX 
128F    75 61                     JNE         L$182 
1291    B8 07 00                  MOV         AX,0x0007 
1294    50                        PUSH        AX 
1295    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1298    40                        INC         AX 
1299    40                        INC         AX 
129A    89 86 A2 04               MOV         word ptr 0x4a2[BP],AX 
129E    BB 4C 02                  MOV         BX,offset L$404 
12A1    B9 00 00                  MOV         CX,HTTP_DATA2 
12A4    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
12A7    9A 00 00 00 00            CALL        strnicmp_ 
12AC    85 C0                     TEST        AX,AX 
12AE    75 42                     JNE         L$182 
12B0    8D 5D 08                  LEA         BX,0x8[DI] 
12B3    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
12B6    05 09 00                  ADD         AX,0x0009 
12B9    89 F1                     MOV         CX,SI 
12BB    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
12BE    9A 00 00 00 00            CALL        strcmp_ 
12C3    85 C0                     TEST        AX,AX 
12C5    75 1C                     JNE         L$181 
12C7    89 FB                     MOV         BX,DI 
12C9    89 F1                     MOV         CX,SI 
12CB    8B 86 A2 04               MOV         AX,word ptr 0x4a2[BP] 
12CF    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
12D2    9A 00 00 00 00            CALL        strcpy_ 
12D7    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
12DA    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
12DD    C6 07 05                  MOV         byte ptr [BX],0x05 
12E0                          L$180:
12E0    E9 B0 0A                  JMP         L$321 
12E3                          L$181:
12E3    8D 5D 05                  LEA         BX,0x5[DI] 
12E6    8D 45 04                  LEA         AX,0x4[DI] 
12E9    89 F1                     MOV         CX,SI 
12EB    89 F2                     MOV         DX,SI 
12ED    9A 00 00 00 00            CALL        strcpy_ 
12F2                          L$182:
12F2    8B 7E 7C                  MOV         DI,word ptr 0x7c[BP] 
12F5    47                        INC         DI 
12F6    47                        INC         DI 
12F7    8B 46 7A                  MOV         AX,word ptr 0x7a[BP] 
12FA    89 86 98 04               MOV         word ptr 0x498[BP],AX 
12FE    8B B6 C8 04               MOV         SI,word ptr 0x4c8[BP] 
1302    8B 86 CC 04               MOV         AX,word ptr 0x4cc[BP] 
1306    89 86 BA 04               MOV         word ptr 0x4ba[BP],AX 
130A    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
1310    75 0C                     JNE         L$183 
1312    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
1318    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
131E                          L$183:
131E    BB 54 02                  MOV         BX,offset L$405 
1321    B9 00 00                  MOV         CX,HTTP_DATA2 
1324    89 F0                     MOV         AX,SI 
1326    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
132A    9A 00 00 00 00            CALL        strstr_ 
132F    89 C1                     MOV         CX,AX 
1331    85 D2                     TEST        DX,DX 
1333    75 04                     JNE         L$184 
1335    85 C0                     TEST        AX,AX 
1337    74 41                     JE          L$189 
1339                          L$184:
1339    BB 3F 00                  MOV         BX,0x003f 
133C    89 F0                     MOV         AX,SI 
133E    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
1342    9A 00 00 00 00            CALL        strchr_ 
1347    85 D2                     TEST        DX,DX 
1349    75 04                     JNE         L$185 
134B    85 C0                     TEST        AX,AX 
134D    74 04                     JE          L$186 
134F                          L$185:
134F    39 C1                     CMP         CX,AX 
1351    73 27                     JAE         L$189 
1353                          L$186:
1353    89 F3                     MOV         BX,SI 
1355    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1359    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
135C    8C D2                     MOV         DX,SS 
135E    9A 00 00 00 00            CALL        strcpy_ 
1363    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1366    16                        PUSH        SS 
1367    1F                        POP         DS 
1368    EB 01                     JMP         L$188 
136A                          L$187:
136A    43                        INC         BX 
136B                          L$188:
136B    8A 07                     MOV         AL,byte ptr [BX] 
136D    84 C0                     TEST        AL,AL 
136F    74 0C                     JE          L$190 
1371    3C 5C                     CMP         AL,0x5c 
1373    75 F5                     JNE         L$187 
1375    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1378    EB F0                     JMP         L$187 
137A                          L$189:
137A    E9 92 01                  JMP         L$210 
137D                          L$190:
137D    BB 58 02                  MOV         BX,offset L$406 
1380    B9 00 00                  MOV         CX,HTTP_DATA2 
1383    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1386    8C D2                     MOV         DX,SS 
1388    9A 00 00 00 00            CALL        strstr_ 
138D    85 D2                     TEST        DX,DX 
138F    75 04                     JNE         L$191 
1391    85 C0                     TEST        AX,AX 
1393    74 0D                     JE          L$192 
1395                          L$191:
1395    89 C3                     MOV         BX,AX 
1397    43                        INC         BX 
1398    43                        INC         BX 
1399    89 D1                     MOV         CX,DX 
139B    9A 00 00 00 00            CALL        strcpy_ 
13A0    EB DB                     JMP         L$190 
13A2                          L$192:
13A2    BB 5C 02                  MOV         BX,offset L$407 
13A5    B9 00 00                  MOV         CX,HTTP_DATA2 
13A8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
13AB    8C D2                     MOV         DX,SS 
13AD    9A 00 00 00 00            CALL        strstr_ 
13B2    89 86 9C 04               MOV         word ptr 0x49c[BP],AX 
13B6    89 D7                     MOV         DI,DX 
13B8    BB 61 02                  MOV         BX,offset L$408 
13BB    B9 00 00                  MOV         CX,HTTP_DATA2 
13BE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
13C1    8C D2                     MOV         DX,SS 
13C3    9A 00 00 00 00            CALL        strstr_ 
13C8    89 C6                     MOV         SI,AX 
13CA    89 86 A6 04               MOV         word ptr 0x4a6[BP],AX 
13CE    85 D2                     TEST        DX,DX 
13D0    75 04                     JNE         L$193 
13D2    85 C0                     TEST        AX,AX 
13D4    74 07                     JE          L$194 
13D6                          L$193:
13D6    83 C6 03                  ADD         SI,0x0003 
13D9    89 B6 A6 04               MOV         word ptr 0x4a6[BP],SI 
13DD                          L$194:
13DD    85 FF                     TEST        DI,DI 
13DF    75 07                     JNE         L$195 
13E1    83 BE 9C 04 00            CMP         word ptr 0x49c[BP],0x0000 
13E6    74 28                     JE          L$197 
13E8                          L$195:
13E8    8B 86 9C 04               MOV         AX,word ptr 0x49c[BP] 
13EC    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
13EF    76 1F                     JBE         L$197 
13F1    89 BE 9A 04               MOV         word ptr 0x49a[BP],DI 
13F5    89 C6                     MOV         SI,AX 
13F7    4E                        DEC         SI 
13F8    8E 9E 9A 04               MOV         DS,word ptr 0x49a[BP] 
13FC                          L$196:
13FC    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1400    76 11                     JBE         L$198 
1402    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1405    74 0C                     JE          L$198 
1407    3B B6 A6 04               CMP         SI,word ptr 0x4a6[BP] 
140B    76 06                     JBE         L$198 
140D    4E                        DEC         SI 
140E    EB EC                     JMP         L$196 
1410                          L$197:
1410    E9 72 00                  JMP         L$202 
1413                          L$198:
1413    8E 9E 9A 04               MOV         DS,word ptr 0x49a[BP] 
1417    80 3C 2F                  CMP         byte ptr [SI],0x2f 
141A    75 06                     JNE         L$199 
141C    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1420    77 37                     JA          L$201 
1422                          L$199:
1422    85 FF                     TEST        DI,DI 
1424    75 07                     JNE         L$200 
1426    83 BE 9C 04 00            CMP         word ptr 0x49c[BP],0x0000 
142B    74 58                     JE          L$202 
142D                          L$200:
142D    8B 9E 9C 04               MOV         BX,word ptr 0x49c[BP] 
1431    83 C3 03                  ADD         BX,0x0003 
1434    89 F9                     MOV         CX,DI 
1436    8B 86 9C 04               MOV         AX,word ptr 0x49c[BP] 
143A    89 FA                     MOV         DX,DI 
143C    9A 00 00 00 00            CALL        strcpy_ 
1441    BB 6A 02                  MOV         BX,offset L$410 
1444    B9 00 00                  MOV         CX,HTTP_DATA2 
1447    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
144A    8C D2                     MOV         DX,SS 
144C    9A 00 00 00 00            CALL        strstr_ 
1451    89 86 9C 04               MOV         word ptr 0x49c[BP],AX 
1455    89 D7                     MOV         DI,DX 
1457    EB C9                     JMP         L$199 
1459                          L$201:
1459    8B 9E 9C 04               MOV         BX,word ptr 0x49c[BP] 
145D    83 C3 03                  ADD         BX,0x0003 
1460    89 F9                     MOV         CX,DI 
1462    89 F0                     MOV         AX,SI 
1464    8C DA                     MOV         DX,DS 
1466    9A 00 00 00 00            CALL        strcpy_ 
146B    BB 65 02                  MOV         BX,offset L$409 
146E    B9 00 00                  MOV         CX,HTTP_DATA2 
1471    89 F0                     MOV         AX,SI 
1473    8B 96 9A 04               MOV         DX,word ptr 0x49a[BP] 
1477    9A 00 00 00 00            CALL        strstr_ 
147C    89 86 9C 04               MOV         word ptr 0x49c[BP],AX 
1480    89 D7                     MOV         DI,DX 
1482    E9 58 FF                  JMP         L$194 
1485                          L$202:
1485    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1488    8C 96 BC 04               MOV         word ptr 0x4bc[BP],SS 
148C    16                        PUSH        SS 
148D    07                        POP         ES 
148E    EB 01                     JMP         L$204 
1490                          L$203:
1490    43                        INC         BX 
1491                          L$204:
1491    8E 9E BC 04               MOV         DS,word ptr 0x4bc[BP] 
1495    80 3F 00                  CMP         byte ptr [BX],0x00 
1498    74 4F                     JE          L$208 
149A    89 D9                     MOV         CX,BX 
149C    8C D8                     MOV         AX,DS 
149E    8C 9E C2 04               MOV         word ptr 0x4c2[BP],DS 
14A2    8D BE 84 04               LEA         DI,0x484[BP] 
14A6    16                        PUSH        SS 
14A7    1F                        POP         DS 
14A8    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
14AB    A5                        MOVSW       
14AC    A5                        MOVSW       
14AD    A4                        MOVSB       
14AE    8E D8                     MOV         DS,AX 
14B0    80 3F 26                  CMP         byte ptr [BX],0x26 
14B3    75 DB                     JNE         L$203 
14B5    31 F6                     XOR         SI,SI 
14B7    8E 9E C2 04               MOV         DS,word ptr 0x4c2[BP] 
14BB    EB 10                     JMP         L$207 
14BD                          L$205:
14BD    30 E4                     XOR         AH,AH 
14BF    89 C2                     MOV         DX,AX 
14C1                          L$206:
14C1    3A 92 84 04               CMP         DL,byte ptr 0x484[BP+SI] 
14C5    75 C9                     JNE         L$203 
14C7    46                        INC         SI 
14C8    83 FE 04                  CMP         SI,0x0004 
14CB    7D 1F                     JGE         L$209 
14CD                          L$207:
14CD    89 CF                     MOV         DI,CX 
14CF    01 F7                     ADD         DI,SI 
14D1    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
14D4    84 C0                     TEST        AL,AL 
14D6    74 B8                     JE          L$203 
14D8    3C 41                     CMP         AL,0x41 
14DA    72 E1                     JB          L$205 
14DC    3C 5A                     CMP         AL,0x5a 
14DE    77 DD                     JA          L$205 
14E0    30 E4                     XOR         AH,AH 
14E2    89 C2                     MOV         DX,AX 
14E4    83 C2 20                  ADD         DX,0x0020 
14E7    EB D8                     JMP         L$206 
14E9                          L$208:
14E9    E9 21 07                  JMP         L$305 
14EC                          L$209:
14EC    8D 77 05                  LEA         SI,0x5[BX] 
14EF    89 F0                     MOV         AX,SI 
14F1    8B 96 BC 04               MOV         DX,word ptr 0x4bc[BP] 
14F5    9A 00 00 00 00            CALL        strlen_ 
14FA    40                        INC         AX 
14FB    50                        PUSH        AX 
14FC    8D 47 01                  LEA         AX,0x1[BX] 
14FF    89 F3                     MOV         BX,SI 
1501    8B 8E BC 04               MOV         CX,word ptr 0x4bc[BP] 
1505    89 CA                     MOV         DX,CX 
1507    9A 00 00 00 00            CALL        memmove_ 
150C    E9 76 FF                  JMP         L$202 
150F                          L$210:
150F    BB 6F 02                  MOV         BX,offset L$411 
1512    B9 00 00                  MOV         CX,HTTP_DATA2 
1515    89 F0                     MOV         AX,SI 
1517    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
151B    9A 00 00 00 00            CALL        strstr_ 
1520    3B 96 BA 04               CMP         DX,word ptr 0x4ba[BP] 
1524    75 60                     JNE         L$215 
1526    39 F0                     CMP         AX,SI 
1528    75 5C                     JNE         L$215 
152A    BB 72 02                  MOV         BX,offset L$412 
152D    B9 00 00                  MOV         CX,HTTP_DATA2 
1530    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1533    8C D2                     MOV         DX,SS 
1535    9A 00 00 00 00            CALL        strcpy_ 
153A    89 F3                     MOV         BX,SI 
153C    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1540    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
1543    8C D2                     MOV         DX,SS 
1545    9A 00 00 00 00            CALL        strcpy_ 
154A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
154D    16                        PUSH        SS 
154E    1F                        POP         DS 
154F    EB 01                     JMP         L$212 
1551                          L$211:
1551    43                        INC         BX 
1552                          L$212:
1552    8A 07                     MOV         AL,byte ptr [BX] 
1554    84 C0                     TEST        AL,AL 
1556    74 09                     JE          L$213 
1558    3C 5C                     CMP         AL,0x5c 
155A    75 F5                     JNE         L$211 
155C    C6 07 2F                  MOV         byte ptr [BX],0x2f 
155F    EB F0                     JMP         L$211 
1561                          L$213:
1561    BB 58 02                  MOV         BX,offset L$406 
1564    B9 00 00                  MOV         CX,HTTP_DATA2 
1567    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
156A    8C D2                     MOV         DX,SS 
156C    9A 00 00 00 00            CALL        strstr_ 
1571    85 D2                     TEST        DX,DX 
1573    75 04                     JNE         L$214 
1575    85 C0                     TEST        AX,AX 
1577    74 10                     JE          L$216 
1579                          L$214:
1579    89 C3                     MOV         BX,AX 
157B    43                        INC         BX 
157C    43                        INC         BX 
157D    89 D1                     MOV         CX,DX 
157F    9A 00 00 00 00            CALL        strcpy_ 
1584    EB DB                     JMP         L$213 
1586                          L$215:
1586    E9 6D 01                  JMP         L$234 
1589                          L$216:
1589    BB 5C 02                  MOV         BX,offset L$407 
158C    B9 00 00                  MOV         CX,HTTP_DATA2 
158F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1592    8C D2                     MOV         DX,SS 
1594    9A 00 00 00 00            CALL        strstr_ 
1599    89 86 96 04               MOV         word ptr 0x496[BP],AX 
159D    89 D7                     MOV         DI,DX 
159F    BB 61 02                  MOV         BX,offset L$408 
15A2    B9 00 00                  MOV         CX,HTTP_DATA2 
15A5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15A8    8C D2                     MOV         DX,SS 
15AA    9A 00 00 00 00            CALL        strstr_ 
15AF    89 C6                     MOV         SI,AX 
15B1    89 86 AA 04               MOV         word ptr 0x4aa[BP],AX 
15B5    85 D2                     TEST        DX,DX 
15B7    75 04                     JNE         L$217 
15B9    85 C0                     TEST        AX,AX 
15BB    74 07                     JE          L$218 
15BD                          L$217:
15BD    83 C6 03                  ADD         SI,0x0003 
15C0    89 B6 AA 04               MOV         word ptr 0x4aa[BP],SI 
15C4                          L$218:
15C4    85 FF                     TEST        DI,DI 
15C6    75 07                     JNE         L$219 
15C8    83 BE 96 04 00            CMP         word ptr 0x496[BP],0x0000 
15CD    74 28                     JE          L$221 
15CF                          L$219:
15CF    8B 86 96 04               MOV         AX,word ptr 0x496[BP] 
15D3    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15D6    76 1F                     JBE         L$221 
15D8    89 BE BE 04               MOV         word ptr 0x4be[BP],DI 
15DC    89 C6                     MOV         SI,AX 
15DE    4E                        DEC         SI 
15DF    8E 9E BE 04               MOV         DS,word ptr 0x4be[BP] 
15E3                          L$220:
15E3    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15E7    76 11                     JBE         L$222 
15E9    80 3C 2F                  CMP         byte ptr [SI],0x2f 
15EC    74 0C                     JE          L$222 
15EE    3B B6 AA 04               CMP         SI,word ptr 0x4aa[BP] 
15F2    76 06                     JBE         L$222 
15F4    4E                        DEC         SI 
15F5    EB EC                     JMP         L$220 
15F7                          L$221:
15F7    E9 72 00                  JMP         L$226 
15FA                          L$222:
15FA    8E 9E BE 04               MOV         DS,word ptr 0x4be[BP] 
15FE    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1601    75 06                     JNE         L$223 
1603    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1607    77 37                     JA          L$225 
1609                          L$223:
1609    85 FF                     TEST        DI,DI 
160B    75 07                     JNE         L$224 
160D    83 BE 96 04 00            CMP         word ptr 0x496[BP],0x0000 
1612    74 58                     JE          L$226 
1614                          L$224:
1614    8B 9E 96 04               MOV         BX,word ptr 0x496[BP] 
1618    83 C3 03                  ADD         BX,0x0003 
161B    89 F9                     MOV         CX,DI 
161D    8B 86 96 04               MOV         AX,word ptr 0x496[BP] 
1621    89 FA                     MOV         DX,DI 
1623    9A 00 00 00 00            CALL        strcpy_ 
1628    BB 6A 02                  MOV         BX,offset L$410 
162B    B9 00 00                  MOV         CX,HTTP_DATA2 
162E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1631    8C D2                     MOV         DX,SS 
1633    9A 00 00 00 00            CALL        strstr_ 
1638    89 86 96 04               MOV         word ptr 0x496[BP],AX 
163C    89 D7                     MOV         DI,DX 
163E    EB C9                     JMP         L$223 
1640                          L$225:
1640    8B 9E 96 04               MOV         BX,word ptr 0x496[BP] 
1644    83 C3 03                  ADD         BX,0x0003 
1647    89 F9                     MOV         CX,DI 
1649    89 F0                     MOV         AX,SI 
164B    8C DA                     MOV         DX,DS 
164D    9A 00 00 00 00            CALL        strcpy_ 
1652    BB 65 02                  MOV         BX,offset L$409 
1655    B9 00 00                  MOV         CX,HTTP_DATA2 
1658    89 F0                     MOV         AX,SI 
165A    8B 96 BE 04               MOV         DX,word ptr 0x4be[BP] 
165E    9A 00 00 00 00            CALL        strstr_ 
1663    89 86 96 04               MOV         word ptr 0x496[BP],AX 
1667    89 D7                     MOV         DI,DX 
1669    E9 58 FF                  JMP         L$218 
166C                          L$226:
166C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
166F    8C 96 A4 04               MOV         word ptr 0x4a4[BP],SS 
1673    16                        PUSH        SS 
1674    07                        POP         ES 
1675    EB 01                     JMP         L$228 
1677                          L$227:
1677    43                        INC         BX 
1678                          L$228:
1678    8E 9E A4 04               MOV         DS,word ptr 0x4a4[BP] 
167C    80 3F 00                  CMP         byte ptr [BX],0x00 
167F    74 4F                     JE          L$232 
1681    89 D9                     MOV         CX,BX 
1683    8C D8                     MOV         AX,DS 
1685    8C 9E CA 04               MOV         word ptr 0x4ca[BP],DS 
1689    8D BE 8A 04               LEA         DI,0x48a[BP] 
168D    16                        PUSH        SS 
168E    1F                        POP         DS 
168F    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1692    A5                        MOVSW       
1693    A5                        MOVSW       
1694    A4                        MOVSB       
1695    8E D8                     MOV         DS,AX 
1697    80 3F 26                  CMP         byte ptr [BX],0x26 
169A    75 DB                     JNE         L$227 
169C    31 F6                     XOR         SI,SI 
169E    8E 9E CA 04               MOV         DS,word ptr 0x4ca[BP] 
16A2    EB 10                     JMP         L$231 
16A4                          L$229:
16A4    30 E4                     XOR         AH,AH 
16A6    89 C2                     MOV         DX,AX 
16A8                          L$230:
16A8    3A 92 8A 04               CMP         DL,byte ptr 0x48a[BP+SI] 
16AC    75 C9                     JNE         L$227 
16AE    46                        INC         SI 
16AF    83 FE 04                  CMP         SI,0x0004 
16B2    7D 1F                     JGE         L$233 
16B4                          L$231:
16B4    89 CF                     MOV         DI,CX 
16B6    01 F7                     ADD         DI,SI 
16B8    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
16BB    84 C0                     TEST        AL,AL 
16BD    74 B8                     JE          L$227 
16BF    3C 41                     CMP         AL,0x41 
16C1    72 E1                     JB          L$229 
16C3    3C 5A                     CMP         AL,0x5a 
16C5    77 DD                     JA          L$229 
16C7    30 E4                     XOR         AH,AH 
16C9    89 C2                     MOV         DX,AX 
16CB    83 C2 20                  ADD         DX,0x0020 
16CE    EB D8                     JMP         L$230 
16D0                          L$232:
16D0    E9 3A 05                  JMP         L$305 
16D3                          L$233:
16D3    8D 77 05                  LEA         SI,0x5[BX] 
16D6    89 F0                     MOV         AX,SI 
16D8    8B 96 A4 04               MOV         DX,word ptr 0x4a4[BP] 
16DC    9A 00 00 00 00            CALL        strlen_ 
16E1    40                        INC         AX 
16E2    50                        PUSH        AX 
16E3    8D 47 01                  LEA         AX,0x1[BX] 
16E6    89 F3                     MOV         BX,SI 
16E8    8B 8E A4 04               MOV         CX,word ptr 0x4a4[BP] 
16EC    89 CA                     MOV         DX,CX 
16EE    9A 00 00 00 00            CALL        memmove_ 
16F3    E9 76 FF                  JMP         L$226 
16F6                          L$234:
16F6    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
16FA    80 3C 23                  CMP         byte ptr [SI],0x23 
16FD    75 5D                     JNE         L$239 
16FF    89 FB                     MOV         BX,DI 
1701    8B 8E 98 04               MOV         CX,word ptr 0x498[BP] 
1705    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1708    8C D2                     MOV         DX,SS 
170A    9A 00 00 00 00            CALL        strcpy_ 
170F    BB 23 00                  MOV         BX,0x0023 
1712    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1715    8C D2                     MOV         DX,SS 
1717    9A 00 00 00 00            CALL        strchr_ 
171C    89 C3                     MOV         BX,AX 
171E    85 D2                     TEST        DX,DX 
1720    75 04                     JNE         L$235 
1722    85 C0                     TEST        AX,AX 
1724    74 05                     JE          L$236 
1726                          L$235:
1726    8E DA                     MOV         DS,DX 
1728    C6 07 00                  MOV         byte ptr [BX],0x00 
172B                          L$236:
172B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
172E    8C D2                     MOV         DX,SS 
1730    9A 00 00 00 00            CALL        strlen_ 
1735    8C D2                     MOV         DX,SS 
1737    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
173A    89 F3                     MOV         BX,SI 
173C    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1740    9A 00 00 00 00            CALL        strcpy_ 
1745    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1748    16                        PUSH        SS 
1749    1F                        POP         DS 
174A    EB 01                     JMP         L$238 
174C                          L$237:
174C    43                        INC         BX 
174D                          L$238:
174D    8A 07                     MOV         AL,byte ptr [BX] 
174F    84 C0                     TEST        AL,AL 
1751    74 0C                     JE          L$240 
1753    3C 5C                     CMP         AL,0x5c 
1755    75 F5                     JNE         L$237 
1757    C6 07 2F                  MOV         byte ptr [BX],0x2f 
175A    EB F0                     JMP         L$237 
175C                          L$239:
175C    E9 92 01                  JMP         L$260 
175F                          L$240:
175F    BB 58 02                  MOV         BX,offset L$406 
1762    B9 00 00                  MOV         CX,HTTP_DATA2 
1765    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1768    8C D2                     MOV         DX,SS 
176A    9A 00 00 00 00            CALL        strstr_ 
176F    85 D2                     TEST        DX,DX 
1771    75 04                     JNE         L$241 
1773    85 C0                     TEST        AX,AX 
1775    74 0D                     JE          L$242 
1777                          L$241:
1777    89 C3                     MOV         BX,AX 
1779    43                        INC         BX 
177A    43                        INC         BX 
177B    89 D1                     MOV         CX,DX 
177D    9A 00 00 00 00            CALL        strcpy_ 
1782    EB DB                     JMP         L$240 
1784                          L$242:
1784    BB 5C 02                  MOV         BX,offset L$407 
1787    B9 00 00                  MOV         CX,HTTP_DATA2 
178A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
178D    8C D2                     MOV         DX,SS 
178F    9A 00 00 00 00            CALL        strstr_ 
1794    89 86 B6 04               MOV         word ptr 0x4b6[BP],AX 
1798    89 D7                     MOV         DI,DX 
179A    BB 61 02                  MOV         BX,offset L$408 
179D    B9 00 00                  MOV         CX,HTTP_DATA2 
17A0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17A3    8C D2                     MOV         DX,SS 
17A5    9A 00 00 00 00            CALL        strstr_ 
17AA    89 C3                     MOV         BX,AX 
17AC    89 86 AC 04               MOV         word ptr 0x4ac[BP],AX 
17B0    85 D2                     TEST        DX,DX 
17B2    75 04                     JNE         L$243 
17B4    85 C0                     TEST        AX,AX 
17B6    74 07                     JE          L$244 
17B8                          L$243:
17B8    83 C3 03                  ADD         BX,0x0003 
17BB    89 9E AC 04               MOV         word ptr 0x4ac[BP],BX 
17BF                          L$244:
17BF    85 FF                     TEST        DI,DI 
17C1    75 07                     JNE         L$245 
17C3    83 BE B6 04 00            CMP         word ptr 0x4b6[BP],0x0000 
17C8    74 28                     JE          L$247 
17CA                          L$245:
17CA    8B 86 B6 04               MOV         AX,word ptr 0x4b6[BP] 
17CE    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17D1    76 1F                     JBE         L$247 
17D3    89 BE A0 04               MOV         word ptr 0x4a0[BP],DI 
17D7    89 C6                     MOV         SI,AX 
17D9    4E                        DEC         SI 
17DA    8E 9E A0 04               MOV         DS,word ptr 0x4a0[BP] 
17DE                          L$246:
17DE    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17E2    76 11                     JBE         L$248 
17E4    80 3C 2F                  CMP         byte ptr [SI],0x2f 
17E7    74 0C                     JE          L$248 
17E9    3B B6 AC 04               CMP         SI,word ptr 0x4ac[BP] 
17ED    76 06                     JBE         L$248 
17EF    4E                        DEC         SI 
17F0    EB EC                     JMP         L$246 
17F2                          L$247:
17F2    E9 72 00                  JMP         L$252 
17F5                          L$248:
17F5    8E 9E A0 04               MOV         DS,word ptr 0x4a0[BP] 
17F9    80 3C 2F                  CMP         byte ptr [SI],0x2f 
17FC    75 06                     JNE         L$249 
17FE    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1802    77 37                     JA          L$251 
1804                          L$249:
1804    85 FF                     TEST        DI,DI 
1806    75 07                     JNE         L$250 
1808    83 BE B6 04 00            CMP         word ptr 0x4b6[BP],0x0000 
180D    74 58                     JE          L$252 
180F                          L$250:
180F    8B 9E B6 04               MOV         BX,word ptr 0x4b6[BP] 
1813    83 C3 03                  ADD         BX,0x0003 
1816    89 F9                     MOV         CX,DI 
1818    8B 86 B6 04               MOV         AX,word ptr 0x4b6[BP] 
181C    89 FA                     MOV         DX,DI 
181E    9A 00 00 00 00            CALL        strcpy_ 
1823    BB 6A 02                  MOV         BX,offset L$410 
1826    B9 00 00                  MOV         CX,HTTP_DATA2 
1829    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
182C    8C D2                     MOV         DX,SS 
182E    9A 00 00 00 00            CALL        strstr_ 
1833    89 86 B6 04               MOV         word ptr 0x4b6[BP],AX 
1837    89 D7                     MOV         DI,DX 
1839    EB C9                     JMP         L$249 
183B                          L$251:
183B    8B 9E B6 04               MOV         BX,word ptr 0x4b6[BP] 
183F    83 C3 03                  ADD         BX,0x0003 
1842    89 F9                     MOV         CX,DI 
1844    89 F0                     MOV         AX,SI 
1846    8C DA                     MOV         DX,DS 
1848    9A 00 00 00 00            CALL        strcpy_ 
184D    BB 65 02                  MOV         BX,offset L$409 
1850    B9 00 00                  MOV         CX,HTTP_DATA2 
1853    89 F0                     MOV         AX,SI 
1855    8B 96 A0 04               MOV         DX,word ptr 0x4a0[BP] 
1859    9A 00 00 00 00            CALL        strstr_ 
185E    89 86 B6 04               MOV         word ptr 0x4b6[BP],AX 
1862    89 D7                     MOV         DI,DX 
1864    E9 58 FF                  JMP         L$244 
1867                          L$252:
1867    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
186A    8C 96 B0 04               MOV         word ptr 0x4b0[BP],SS 
186E    16                        PUSH        SS 
186F    07                        POP         ES 
1870    EB 01                     JMP         L$254 
1872                          L$253:
1872    43                        INC         BX 
1873                          L$254:
1873    8E 9E B0 04               MOV         DS,word ptr 0x4b0[BP] 
1877    80 3F 00                  CMP         byte ptr [BX],0x00 
187A    74 4F                     JE          L$258 
187C    89 D9                     MOV         CX,BX 
187E    8C D8                     MOV         AX,DS 
1880    8C 9E C6 04               MOV         word ptr 0x4c6[BP],DS 
1884    8D BE 7E 04               LEA         DI,0x47e[BP] 
1888    16                        PUSH        SS 
1889    1F                        POP         DS 
188A    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
188D    A5                        MOVSW       
188E    A5                        MOVSW       
188F    A4                        MOVSB       
1890    8E D8                     MOV         DS,AX 
1892    80 3F 26                  CMP         byte ptr [BX],0x26 
1895    75 DB                     JNE         L$253 
1897    31 F6                     XOR         SI,SI 
1899    8E 9E C6 04               MOV         DS,word ptr 0x4c6[BP] 
189D    EB 10                     JMP         L$257 
189F                          L$255:
189F    30 E4                     XOR         AH,AH 
18A1    89 C2                     MOV         DX,AX 
18A3                          L$256:
18A3    3A 92 7E 04               CMP         DL,byte ptr 0x47e[BP+SI] 
18A7    75 C9                     JNE         L$253 
18A9    46                        INC         SI 
18AA    83 FE 04                  CMP         SI,0x0004 
18AD    7D 1F                     JGE         L$259 
18AF                          L$257:
18AF    89 CF                     MOV         DI,CX 
18B1    01 F7                     ADD         DI,SI 
18B3    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
18B6    84 C0                     TEST        AL,AL 
18B8    74 B8                     JE          L$253 
18BA    3C 41                     CMP         AL,0x41 
18BC    72 E1                     JB          L$255 
18BE    3C 5A                     CMP         AL,0x5a 
18C0    77 DD                     JA          L$255 
18C2    30 E4                     XOR         AH,AH 
18C4    89 C2                     MOV         DX,AX 
18C6    83 C2 20                  ADD         DX,0x0020 
18C9    EB D8                     JMP         L$256 
18CB                          L$258:
18CB    E9 3F 03                  JMP         L$305 
18CE                          L$259:
18CE    8D 77 05                  LEA         SI,0x5[BX] 
18D1    89 F0                     MOV         AX,SI 
18D3    8B 96 B0 04               MOV         DX,word ptr 0x4b0[BP] 
18D7    9A 00 00 00 00            CALL        strlen_ 
18DC    40                        INC         AX 
18DD    50                        PUSH        AX 
18DE    8D 47 01                  LEA         AX,0x1[BX] 
18E1    89 F3                     MOV         BX,SI 
18E3    8B 8E B0 04               MOV         CX,word ptr 0x4b0[BP] 
18E7    89 CA                     MOV         DX,CX 
18E9    9A 00 00 00 00            CALL        memmove_ 
18EE    E9 76 FF                  JMP         L$252 
18F1                          L$260:
18F1    BB 3F 00                  MOV         BX,0x003f 
18F4    89 F8                     MOV         AX,DI 
18F6    8B 96 98 04               MOV         DX,word ptr 0x498[BP] 
18FA    9A 00 00 00 00            CALL        strchr_ 
18FF    89 C1                     MOV         CX,AX 
1901    85 D2                     TEST        DX,DX 
1903    75 04                     JNE         L$261 
1905    85 C0                     TEST        AX,AX 
1907    74 43                     JE          L$265 
1909                          L$261:
1909    BB 2F 00                  MOV         BX,0x002f 
190C    89 F8                     MOV         AX,DI 
190E    8B 96 98 04               MOV         DX,word ptr 0x498[BP] 
1912    9A 00 00 00 00            CALL        strchr_ 
1917                          L$262:
1917    89 86 B2 04               MOV         word ptr 0x4b2[BP],AX 
191B    89 96 9E 04               MOV         word ptr 0x49e[BP],DX 
191F    83 BE 9E 04 00            CMP         word ptr 0x49e[BP],0x0000 
1924    75 07                     JNE         L$263 
1926    83 BE B2 04 00            CMP         word ptr 0x4b2[BP],0x0000 
192B    74 40                     JE          L$267 
192D                          L$263:
192D    8B 86 B2 04               MOV         AX,word ptr 0x4b2[BP] 
1931    40                        INC         AX 
1932    BB 2F 00                  MOV         BX,0x002f 
1935    8B 96 9E 04               MOV         DX,word ptr 0x49e[BP] 
1939    9A 00 00 00 00            CALL        strchr_ 
193E    85 D2                     TEST        DX,DX 
1940    75 04                     JNE         L$264 
1942    85 C0                     TEST        AX,AX 
1944    74 68                     JE          L$270 
1946                          L$264:
1946    39 C8                     CMP         AX,CX 
1948    73 64                     JAE         L$270 
194A    EB CB                     JMP         L$262 
194C                          L$265:
194C    BB 78 02                  MOV         BX,offset L$413 
194F    B9 00 00                  MOV         CX,HTTP_DATA2 
1952    89 F8                     MOV         AX,DI 
1954    8B 96 98 04               MOV         DX,word ptr 0x498[BP] 
1958    9A 00 00 00 00            CALL        strstr_ 
195D    85 D2                     TEST        DX,DX 
195F    75 04                     JNE         L$266 
1961    85 C0                     TEST        AX,AX 
1963    74 0A                     JE          L$268 
1965                          L$266:
1965    05 03 00                  ADD         AX,0x0003 
1968    BB 2F 00                  MOV         BX,0x002f 
196B    EB 0B                     JMP         L$269 
196D                          L$267:
196D    EB 3F                     JMP         L$270 
196F                          L$268:
196F    BB 2F 00                  MOV         BX,0x002f 
1972    89 F8                     MOV         AX,DI 
1974    8B 96 98 04               MOV         DX,word ptr 0x498[BP] 
1978                          L$269:
1978    9A 00 00 00 00            CALL        strrchr_ 
197D    89 86 B2 04               MOV         word ptr 0x4b2[BP],AX 
1981    89 96 9E 04               MOV         word ptr 0x49e[BP],DX 
1985    83 BE 9E 04 00            CMP         word ptr 0x49e[BP],0x0000 
198A    75 22                     JNE         L$270 
198C    83 BE B2 04 00            CMP         word ptr 0x4b2[BP],0x0000 
1991    75 1B                     JNE         L$270 
1993    89 F8                     MOV         AX,DI 
1995    8B 96 98 04               MOV         DX,word ptr 0x498[BP] 
1999    9A 00 00 00 00            CALL        strlen_ 
199E    8B 96 98 04               MOV         DX,word ptr 0x498[BP] 
19A2    89 96 9E 04               MOV         word ptr 0x49e[BP],DX 
19A6    89 FA                     MOV         DX,DI 
19A8    01 C2                     ADD         DX,AX 
19AA    89 96 B2 04               MOV         word ptr 0x4b2[BP],DX 
19AE                          L$270:
19AE    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
19B2    80 3C 2F                  CMP         byte ptr [SI],0x2f 
19B5    75 40                     JNE         L$275 
19B7    8E 9E BA 04               MOV         DS,word ptr 0x4ba[BP] 
19BB                          L$271:
19BB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
19BE    75 03                     JNE         L$272 
19C0    46                        INC         SI 
19C1    EB F8                     JMP         L$271 
19C3                          L$272:
19C3    BB 7C 02                  MOV         BX,offset L$414 
19C6    B9 00 00                  MOV         CX,HTTP_DATA2 
19C9    89 F8                     MOV         AX,DI 
19CB    8B 96 98 04               MOV         DX,word ptr 0x498[BP] 
19CF    9A 00 00 00 00            CALL        strstr_ 
19D4    85 D2                     TEST        DX,DX 
19D6    75 04                     JNE         L$273 
19D8    85 C0                     TEST        AX,AX 
19DA    74 1B                     JE          L$275 
19DC                          L$273:
19DC    05 03 00                  ADD         AX,0x0003 
19DF    BB 2F 00                  MOV         BX,0x002f 
19E2    9A 00 00 00 00            CALL        strchr_ 
19E7    85 D2                     TEST        DX,DX 
19E9    75 04                     JNE         L$274 
19EB    85 C0                     TEST        AX,AX 
19ED    74 08                     JE          L$275 
19EF                          L$274:
19EF    89 86 B2 04               MOV         word ptr 0x4b2[BP],AX 
19F3    89 96 9E 04               MOV         word ptr 0x49e[BP],DX 
19F7                          L$275:
19F7    83 BE 9E 04 00            CMP         word ptr 0x49e[BP],0x0000 
19FC    75 07                     JNE         L$276 
19FE    83 BE B2 04 00            CMP         word ptr 0x4b2[BP],0x0000 
1A03    74 40                     JE          L$281 
1A05                          L$276:
1A05    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A08    16                        PUSH        SS 
1A09    1F                        POP         DS 
1A0A    8B 8E 98 04               MOV         CX,word ptr 0x498[BP] 
1A0E    8E C1                     MOV         ES,CX 
1A10    EB 08                     JMP         L$278 
1A12                          L$277:
1A12    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1A15    88 17                     MOV         byte ptr [BX],DL 
1A17    89 C3                     MOV         BX,AX 
1A19    47                        INC         DI 
1A1A                          L$278:
1A1A    8D 47 01                  LEA         AX,0x1[BX] 
1A1D    3B 8E 9E 04               CMP         CX,word ptr 0x49e[BP] 
1A21    75 EF                     JNE         L$277 
1A23    3B BE B2 04               CMP         DI,word ptr 0x4b2[BP] 
1A27    75 E9                     JNE         L$277 
1A29    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1A2C    8B 96 BA 04               MOV         DX,word ptr 0x4ba[BP] 
1A30    89 C3                     MOV         BX,AX 
1A32    8E C2                     MOV         ES,DX 
1A34    EB 04                     JMP         L$280 
1A36                          L$279:
1A36    88 07                     MOV         byte ptr [BX],AL 
1A38    43                        INC         BX 
1A39    46                        INC         SI 
1A3A                          L$280:
1A3A    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1A3D    84 C0                     TEST        AL,AL 
1A3F    75 F5                     JNE         L$279 
1A41    88 07                     MOV         byte ptr [BX],AL 
1A43    EB 20                     JMP         L$282 
1A45                          L$281:
1A45    BB 80 02                  MOV         BX,offset L$415 
1A48    B9 00 00                  MOV         CX,HTTP_DATA2 
1A4B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A4E    8C D2                     MOV         DX,SS 
1A50    9A 00 00 00 00            CALL        strcpy_ 
1A55    89 F3                     MOV         BX,SI 
1A57    8B 8E BA 04               MOV         CX,word ptr 0x4ba[BP] 
1A5B    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
1A5E    8C D2                     MOV         DX,SS 
1A60    9A 00 00 00 00            CALL        strcpy_ 
1A65                          L$282:
1A65    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A68    16                        PUSH        SS 
1A69    1F                        POP         DS 
1A6A    EB 01                     JMP         L$284 
1A6C                          L$283:
1A6C    43                        INC         BX 
1A6D                          L$284:
1A6D    8A 07                     MOV         AL,byte ptr [BX] 
1A6F    84 C0                     TEST        AL,AL 
1A71    74 09                     JE          L$285 
1A73    3C 5C                     CMP         AL,0x5c 
1A75    75 F5                     JNE         L$283 
1A77    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1A7A    EB F0                     JMP         L$283 
1A7C                          L$285:
1A7C    BB 58 02                  MOV         BX,offset L$406 
1A7F    B9 00 00                  MOV         CX,HTTP_DATA2 
1A82    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A85    8C D2                     MOV         DX,SS 
1A87    9A 00 00 00 00            CALL        strstr_ 
1A8C    85 D2                     TEST        DX,DX 
1A8E    75 04                     JNE         L$286 
1A90    85 C0                     TEST        AX,AX 
1A92    74 0D                     JE          L$287 
1A94                          L$286:
1A94    89 C3                     MOV         BX,AX 
1A96    43                        INC         BX 
1A97    43                        INC         BX 
1A98    89 D1                     MOV         CX,DX 
1A9A    9A 00 00 00 00            CALL        strcpy_ 
1A9F    EB DB                     JMP         L$285 
1AA1                          L$287:
1AA1    BB 5C 02                  MOV         BX,offset L$407 
1AA4    B9 00 00                  MOV         CX,HTTP_DATA2 
1AA7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AAA    8C D2                     MOV         DX,SS 
1AAC    9A 00 00 00 00            CALL        strstr_ 
1AB1    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1AB5    89 D7                     MOV         DI,DX 
1AB7    BB 61 02                  MOV         BX,offset L$408 
1ABA    B9 00 00                  MOV         CX,HTTP_DATA2 
1ABD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AC0    8C D2                     MOV         DX,SS 
1AC2    9A 00 00 00 00            CALL        strstr_ 
1AC7    89 C3                     MOV         BX,AX 
1AC9    89 86 B4 04               MOV         word ptr 0x4b4[BP],AX 
1ACD    85 D2                     TEST        DX,DX 
1ACF    75 04                     JNE         L$288 
1AD1    85 C0                     TEST        AX,AX 
1AD3    74 07                     JE          L$289 
1AD5                          L$288:
1AD5    83 C3 03                  ADD         BX,0x0003 
1AD8    89 9E B4 04               MOV         word ptr 0x4b4[BP],BX 
1ADC                          L$289:
1ADC    85 FF                     TEST        DI,DI 
1ADE    75 07                     JNE         L$290 
1AE0    83 BE A8 04 00            CMP         word ptr 0x4a8[BP],0x0000 
1AE5    74 28                     JE          L$292 
1AE7                          L$290:
1AE7    8B 86 A8 04               MOV         AX,word ptr 0x4a8[BP] 
1AEB    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AEE    76 1F                     JBE         L$292 
1AF0    89 BE B8 04               MOV         word ptr 0x4b8[BP],DI 
1AF4    89 C6                     MOV         SI,AX 
1AF6    4E                        DEC         SI 
1AF7    8E 9E B8 04               MOV         DS,word ptr 0x4b8[BP] 
1AFB                          L$291:
1AFB    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AFF    76 11                     JBE         L$293 
1B01    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1B04    74 0C                     JE          L$293 
1B06    3B B6 B4 04               CMP         SI,word ptr 0x4b4[BP] 
1B0A    76 06                     JBE         L$293 
1B0C    4E                        DEC         SI 
1B0D    EB EC                     JMP         L$291 
1B0F                          L$292:
1B0F    E9 72 00                  JMP         L$297 
1B12                          L$293:
1B12    8E 9E B8 04               MOV         DS,word ptr 0x4b8[BP] 
1B16    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1B19    75 06                     JNE         L$294 
1B1B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B1F    77 37                     JA          L$296 
1B21                          L$294:
1B21    85 FF                     TEST        DI,DI 
1B23    75 07                     JNE         L$295 
1B25    83 BE A8 04 00            CMP         word ptr 0x4a8[BP],0x0000 
1B2A    74 58                     JE          L$297 
1B2C                          L$295:
1B2C    8B 9E A8 04               MOV         BX,word ptr 0x4a8[BP] 
1B30    83 C3 03                  ADD         BX,0x0003 
1B33    89 F9                     MOV         CX,DI 
1B35    8B 86 A8 04               MOV         AX,word ptr 0x4a8[BP] 
1B39    89 FA                     MOV         DX,DI 
1B3B    9A 00 00 00 00            CALL        strcpy_ 
1B40    BB 6A 02                  MOV         BX,offset L$410 
1B43    B9 00 00                  MOV         CX,HTTP_DATA2 
1B46    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B49    8C D2                     MOV         DX,SS 
1B4B    9A 00 00 00 00            CALL        strstr_ 
1B50    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1B54    89 D7                     MOV         DI,DX 
1B56    EB C9                     JMP         L$294 
1B58                          L$296:
1B58    8B 9E A8 04               MOV         BX,word ptr 0x4a8[BP] 
1B5C    83 C3 03                  ADD         BX,0x0003 
1B5F    89 F9                     MOV         CX,DI 
1B61    89 F0                     MOV         AX,SI 
1B63    8C DA                     MOV         DX,DS 
1B65    9A 00 00 00 00            CALL        strcpy_ 
1B6A    BB 65 02                  MOV         BX,offset L$409 
1B6D    B9 00 00                  MOV         CX,HTTP_DATA2 
1B70    89 F0                     MOV         AX,SI 
1B72    8B 96 B8 04               MOV         DX,word ptr 0x4b8[BP] 
1B76    9A 00 00 00 00            CALL        strstr_ 
1B7B    89 86 A8 04               MOV         word ptr 0x4a8[BP],AX 
1B7F    89 D7                     MOV         DI,DX 
1B81    E9 58 FF                  JMP         L$289 
1B84                          L$297:
1B84    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B87    8C 96 AE 04               MOV         word ptr 0x4ae[BP],SS 
1B8B    16                        PUSH        SS 
1B8C    07                        POP         ES 
1B8D    EB 01                     JMP         L$299 
1B8F                          L$298:
1B8F    43                        INC         BX 
1B90                          L$299:
1B90    8E 9E AE 04               MOV         DS,word ptr 0x4ae[BP] 
1B94    80 3F 00                  CMP         byte ptr [BX],0x00 
1B97    74 4F                     JE          L$303 
1B99    89 D9                     MOV         CX,BX 
1B9B    8C D8                     MOV         AX,DS 
1B9D    8C 9E C4 04               MOV         word ptr 0x4c4[BP],DS 
1BA1    8D BE 90 04               LEA         DI,0x490[BP] 
1BA5    16                        PUSH        SS 
1BA6    1F                        POP         DS 
1BA7    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1BAA    A5                        MOVSW       
1BAB    A5                        MOVSW       
1BAC    A4                        MOVSB       
1BAD    8E D8                     MOV         DS,AX 
1BAF    80 3F 26                  CMP         byte ptr [BX],0x26 
1BB2    75 DB                     JNE         L$298 
1BB4    31 F6                     XOR         SI,SI 
1BB6    8E 9E C4 04               MOV         DS,word ptr 0x4c4[BP] 
1BBA    EB 10                     JMP         L$302 
1BBC                          L$300:
1BBC    30 E4                     XOR         AH,AH 
1BBE    89 C2                     MOV         DX,AX 
1BC0                          L$301:
1BC0    3A 92 90 04               CMP         DL,byte ptr 0x490[BP+SI] 
1BC4    75 C9                     JNE         L$298 
1BC6    46                        INC         SI 
1BC7    83 FE 04                  CMP         SI,0x0004 
1BCA    7D 1E                     JGE         L$304 
1BCC                          L$302:
1BCC    89 CF                     MOV         DI,CX 
1BCE    01 F7                     ADD         DI,SI 
1BD0    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1BD3    84 C0                     TEST        AL,AL 
1BD5    74 B8                     JE          L$298 
1BD7    3C 41                     CMP         AL,0x41 
1BD9    72 E1                     JB          L$300 
1BDB    3C 5A                     CMP         AL,0x5a 
1BDD    77 DD                     JA          L$300 
1BDF    30 E4                     XOR         AH,AH 
1BE1    89 C2                     MOV         DX,AX 
1BE3    83 C2 20                  ADD         DX,0x0020 
1BE6    EB D8                     JMP         L$301 
1BE8                          L$303:
1BE8    EB 23                     JMP         L$305 
1BEA                          L$304:
1BEA    8D 77 05                  LEA         SI,0x5[BX] 
1BED    89 F0                     MOV         AX,SI 
1BEF    8B 96 AE 04               MOV         DX,word ptr 0x4ae[BP] 
1BF3    9A 00 00 00 00            CALL        strlen_ 
1BF8    40                        INC         AX 
1BF9    50                        PUSH        AX 
1BFA    8D 47 01                  LEA         AX,0x1[BX] 
1BFD    89 F3                     MOV         BX,SI 
1BFF    8B 8E AE 04               MOV         CX,word ptr 0x4ae[BP] 
1C03    89 CA                     MOV         DX,CX 
1C05    9A 00 00 00 00            CALL        memmove_ 
1C0A    E9 77 FF                  JMP         L$297 
1C0D                          L$305:
1C0D    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C10    8C D0                     MOV         AX,SS 
1C12    89 F3                     MOV         BX,SI 
1C14    89 C1                     MOV         CX,AX 
1C16    8C D2                     MOV         DX,SS 
1C18    8D 86 7E 02               LEA         AX,0x27e[BP] 
1C1C    9A 00 00 00 00            CALL        strcpy_ 
1C21    B8 00 02                  MOV         AX,0x0200 
1C24    50                        PUSH        AX 
1C25    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1C28    05 5E 04                  ADD         AX,0x045e 
1C2B    8C D1                     MOV         CX,SS 
1C2D    8D 9E 7E 02               LEA         BX,0x27e[BP] 
1C31    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1C34    9A 00 00 00 00            CALL        strncpy_ 
1C39    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1C3C    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1C3F    C6 87 5D 06 00            MOV         byte ptr 0x65d[BX],0x00 
1C44    8A 87 A0 08               MOV         AL,byte ptr 0x8a0[BX] 
1C48    88 87 5E 06               MOV         byte ptr 0x65e[BX],AL 
1C4C    8B 87 5C 04               MOV         AX,word ptr 0x45c[BX] 
1C50    3D 2F 01                  CMP         AX,0x012f 
1C53    74 17                     JE          L$307 
1C55    3D 2D 01                  CMP         AX,0x012d 
1C58    74 05                     JE          L$306 
1C5A    3D 2E 01                  CMP         AX,0x012e 
1C5D    75 66                     JNE         L$309 
1C5F                          L$306:
1C5F    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1C62    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1C65    80 BF A0 08 01            CMP         byte ptr 0x8a0[BX],0x01 
1C6A    75 59                     JNE         L$309 
1C6C                          L$307:
1C6C    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1C6F    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1C72    C6 87 5E 06 00            MOV         byte ptr 0x65e[BX],0x00 
1C77    EB 4C                     JMP         L$309 
1C79                          L$308:
1C79    B8 0F 00                  MOV         AX,0x000f 
1C7C    50                        PUSH        AX 
1C7D    BB 88 02                  MOV         BX,offset L$416 
1C80    B9 00 00                  MOV         CX,HTTP_DATA2 
1C83    89 F0                     MOV         AX,SI 
1C85    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1C88    9A 00 00 00 00            CALL        strnicmp_ 
1C8D    85 C0                     TEST        AX,AX 
1C8F    75 37                     JNE         L$310 
1C91    B8 0A 00                  MOV         AX,0x000a 
1C94    50                        PUSH        AX 
1C95    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1C98    05 93 06                  ADD         AX,0x0693 
1C9B    31 DB                     XOR         BX,BX 
1C9D    31 C9                     XOR         CX,CX 
1C9F    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1CA2    9A 00 00 00 00            CALL        strtol_ 
1CA7    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1CAA    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1CAD    89 87 8A 08               MOV         word ptr 0x88a[BX],AX 
1CB1    89 97 8C 08               MOV         word ptr 0x88c[BX],DX 
1CB5    8B 97 8A 08               MOV         DX,word ptr 0x88a[BX] 
1CB9    8B 87 8C 08               MOV         AX,word ptr 0x88c[BX] 
1CBD    89 97 8E 08               MOV         word ptr 0x88e[BX],DX 
1CC1    89 87 90 08               MOV         word ptr 0x890[BX],AX 
1CC5                          L$309:
1CC5    E9 CB 00                  JMP         L$321 
1CC8                          L$310:
1CC8    BB 98 02                  MOV         BX,offset L$417 
1CCB    B9 00 00                  MOV         CX,HTTP_DATA2 
1CCE    89 F0                     MOV         AX,SI 
1CD0    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1CD3    9A 00 00 00 00            CALL        stricmp_ 
1CD8    85 C0                     TEST        AX,AX 
1CDA    75 0D                     JNE         L$311 
1CDC    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1CDF    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1CE2    C6 87 9A 08 01            MOV         byte ptr 0x89a[BX],0x01 
1CE7    EB DC                     JMP         L$309 
1CE9                          L$311:
1CE9    B8 0D 00                  MOV         AX,0x000d 
1CEC    50                        PUSH        AX 
1CED    BB B3 02                  MOV         BX,offset L$418 
1CF0    B9 00 00                  MOV         CX,HTTP_DATA2 
1CF3    89 F0                     MOV         AX,SI 
1CF5    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1CF8    9A 00 00 00 00            CALL        strnicmp_ 
1CFD    85 C0                     TEST        AX,AX 
1CFF    75 1D                     JNE         L$312 
1D01    B8 20 00                  MOV         AX,0x0020 
1D04    50                        PUSH        AX 
1D05    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1D08    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1D0B    81 C3 92 06               ADD         BX,0x0692 
1D0F    89 CA                     MOV         DX,CX 
1D11    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1D14    05 5F 06                  ADD         AX,0x065f 
1D17    9A 00 00 00 00            CALL        strncpy_ 
1D1C    EB A7                     JMP         L$309 
1D1E                          L$312:
1D1E    B8 0B 00                  MOV         AX,0x000b 
1D21    50                        PUSH        AX 
1D22    BB C1 02                  MOV         BX,offset L$419 
1D25    B9 00 00                  MOV         CX,HTTP_DATA2 
1D28    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1D2B    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1D2E    05 84 06                  ADD         AX,0x0684 
1D31    9A 00 00 00 00            CALL        strnicmp_ 
1D36    85 C0                     TEST        AX,AX 
1D38    75 59                     JNE         L$321 
1D3A    8B 4E 7A                  MOV         CX,word ptr 0x7a[BP] 
1D3D    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1D40    81 C3 8F 06               ADD         BX,0x068f 
1D44    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1D47    89 CA                     MOV         DX,CX 
1D49    0E                        PUSH        CS 
1D4A    E8 00 00                  CALL        void far HTTPRequest::StoreCookie( char const far * ) 
1D4D    EB 44                     JMP         L$321 
1D4F                          L$313:
1D4F    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
1D52    3C 10                     CMP         AL,0x10 
1D54    72 1E                     JB          L$317 
1D56    77 03                     JA          L$314 
1D58    E9 68 F0                  JMP         L$126 
1D5B                          L$314:
1D5B    8D B7 84 06               LEA         SI,0x684[BX] 
1D5F    3C 14                     CMP         AL,0x14 
1D61    75 03                     JNE         L$315 
1D63    E9 35 F4                  JMP         L$168 
1D66                          L$315:
1D66    3C 13                     CMP         AL,0x13 
1D68    75 03                     JNE         L$316 
1D6A    E9 74 F3                  JMP         L$158 
1D6D                          L$316:
1D6D    3C 11                     CMP         AL,0x11 
1D6F    75 22                     JNE         L$321 
1D71    E9 BC F0                  JMP         L$132 
1D74                          L$317:
1D74    3C 0F                     CMP         AL,0x0f 
1D76    75 03                     JNE         L$318 
1D78    E9 BB EF                  JMP         L$122 
1D7B                          L$318:
1D7B    3C 0D                     CMP         AL,0x0d 
1D7D    75 03                     JNE         L$319 
1D7F    E9 83 EF                  JMP         L$121 
1D82                          L$319:
1D82    3C 0C                     CMP         AL,0x0c 
1D84    75 0D                     JNE         L$321 
1D86    E9 21 EF                  JMP         L$112 
1D89                          L$320:
1D89    8A 07                     MOV         AL,byte ptr [BX] 
1D8B    3C 02                     CMP         AL,0x02 
1D8D    74 04                     JE          L$321 
1D8F    3C 01                     CMP         AL,0x01 
1D91    74 BC                     JE          L$313 
1D93                          L$321:
1D93    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1D96    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1D99    80 7F 01 16               CMP         byte ptr 0x1[BX],0x16 
1D9D    75 12                     JNE         L$322 
1D9F    89 D8                     MOV         AX,BX 
1DA1    8C DA                     MOV         DX,DS 
1DA3    0E                        PUSH        CS 
1DA4    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
1DA7    84 C0                     TEST        AL,AL 
1DA9    74 06                     JE          L$322 
1DAB    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1DAE    E9 79 F4                  JMP         L$175 
1DB1                          L$322:
1DB1    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1DB4    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1DB7    80 7F 01 17               CMP         byte ptr 0x1[BX],0x17 
1DBB    75 40                     JNE         L$325 
1DBD                          L$323:
1DBD    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1DC0    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1DC3    0E                        PUSH        CS 
1DC4    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
1DC7    84 C0                     TEST        AL,AL 
1DC9    74 32                     JE          L$325 
1DCB    B8 10 00                  MOV         AX,0x0010 
1DCE    50                        PUSH        AX 
1DCF    8B 46 7C                  MOV         AX,word ptr 0x7c[BP] 
1DD2    05 84 06                  ADD         AX,0x0684 
1DD5    31 DB                     XOR         BX,BX 
1DD7    31 C9                     XOR         CX,CX 
1DD9    8B 56 7A                  MOV         DX,word ptr 0x7a[BP] 
1DDC    9A 00 00 00 00            CALL        strtol_ 
1DE1    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
1DE4    8B 5E 7C                  MOV         BX,word ptr 0x7c[BP] 
1DE7    89 87 96 08               MOV         word ptr 0x896[BX],AX 
1DEB    89 97 98 08               MOV         word ptr 0x898[BX],DX 
1DEF    89 D0                     MOV         AX,DX 
1DF1    0B 87 96 08               OR          AX,word ptr 0x896[BX] 
1DF5    74 03                     JE          L$324 
1DF7    E9 37 F4                  JMP         L$176 
1DFA                          L$324:
1DFA    C6 07 03                  MOV         byte ptr [BX],0x03 
1DFD                          L$325:
1DFD    8D A6 CE 04               LEA         SP,0x4ce[BP] 
1E01    E9 16 E5                  JMP         L$26 

Routine Size: 4576 bytes,    Routine Base: HTTP_TEXT + 0C24

1E04                          bool far HTTPRequest::ReadLine():
1E04    53                        PUSH        BX 
1E05    51                        PUSH        CX 
1E06    56                        PUSH        SI 
1E07    57                        PUSH        DI 
1E08    55                        PUSH        BP 
1E09    89 E5                     MOV         BP,SP 
1E0B    83 EC 08                  SUB         SP,0x0008 
1E0E    89 C6                     MOV         SI,AX 
1E10    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1E13    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1E17    8E DA                     MOV         DS,DX 
1E19    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
1E1D    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
1E21    85 C0                     TEST        AX,AX 
1E23    75 04                     JNE         L$326 
1E25    85 D2                     TEST        DX,DX 
1E27    74 53                     JE          L$330 
1E29                          L$326:
1E29    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1E2C    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
1E30    8B 05                     MOV         AX,word ptr [DI] 
1E32    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1E35    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1E38    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1E3B    B8 01 00                  MOV         AX,0x0001 
1E3E    50                        PUSH        AX 
1E3F    8D 9C 84 06               LEA         BX,0x684[SI] 
1E43    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1E46    26 03 9C 84 08            ADD         BX,word ptr ES:0x884[SI] 
1E4B    8C C1                     MOV         CX,ES 
1E4D    89 F8                     MOV         AX,DI 
1E4F    8C DA                     MOV         DX,DS 
1E51    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
1E54    FF 5D 04                  CALL        dword ptr 0x4[DI] 
1E57    85 C0                     TEST        AX,AX 
1E59    75 03                     JNE         L$328 
1E5B                          L$327:
1E5B    E9 BA E4                  JMP         L$25 
1E5E                          L$328:
1E5E    7D 20                     JGE         L$331 
1E60    B8 00 00                  MOV         AX,HTTP_DATA2 
1E63    50                        PUSH        AX 
1E64    B8 CD 02                  MOV         AX,offset L$420 
1E67    50                        PUSH        AX 
1E68    9A 00 00 00 00            CALL        printf_ 
1E6D    83 C4 04                  ADD         SP,0x0004 
1E70    BB 06 00                  MOV         BX,0x0006 
1E73    89 F0                     MOV         AX,SI 
1E75    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1E78                          L$329:
1E78    0E                        PUSH        CS 
1E79    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
1E7C                          L$330:
1E7C    30 C0                     XOR         AL,AL 
1E7E    EB DB                     JMP         L$327 
1E80                          L$331:
1E80    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1E83    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
1E87    3D 00 02                  CMP         AX,0x0200 
1E8A    7C 0E                     JL          L$332 
1E8C    C6 84 83 08 00            MOV         byte ptr 0x883[SI],0x00 
1E91    BB 06 00                  MOV         BX,0x0006 
1E94    89 F0                     MOV         AX,SI 
1E96    8C DA                     MOV         DX,DS 
1E98    EB DE                     JMP         L$329 
1E9A                          L$332:
1E9A    89 C3                     MOV         BX,AX 
1E9C    01 F3                     ADD         BX,SI 
1E9E    8A 87 84 06               MOV         AL,byte ptr 0x684[BX] 
1EA2    3C 0A                     CMP         AL,0x0a 
1EA4    75 2B                     JNE         L$335 
1EA6    C6 87 84 06 00            MOV         byte ptr 0x684[BX],0x00 
1EAB    8B 84 84 08               MOV         AX,word ptr 0x884[SI] 
1EAF    3D 01 00                  CMP         AX,0x0001 
1EB2    7C 10                     JL          L$333 
1EB4    89 F3                     MOV         BX,SI 
1EB6    01 C3                     ADD         BX,AX 
1EB8    80 BF 83 06 0D            CMP         byte ptr 0x683[BX],0x0d 
1EBD    75 05                     JNE         L$333 
1EBF    C6 87 83 06 00            MOV         byte ptr 0x683[BX],0x00 
1EC4                          L$333:
1EC4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1EC7                          L$334:
1EC7    C7 84 84 08 00 00         MOV         word ptr 0x884[SI],0x0000 
1ECD    B0 01                     MOV         AL,0x01 
1ECF    EB 8A                     JMP         L$327 
1ED1                          L$335:
1ED1    84 C0                     TEST        AL,AL 
1ED3    74 F2                     JE          L$334 
1ED5    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1ED9    74 0B                     JE          L$337 
1EDB    81 BC 84 08 FF 01         CMP         word ptr 0x884[SI],0x01ff 
1EE1    7C 03                     JL          L$337 
1EE3                          L$336:
1EE3    E9 43 FF                  JMP         L$326 
1EE6                          L$337:
1EE6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1EE9    FF 84 84 08               INC         word ptr 0x884[SI] 
1EED    EB F4                     JMP         L$336 
1EEF                          L$338:
1EEF    35 1F                                           DW	offset L$340
1EF1    3B 1F                                           DW	offset L$341
1EF3    41 1F                                           DW	offset L$342
1EF5    47 1F                                           DW	offset L$343
1EF7    4D 1F                                           DW	offset L$344
1EF9    53 1F                                           DW	offset L$345
1EFB    59 1F                                           DW	offset L$346
1EFD    5F 1F                                           DW	offset L$347
1EFF    65 1F                                           DW	offset L$348
1F01    71 1F                                           DW	offset L$350
1F03    6B 1F                                           DW	offset L$349
1F05                          L$339:
1F05    8B 1F                                           DW	offset L$352
1F07    8B 1F                                           DW	offset L$352
1F09    E9 1F                                           DW	offset L$369
1F0B    94 1F                                           DW	offset L$355
1F0D    9B 1F                                           DW	offset L$357
1F0F    9B 1F                                           DW	offset L$357
1F11    9B 1F                                           DW	offset L$357
1F13    A0 1F                                           DW	offset L$358
1F15    A0 1F                                           DW	offset L$358
1F17    A7 1F                                           DW	offset L$360

Routine Size: 277 bytes,    Routine Base: HTTP_TEXT + 1E04

1F19                          char const far * far HTTPRequest::GetStatusString():
1F19    53                        PUSH        BX 
1F1A    89 C3                     MOV         BX,AX 
1F1C    8E DA                     MOV         DS,DX 
1F1E    8A 07                     MOV         AL,byte ptr [BX] 
1F20    3C 02                     CMP         AL,0x02 
1F22    72 6C                     JB          L$353 
1F24    76 6C                     JBE         L$354 
1F26    3C 05                     CMP         AL,0x05 
1F28    74 6F                     JE          L$356 
1F2A    3C 04                     CMP         AL,0x04 
1F2C    74 49                     JE          L$351 
1F2E    3C 03                     CMP         AL,0x03 
1F30    74 73                     JE          L$359 
1F32    E9 B4 00                  JMP         L$369 
1F35                          L$340:
1F35    B8 DC 02                  MOV         AX,offset L$421 
1F38    E9 B1 00                  JMP         L$370 
1F3B                          L$341:
1F3B    B8 E9 02                  MOV         AX,offset L$422 
1F3E    E9 AB 00                  JMP         L$370 
1F41                          L$342:
1F41    B8 FA 02                  MOV         AX,offset L$423 
1F44    E9 A5 00                  JMP         L$370 
1F47                          L$343:
1F47    B8 10 03                  MOV         AX,offset L$424 
1F4A    E9 9F 00                  JMP         L$370 
1F4D                          L$344:
1F4D    B8 28 03                  MOV         AX,offset L$425 
1F50    E9 99 00                  JMP         L$370 
1F53                          L$345:
1F53    B8 42 03                  MOV         AX,offset L$426 
1F56    E9 93 00                  JMP         L$370 
1F59                          L$346:
1F59    B8 5F 03                  MOV         AX,offset L$427 
1F5C    E9 8D 00                  JMP         L$370 
1F5F                          L$347:
1F5F    B8 78 03                  MOV         AX,offset L$428 
1F62    E9 87 00                  JMP         L$370 
1F65                          L$348:
1F65    B8 94 03                  MOV         AX,offset L$429 
1F68    E9 81 00                  JMP         L$370 
1F6B                          L$349:
1F6B    B8 AA 03                  MOV         AX,offset L$430 
1F6E    E9 7B 00                  JMP         L$370 
1F71                          L$350:
1F71    B8 C4 03                  MOV         AX,offset L$431 
1F74    E9 75 00                  JMP         L$370 
1F77                          L$351:
1F77    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
1F7A    FE C8                     DEC         AL 
1F7C    3C 0A                     CMP         AL,0x0a 
1F7E    77 5F                     JA          L$367 
1F80    30 E4                     XOR         AH,AH 
1F82    89 C3                     MOV         BX,AX 
1F84    D1 E3                     SHL         BX,0x01 
1F86    2E FF A7 EF 1E            JMP         word ptr CS:L$338[BX] 
1F8B                          L$352:
1F8B    B8 D9 03                  MOV         AX,offset L$432 
1F8E    EB 5C                     JMP         L$370 
1F90                          L$353:
1F90    EB 4F                     JMP         L$368 
1F92                          L$354:
1F92    EB 31                     JMP         L$363 
1F94                          L$355:
1F94    B8 F5 03                  MOV         AX,offset L$433 
1F97    EB 53                     JMP         L$370 
1F99                          L$356:
1F99    EB 3F                     JMP         L$366 
1F9B                          L$357:
1F9B    B8 0A 04                  MOV         AX,offset L$434 
1F9E    EB 4C                     JMP         L$370 
1FA0                          L$358:
1FA0    B8 1A 04                  MOV         AX,offset L$435 
1FA3    EB 47                     JMP         L$370 
1FA5                          L$359:
1FA5    EB 2E                     JMP         L$365 
1FA7                          L$360:
1FA7    B8 2C 04                  MOV         AX,offset L$436 
1FAA    EB 40                     JMP         L$370 
1FAC                          L$361:
1FAC    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
1FAF    2C 0C                     SUB         AL,0x0c 
1FB1    3C 09                     CMP         AL,0x09 
1FB3    77 34                     JA          L$369 
1FB5    30 E4                     XOR         AH,AH 
1FB7    89 C3                     MOV         BX,AX 
1FB9    D1 E3                     SHL         BX,0x01 
1FBB    2E FF A7 05 1F            JMP         word ptr CS:L$339[BX] 
1FC0                          L$362:
1FC0    B8 3E 04                  MOV         AX,offset L$437 
1FC3    EB 27                     JMP         L$370 
1FC5                          L$363:
1FC5    80 7F 01 15               CMP         byte ptr 0x1[BX],0x15 
1FC9    75 05                     JNE         L$364 
1FCB    B8 46 04                  MOV         AX,offset L$438 
1FCE    EB 1C                     JMP         L$370 
1FD0                          L$364:
1FD0    B8 58 04                  MOV         AX,offset L$439 
1FD3    EB 17                     JMP         L$370 
1FD5                          L$365:
1FD5    B8 65 04                  MOV         AX,offset L$440 
1FD8    EB 12                     JMP         L$370 
1FDA                          L$366:
1FDA    B8 6E 04                  MOV         AX,offset L$441 
1FDD    EB 0D                     JMP         L$370 
1FDF                          L$367:
1FDF    EB 08                     JMP         L$369 
1FE1                          L$368:
1FE1    3C 01                     CMP         AL,0x01 
1FE3    74 C7                     JE          L$361 
1FE5    84 C0                     TEST        AL,AL 
1FE7    74 D7                     JE          L$362 
1FE9                          L$369:
1FE9    B8 80 04                  MOV         AX,offset L$442 
1FEC                          L$370:
1FEC    BA 00 00                  MOV         DX,HTTP_DATA2 
1FEF    5B                        POP         BX 
1FF0    CB                        RETF        

Routine Size: 216 bytes,    Routine Base: HTTP_TEXT + 1F19

No disassembly errors

List of external references

SYMBOL
-------
AppConfig far App::config
			03F4 071B 0EC6 
atoi_			0A26 
bool far CookiePathMatches( char const far *, char const far * )
			0820 
bool far CookieTokenFits( char const far *, char const far *, int )
			04B0 04C7 055E 
bool far HTTPRequest::AppendMatchingCookies( char far *, int )
			0EBB 
bool far HTTPRequest::IsRedirectResponse() const
			125A 
bool far HTTPRequest::ReadLine()
			10E7 11A1 1DA5 1DC5 
bool far HTTPRequest::SendPendingWrites()
			0C76 
bool far HTTPRequest::SendRequestContent()
			0C8E 
bool far ParseHTTPStatusCode( char const far *, int far & )
			116D 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			14A9 1690 188B 1BA8 
char const far * far HeaderValue( char const far * )
			1266 
char const far * far SkipHeaderSpace( char const far * )
			0031 043A 0507 
char far HTTPRequest::void far Update()::.1a::cookieHeader[]
			0EAF 0ED2 0EDD 0F12 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			130D 1315 
clock_			08A1 0C48 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			131B 135A 1364 1384 13A9 13BF 13ED 13FE 141E 1448 1486 1531 1541 154B 1568 1590 15A6 15D4 15E5 1605 162F 166D 1706 1713 172C 1738 1746 1766 178B 17A1 17CF 17E0 1800 182A 1868 1A06 1A4C 1A5C 1A66 1A83 1AA8 1ABE 1AEC 1AFD 1B1D 1B47 1B85 1C0E 
getenv_			091B 
int far nextCookieSlot	0683 068B 0696 
isdigit_		011A 
memmove_		1508 16EF 18EA 1C06 
NetworkDriver far * far Platform::network
			0BD8 0CAD 0D08 0D39 
printf_			1E69 
StoredCookie far httpCookies[]
			05D1 05DE 0673 06A4 07EC 
strcat_			079B 07AC 07BC 07CD 
strchr_			001D 044A 0942 0A14 1343 1718 18FB 1913 193A 19E3 
strcmp_			12BF 
strcpy_			08D5 11C4 12D3 12EE 135F 139C 143D 1467 1536 1546 1580 1624 164E 170B 1741 177E 181F 1849 1A51 1A61 1A9B 1B3C 1B66 1C1D 
stricmp_		05EE 0808 1CD4 
strlen_			00A6 0371 0602 062C 082C 083A 0848 1048 14F6 16DD 1731 18D8 199A 1BF4 
strncmp_		00C0 0618 10FD 1115 
strncpy_		06C7 0962 098C 09BA 09D4 1C35 1D18 
strnicmp_		051E 0642 0909 0A64 1247 1289 12A8 1C89 1CF9 1D32 
strrchr_		1979 
strstr_			09EE 132B 1389 13AE 13C4 144D 1478 151C 156D 1595 15AB 1634 165F 176B 1790 17A6 182F 185A 1959 19D0 1A88 1AAD 1AC3 1B4C 1B77 
strtol_			1CA3 1DDD 
void far App::LogNetworkStats( char const far *, ... )
			041D 075B 0F09 0F4E 
void far CopyCookieToken( char far *, int, char const far *, char const far * )
			06E5 06FE 0717 
void far HTTPRequest::LogCookieRejected( char const far *, char const far * )
			0478 
void far HTTPRequest::MarkError( HTTPRequest::InternalStatus )
			0227 02FF 03D2 0A7E 0B03 0D00 0D6F 1128 1E7A 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			1207 
void far HTTPRequest::Reset()
			08F7 
void far HTTPRequest::ResetTimeOutTimer()
			0A50 0B11 0CA6 0DBE 
void far HTTPRequest::Stop()
			0B75 11F1 
void far HTTPRequest::StoreCookie( char const far * )
			1D4B 
void far HTTPRequest::WriteLine( char const far *, ... )
			0E1B 0E51 0E7B 0E90 0EA5 0F25 0F98 0FDA 102E 105B 107E 
vsnprintf_		0206 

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
0000                          L$371:
0000    63 6F 6F 6B 69 65 2D 72 65 6A 65 63 74 20 72 65 cookie-reject re
0010    61 73 6F 6E 3D 25 73 20 68 6F 73 74 3D 22 25 2E ason=%s host="%.
0020    38 30 73 22 20 70 61 74 68 3D 22 25 2E 38 30 73 80s" path="%.80s
0030    22 20 68 65 61 64 65 72 3D 22 25 2E 31 32 30 73 " header="%.120s
0040    22 00                                           ".
0042                          L$372:
0042    6D 61 6C 66 6F 72 6D 65 64 00                   malformed.
004C                          L$373:
004C    74 6F 6F 2D 6C 61 72 67 65 00                   too-large.
0056                          L$374:
0056    2F 00                                           /.
0058                          L$375:
0058    70 61 74 68 3D 00                               path=.
005E                          L$376:
005E    70 61 74 68 2D 74 6F 6F 2D 6C 61 72 67 65 00    path-too-large.
006D                          L$377:
006D    63 6F 6F 6B 69 65 2D 73 74 6F 72 65 20 73 6C 6F cookie-store slo
007D    74 3D 25 64 20 72 65 70 6C 61 63 65 64 3D 25 64 t=%d replaced=%d
008D    20 68 6F 73 74 3D 22 25 2E 38 30 73 22 20 70 61  host="%.80s" pa
009D    74 68 3D 22 25 2E 2A 73 22 20 6E 61 6D 65 3D 22 th="%.*s" name="
00AD    25 2E 2A 73 22 20 76 61 6C 75 65 4C 65 6E 3D 25 %.*s" valueLen=%
00BD    64 00                                           d.
00BF                          L$378:
00BF    3B 20 00                                        ; .
00C2                          L$379:
00C2    3D 00                                           =.
00C4                          L$380:
00C4    68 74 74 70 3A 2F 2F 00                         http://.
00CC                          L$381:
00CC    48 54 54 50 5F 50 52 4F 58 59 00                HTTP_PROXY.
00D7                          L$382:
00D7    23 00                                           #.
00D9                          L$383:
00D9    68 74 74 70 73 3A 2F 2F 00                      https://.
00E2                          L$384:
00E2    50 4F 53 54 20 25 73 20 48 54 54 50 2F 31 2E 31 POST %s HTTP/1.1
00F2    00                                              .
00F3                          L$385:
00F3    47 45 54 20 25 73 20 48 54 54 50 2F 31 2E 31 00 GET %s HTTP/1.1.
0103                          L$386:
0103    55 73 65 72 2D 41 67 65 6E 74 3A 20 4D 69 63 72 User-Agent: Micr
0113    6F 57 65 62 20 32 2E 31 00                      oWeb 2.1.
011C                          L$387:
011C    48 6F 73 74 3A 20 25 73 3A 25 75 00             Host: %s:%u.
0128                          L$388:
0128    48 6F 73 74 3A 20 25 73 00                      Host: %s.
0131                          L$389:
0131    41 63 63 65 70 74 2D 45 6E 63 6F 64 69 6E 67 3A Accept-Encoding:
0141    20 69 64 65 6E 74 69 74 79 00                    identity.
014B                          L$390:
014B    63 6F 6F 6B 69 65 2D 73 65 6E 64 20 68 6F 73 74 cookie-send host
015B    3D 22 25 2E 38 30 73 22 20 70 61 74 68 3D 22 25 ="%.80s" path="%
016B    2E 38 30 73 22 20 74 72 75 6E 63 61 74 65 64 3D .80s" truncated=
017B    25 64 20 68 65 61 64 65 72 3D 22 25 2E 31 38 30 %d header="%.180
018B    73 22 00                                        s".
018E                          L$391:
018E    43 6F 6F 6B 69 65 3A 20 25 73 00                Cookie: %s.
0199                          L$392:
0199    63 6F 6F 6B 69 65 2D 73 65 6E 64 20 68 6F 73 74 cookie-send host
01A9    3D 22 25 2E 38 30 73 22 20 70 61 74 68 3D 22 25 ="%.80s" path="%
01B9    2E 38 30 73 22 20 74 72 75 6E 63 61 74 65 64 3D .80s" truncated=
01C9    31 20 68 65 61 64 65 72 3D 22 22 00             1 header="".
01D5                          L$393:
01D5    43 6F 6E 6E 65 63 74 69 6F 6E 3A 20 6B 65 65 70 Connection: keep
01E5    2D 61 6C 69 76 65 00                            -alive.
01EC                          L$394:
01EC    43 6F 6E 6E 65 63 74 69 6F 6E 3A 20 63 6C 6F 73 Connection: clos
01FC    65 00                                           e.
01FE                          L$395:
01FE    25 73 00                                        %s.
0201                          L$396:
0201    43 6F 6E 74 65 6E 74 2D 54 79 70 65 3A 20 25 73 Content-Type: %s
0211    00                                              .
0212                          L$397:
0212    43 6F 6E 74 65 6E 74 2D 4C 65 6E 67 74 68 3A 20 Content-Length: 
0222    25 64 00                                        %d.
0225                          L$398:
0225    00                                              .
0226                          L$399:
0226    00                                              .
0227                          L$400:
0227    48 54 54 50 2F 31 2E 30 00                      HTTP/1.0.
0230                          L$401:
0230    48 54 54 50 2F 31 2E 31 00                      HTTP/1.1.
0239                          L$402:
0239    4C 6F 63 61 74 69 6F 6E 3A 00                   Location:.
0243                          L$403:
0243    68 74 74 70 73 3A 2F 2F 00                      https://.
024C                          L$404:
024C    68 74 74 70 3A 2F 2F 00                         http://.
0254                          L$405:
0254    3A 2F 2F 00                                     ://.
0258                          L$406:
0258    2F 2E 2F 00                                     /./.
025C                          L$407:
025C    2F 2E 2E 2F 00                                  /../.
0261                          L$408:
0261    3A 2F 2F 00                                     ://.
0265                          L$409:
0265    2F 2E 2E 2F 00                                  /../.
026A                          L$410:
026A    2F 2E 2E 2F 00                                  /../.
026F                          L$411:
026F    2F 2F 00                                        //.
0272                          L$412:
0272    68 74 74 70 3A 00                               http:.
0278                          L$413:
0278    3A 2F 2F 00                                     ://.
027C                          L$414:
027C    3A 2F 2F 00                                     ://.
0280                          L$415:
0280    68 74 74 70 3A 2F 2F 00                         http://.
0288                          L$416:
0288    43 6F 6E 74 65 6E 74 2D 4C 65 6E 67 74 68 3A 00 Content-Length:.
0298                          L$417:
0298    54 72 61 6E 73 66 65 72 2D 45 6E 63 6F 64 69 6E Transfer-Encodin
02A8    67 3A 20 63 68 75 6E 6B 65 64 00                g: chunked.
02B3                          L$418:
02B3    43 6F 6E 74 65 6E 74 2D 54 79 70 65 3A 00       Content-Type:.
02C1                          L$419:
02C1    53 65 74 2D 43 6F 6F 6B 69 65 3A 00             Set-Cookie:.
02CD                          L$420:
02CD    52 65 63 65 69 76 65 20 65 72 72 6F 72 0A 00    Receive error..
02DC                          L$421:
02DC    49 6E 76 61 6C 69 64 20 70 6F 72 74 00          Invalid port.
02E9                          L$422:
02E9    49 6E 76 61 6C 69 64 20 70 72 6F 74 6F 63 6F 6C Invalid protocol
02F9    00                                              .
02FA                          L$423:
02FA    53 6F 63 6B 65 74 20 63 72 65 61 74 69 6F 6E 20 Socket creation 
030A    65 72 72 6F 72 00                               error.
0310                          L$424:
0310    53 6F 63 6B 65 74 20 63 6F 6E 6E 65 63 74 69 6F Socket connectio
0320    6E 20 65 72 72 6F 72 00                         n error.
0328                          L$425:
0328    45 72 72 6F 72 20 73 65 6E 64 69 6E 67 20 48 54 Error sending HT
0338    54 50 20 68 65 61 64 65 72 00                   TP header.
0342                          L$426:
0342    45 72 72 6F 72 20 72 65 63 65 69 76 69 6E 67 20 Error receiving 
0352    48 54 54 50 20 63 6F 6E 74 65 6E 74 00          HTTP content.
035F                          L$427:
035F    55 6E 73 75 70 70 6F 72 74 65 64 20 48 54 54 50 Unsupported HTTP
036F    20 76 65 72 73 69 6F 6E 00                       version.
0378                          L$428:
0378    4D 61 6C 66 6F 72 6D 65 64 20 48 54 54 50 20 76 Malformed HTTP v
0388    65 72 73 69 6F 6E 20 6C 69 6E 65 00             ersion line.
0394                          L$429:
0394    45 72 72 6F 72 20 77 72 69 74 69 6E 67 20 68 65 Error writing he
03A4    61 64 65 72 73 00                               aders.
03AA                          L$430:
03AA    45 72 72 6F 72 20 72 65 73 6F 6C 76 69 6E 67 20 Error resolving 
03BA    68 6F 73 74 20 6E 61 6D 65 00                   host name.
03C4                          L$431:
03C4    43 6F 6E 6E 65 63 74 69 6F 6E 20 74 69 6D 65 64 Connection timed
03D4    20 6F 75 74 00                                   out.
03D9                          L$432:
03D9    52 65 73 6F 6C 76 69 6E 67 20 68 6F 73 74 20 6E Resolving host n
03E9    61 6D 65 20 76 69 61 20 44 4E 53 00             ame via DNS.
03F5                          L$433:
03F5    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
0405    72 76 65 72 00                                  rver.
040A                          L$434:
040A    53 65 6E 64 69 6E 67 20 68 65 61 64 65 72 73 00 Sending headers.
041A                          L$435:
041A    52 65 63 65 69 76 69 6E 67 20 68 65 61 64 65 72 Receiving header
042A    73 00                                           s.
042C                          L$436:
042C    52 65 63 65 69 76 69 6E 67 20 63 6F 6E 74 65 6E Receiving conten
043C    74 00                                           t.
043E                          L$437:
043E    53 74 6F 70 70 65 64 00                         Stopped.
0446                          L$438:
0446    52 65 63 65 69 76 69 6E 67 20 63 6F 6E 74 65 6E Receiving conten
0456    74 00                                           t.
0458                          L$439:
0458    44 6F 77 6E 6C 6F 61 64 69 6E 67 3F 00          Downloading?.
0465                          L$440:
0465    46 69 6E 69 73 68 65 64 00                      Finished.
046E                          L$441:
046E    55 6E 73 75 70 70 6F 72 74 65 64 20 48 54 54 50 Unsupported HTTP
047E    53 00                                           S.
0480                          L$442:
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
0012    75 04                     JNE         L$443 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$444 
0018                          L$443:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$445 
0026                          L$444:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$445:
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
0012    75 04                     JNE         L$446 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$447 
0018                          L$446:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$448 
0026                          L$447:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$448:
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
			HTTP_TEXT		00000768
bool far HTTPRequest::IsRedirectResponse() const
			HTTP_TEXT		00000870
bool far HTTPRequest::ReadLine()
			HTTP_TEXT		00001E04
bool far HTTPRequest::SendPendingWrites()
			HTTP_TEXT		00000277
bool far HTTPRequest::SendRequestContent()
			HTTP_TEXT		00000328
char const far * far HTTPRequest::GetStatusString()
			HTTP_TEXT		00001F19
far HTTPRequest::HTTPRequest()
			HTTP_TEXT		00000151
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			HTTP_TEXT		00000A89
void far HTTPRequest::LogCookieRejected( char const far *, char const far * )
			HTTP_TEXT		000003EB
void far HTTPRequest::MarkError( HTTPRequest::InternalStatus )
			HTTP_TEXT		00000C17
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			HTTP_TEXT		000008B8
void far HTTPRequest::Reset()
			HTTP_TEXT		00000187
void far HTTPRequest::ResetTimeOutTimer()
			HTTP_TEXT		0000089A
void far HTTPRequest::Stop()
			HTTP_TEXT		00000BA6
void far HTTPRequest::StoreCookie( char const far * )
			HTTP_TEXT		00000429
void far HTTPRequest::Update()
			HTTP_TEXT		00000C24
void far HTTPRequest::WriteLine( char const far *, ... )
			HTTP_TEXT		000001CA
