Module: F:\DOS\MICROWEB\dev\src\HTTP.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: HTTP_TEXT BYTE USE16 00000DAF bytes
0000                          far HTTPRequest::HTTPRequest():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 00 00               MOV         word ptr [BX],0x0000 
0009    43                        INC         BX 
000A    43                        INC         BX 
000B    C6 07 00                  MOV         byte ptr [BX],0x00 
000E    4B                        DEC         BX 
000F    4B                        DEC         BX 
0010    C7 87 58 04 00 00         MOV         word ptr 0x458[BX],0x0000 
0016    C7 87 5A 04 00 00         MOV         word ptr 0x45a[BX],0x0000 
001C    C7 87 7E 04 00 00         MOV         word ptr 0x47e[BX],0x0000 
0022    C7 87 80 04 00 00         MOV         word ptr 0x480[BX],0x0000 
0028    C6 87 9C 06 00            MOV         byte ptr 0x69c[BX],0x00 
002D    C6 87 5E 04 00            MOV         byte ptr 0x45e[BX],0x00 
0032    89 D8                     MOV         AX,BX 
0034    5B                        POP         BX 
0035    CB                        RETF        

Routine Size: 54 bytes,    Routine Base: HTTP_TEXT + 0000

0036                          void far HTTPRequest::Reset():
0036    53                        PUSH        BX 
0037    89 C3                     MOV         BX,AX 
0039    8E DA                     MOV         DS,DX 
003B    C7 87 82 06 00 00         MOV         word ptr 0x682[BX],0x0000 
0041    C7 87 84 06 FF FF         MOV         word ptr 0x684[BX],0xffff 
0047    C6 87 5E 04 00            MOV         byte ptr 0x45e[BX],0x00 
004C    C7 87 8A 06 00 00         MOV         word ptr 0x68a[BX],0x0000 
0052    C7 87 8C 06 00 00         MOV         word ptr 0x68c[BX],0x0000 
0058    C7 87 8E 06 00 00         MOV         word ptr 0x68e[BX],0x0000 
005E    C7 87 90 06 00 00         MOV         word ptr 0x690[BX],0x0000 
0064    5B                        POP         BX 
0065    CB                        RETF        

Routine Size: 48 bytes,    Routine Base: HTTP_TEXT + 0036

0066                          void far HTTPRequest::WriteLine( char const far *, ... ):
0066    53                        PUSH        BX 
0067    51                        PUSH        CX 
0068    52                        PUSH        DX 
0069    56                        PUSH        SI 
006A    57                        PUSH        DI 
006B    55                        PUSH        BP 
006C    89 E5                     MOV         BP,SP 
006E    50                        PUSH        AX 
006F    50                        PUSH        AX 
0070    8B 76 10                  MOV         SI,word ptr 0x10[BP] 
0073    8B 7E 12                  MOV         DI,word ptr 0x12[BP] 
0076    8D 5E 18                  LEA         BX,0x18[BP] 
0079    89 5E FC                  MOV         word ptr -0x4[BP],BX 
007C    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
007F    B9 00 02                  MOV         CX,0x0200 
0082    8E DF                     MOV         DS,DI 
0084    2B 8C 82 06               SUB         CX,word ptr 0x682[SI] 
0088    49                        DEC         CX 
0089    49                        DEC         CX 
008A    8D 5E FC                  LEA         BX,-0x4[BP] 
008D    16                        PUSH        SS 
008E    53                        PUSH        BX 
008F    FF 76 16                  PUSH        word ptr 0x16[BP] 
0092    FF 76 14                  PUSH        word ptr 0x14[BP] 
0095    8D 84 82 04               LEA         AX,0x482[SI] 
0099    03 84 82 06               ADD         AX,word ptr 0x682[SI] 
009D    89 CB                     MOV         BX,CX 
009F    89 FA                     MOV         DX,DI 
00A1    9A 00 00 00 00            CALL        vsnprintf_ 
00A6    89 C3                     MOV         BX,AX 
00A8    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
00AD    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
00B2    85 C0                     TEST        AX,AX 
00B4    7C 04                     JL          L$1 
00B6    39 C8                     CMP         AX,CX 
00B8    7C 15                     JL          L$2 
00BA                          L$1:
00BA    BB 09 00                  MOV         BX,0x0009 
00BD    89 F0                     MOV         AX,SI 
00BF    89 FA                     MOV         DX,DI 
00C1    0E                        PUSH        CS 
00C2    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
00C5    8E DF                     MOV         DS,DI 
00C7    C7 84 84 06 FF FF         MOV         word ptr 0x684[SI],0xffff 
00CD    EB 3B                     JMP         L$4 
00CF                          L$2:
00CF    8E DF                     MOV         DS,DI 
00D1    83 BC 84 06 FF            CMP         word ptr 0x684[SI],0xffff 
00D6    75 06                     JNE         L$3 
00D8    C7 84 84 06 00 00         MOV         word ptr 0x684[SI],0x0000 
00DE                          L$3:
00DE    8E DF                     MOV         DS,DI 
00E0    01 9C 82 06               ADD         word ptr 0x682[SI],BX 
00E4    8B 84 82 06               MOV         AX,word ptr 0x682[SI] 
00E8    89 C3                     MOV         BX,AX 
00EA    43                        INC         BX 
00EB    89 9C 82 06               MOV         word ptr 0x682[SI],BX 
00EF    89 F3                     MOV         BX,SI 
00F1    01 C3                     ADD         BX,AX 
00F3    C6 87 82 04 0D            MOV         byte ptr 0x482[BX],0x0d 
00F8    8B 84 82 06               MOV         AX,word ptr 0x682[SI] 
00FC    89 C3                     MOV         BX,AX 
00FE    43                        INC         BX 
00FF    89 9C 82 06               MOV         word ptr 0x682[SI],BX 
0103    01 C6                     ADD         SI,AX 
0105    C6 84 82 04 0A            MOV         byte ptr 0x482[SI],0x0a 
010A                          L$4:
010A    89 EC                     MOV         SP,BP 
010C    5D                        POP         BP 
010D    5F                        POP         DI 
010E    5E                        POP         SI 
010F    5A                        POP         DX 
0110    59                        POP         CX 
0111    5B                        POP         BX 
0112    CB                        RETF        

Routine Size: 173 bytes,    Routine Base: HTTP_TEXT + 0066

0113                          bool far HTTPRequest::SendPendingWrites():
0113    53                        PUSH        BX 
0114    51                        PUSH        CX 
0115    56                        PUSH        SI 
0116    57                        PUSH        DI 
0117    55                        PUSH        BP 
0118    89 E5                     MOV         BP,SP 
011A    83 EC 06                  SUB         SP,0x0006 
011D    89 C6                     MOV         SI,AX 
011F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0122    8E DA                     MOV         DS,DX 
0124    8B 84 58 04               MOV         AX,word ptr 0x458[SI] 
0128    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
012C    85 D2                     TEST        DX,DX 
012E    75 04                     JNE         L$5 
0130    85 C0                     TEST        AX,AX 
0132    74 59                     JE          L$6 
0134                          L$5:
0134    83 BC 84 06 00            CMP         word ptr 0x684[SI],0x0000 
0139    7C 52                     JL          L$6 
013B    89 C7                     MOV         DI,AX 
013D    8E DA                     MOV         DS,DX 
013F    8B 05                     MOV         AX,word ptr [DI] 
0141    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0144    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0147    89 46 FC                  MOV         word ptr -0x4[BP],AX 
014A    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
014D    26 8B 84 82 06            MOV         AX,word ptr ES:0x682[SI] 
0152    26 2B 84 84 06            SUB         AX,word ptr ES:0x684[SI] 
0157    50                        PUSH        AX 
0158    8D 9C 82 04               LEA         BX,0x482[SI] 
015C    26 03 9C 84 06            ADD         BX,word ptr ES:0x684[SI] 
0161    8C C1                     MOV         CX,ES 
0163    89 F8                     MOV         AX,DI 
0165    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
0168    FF 1D                     CALL        dword ptr [DI] 
016A    85 C0                     TEST        AX,AX 
016C    7E 21                     JLE         L$7 
016E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0171    01 84 84 06               ADD         word ptr 0x684[SI],AX 
0175    8B 84 84 06               MOV         AX,word ptr 0x684[SI] 
0179    3B 84 82 06               CMP         AX,word ptr 0x682[SI] 
017D    7C 29                     JL          L$8 
017F    C7 84 84 06 FF FF         MOV         word ptr 0x684[SI],0xffff 
0185    C7 84 82 06 00 00         MOV         word ptr 0x682[SI],0x0000 
018B    EB 1B                     JMP         L$8 
018D                          L$6:
018D    EB 2B                     JMP         L$10 
018F                          L$7:
018F    7D 17                     JGE         L$8 
0191    BB 09 00                  MOV         BX,0x0009 
0194    89 F0                     MOV         AX,SI 
0196    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0199    0E                        PUSH        CS 
019A    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
019D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01A0    C7 84 84 06 FF FF         MOV         word ptr 0x684[SI],0xffff 
01A6    EB 0E                     JMP         L$9 
01A8                          L$8:
01A8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01AB    83 BC 84 06 00            CMP         word ptr 0x684[SI],0x0000 
01B0    7C 04                     JL          L$9 
01B2    B0 01                     MOV         AL,0x01 
01B4    EB 06                     JMP         L$11 
01B6                          L$9:
01B6    30 C0                     XOR         AL,AL 
01B8    EB 02                     JMP         L$11 
01BA                          L$10:
01BA    30 C0                     XOR         AL,AL 
01BC                          L$11:
01BC    89 EC                     MOV         SP,BP 
01BE    5D                        POP         BP 
01BF    5F                        POP         DI 
01C0    5E                        POP         SI 
01C1    59                        POP         CX 
01C2    5B                        POP         BX 
01C3    CB                        RETF        

Routine Size: 177 bytes,    Routine Base: HTTP_TEXT + 0113

01C4                          void far HTTPRequest::ResetTimeOutTimer():
01C4    53                        PUSH        BX 
01C5    51                        PUSH        CX 
01C6    89 C3                     MOV         BX,AX 
01C8    89 D1                     MOV         CX,DX 
01CA    9A 00 00 00 00            CALL        clock_ 
01CF    05 20 4E                  ADD         AX,0x4e20 
01D2    8E D9                     MOV         DS,CX 
01D4    89 87 98 06               MOV         word ptr 0x698[BX],AX 
01D8    83 D2 00                  ADC         DX,0x0000 
01DB    89 97 9A 06               MOV         word ptr 0x69a[BX],DX 
01DF    59                        POP         CX 
01E0    5B                        POP         BX 
01E1    CB                        RETF        

Routine Size: 30 bytes,    Routine Base: HTTP_TEXT + 01C4

01E2                          void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ):
01E2    51                        PUSH        CX 
01E3    56                        PUSH        SI 
01E4    57                        PUSH        DI 
01E5    55                        PUSH        BP 
01E6    89 E5                     MOV         BP,SP 
01E8    83 EC 0C                  SUB         SP,0x000c 
01EB    89 C6                     MOV         SI,AX 
01ED    89 56 FC                  MOV         word ptr -0x4[BP],DX 
01F0    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
01F3    8D 7C 02                  LEA         DI,0x2[SI] 
01F6    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
01F9    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
01FC    89 F8                     MOV         AX,DI 
01FE    9A 00 00 00 00            CALL        strcpy_ 
0203    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0206    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0209    88 84 9C 06               MOV         byte ptr 0x69c[SI],AL 
020D    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0210    89 84 7E 04               MOV         word ptr 0x47e[SI],AX 
0214    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0217    89 84 80 04               MOV         word ptr 0x480[SI],AX 
021B    89 F0                     MOV         AX,SI 
021D    8C DA                     MOV         DX,DS 
021F    0E                        PUSH        CS 
0220    E8 00 00                  CALL        void far HTTPRequest::Reset() 
0223    B8 07 00                  MOV         AX,0x0007 
0226    50                        PUSH        AX 
0227    BB 00 00                  MOV         BX,offset L$168 
022A    B9 00 00                  MOV         CX,HTTP_DATA1 
022D    89 F8                     MOV         AX,DI 
022F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0232    9A 00 00 00 00            CALL        strnicmp_ 
0237    85 C0                     TEST        AX,AX 
0239    75 65                     JNE         L$12 
023B    8D 4C 09                  LEA         CX,0x9[SI] 
023E    B8 08 00                  MOV         AX,offset L$169 
0241    BA 00 00                  MOV         DX,HTTP_DATA1 
0244    9A 00 00 00 00            CALL        getenv_ 
0249    89 C3                     MOV         BX,AX 
024B    89 F0                     MOV         AX,SI 
024D    05 02 02                  ADD         AX,0x0202 
0250    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0253    89 F0                     MOV         AX,SI 
0255    05 52 02                  ADD         AX,0x0252 
0258    89 46 F6                  MOV         word ptr -0xa[BP],AX 
025B    85 D2                     TEST        DX,DX 
025D    75 44                     JNE         L$13 
025F    85 DB                     TEST        BX,BX 
0261    75 74                     JNE         L$15 
0263    BB 2F 00                  MOV         BX,0x002f 
0266    89 C8                     MOV         AX,CX 
0268    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
026B    9A 00 00 00 00            CALL        strchr_ 
0270    89 C7                     MOV         DI,AX 
0272    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0275    85 D2                     TEST        DX,DX 
0277    75 2C                     JNE         L$14 
0279    85 C0                     TEST        AX,AX 
027B    75 28                     JNE         L$14 
027D    B8 50 00                  MOV         AX,0x0050 
0280    50                        PUSH        AX 
0281    89 CB                     MOV         BX,CX 
0283    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0286    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0289    89 CA                     MOV         DX,CX 
028B    9A 00 00 00 00            CALL        strncpy_ 
0290    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0293    C7 84 51 02 00 2F         MOV         word ptr 0x251[SI],0x2f00 
0299    C6 84 53 02 00            MOV         byte ptr 0x253[SI],0x00 
029E    EB 6A                     JMP         L$17 
02A0                          L$12:
02A0    E9 DB 00                  JMP         L$23 
02A3                          L$13:
02A3    EB 32                     JMP         L$15 
02A5                          L$14:
02A5    29 C8                     SUB         AX,CX 
02A7    89 46 F4                  MOV         word ptr -0xc[BP],AX 
02AA    50                        PUSH        AX 
02AB    89 CB                     MOV         BX,CX 
02AD    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
02B0    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
02B3    89 CA                     MOV         DX,CX 
02B5    9A 00 00 00 00            CALL        strncpy_ 
02BA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02BD    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
02C0    01 F3                     ADD         BX,SI 
02C2    C6 87 02 02 00            MOV         byte ptr 0x202[BX],0x00 
02C7    C6 84 51 02 00            MOV         byte ptr 0x251[SI],0x00 
02CC    B8 00 02                  MOV         AX,0x0200 
02CF    50                        PUSH        AX 
02D0    89 FB                     MOV         BX,DI 
02D2    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
02D5    EB 21                     JMP         L$16 
02D7                          L$15:
02D7    B8 50 00                  MOV         AX,0x0050 
02DA    50                        PUSH        AX 
02DB    89 D1                     MOV         CX,DX 
02DD    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
02E0    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
02E3    9A 00 00 00 00            CALL        strncpy_ 
02E8    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02EB    C6 84 51 02 00            MOV         byte ptr 0x251[SI],0x00 
02F0    B8 00 02                  MOV         AX,0x0200 
02F3    50                        PUSH        AX 
02F4    89 FB                     MOV         BX,DI 
02F6    8C D9                     MOV         CX,DS 
02F8                          L$16:
02F8    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
02FB    8C DA                     MOV         DX,DS 
02FD    9A 00 00 00 00            CALL        strncpy_ 
0302    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0305    C6 84 51 04 00            MOV         byte ptr 0x451[SI],0x00 
030A                          L$17:
030A    8D 84 52 02               LEA         AX,0x252[SI] 
030E    BB 13 00                  MOV         BX,offset L$170 
0311    B9 00 00                  MOV         CX,HTTP_DATA1 
0314    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0317    9A 00 00 00 00            CALL        strstr_ 
031C    89 C3                     MOV         BX,AX 
031E    85 D2                     TEST        DX,DX 
0320    75 04                     JNE         L$18 
0322    85 C0                     TEST        AX,AX 
0324    74 05                     JE          L$19 
0326                          L$18:
0326    8E DA                     MOV         DS,DX 
0328    C6 07 00                  MOV         byte ptr [BX],0x00 
032B                          L$19:
032B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
032E    C7 84 56 04 50 00         MOV         word ptr 0x456[SI],0x0050 
0334    8D 84 02 02               LEA         AX,0x202[SI] 
0338    BB 3A 00                  MOV         BX,0x003a 
033B    8C DA                     MOV         DX,DS 
033D    9A 00 00 00 00            CALL        strchr_ 
0342    89 C3                     MOV         BX,AX 
0344    89 D1                     MOV         CX,DX 
0346    85 D2                     TEST        DX,DX 
0348    75 04                     JNE         L$20 
034A    85 C0                     TEST        AX,AX 
034C    74 1F                     JE          L$22 
034E                          L$20:
034E    40                        INC         AX 
034F    9A 00 00 00 00            CALL        atoi_ 
0354    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0357    89 84 56 04               MOV         word ptr 0x456[SI],AX 
035B    85 C0                     TEST        AX,AX 
035D    75 09                     JNE         L$21 
035F    BB 01 00                  MOV         BX,0x0001 
0362    89 F0                     MOV         AX,SI 
0364    8C DA                     MOV         DX,DS 
0366    EB 3E                     JMP         L$25 
0368                          L$21:
0368    8E D9                     MOV         DS,CX 
036A    C6 07 00                  MOV         byte ptr [BX],0x00 
036D                          L$22:
036D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0370    C7 04 01 0C               MOV         word ptr [SI],0x0c01 
0374    89 F0                     MOV         AX,SI 
0376    8C DA                     MOV         DX,DS 
0378    0E                        PUSH        CS 
0379    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
037C    EB 2C                     JMP         L$26 
037E                          L$23:
037E    B8 08 00                  MOV         AX,0x0008 
0381    50                        PUSH        AX 
0382    BB 15 00                  MOV         BX,offset L$171 
0385    B9 00 00                  MOV         CX,HTTP_DATA1 
0388    89 F8                     MOV         AX,DI 
038A    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
038D    9A 00 00 00 00            CALL        strnicmp_ 
0392    85 C0                     TEST        AX,AX 
0394    75 08                     JNE         L$24 
0396    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0399    C6 04 05                  MOV         byte ptr [SI],0x05 
039C    EB 0C                     JMP         L$26 
039E                          L$24:
039E    BB 02 00                  MOV         BX,0x0002 
03A1    89 F0                     MOV         AX,SI 
03A3    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
03A6                          L$25:
03A6    0E                        PUSH        CS 
03A7    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
03AA                          L$26:
03AA    89 EC                     MOV         SP,BP 
03AC    5D                        POP         BP 
03AD    5F                        POP         DI 
03AE    5E                        POP         SI 
03AF    59                        POP         CX 
03B0    CA 08 00                  RETF        0x0008 

Routine Size: 465 bytes,    Routine Base: HTTP_TEXT + 01E2

03B3                          int unsigned far HTTPRequest::ReadData( char far *, int unsigned ):
03B3    56                        PUSH        SI 
03B4    57                        PUSH        DI 
03B5    55                        PUSH        BP 
03B6    89 E5                     MOV         BP,SP 
03B8    50                        PUSH        AX 
03B9    50                        PUSH        AX 
03BA    89 C6                     MOV         SI,AX 
03BC    89 56 FE                  MOV         word ptr -0x2[BP],DX 
03BF    8E DA                     MOV         DS,DX 
03C1    80 3C 02                  CMP         byte ptr [SI],0x02 
03C4    74 03                     JE          L$27 
03C6    E9 01 01                  JMP         L$39 
03C9                          L$27:
03C9    8B 84 58 04               MOV         AX,word ptr 0x458[SI] 
03CD    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
03D1    85 D2                     TEST        DX,DX 
03D3    75 04                     JNE         L$28 
03D5    85 C0                     TEST        AX,AX 
03D7    74 56                     JE          L$31 
03D9                          L$28:
03D9    80 7C 01 14               CMP         byte ptr 0x1[SI],0x14 
03DD    75 50                     JNE         L$31 
03DF    80 BC 96 06 00            CMP         byte ptr 0x696[SI],0x00 
03E4    74 1A                     JE          L$30 
03E6    8B 84 94 06               MOV         AX,word ptr 0x694[SI] 
03EA    85 C0                     TEST        AX,AX 
03EC    7C 0B                     JL          L$29 
03EE    75 10                     JNE         L$30 
03F0    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
03F3    3B 84 92 06               CMP         AX,word ptr 0x692[SI] 
03F7    76 07                     JBE         L$30 
03F9                          L$29:
03F9    8B 84 92 06               MOV         AX,word ptr 0x692[SI] 
03FD    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0400                          L$30:
0400    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0403    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
0407    8B 05                     MOV         AX,word ptr [DI] 
0409    89 46 FC                  MOV         word ptr -0x4[BP],AX 
040C    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
040F    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0412    89 F8                     MOV         AX,DI 
0414    8C DA                     MOV         DX,DS 
0416    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0419    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
041D    89 C3                     MOV         BX,AX 
041F    85 C0                     TEST        AX,AX 
0421    7D 0F                     JGE         L$32 
0423    BB 06 00                  MOV         BX,0x0006 
0426    89 F0                     MOV         AX,SI 
0428    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
042B    0E                        PUSH        CS 
042C    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
042F                          L$31:
042F    E9 98 00                  JMP         L$39 
0432                          L$32:
0432    7E FB                     JLE         L$31 
0434    89 F0                     MOV         AX,SI 
0436    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0439    0E                        PUSH        CS 
043A    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
043D    89 D9                     MOV         CX,BX 
043F    89 D8                     MOV         AX,BX 
0441    99                        CWD         
0442    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0445    01 84 8E 06               ADD         word ptr 0x68e[SI],AX 
0449    11 94 90 06               ADC         word ptr 0x690[SI],DX 
044D    83 BC 88 06 00            CMP         word ptr 0x688[SI],0x0000 
0452    7F 09                     JG          L$33 
0454    75 4F                     JNE         L$38 
0456    83 BC 86 06 00            CMP         word ptr 0x686[SI],0x0000 
045B    76 48                     JBE         L$38 
045D                          L$33:
045D    29 84 86 06               SUB         word ptr 0x686[SI],AX 
0461    19 94 88 06               SBB         word ptr 0x688[SI],DX 
0465    8B 84 88 06               MOV         AX,word ptr 0x688[SI] 
0469    85 C0                     TEST        AX,AX 
046B    7C 09                     JL          L$34 
046D    75 36                     JNE         L$38 
046F    83 BC 86 06 00            CMP         word ptr 0x686[SI],0x0000 
0474    77 2F                     JA          L$38 
0476                          L$34:
0476    8B 84 7E 04               MOV         AX,word ptr 0x47e[SI] 
047A    8B 94 80 04               MOV         DX,word ptr 0x480[SI] 
047E    85 D2                     TEST        DX,DX 
0480    75 04                     JNE         L$35 
0482    85 C0                     TEST        AX,AX 
0484    74 12                     JE          L$36 
0486                          L$35:
0486    89 C3                     MOV         BX,AX 
0488    8E DA                     MOV         DS,DX 
048A    80 7F 0C 00               CMP         byte ptr 0xc[BX],0x00 
048E    74 08                     JE          L$36 
0490    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0493    C6 04 03                  MOV         byte ptr [SI],0x03 
0496    EB 09                     JMP         L$37 
0498                          L$36:
0498    89 F0                     MOV         AX,SI 
049A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
049D    0E                        PUSH        CS 
049E    E8 00 00                  CALL        void far HTTPRequest::Stop() 
04A1                          L$37:
04A1    89 C8                     MOV         AX,CX 
04A3    EB 27                     JMP         L$40 
04A5                          L$38:
04A5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04A8    80 BC 96 06 00            CMP         byte ptr 0x696[SI],0x00 
04AD    74 F2                     JE          L$37 
04AF    89 C8                     MOV         AX,CX 
04B1    99                        CWD         
04B2    29 84 92 06               SUB         word ptr 0x692[SI],AX 
04B6    19 94 94 06               SBB         word ptr 0x694[SI],DX 
04BA    8B 84 94 06               MOV         AX,word ptr 0x694[SI] 
04BE    0B 84 92 06               OR          AX,word ptr 0x692[SI] 
04C2    75 DD                     JNE         L$37 
04C4    C6 44 01 15               MOV         byte ptr 0x1[SI],0x15 
04C8    EB D7                     JMP         L$37 
04CA                          L$39:
04CA    31 C0                     XOR         AX,AX 
04CC                          L$40:
04CC    89 EC                     MOV         SP,BP 
04CE    5D                        POP         BP 
04CF    5F                        POP         DI 
04D0    5E                        POP         SI 
04D1    CA 02 00                  RETF        0x0002 

Routine Size: 289 bytes,    Routine Base: HTTP_TEXT + 03B3

04D4                          void far HTTPRequest::Stop():
04D4    53                        PUSH        BX 
04D5    51                        PUSH        CX 
04D6    56                        PUSH        SI 
04D7    57                        PUSH        DI 
04D8    55                        PUSH        BP 
04D9    89 E5                     MOV         BP,SP 
04DB    83 EC 06                  SUB         SP,0x0006 
04DE    89 C6                     MOV         SI,AX 
04E0    89 56 FE                  MOV         word ptr -0x2[BP],DX 
04E3    8E DA                     MOV         DS,DX 
04E5    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
04E9    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
04ED    85 C0                     TEST        AX,AX 
04EF    75 04                     JNE         L$41 
04F1    85 D2                     TEST        DX,DX 
04F3    74 47                     JE          L$42 
04F5                          L$41:
04F5    89 D3                     MOV         BX,DX 
04F7    8E D8                     MOV         DS,AX 
04F9    C4 3F                     LES         DI,dword ptr [BX] 
04FB    89 D0                     MOV         AX,DX 
04FD    8C DA                     MOV         DX,DS 
04FF    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0503    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
0508    8B 05                     MOV         AX,word ptr [DI] 
050A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
050D    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0510    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0513    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0516    26 8B 9C 58 04            MOV         BX,word ptr ES:0x458[SI] 
051B    26 8B 8C 5A 04            MOV         CX,word ptr ES:0x45a[SI] 
0520    89 F8                     MOV         AX,DI 
0522    8C DA                     MOV         DX,DS 
0524    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0527    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
052A    FF 5D 20                  CALL        dword ptr 0x20[DI] 
052D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0530    C7 84 58 04 00 00         MOV         word ptr 0x458[SI],0x0000 
0536    C7 84 5A 04 00 00         MOV         word ptr 0x45a[SI],0x0000 
053C                          L$42:
053C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
053F    C6 04 00                  MOV         byte ptr [SI],0x00 
0542    E9 77 FC                  JMP         L$11 

Routine Size: 113 bytes,    Routine Base: HTTP_TEXT + 04D4

0545                          void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ):
0545    56                        PUSH        SI 
0546    89 C6                     MOV         SI,AX 
0548    8E DA                     MOV         DS,DX 
054A    C6 04 04                  MOV         byte ptr [SI],0x04 
054D    88 5C 01                  MOV         byte ptr 0x1[SI],BL 
0550    5E                        POP         SI 
0551    CB                        RETF        

Routine Size: 13 bytes,    Routine Base: HTTP_TEXT + 0545

0552                          void far HTTPRequest::Update():
0552    53                        PUSH        BX 
0553    51                        PUSH        CX 
0554    56                        PUSH        SI 
0555    57                        PUSH        DI 
0556    55                        PUSH        BP 
0557    89 E5                     MOV         BP,SP 
0559    83 EC 0A                  SUB         SP,0x000a 
055C    89 C6                     MOV         SI,AX 
055E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0561    8E DA                     MOV         DS,DX 
0563    8A 04                     MOV         AL,byte ptr [SI] 
0565    84 C0                     TEST        AL,AL 
0567    75 03                     JNE         L$44 
0569                          L$43:
0569    E9 50 FC                  JMP         L$11 
056C                          L$44:
056C    3C 01                     CMP         AL,0x01 
056E    74 04                     JE          L$45 
0570    3C 02                     CMP         AL,0x02 
0572    75 20                     JNE         L$47 
0574                          L$45:
0574    9A 00 00 00 00            CALL        clock_ 
0579    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
057C    3B 94 9A 06               CMP         DX,word ptr 0x69a[SI] 
0580    77 08                     JA          L$46 
0582    75 10                     JNE         L$47 
0584    3B 84 98 06               CMP         AX,word ptr 0x698[SI] 
0588    76 0A                     JBE         L$47 
058A                          L$46:
058A    BB 0A 00                  MOV         BX,0x000a 
058D    89 F0                     MOV         AX,SI 
058F    8C DA                     MOV         DX,DS 
0591    E9 C5 03                  JMP         L$91 
0594                          L$47:
0594    89 F0                     MOV         AX,SI 
0596    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0599    0E                        PUSH        CS 
059A    E8 00 00                  CALL        bool far HTTPRequest::SendPendingWrites() 
059D    84 C0                     TEST        AL,AL 
059F    75 C8                     JNE         L$43 
05A1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05A4    8A 04                     MOV         AL,byte ptr [SI] 
05A6    3C 02                     CMP         AL,0x02 
05A8    74 04                     JE          L$48 
05AA    3C 01                     CMP         AL,0x01 
05AC    74 70                     JE          L$55 
05AE                          L$48:
05AE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05B1    80 7C 01 15               CMP         byte ptr 0x1[SI],0x15 
05B5    75 6A                     JNE         L$56 
05B7    89 F0                     MOV         AX,SI 
05B9    8C DA                     MOV         DX,DS 
05BB    0E                        PUSH        CS 
05BC    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
05BF    84 C0                     TEST        AL,AL 
05C1    74 5E                     JE          L$56 
05C3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05C6    E9 3E 04                  JMP         L$103 
05C9                          L$49:
05C9    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
05CE    8B 05                     MOV         AX,word ptr [DI] 
05D0    89 46 F6                  MOV         word ptr -0xa[BP],AX 
05D3    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
05D6    B8 01 00                  MOV         AX,0x0001 
05D9    50                        PUSH        AX 
05DA    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
05DD    8D 84 52 04               LEA         AX,0x452[SI] 
05E1    53                        PUSH        BX 
05E2    50                        PUSH        AX 
05E3    89 D9                     MOV         CX,BX 
05E5    8D 9C 02 02               LEA         BX,0x202[SI] 
05E9    89 F8                     MOV         AX,DI 
05EB    8C DA                     MOV         DX,DS 
05ED    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
05F0    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
05F4    89 C2                     MOV         DX,AX 
05F6    85 C0                     TEST        AX,AX 
05F8    7E 0A                     JLE         L$50 
05FA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05FD    C6 44 01 0D               MOV         byte ptr 0x1[SI],0x0d 
0601    E9 B8 FB                  JMP         L$11 
0604                          L$50:
0604    75 0A                     JNE         L$52 
0606                          L$51:
0606    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0609    C6 44 01 0F               MOV         byte ptr 0x1[SI],0x0f 
060D    E9 AC FB                  JMP         L$11 
0610                          L$52:
0610    BB 0B 00                  MOV         BX,0x000b 
0613                          L$53:
0613    89 F0                     MOV         AX,SI 
0615    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0618                          L$54:
0618    0E                        PUSH        CS 
0619    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
061C    EB 90                     JMP         L$48 
061E                          L$55:
061E    E9 5E 05                  JMP         L$114 
0621                          L$56:
0621    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0624    80 7C 01 16               CMP         byte ptr 0x1[SI],0x16 
0628    74 03                     JE          L$58 
062A                          L$57:
062A    E9 8F FB                  JMP         L$11 
062D                          L$58:
062D    89 F0                     MOV         AX,SI 
062F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0632    0E                        PUSH        CS 
0633    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
0636    84 C0                     TEST        AL,AL 
0638    74 F0                     JE          L$57 
063A    B8 10 00                  MOV         AX,0x0010 
063D    50                        PUSH        AX 
063E    8D 84 82 04               LEA         AX,0x482[SI] 
0642    31 DB                     XOR         BX,BX 
0644    31 C9                     XOR         CX,CX 
0646    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0649    9A 00 00 00 00            CALL        strtol_ 
064E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0651    89 84 92 06               MOV         word ptr 0x692[SI],AX 
0655    89 94 94 06               MOV         word ptr 0x694[SI],DX 
0659    89 D0                     MOV         AX,DX 
065B    0B 84 92 06               OR          AX,word ptr 0x692[SI] 
065F    75 40                     JNE         L$62 
0661    C6 04 03                  MOV         byte ptr [SI],0x03 
0664    EB C4                     JMP         L$57 
0666                          L$59:
0666    36 C5 3E 00 00            LDS         DI,dword ptr SS:NetworkDriver far * far Platform::network 
066B    8B 05                     MOV         AX,word ptr [DI] 
066D    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0670    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
0673    31 C0                     XOR         AX,AX 
0675    50                        PUSH        AX 
0676    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0679    8D 84 52 04               LEA         AX,0x452[SI] 
067D    53                        PUSH        BX 
067E    50                        PUSH        AX 
067F    89 D9                     MOV         CX,BX 
0681    8D 9C 02 02               LEA         BX,0x202[SI] 
0685    89 F8                     MOV         AX,DI 
0687    8C DA                     MOV         DX,DS 
0689    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
068C    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0690    88 C4                     MOV         AH,AL 
0692    84 C0                     TEST        AL,AL 
0694    75 03                     JNE         L$60 
0696    E9 6D FF                  JMP         L$51 
0699                          L$60:
0699    7C 03                     JL          L$61 
069B    E9 10 FF                  JMP         L$48 
069E                          L$61:
069E    E9 6F FF                  JMP         L$52 
06A1                          L$62:
06A1    C7 04 02 14               MOV         word ptr [SI],0x1402 
06A5    EB 83                     JMP         L$57 
06A7                          L$63:
06A7    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
06AC    C4 3F                     LES         DI,dword ptr [BX] 
06AE    89 D8                     MOV         AX,BX 
06B0    8C DA                     MOV         DX,DS 
06B2    26 FF 5D 1C               CALL        dword ptr ES:0x1c[DI] 
06B6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06B9    89 84 58 04               MOV         word ptr 0x458[SI],AX 
06BD    89 94 5A 04               MOV         word ptr 0x45a[SI],DX 
06C1    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
06C5    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
06C9    31 C9                     XOR         CX,CX 
06CB    39 C8                     CMP         AX,CX 
06CD    75 0F                     JNE         L$64 
06CF    39 CA                     CMP         DX,CX 
06D1    75 0B                     JNE         L$64 
06D3    BB 03 00                  MOV         BX,0x0003 
06D6    89 F0                     MOV         AX,SI 
06D8    8C DA                     MOV         DX,DS 
06DA    0E                        PUSH        CS 
06DB    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
06DE                          L$64:
06DE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06E1    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
06E5    8B 05                     MOV         AX,word ptr [DI] 
06E7    89 46 F6                  MOV         word ptr -0xa[BP],AX 
06EA    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
06ED    89 46 F8                  MOV         word ptr -0x8[BP],AX 
06F0    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
06F3    26 FF B4 56 04            PUSH        word ptr ES:0x456[SI] 
06F8    8D 9C 52 04               LEA         BX,0x452[SI] 
06FC    8C C1                     MOV         CX,ES 
06FE    89 F8                     MOV         AX,DI 
0700    8C DA                     MOV         DX,DS 
0702    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
0705    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0708    85 C0                     TEST        AX,AX 
070A    74 06                     JE          L$65 
070C    BB 03 00                  MOV         BX,0x0003 
070F    E9 01 FF                  JMP         L$53 
0712                          L$65:
0712    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0715    C6 44 01 10               MOV         byte ptr 0x1[SI],0x10 
0719                          L$66:
0719    89 F0                     MOV         AX,SI 
071B    8C DA                     MOV         DX,DS 
071D    0E                        PUSH        CS 
071E    E8 00 00                  CALL        void far HTTPRequest::ResetTimeOutTimer() 
0721    E9 8A FE                  JMP         L$48 
0724                          L$67:
0724    C5 9C 58 04               LDS         BX,dword ptr 0x458[SI] 
0728    C4 3F                     LES         DI,dword ptr [BX] 
072A    89 D8                     MOV         AX,BX 
072C    8C DA                     MOV         DX,DS 
072E    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
0732    84 C0                     TEST        AL,AL 
0734    74 09                     JE          L$68 
0736    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0739    C6 44 01 11               MOV         byte ptr 0x1[SI],0x11 
073D    EB DA                     JMP         L$66 
073F                          L$68:
073F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0742    C5 9C 58 04               LDS         BX,dword ptr 0x458[SI] 
0746    C4 3F                     LES         DI,dword ptr [BX] 
0748    89 D8                     MOV         AX,BX 
074A    8C DA                     MOV         DX,DS 
074C    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
0750    84 C0                     TEST        AL,AL 
0752    75 03                     JNE         L$69 
0754    E9 57 FE                  JMP         L$48 
0757                          L$69:
0757    BB 04 00                  MOV         BX,0x0004 
075A    E9 B6 FE                  JMP         L$53 
075D                          L$70:
075D    1E                        PUSH        DS 
075E    52                        PUSH        DX 
075F    B8 00 00                  MOV         AX,HTTP_DATA1 
0762    50                        PUSH        AX 
0763    B8 1E 00                  MOV         AX,offset L$172 
0766                          L$71:
0766    50                        PUSH        AX 
0767    1E                        PUSH        DS 
0768    56                        PUSH        SI 
0769    0E                        PUSH        CS 
076A    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
076D    83 C4 0C                  ADD         SP,0x000c 
0770    EB 1B                     JMP         L$74 
0772                          L$72:
0772    1E                        PUSH        DS 
0773    52                        PUSH        DX 
0774    B8 00 00                  MOV         AX,HTTP_DATA1 
0777    50                        PUSH        AX 
0778    B8 2F 00                  MOV         AX,offset L$173 
077B    EB E9                     JMP         L$71 
077D                          L$73:
077D    8A 84 9C 06               MOV         AL,byte ptr 0x69c[SI] 
0781    8D 94 52 02               LEA         DX,0x252[SI] 
0785    3C 01                     CMP         AL,0x01 
0787    74 D4                     JE          L$70 
0789    84 C0                     TEST        AL,AL 
078B    74 E5                     JE          L$72 
078D                          L$74:
078D    B8 00 00                  MOV         AX,HTTP_DATA1 
0790    50                        PUSH        AX 
0791    B8 3F 00                  MOV         AX,offset L$174 
0794    50                        PUSH        AX 
0795    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0798    56                        PUSH        SI 
0799    0E                        PUSH        CS 
079A    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
079D    83 C4 08                  ADD         SP,0x0008 
07A0    8D 84 02 02               LEA         AX,0x202[SI] 
07A4    FF 76 FE                  PUSH        word ptr -0x2[BP] 
07A7    50                        PUSH        AX 
07A8    B8 00 00                  MOV         AX,HTTP_DATA1 
07AB    50                        PUSH        AX 
07AC    B8 58 00                  MOV         AX,offset L$175 
07AF    50                        PUSH        AX 
07B0    FF 76 FE                  PUSH        word ptr -0x2[BP] 
07B3    56                        PUSH        SI 
07B4    0E                        PUSH        CS 
07B5    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
07B8    83 C4 0C                  ADD         SP,0x000c 
07BB    B8 00 00                  MOV         AX,HTTP_DATA1 
07BE    50                        PUSH        AX 
07BF    B8 61 00                  MOV         AX,offset L$176 
07C2    50                        PUSH        AX 
07C3    FF 76 FE                  PUSH        word ptr -0x2[BP] 
07C6    56                        PUSH        SI 
07C7    0E                        PUSH        CS 
07C8    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
07CB    83 C4 08                  ADD         SP,0x0008 
07CE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07D1    8B 94 7E 04               MOV         DX,word ptr 0x47e[SI] 
07D5    8B 84 80 04               MOV         AX,word ptr 0x480[SI] 
07D9    85 C0                     TEST        AX,AX 
07DB    75 04                     JNE         L$75 
07DD    85 D2                     TEST        DX,DX 
07DF    74 13                     JE          L$76 
07E1                          L$75:
07E1    89 D3                     MOV         BX,DX 
07E3    8E D8                     MOV         DS,AX 
07E5    80 7F 0C 00               CMP         byte ptr 0xc[BX],0x00 
07E9    74 09                     JE          L$76 
07EB    B8 00 00                  MOV         AX,HTTP_DATA1 
07EE    50                        PUSH        AX 
07EF    B8 7B 00                  MOV         AX,offset L$177 
07F2    EB 07                     JMP         L$77 
07F4                          L$76:
07F4    B8 00 00                  MOV         AX,HTTP_DATA1 
07F7    50                        PUSH        AX 
07F8    B8 92 00                  MOV         AX,offset L$178 
07FB                          L$77:
07FB    50                        PUSH        AX 
07FC    FF 76 FE                  PUSH        word ptr -0x2[BP] 
07FF    56                        PUSH        SI 
0800    0E                        PUSH        CS 
0801    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0804    83 C4 08                  ADD         SP,0x0008 
0807    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
080A    8B 94 7E 04               MOV         DX,word ptr 0x47e[SI] 
080E    8B 84 80 04               MOV         AX,word ptr 0x480[SI] 
0812    85 C0                     TEST        AX,AX 
0814    75 04                     JNE         L$78 
0816    85 D2                     TEST        DX,DX 
0818    74 27                     JE          L$80 
081A                          L$78:
081A    89 D3                     MOV         BX,DX 
081C    8E D8                     MOV         DS,AX 
081E    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
0821    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0824    85 C0                     TEST        AX,AX 
0826    75 04                     JNE         L$79 
0828    85 D2                     TEST        DX,DX 
082A    74 15                     JE          L$80 
082C                          L$79:
082C    50                        PUSH        AX 
082D    52                        PUSH        DX 
082E    B8 00 00                  MOV         AX,HTTP_DATA1 
0831    50                        PUSH        AX 
0832    B8 A4 00                  MOV         AX,offset L$179 
0835    50                        PUSH        AX 
0836    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0839    56                        PUSH        SI 
083A    0E                        PUSH        CS 
083B    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
083E    83 C4 0C                  ADD         SP,0x000c 
0841                          L$80:
0841    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0844    8B 94 7E 04               MOV         DX,word ptr 0x47e[SI] 
0848    8B 84 80 04               MOV         AX,word ptr 0x480[SI] 
084C    85 C0                     TEST        AX,AX 
084E    75 07                     JNE         L$82 
0850    85 D2                     TEST        DX,DX 
0852    75 03                     JNE         L$82 
0854                          L$81:
0854    E9 99 00                  JMP         L$85 
0857                          L$82:
0857    89 D3                     MOV         BX,DX 
0859    8E D8                     MOV         DS,AX 
085B    8B 17                     MOV         DX,word ptr [BX] 
085D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0860    85 C0                     TEST        AX,AX 
0862    75 04                     JNE         L$83 
0864    85 D2                     TEST        DX,DX 
0866    74 EC                     JE          L$81 
0868                          L$83:
0868    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
086B    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
086E    85 C0                     TEST        AX,AX 
0870    75 04                     JNE         L$84 
0872    85 D2                     TEST        DX,DX 
0874    74 7A                     JE          L$85 
0876                          L$84:
0876    FF 77 02                  PUSH        word ptr 0x2[BX] 
0879    FF 37                     PUSH        word ptr [BX] 
087B    B8 00 00                  MOV         AX,HTTP_DATA1 
087E    50                        PUSH        AX 
087F    B8 A7 00                  MOV         AX,offset L$180 
0882    50                        PUSH        AX 
0883    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0886    56                        PUSH        SI 
0887    0E                        PUSH        CS 
0888    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
088B    83 C4 0C                  ADD         SP,0x000c 
088E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0891    C5 9C 7E 04               LDS         BX,dword ptr 0x47e[SI] 
0895    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0898    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
089B    9A 00 00 00 00            CALL        strlen_ 
08A0    50                        PUSH        AX 
08A1    B8 00 00                  MOV         AX,HTTP_DATA1 
08A4    50                        PUSH        AX 
08A5    B8 B8 00                  MOV         AX,offset L$181 
08A8    50                        PUSH        AX 
08A9    FF 76 FE                  PUSH        word ptr -0x2[BP] 
08AC    56                        PUSH        SI 
08AD    0E                        PUSH        CS 
08AE    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
08B1    83 C4 0A                  ADD         SP,0x000a 
08B4    B8 00 00                  MOV         AX,HTTP_DATA1 
08B7    50                        PUSH        AX 
08B8    B8 CB 00                  MOV         AX,offset L$182 
08BB    50                        PUSH        AX 
08BC    FF 76 FE                  PUSH        word ptr -0x2[BP] 
08BF    56                        PUSH        SI 
08C0    0E                        PUSH        CS 
08C1    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
08C4    83 C4 08                  ADD         SP,0x0008 
08C7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08CA    C5 9C 7E 04               LDS         BX,dword ptr 0x47e[SI] 
08CE    FF 77 06                  PUSH        word ptr 0x6[BX] 
08D1    FF 77 04                  PUSH        word ptr 0x4[BX] 
08D4    B8 00 00                  MOV         AX,HTTP_DATA1 
08D7    50                        PUSH        AX 
08D8    B8 CC 00                  MOV         AX,offset L$183 
08DB    50                        PUSH        AX 
08DC    FF 76 FE                  PUSH        word ptr -0x2[BP] 
08DF    56                        PUSH        SI 
08E0    0E                        PUSH        CS 
08E1    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
08E4    83 C4 0C                  ADD         SP,0x000c 
08E7    B8 00 00                  MOV         AX,HTTP_DATA1 
08EA    50                        PUSH        AX 
08EB    B8 CF 00                  MOV         AX,offset L$184 
08EE    EB 07                     JMP         L$86 
08F0                          L$85:
08F0    B8 00 00                  MOV         AX,HTTP_DATA1 
08F3    50                        PUSH        AX 
08F4    B8 D0 00                  MOV         AX,offset L$185 
08F7                          L$86:
08F7    50                        PUSH        AX 
08F8    FF 76 FE                  PUSH        word ptr -0x2[BP] 
08FB    56                        PUSH        SI 
08FC    0E                        PUSH        CS 
08FD    E8 00 00                  CALL        void far HTTPRequest::WriteLine( char const far *, ... ) 
0900    83 C4 08                  ADD         SP,0x0008 
0903    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0906    80 3C 04                  CMP         byte ptr [SI],0x04 
0909    75 03                     JNE         L$88 
090B                          L$87:
090B    E9 A0 FC                  JMP         L$48 
090E                          L$88:
090E    C6 44 01 12               MOV         byte ptr 0x1[SI],0x12 
0912    E9 A7 F8                  JMP         L$11 
0915                          L$89:
0915    89 F0                     MOV         AX,SI 
0917    8C DA                     MOV         DX,DS 
0919    0E                        PUSH        CS 
091A    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
091D    84 C0                     TEST        AL,AL 
091F    74 EA                     JE          L$87 
0921    B8 08 00                  MOV         AX,0x0008 
0924    50                        PUSH        AX 
0925    BB D1 00                  MOV         BX,offset L$186 
0928    B9 00 00                  MOV         CX,HTTP_DATA1 
092B    89 F8                     MOV         AX,DI 
092D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0930    9A 00 00 00 00            CALL        strncmp_ 
0935    85 C0                     TEST        AX,AX 
0937    74 27                     JE          L$92 
0939    B8 08 00                  MOV         AX,0x0008 
093C    50                        PUSH        AX 
093D    BB DA 00                  MOV         BX,offset L$187 
0940    B9 00 00                  MOV         CX,HTTP_DATA1 
0943    89 F8                     MOV         AX,DI 
0945    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0948    9A 00 00 00 00            CALL        strncmp_ 
094D    85 C0                     TEST        AX,AX 
094F    74 0F                     JE          L$92 
0951    BB 07 00                  MOV         BX,0x0007 
0954                          L$90:
0954    89 F0                     MOV         AX,SI 
0956    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0959                          L$91:
0959    0E                        PUSH        CS 
095A    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
095D    E9 5C F8                  JMP         L$11 
0960                          L$92:
0960    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0963    8D 9C 8A 04               LEA         BX,0x48a[SI] 
0967    89 D8                     MOV         AX,BX 
0969    89 CA                     MOV         DX,CX 
096B    8E D9                     MOV         DS,CX 
096D                          L$93:
096D    80 3F 00                  CMP         byte ptr [BX],0x00 
0970    74 0D                     JE          L$95 
0972    80 3F 20                  CMP         byte ptr [BX],0x20 
0975    74 05                     JE          L$94 
0977    80 3F 09                  CMP         byte ptr [BX],0x09 
097A    75 03                     JNE         L$95 
097C                          L$94:
097C    43                        INC         BX 
097D    EB EE                     JMP         L$93 
097F                          L$95:
097F    39 D1                     CMP         CX,DX 
0981    75 04                     JNE         L$96 
0983    39 C3                     CMP         BX,AX 
0985    74 26                     JE          L$97 
0987                          L$96:
0987    8E D9                     MOV         DS,CX 
0989    80 3F 00                  CMP         byte ptr [BX],0x00 
098C    74 1F                     JE          L$97 
098E    8D 84 5C 04               LEA         AX,0x45c[SI] 
0992    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0995    50                        PUSH        AX 
0996    B8 00 00                  MOV         AX,HTTP_DATA1 
0999    50                        PUSH        AX 
099A    B8 E3 00                  MOV         AX,offset L$188 
099D    50                        PUSH        AX 
099E    51                        PUSH        CX 
099F    53                        PUSH        BX 
09A0    9A 00 00 00 00            CALL        sscanf_ 
09A5    83 C4 0C                  ADD         SP,0x000c 
09A8    3D 01 00                  CMP         AX,0x0001 
09AB    74 05                     JE          L$98 
09AD                          L$97:
09AD    BB 08 00                  MOV         BX,0x0008 
09B0    EB A2                     JMP         L$90 
09B2                          L$98:
09B2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09B5    C6 44 01 13               MOV         byte ptr 0x1[SI],0x13 
09B9    C7 84 86 06 FF FF         MOV         word ptr 0x686[SI],0xffff 
09BF    C7 84 88 06 FF FF         MOV         word ptr 0x688[SI],0xffff 
09C5    88 A4 96 06               MOV         byte ptr 0x696[SI],AH 
09C9    88 A4 5E 04               MOV         byte ptr 0x45e[SI],AH 
09CD    E9 DE FB                  JMP         L$48 
09D0                          L$99:
09D0    89 F0                     MOV         AX,SI 
09D2    8C DA                     MOV         DX,DS 
09D4    0E                        PUSH        CS 
09D5    E8 00 00                  CALL        bool far HTTPRequest::ReadLine() 
09D8    84 C0                     TEST        AL,AL 
09DA    75 03                     JNE         L$101 
09DC                          L$100:
09DC    E9 CF FB                  JMP         L$48 
09DF                          L$101:
09DF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09E2    80 BC 82 04 00            CMP         byte ptr 0x482[SI],0x00 
09E7    75 25                     JNE         L$104 
09E9    8B 84 88 06               MOV         AX,word ptr 0x688[SI] 
09ED    0B 84 86 06               OR          AX,word ptr 0x686[SI] 
09F1    75 0A                     JNE         L$102 
09F3    BB 06 00                  MOV         BX,0x0006 
09F6    89 F0                     MOV         AX,SI 
09F8    8C DA                     MOV         DX,DS 
09FA    E9 1B FC                  JMP         L$54 
09FD                          L$102:
09FD    80 BC 96 06 00            CMP         byte ptr 0x696[SI],0x00 
0A02    75 03                     JNE         L$103 
0A04    E9 9A FC                  JMP         L$62 
0A07                          L$103:
0A07    C6 44 01 16               MOV         byte ptr 0x1[SI],0x16 
0A0B    E9 1F FC                  JMP         L$58 
0A0E                          L$104:
0A0E    B8 0A 00                  MOV         AX,0x000a 
0A11    50                        PUSH        AX 
0A12    BB E7 00                  MOV         BX,offset L$189 
0A15    B9 00 00                  MOV         CX,HTTP_DATA1 
0A18    89 F8                     MOV         AX,DI 
0A1A    8C DA                     MOV         DX,DS 
0A1C    9A 00 00 00 00            CALL        strnicmp_ 
0A21    85 C0                     TEST        AX,AX 
0A23    74 03                     JE          L$105 
0A25    E9 BB 00                  JMP         L$109 
0A28                          L$105:
0A28    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A2B    8B 84 5C 04               MOV         AX,word ptr 0x45c[SI] 
0A2F    3D 2D 01                  CMP         AX,0x012d 
0A32    74 0F                     JE          L$106 
0A34    3D 2E 01                  CMP         AX,0x012e 
0A37    74 0A                     JE          L$106 
0A39    3D 33 01                  CMP         AX,0x0133 
0A3C    74 05                     JE          L$106 
0A3E    3D 34 01                  CMP         AX,0x0134 
0A41    75 99                     JNE         L$100 
0A43                          L$106:
0A43    89 F0                     MOV         AX,SI 
0A45    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0A48    0E                        PUSH        CS 
0A49    E8 00 00                  CALL        void far HTTPRequest::Stop() 
0A4C    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0A4F    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0A52    8D BC 8C 04               LEA         DI,0x48c[SI] 
0A56    B8 08 00                  MOV         AX,0x0008 
0A59    50                        PUSH        AX 
0A5A    BB F2 00                  MOV         BX,offset L$190 
0A5D    B9 00 00                  MOV         CX,HTTP_DATA1 
0A60    89 F8                     MOV         AX,DI 
0A62    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0A65    9A 00 00 00 00            CALL        strnicmp_ 
0A6A    85 C0                     TEST        AX,AX 
0A6C    75 58                     JNE         L$108 
0A6E    B8 07 00                  MOV         AX,0x0007 
0A71    50                        PUSH        AX 
0A72    8D 44 02                  LEA         AX,0x2[SI] 
0A75    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0A78    BB FB 00                  MOV         BX,offset L$191 
0A7B    B9 00 00                  MOV         CX,HTTP_DATA1 
0A7E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0A81    9A 00 00 00 00            CALL        strnicmp_ 
0A86    85 C0                     TEST        AX,AX 
0A88    75 3C                     JNE         L$108 
0A8A    8D 5D 08                  LEA         BX,0x8[DI] 
0A8D    8D 44 09                  LEA         AX,0x9[SI] 
0A90    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0A93    89 CA                     MOV         DX,CX 
0A95    9A 00 00 00 00            CALL        strcmp_ 
0A9A    85 C0                     TEST        AX,AX 
0A9C    75 18                     JNE         L$107 
0A9E    89 FB                     MOV         BX,DI 
0AA0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0AA3    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0AA6    89 CA                     MOV         DX,CX 
0AA8    9A 00 00 00 00            CALL        strcpy_ 
0AAD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0AB0    C6 04 05                  MOV         byte ptr [SI],0x05 
0AB3    E9 F8 FA                  JMP         L$48 
0AB6                          L$107:
0AB6    8D 5D 05                  LEA         BX,0x5[DI] 
0AB9    8D 45 04                  LEA         AX,0x4[DI] 
0ABC    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0ABF    89 CA                     MOV         DX,CX 
0AC1    9A 00 00 00 00            CALL        strcpy_ 
0AC6                          L$108:
0AC6    31 C0                     XOR         AX,AX 
0AC8    50                        PUSH        AX 
0AC9    50                        PUSH        AX 
0ACA    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0ACD    57                        PUSH        DI 
0ACE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0AD1    8A 84 9C 06               MOV         AL,byte ptr 0x69c[SI] 
0AD5    98                        CBW         
0AD6    89 C3                     MOV         BX,AX 
0AD8    89 F0                     MOV         AX,SI 
0ADA    8C DA                     MOV         DX,DS 
0ADC    0E                        PUSH        CS 
0ADD    E8 00 00                  CALL        void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * ) 
0AE0    E9 CB FA                  JMP         L$48 
0AE3                          L$109:
0AE3    B8 0F 00                  MOV         AX,0x000f 
0AE6    50                        PUSH        AX 
0AE7    BB 03 01                  MOV         BX,offset L$192 
0AEA    B9 00 00                  MOV         CX,HTTP_DATA1 
0AED    89 F8                     MOV         AX,DI 
0AEF    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0AF2    9A 00 00 00 00            CALL        strnicmp_ 
0AF7    85 C0                     TEST        AX,AX 
0AF9    75 32                     JNE         L$110 
0AFB    B8 0A 00                  MOV         AX,0x000a 
0AFE    50                        PUSH        AX 
0AFF    8D 84 91 04               LEA         AX,0x491[SI] 
0B03    31 DB                     XOR         BX,BX 
0B05    31 C9                     XOR         CX,CX 
0B07    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B0A    9A 00 00 00 00            CALL        strtol_ 
0B0F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B12    89 84 86 06               MOV         word ptr 0x686[SI],AX 
0B16    89 94 88 06               MOV         word ptr 0x688[SI],DX 
0B1A    8B 94 86 06               MOV         DX,word ptr 0x686[SI] 
0B1E    8B 84 88 06               MOV         AX,word ptr 0x688[SI] 
0B22    89 94 8A 06               MOV         word ptr 0x68a[SI],DX 
0B26    89 84 8C 06               MOV         word ptr 0x68c[SI],AX 
0B2A    E9 81 FA                  JMP         L$48 
0B2D                          L$110:
0B2D    BB 13 01                  MOV         BX,offset L$193 
0B30    B9 00 00                  MOV         CX,HTTP_DATA1 
0B33    89 F8                     MOV         AX,DI 
0B35    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B38    9A 00 00 00 00            CALL        stricmp_ 
0B3D    85 C0                     TEST        AX,AX 
0B3F    75 0B                     JNE         L$111 
0B41    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B44    C6 84 96 06 01            MOV         byte ptr 0x696[SI],0x01 
0B49    E9 62 FA                  JMP         L$48 
0B4C                          L$111:
0B4C    B8 0D 00                  MOV         AX,0x000d 
0B4F    50                        PUSH        AX 
0B50    BB 2E 01                  MOV         BX,offset L$194 
0B53    B9 00 00                  MOV         CX,HTTP_DATA1 
0B56    89 F8                     MOV         AX,DI 
0B58    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B5B    9A 00 00 00 00            CALL        strnicmp_ 
0B60    85 C0                     TEST        AX,AX 
0B62    74 03                     JE          L$113 
0B64                          L$112:
0B64    E9 47 FA                  JMP         L$48 
0B67                          L$113:
0B67    B8 20 00                  MOV         AX,0x0020 
0B6A    50                        PUSH        AX 
0B6B    8D 9C 90 04               LEA         BX,0x490[SI] 
0B6F    8D 84 5E 04               LEA         AX,0x45e[SI] 
0B73    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0B76    89 CA                     MOV         DX,CX 
0B78    9A 00 00 00 00            CALL        strncpy_ 
0B7D    EB E5                     JMP         L$112 
0B7F                          L$114:
0B7F    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0B82    3C 10                     CMP         AL,0x10 
0B84    72 20                     JB          L$119 
0B86    77 03                     JA          L$115 
0B88    E9 99 FB                  JMP         L$67 
0B8B                          L$115:
0B8B    8D BC 82 04               LEA         DI,0x482[SI] 
0B8F    3C 13                     CMP         AL,0x13 
0B91    75 03                     JNE         L$116 
0B93    E9 3A FE                  JMP         L$99 
0B96                          L$116:
0B96    3C 12                     CMP         AL,0x12 
0B98    75 03                     JNE         L$117 
0B9A    E9 78 FD                  JMP         L$89 
0B9D                          L$117:
0B9D    3C 11                     CMP         AL,0x11 
0B9F    75 03                     JNE         L$118 
0BA1    E9 D9 FB                  JMP         L$73 
0BA4                          L$118:
0BA4    EB BE                     JMP         L$112 
0BA6                          L$119:
0BA6    3C 0F                     CMP         AL,0x0f 
0BA8    75 03                     JNE         L$120 
0BAA    E9 FA FA                  JMP         L$63 
0BAD                          L$120:
0BAD    3C 0D                     CMP         AL,0x0d 
0BAF    75 03                     JNE         L$121 
0BB1    E9 B2 FA                  JMP         L$59 
0BB4                          L$121:
0BB4    3C 0C                     CMP         AL,0x0c 
0BB6    75 03                     JNE         L$122 
0BB8    E9 0E FA                  JMP         L$49 
0BBB                          L$122:
0BBB    EB A7                     JMP         L$112 

Routine Size: 1643 bytes,    Routine Base: HTTP_TEXT + 0552

0BBD                          bool far HTTPRequest::ReadLine():
0BBD    53                        PUSH        BX 
0BBE    51                        PUSH        CX 
0BBF    56                        PUSH        SI 
0BC0    57                        PUSH        DI 
0BC1    55                        PUSH        BP 
0BC2    89 E5                     MOV         BP,SP 
0BC4    83 EC 08                  SUB         SP,0x0008 
0BC7    89 C6                     MOV         SI,AX 
0BC9    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0BCC    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0BD0    8E DA                     MOV         DS,DX 
0BD2    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0BD6    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0BDA    85 C0                     TEST        AX,AX 
0BDC    75 04                     JNE         L$123 
0BDE    85 D2                     TEST        DX,DX 
0BE0    74 53                     JE          L$127 
0BE2                          L$123:
0BE2    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0BE5    C5 BC 58 04               LDS         DI,dword ptr 0x458[SI] 
0BE9    8B 05                     MOV         AX,word ptr [DI] 
0BEB    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0BEE    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0BF1    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0BF4    B8 01 00                  MOV         AX,0x0001 
0BF7    50                        PUSH        AX 
0BF8    8D 9C 82 04               LEA         BX,0x482[SI] 
0BFC    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0BFF    26 03 9C 82 06            ADD         BX,word ptr ES:0x682[SI] 
0C04    8C C1                     MOV         CX,ES 
0C06    89 F8                     MOV         AX,DI 
0C08    8C DA                     MOV         DX,DS 
0C0A    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
0C0D    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0C10    85 C0                     TEST        AX,AX 
0C12    75 03                     JNE         L$125 
0C14                          L$124:
0C14    E9 A5 F5                  JMP         L$11 
0C17                          L$125:
0C17    7D 20                     JGE         L$128 
0C19    B8 00 00                  MOV         AX,HTTP_DATA1 
0C1C    50                        PUSH        AX 
0C1D    B8 3C 01                  MOV         AX,offset L$195 
0C20    50                        PUSH        AX 
0C21    9A 00 00 00 00            CALL        printf_ 
0C26    83 C4 04                  ADD         SP,0x0004 
0C29    BB 06 00                  MOV         BX,0x0006 
0C2C    89 F0                     MOV         AX,SI 
0C2E    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0C31                          L$126:
0C31    0E                        PUSH        CS 
0C32    E8 00 00                  CALL        void far HTTPRequest::MarkError( HTTPRequest::InternalStatus ) 
0C35                          L$127:
0C35    30 C0                     XOR         AL,AL 
0C37    EB DB                     JMP         L$124 
0C39                          L$128:
0C39    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0C3C    8B 84 82 06               MOV         AX,word ptr 0x682[SI] 
0C40    3D 00 02                  CMP         AX,0x0200 
0C43    7C 0E                     JL          L$129 
0C45    C6 84 81 06 00            MOV         byte ptr 0x681[SI],0x00 
0C4A    BB 06 00                  MOV         BX,0x0006 
0C4D    89 F0                     MOV         AX,SI 
0C4F    8C DA                     MOV         DX,DS 
0C51    EB DE                     JMP         L$126 
0C53                          L$129:
0C53    89 C3                     MOV         BX,AX 
0C55    01 F3                     ADD         BX,SI 
0C57    8A 87 82 04               MOV         AL,byte ptr 0x482[BX] 
0C5B    3C 0A                     CMP         AL,0x0a 
0C5D    75 2B                     JNE         L$132 
0C5F    C6 87 82 04 00            MOV         byte ptr 0x482[BX],0x00 
0C64    8B 84 82 06               MOV         AX,word ptr 0x682[SI] 
0C68    3D 01 00                  CMP         AX,0x0001 
0C6B    7C 10                     JL          L$130 
0C6D    89 F3                     MOV         BX,SI 
0C6F    01 C3                     ADD         BX,AX 
0C71    80 BF 81 04 0D            CMP         byte ptr 0x481[BX],0x0d 
0C76    75 05                     JNE         L$130 
0C78    C6 87 81 04 00            MOV         byte ptr 0x481[BX],0x00 
0C7D                          L$130:
0C7D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0C80                          L$131:
0C80    C7 84 82 06 00 00         MOV         word ptr 0x682[SI],0x0000 
0C86    B0 01                     MOV         AL,0x01 
0C88    EB 8A                     JMP         L$124 
0C8A                          L$132:
0C8A    84 C0                     TEST        AL,AL 
0C8C    74 F2                     JE          L$131 
0C8E    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0C92    74 0B                     JE          L$134 
0C94    81 BC 82 06 FF 01         CMP         word ptr 0x682[SI],0x01ff 
0C9A    7C 03                     JL          L$134 
0C9C                          L$133:
0C9C    E9 43 FF                  JMP         L$123 
0C9F                          L$134:
0C9F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0CA2    FF 84 82 06               INC         word ptr 0x682[SI] 
0CA6    EB F4                     JMP         L$133 
0CA8                          L$135:
0CA8    DA 0C                                           DW	offset L$136
0CAA    E0 0C                                           DW	offset L$137
0CAC    E6 0C                                           DW	offset L$138
0CAE    EC 0C                                           DW	offset L$139
0CB0    F2 0C                                           DW	offset L$140
0CB2    F8 0C                                           DW	offset L$141
0CB4    FE 0C                                           DW	offset L$142
0CB6    04 0D                                           DW	offset L$143
0CB8    0A 0D                                           DW	offset L$144
0CBA    16 0D                                           DW	offset L$146
0CBC    10 0D                                           DW	offset L$145

Routine Size: 257 bytes,    Routine Base: HTTP_TEXT + 0BBD

0CBE                          char const far * far HTTPRequest::GetStatusString():
0CBE    53                        PUSH        BX 
0CBF    89 C3                     MOV         BX,AX 
0CC1    8E DA                     MOV         DS,DX 
0CC3    8A 07                     MOV         AL,byte ptr [BX] 
0CC5    3C 02                     CMP         AL,0x02 
0CC7    72 6D                     JB          L$149 
0CC9    76 6E                     JBE         L$150 
0CCB    3C 05                     CMP         AL,0x05 
0CCD    74 72                     JE          L$152 
0CCF    3C 04                     CMP         AL,0x04 
0CD1    74 49                     JE          L$147 
0CD3    3C 03                     CMP         AL,0x03 
0CD5    74 78                     JE          L$155 
0CD7    E9 CD 00                  JMP         L$166 
0CDA                          L$136:
0CDA    B8 4B 01                  MOV         AX,offset L$196 
0CDD    E9 CA 00                  JMP         L$167 
0CE0                          L$137:
0CE0    B8 58 01                  MOV         AX,offset L$197 
0CE3    E9 C4 00                  JMP         L$167 
0CE6                          L$138:
0CE6    B8 69 01                  MOV         AX,offset L$198 
0CE9    E9 BE 00                  JMP         L$167 
0CEC                          L$139:
0CEC    B8 7F 01                  MOV         AX,offset L$199 
0CEF    E9 B8 00                  JMP         L$167 
0CF2                          L$140:
0CF2    B8 97 01                  MOV         AX,offset L$200 
0CF5    E9 B2 00                  JMP         L$167 
0CF8                          L$141:
0CF8    B8 B1 01                  MOV         AX,offset L$201 
0CFB    E9 AC 00                  JMP         L$167 
0CFE                          L$142:
0CFE    B8 CE 01                  MOV         AX,offset L$202 
0D01    E9 A6 00                  JMP         L$167 
0D04                          L$143:
0D04    B8 E7 01                  MOV         AX,offset L$203 
0D07    E9 A0 00                  JMP         L$167 
0D0A                          L$144:
0D0A    B8 03 02                  MOV         AX,offset L$204 
0D0D    E9 9A 00                  JMP         L$167 
0D10                          L$145:
0D10    B8 19 02                  MOV         AX,offset L$205 
0D13    E9 94 00                  JMP         L$167 
0D16                          L$146:
0D16    B8 33 02                  MOV         AX,offset L$206 
0D19    E9 8E 00                  JMP         L$167 
0D1C                          L$147:
0D1C    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0D1F    FE C8                     DEC         AL 
0D21    3C 0A                     CMP         AL,0x0a 
0D23    77 59                     JA          L$159 
0D25    30 E4                     XOR         AH,AH 
0D27    89 C3                     MOV         BX,AX 
0D29    D1 E3                     SHL         BX,0x01 
0D2B    2E FF A7 A8 0C            JMP         word ptr CS:L$135[BX] 
0D30                          L$148:
0D30    B8 48 02                  MOV         AX,offset L$207 
0D33    E9 74 00                  JMP         L$167 
0D36                          L$149:
0D36    E9 66 00                  JMP         L$165 
0D39                          L$150:
0D39    EB 4A                     JMP         L$161 
0D3B                          L$151:
0D3B    B8 64 02                  MOV         AX,offset L$208 
0D3E    E9 69 00                  JMP         L$167 
0D41                          L$152:
0D41    EB 57                     JMP         L$164 
0D43                          L$153:
0D43    B8 79 02                  MOV         AX,offset L$209 
0D46    E9 61 00                  JMP         L$167 
0D49                          L$154:
0D49    B8 89 02                  MOV         AX,offset L$210 
0D4C    E9 5B 00                  JMP         L$167 
0D4F                          L$155:
0D4F    EB 44                     JMP         L$163 
0D51                          L$156:
0D51    B8 9B 02                  MOV         AX,offset L$211 
0D54    E9 53 00                  JMP         L$167 
0D57                          L$157:
0D57    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0D5A    88 C4                     MOV         AH,AL 
0D5C    3C 10                     CMP         AL,0x10 
0D5E    72 12                     JB          L$158 
0D60    76 E1                     JBE         L$153 
0D62    3C 12                     CMP         AL,0x12 
0D64    72 DD                     JB          L$153 
0D66    76 E1                     JBE         L$154 
0D68    3C 14                     CMP         AL,0x14 
0D6A    74 E5                     JE          L$156 
0D6C    3C 13                     CMP         AL,0x13 
0D6E    74 D9                     JE          L$154 
0D70    EB 35                     JMP         L$166 
0D72                          L$158:
0D72    3C 0F                     CMP         AL,0x0f 
0D74    74 C5                     JE          L$151 
0D76    3C 0D                     CMP         AL,0x0d 
0D78    74 B6                     JE          L$148 
0D7A    3C 0C                     CMP         AL,0x0c 
0D7C    74 B2                     JE          L$148 
0D7E                          L$159:
0D7E    EB 27                     JMP         L$166 
0D80                          L$160:
0D80    B8 AD 02                  MOV         AX,offset L$212 
0D83    EB 25                     JMP         L$167 
0D85                          L$161:
0D85    80 7F 01 14               CMP         byte ptr 0x1[BX],0x14 
0D89    75 05                     JNE         L$162 
0D8B    B8 B5 02                  MOV         AX,offset L$213 
0D8E    EB 1A                     JMP         L$167 
0D90                          L$162:
0D90    B8 C7 02                  MOV         AX,offset L$214 
0D93    EB 15                     JMP         L$167 
0D95                          L$163:
0D95    B8 D4 02                  MOV         AX,offset L$215 
0D98    EB 10                     JMP         L$167 
0D9A                          L$164:
0D9A    B8 DD 02                  MOV         AX,offset L$216 
0D9D    EB 0B                     JMP         L$167 
0D9F                          L$165:
0D9F    3C 01                     CMP         AL,0x01 
0DA1    74 B4                     JE          L$157 
0DA3    84 C0                     TEST        AL,AL 
0DA5    74 D9                     JE          L$160 
0DA7                          L$166:
0DA7    B8 EF 02                  MOV         AX,offset L$217 
0DAA                          L$167:
0DAA    BA 00 00                  MOV         DX,HTTP_DATA1 
0DAD    5B                        POP         BX 
0DAE    CB                        RETF        

Routine Size: 241 bytes,    Routine Base: HTTP_TEXT + 0CBE

No disassembly errors

List of external references

SYMBOL
-------
atoi_			0350 
bool far HTTPRequest::ReadLine()
			05BD 0634 091B 09D6 
bool far HTTPRequest::SendPendingWrites()
			059B 
clock_			01CB 0575 
getenv_			0245 
NetworkDriver far * far Platform::network
			0506 05CC 0669 06AA 
printf_			0C22 
sscanf_			09A1 
strchr_			026C 033E 
strcmp_			0A96 
strcpy_			01FF 0AA9 0AC2 
stricmp_		0B39 
strlen_			089C 
strncmp_		0931 0949 
strncpy_		028C 02B6 02E4 02FE 0B79 
strnicmp_		0233 038E 0A1D 0A66 0A82 0AF3 0B5C 
strstr_			0318 
strtol_			064A 0B0B 
void far HTTPRequest::MarkError( HTTPRequest::InternalStatus )
			00C3 019B 03A8 042D 061A 06DC 095B 0C33 
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			0ADE 
void far HTTPRequest::Reset()
			0221 
void far HTTPRequest::ResetTimeOutTimer()
			037A 043B 071F 
void far HTTPRequest::Stop()
			049F 0A4A 
void far HTTPRequest::WriteLine( char const far *, ... )
			076B 079B 07B6 07C9 0802 083C 0889 08AF 08C2 08E2 08FE 
vsnprintf_		00A2 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: HTTP_DATA1 BYTE USE16 000002FD bytes
0000                          L$168:
0000    68 74 74 70 3A 2F 2F 00                         http://.
0008                          L$169:
0008    48 54 54 50 5F 50 52 4F 58 59 00                HTTP_PROXY.
0013                          L$170:
0013    23 00                                           #.
0015                          L$171:
0015    68 74 74 70 73 3A 2F 2F 00                      https://.
001E                          L$172:
001E    50 4F 53 54 20 25 73 20 48 54 54 50 2F 31 2E 31 POST %s HTTP/1.1
002E    00                                              .
002F                          L$173:
002F    47 45 54 20 25 73 20 48 54 54 50 2F 31 2E 31 00 GET %s HTTP/1.1.
003F                          L$174:
003F    55 73 65 72 2D 41 67 65 6E 74 3A 20 4D 69 63 72 User-Agent: Micr
004F    6F 57 65 62 20 32 2E 31 00                      oWeb 2.1.
0058                          L$175:
0058    48 6F 73 74 3A 20 25 73 00                      Host: %s.
0061                          L$176:
0061    41 63 63 65 70 74 2D 45 6E 63 6F 64 69 6E 67 3A Accept-Encoding:
0071    20 69 64 65 6E 74 69 74 79 00                    identity.
007B                          L$177:
007B    43 6F 6E 6E 65 63 74 69 6F 6E 3A 20 6B 65 65 70 Connection: keep
008B    2D 61 6C 69 76 65 00                            -alive.
0092                          L$178:
0092    43 6F 6E 6E 65 63 74 69 6F 6E 3A 20 63 6C 6F 73 Connection: clos
00A2    65 00                                           e.
00A4                          L$179:
00A4    25 73 00                                        %s.
00A7                          L$180:
00A7    43 6F 6E 74 65 6E 74 2D 54 79 70 65 3A 20 25 73 Content-Type: %s
00B7    00                                              .
00B8                          L$181:
00B8    43 6F 6E 74 65 6E 74 2D 4C 65 6E 67 74 68 3A 20 Content-Length: 
00C8    25 64 00                                        %d.
00CB                          L$182:
00CB    00                                              .
00CC                          L$183:
00CC    25 73 00                                        %s.
00CF                          L$184:
00CF    00                                              .
00D0                          L$185:
00D0    00                                              .
00D1                          L$186:
00D1    48 54 54 50 2F 31 2E 30 00                      HTTP/1.0.
00DA                          L$187:
00DA    48 54 54 50 2F 31 2E 31 00                      HTTP/1.1.
00E3                          L$188:
00E3    25 33 64 00                                     %3d.
00E7                          L$189:
00E7    4C 6F 63 61 74 69 6F 6E 3A 20 00                Location: .
00F2                          L$190:
00F2    68 74 74 70 73 3A 2F 2F 00                      https://.
00FB                          L$191:
00FB    68 74 74 70 3A 2F 2F 00                         http://.
0103                          L$192:
0103    43 6F 6E 74 65 6E 74 2D 4C 65 6E 67 74 68 3A 00 Content-Length:.
0113                          L$193:
0113    54 72 61 6E 73 66 65 72 2D 45 6E 63 6F 64 69 6E Transfer-Encodin
0123    67 3A 20 63 68 75 6E 6B 65 64 00                g: chunked.
012E                          L$194:
012E    43 6F 6E 74 65 6E 74 2D 54 79 70 65 3A 00       Content-Type:.
013C                          L$195:
013C    52 65 63 65 69 76 65 20 65 72 72 6F 72 0A 00    Receive error..
014B                          L$196:
014B    49 6E 76 61 6C 69 64 20 70 6F 72 74 00          Invalid port.
0158                          L$197:
0158    49 6E 76 61 6C 69 64 20 70 72 6F 74 6F 63 6F 6C Invalid protocol
0168    00                                              .
0169                          L$198:
0169    53 6F 63 6B 65 74 20 63 72 65 61 74 69 6F 6E 20 Socket creation 
0179    65 72 72 6F 72 00                               error.
017F                          L$199:
017F    53 6F 63 6B 65 74 20 63 6F 6E 6E 65 63 74 69 6F Socket connectio
018F    6E 20 65 72 72 6F 72 00                         n error.
0197                          L$200:
0197    45 72 72 6F 72 20 73 65 6E 64 69 6E 67 20 48 54 Error sending HT
01A7    54 50 20 68 65 61 64 65 72 00                   TP header.
01B1                          L$201:
01B1    45 72 72 6F 72 20 72 65 63 65 69 76 69 6E 67 20 Error receiving 
01C1    48 54 54 50 20 63 6F 6E 74 65 6E 74 00          HTTP content.
01CE                          L$202:
01CE    55 6E 73 75 70 70 6F 72 74 65 64 20 48 54 54 50 Unsupported HTTP
01DE    20 76 65 72 73 69 6F 6E 00                       version.
01E7                          L$203:
01E7    4D 61 6C 66 6F 72 6D 65 64 20 48 54 54 50 20 76 Malformed HTTP v
01F7    65 72 73 69 6F 6E 20 6C 69 6E 65 00             ersion line.
0203                          L$204:
0203    45 72 72 6F 72 20 77 72 69 74 69 6E 67 20 68 65 Error writing he
0213    61 64 65 72 73 00                               aders.
0219                          L$205:
0219    45 72 72 6F 72 20 72 65 73 6F 6C 76 69 6E 67 20 Error resolving 
0229    68 6F 73 74 20 6E 61 6D 65 00                   host name.
0233                          L$206:
0233    43 6F 6E 6E 65 63 74 69 6F 6E 20 74 69 6D 65 64 Connection timed
0243    20 6F 75 74 00                                   out.
0248                          L$207:
0248    52 65 73 6F 6C 76 69 6E 67 20 68 6F 73 74 20 6E Resolving host n
0258    61 6D 65 20 76 69 61 20 44 4E 53 00             ame via DNS.
0264                          L$208:
0264    43 6F 6E 6E 65 63 74 69 6E 67 20 74 6F 20 73 65 Connecting to se
0274    72 76 65 72 00                                  rver.
0279                          L$209:
0279    53 65 6E 64 69 6E 67 20 68 65 61 64 65 72 73 00 Sending headers.
0289                          L$210:
0289    52 65 63 65 69 76 69 6E 67 20 68 65 61 64 65 72 Receiving header
0299    73 00                                           s.
029B                          L$211:
029B    52 65 63 65 69 76 69 6E 67 20 63 6F 6E 74 65 6E Receiving conten
02AB    74 00                                           t.
02AD                          L$212:
02AD    53 74 6F 70 70 65 64 00                         Stopped.
02B5                          L$213:
02B5    52 65 63 65 69 76 69 6E 67 20 63 6F 6E 74 65 6E Receiving conten
02C5    74 00                                           t.
02C7                          L$214:
02C7    44 6F 77 6E 6C 6F 61 64 69 6E 67 3F 00          Downloading?.
02D4                          L$215:
02D4    46 69 6E 69 73 68 65 64 00                      Finished.
02DD                          L$216:
02DD    55 6E 73 75 70 70 6F 72 74 65 64 20 48 54 54 50 Unsupported HTTP
02ED    53 00                                           S.
02EF                          L$217:
02EF    55 6E 6B 6E 6F 77 6E 20 73 74 61 74 65 00       Unknown state.

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000005 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00                                  amp;.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far HTTPRequest::ReadLine()
			HTTP_TEXT		00000BBD
bool far HTTPRequest::SendPendingWrites()
			HTTP_TEXT		00000113
char const far * far HTTPRequest::GetStatusString()
			HTTP_TEXT		00000CBE
far HTTPRequest::HTTPRequest()
			HTTP_TEXT		00000000
int unsigned far HTTPRequest::ReadData( char far *, int unsigned )
			HTTP_TEXT		000003B3
void far HTTPRequest::MarkError( HTTPRequest::InternalStatus )
			HTTP_TEXT		00000545
void far HTTPRequest::Open( HTTPRequest::RequestType, char far *, HTTPOptions far * )
			HTTP_TEXT		000001E2
void far HTTPRequest::Reset()
			HTTP_TEXT		00000036
void far HTTPRequest::ResetTimeOutTimer()
			HTTP_TEXT		000001C4
void far HTTPRequest::Stop()
			HTTP_TEXT		000004D4
void far HTTPRequest::Update()
			HTTP_TEXT		00000552
void far HTTPRequest::WriteLine( char const far *, ... )
			HTTP_TEXT		00000066
