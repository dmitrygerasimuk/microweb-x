Module: F:\DOS\MICROWEB\dev\src\Nodes\Status.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Status_TEXT BYTE USE16 000005D7 bytes
0000                          void far FormatStatusByteValue( char far *, int, char const far * far &, long ):
0000    51                        PUSH        CX 
0001    56                        PUSH        SI 
0002    57                        PUSH        DI 
0003    55                        PUSH        BP 
0004    89 E5                     MOV         BP,SP 
0006    83 EC 06                  SUB         SP,0x0006 
0009    50                        PUSH        AX 
000A    52                        PUSH        DX 
000B    53                        PUSH        BX 
000C    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
000F    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0012    8B 76 10                  MOV         SI,word ptr 0x10[BP] 
0015    85 F6                     TEST        SI,SI 
0017    7D 09                     JGE         L$1 
0019    C7 46 0E 00 00            MOV         word ptr 0xe[BP],0x0000 
001E    31 F6                     XOR         SI,SI 
0020    EB 0D                     JMP         L$2 
0022                          L$1:
0022    85 F6                     TEST        SI,SI 
0024    7C 09                     JL          L$2 
0026    75 32                     JNE         L$3 
0028    81 7E 0E E8 03            CMP         word ptr 0xe[BP],0x03e8 
002D    73 2B                     JAE         L$3 
002F                          L$2:
002F    56                        PUSH        SI 
0030    FF 76 0E                  PUSH        word ptr 0xe[BP] 
0033    B8 00 00                  MOV         AX,Status_DATA2 
0036    50                        PUSH        AX 
0037    B8 00 00                  MOV         AX,offset L$34 
003A    50                        PUSH        AX 
003B    FF 76 F4                  PUSH        word ptr -0xc[BP] 
003E    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0041    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0044    9A 00 00 00 00            CALL        snprintf_ 
0049    83 C4 0E                  ADD         SP,0x000e 
004C    8E DA                     MOV         DS,DX 
004E    C7 07 05 00               MOV         word ptr [BX],offset L$35 
0052    C7 47 02 00 00            MOV         word ptr 0x2[BX],Status_DATA2 
0057    E9 AC 00                  JMP         L$8 
005A                          L$3:
005A    C7 46 FC E8 03            MOV         word ptr -0x4[BP],0x03e8 
005F    31 FF                     XOR         DI,DI 
0061    8E DA                     MOV         DS,DX 
0063    C7 07 07 00               MOV         word ptr [BX],offset L$36 
0067    C7 47 02 00 00            MOV         word ptr 0x2[BX],Status_DATA2 
006C    83 FE 0F                  CMP         SI,0x000f 
006F    7F 09                     JG          L$4 
0071    75 18                     JNE         L$5 
0073    81 7E 0E 40 42            CMP         word ptr 0xe[BP],0x4240 
0078    72 11                     JB          L$5 
007A                          L$4:
007A    C7 46 FC 40 42            MOV         word ptr -0x4[BP],0x4240 
007F    BF 0F 00                  MOV         DI,0x000f 
0082    C7 07 0A 00               MOV         word ptr [BX],offset L$37 
0086    C7 47 02 00 00            MOV         word ptr 0x2[BX],Status_DATA2 
008B                          L$5:
008B    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
008E    89 F2                     MOV         DX,SI 
0090    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0093    89 F9                     MOV         CX,DI 
0095    9A 00 00 00 00            CALL        __I4D 
009A    89 46 FA                  MOV         word ptr -0x6[BP],AX 
009D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
00A0    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
00A3    89 F2                     MOV         DX,SI 
00A5    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
00A8    89 F9                     MOV         CX,DI 
00AA    9A 00 00 00 00            CALL        __I4D 
00AF    89 CA                     MOV         DX,CX 
00B1    89 D8                     MOV         AX,BX 
00B3    BB 64 00                  MOV         BX,0x0064 
00B6    31 C9                     XOR         CX,CX 
00B8    9A 00 00 00 00            CALL        __I4M 
00BD    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
00C0    89 F9                     MOV         CX,DI 
00C2    9A 00 00 00 00            CALL        __I4D 
00C7    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
00CB    7F 09                     JG          L$6 
00CD    75 16                     JNE         L$7 
00CF    81 7E FA E7 03            CMP         word ptr -0x6[BP],0x03e7 
00D4    76 0F                     JBE         L$7 
00D6                          L$6:
00D6    C7 46 FA E7 03            MOV         word ptr -0x6[BP],0x03e7 
00DB    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
00E0    B8 63 00                  MOV         AX,0x0063 
00E3    31 D2                     XOR         DX,DX 
00E5                          L$7:
00E5    52                        PUSH        DX 
00E6    50                        PUSH        AX 
00E7    FF 76 FE                  PUSH        word ptr -0x2[BP] 
00EA    FF 76 FA                  PUSH        word ptr -0x6[BP] 
00ED    B8 00 00                  MOV         AX,Status_DATA2 
00F0    50                        PUSH        AX 
00F1    B8 0D 00                  MOV         AX,offset L$38 
00F4    50                        PUSH        AX 
00F5    FF 76 F4                  PUSH        word ptr -0xc[BP] 
00F8    FF 76 F6                  PUSH        word ptr -0xa[BP] 
00FB    FF 76 F8                  PUSH        word ptr -0x8[BP] 
00FE    9A 00 00 00 00            CALL        snprintf_ 
0103    83 C4 12                  ADD         SP,0x0012 
0106                          L$8:
0106    89 EC                     MOV         SP,BP 
0108    5D                        POP         BP 
0109    5F                        POP         DI 
010A    5E                        POP         SI 
010B    59                        POP         CX 
010C    C2 08 00                  RET         0x0008 
010F                          void far FormatNetworkStatus( char far *, int ):
010F    51                        PUSH        CX 
0110    56                        PUSH        SI 
0111    55                        PUSH        BP 
0112    89 E5                     MOV         BP,SP 
0114    83 EC 14                  SUB         SP,0x0014 
0117    50                        PUSH        AX 
0118    52                        PUSH        DX 
0119    89 DE                     MOV         SI,BX 
011B    31 C0                     XOR         AX,AX 
011D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0120    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0123    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0126    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0129    8D 56 FE                  LEA         DX,-0x2[BP] 
012C    16                        PUSH        SS 
012D    52                        PUSH        DX 
012E    8D 56 FC                  LEA         DX,-0x4[BP] 
0131    16                        PUSH        SS 
0132    52                        PUSH        DX 
0133    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0137    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
013C    8C D1                     MOV         CX,SS 
013E    8D 5E F4                  LEA         BX,-0xc[BP] 
0141    9A 00 00 00 00            CALL        void far App::GetNetworkStatusBarInfo( long far &, bool far &, bool far & ) 
0146    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0149    FF 76 F4                  PUSH        word ptr -0xc[BP] 
014C    8D 56 F8                  LEA         DX,-0x8[BP] 
014F    16                        PUSH        SS 
0150    52                        PUSH        DX 
0151    BB 08 00                  MOV         BX,0x0008 
0154    8C D2                     MOV         DX,SS 
0156    8D 46 EC                  LEA         AX,-0x14[BP] 
0159    E8 00 00                  CALL        void far FormatStatusByteValue( char far *, int, char const far * far &, long ) 
015C    FF 76 FA                  PUSH        word ptr -0x6[BP] 
015F    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0162    8D 56 EC                  LEA         DX,-0x14[BP] 
0165    16                        PUSH        SS 
0166    52                        PUSH        DX 
0167    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
016B    74 04                     JE          L$9 
016D    B0 52                     MOV         AL,0x52 
016F    EB 02                     JMP         L$10 
0171                          L$9:
0171    B0 20                     MOV         AL,0x20 
0173                          L$10:
0173    30 E4                     XOR         AH,AH 
0175    50                        PUSH        AX 
0176    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
017A    74 04                     JE          L$11 
017C    B0 53                     MOV         AL,0x53 
017E    EB 02                     JMP         L$12 
0180                          L$11:
0180    B0 20                     MOV         AL,0x20 
0182                          L$12:
0182    30 E4                     XOR         AH,AH 
0184    50                        PUSH        AX 
0185    B8 00 00                  MOV         AX,Status_DATA2 
0188    50                        PUSH        AX 
0189    B8 18 00                  MOV         AX,offset L$39 
018C    50                        PUSH        AX 
018D    56                        PUSH        SI 
018E    FF 76 E8                  PUSH        word ptr -0x18[BP] 
0191    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0194    9A 00 00 00 00            CALL        snprintf_ 
0199    83 C4 16                  ADD         SP,0x0016 
019C    89 EC                     MOV         SP,BP 
019E    5D                        POP         BP 
019F    5E                        POP         SI 
01A0    59                        POP         CX 
01A1    C3                        RET         
01A2                          int far GetNetworkStatusSlotWidth( Font far *, FontStyle::Type ):
01A2    51                        PUSH        CX 
01A3    56                        PUSH        SI 
01A4    57                        PUSH        DI 
01A5    55                        PUSH        BP 
01A6    89 E5                     MOV         BP,SP 
01A8    83 EC 08                  SUB         SP,0x0008 
01AB    89 C7                     MOV         DI,AX 
01AD    89 56 F8                  MOV         word ptr -0x8[BP],DX 
01B0    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
01B3    BE 25 00                  MOV         SI,offset L$40 
01B6    C7 46 FA 00 00            MOV         word ptr -0x6[BP],Status_DATA2 
01BB    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
01C0                          L$13:
01C0    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
01C3    80 3C 00                  CMP         byte ptr [SI],0x00 
01C6    74 1F                     JE          L$15 
01C8    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
01CB    98                        CBW         
01CC    8A 1C                     MOV         BL,byte ptr [SI] 
01CE    30 FF                     XOR         BH,BH 
01D0    89 C1                     MOV         CX,AX 
01D2    89 F8                     MOV         AX,DI 
01D4    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
01D7    9A 00 00 00 00            CALL        int far Font::GetGlyphWidth( char, FontStyle::Type ) 
01DC    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
01DF    7E 03                     JLE         L$14 
01E1    89 46 FC                  MOV         word ptr -0x4[BP],AX 
01E4                          L$14:
01E4    46                        INC         SI 
01E5    EB D9                     JMP         L$13 
01E7                          L$15:
01E7    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
01EA    40                        INC         AX 
01EB    89 EC                     MOV         SP,BP 
01ED    5D                        POP         BP 
01EE    5F                        POP         DI 
01EF    5E                        POP         SI 
01F0    59                        POP         CX 
01F1    C3                        RET         
01F2                          int far GetNetworkStatusWidth( Font far *, FontStyle::Type ):
01F2    51                        PUSH        CX 
01F3    89 C1                     MOV         CX,AX 
01F5    88 D8                     MOV         AL,BL 
01F7    98                        CBW         
01F8    89 C3                     MOV         BX,AX 
01FA    89 C8                     MOV         AX,CX 
01FC    E8 00 00                  CALL        int far GetNetworkStatusSlotWidth( Font far *, FontStyle::Type ) 
01FF    BA 0C 00                  MOV         DX,0x000c 
0202    F7 EA                     IMUL        DX 
0204    59                        POP         CX 
0205    C3                        RET         
0206                          void far DrawNetworkStatus( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type ):
0206    56                        PUSH        SI 
0207    57                        PUSH        DI 
0208    55                        PUSH        BP 
0209    89 E5                     MOV         BP,SP 
020B    83 EC 0E                  SUB         SP,0x000e 
020E    89 C6                     MOV         SI,AX 
0210    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0213    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0216    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0219    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
021C    98                        CBW         
021D    89 C3                     MOV         BX,AX 
021F    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0222    89 CA                     MOV         DX,CX 
0224    E8 00 00                  CALL        int far GetNetworkStatusSlotWidth( Font far *, FontStyle::Type ) 
0227    89 46 F2                  MOV         word ptr -0xe[BP],AX 
022A    30 C0                     XOR         AL,AL 
022C    88 46 F5                  MOV         byte ptr -0xb[BP],AL 
022F    30 E4                     XOR         AH,AH 
0231    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0234    EB 09                     JMP         L$17 
0236                          L$16:
0236    FF 46 FA                  INC         word ptr -0x6[BP] 
0239    83 7E FA 0C               CMP         word ptr -0x6[BP],0x000c 
023D    7D 56                     JGE         L$18 
023F                          L$17:
023F    C5 5E 08                  LDS         BX,dword ptr 0x8[BP] 
0242    03 5E FA                  ADD         BX,word ptr -0x6[BP] 
0245    8A 07                     MOV         AL,byte ptr [BX] 
0247    84 C0                     TEST        AL,AL 
0249    74 4A                     JE          L$18 
024B    3C 20                     CMP         AL,0x20 
024D    74 E7                     JE          L$16 
024F    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
0252    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0255    C5 3C                     LDS         DI,dword ptr [SI] 
0257    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
025A    89 5E F6                  MOV         word ptr -0xa[BP],BX 
025D    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
0260    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
0263    98                        CBW         
0264    50                        PUSH        AX 
0265    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
0268    30 E4                     XOR         AH,AH 
026A    50                        PUSH        AX 
026B    FF 76 0E                  PUSH        word ptr 0xe[BP] 
026E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0271    F7 6E F2                  IMUL        word ptr -0xe[BP] 
0274    03 46 0C                  ADD         AX,word ptr 0xc[BP] 
0277    50                        PUSH        AX 
0278    8D 46 F4                  LEA         AX,-0xc[BP] 
027B    16                        PUSH        SS 
027C    50                        PUSH        AX 
027D    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0280    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0283    89 F3                     MOV         BX,SI 
0285    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0288    89 F8                     MOV         AX,DI 
028A    8C DA                     MOV         DX,DS 
028C    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
028F    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0293    EB A1                     JMP         L$16 
0295                          L$18:
0295    89 EC                     MOV         SP,BP 
0297    5D                        POP         BP 
0298    5F                        POP         DI 
0299    5E                        POP         SI 
029A    C2 0C 00                  RET         0x000c 

Routine Size: 669 bytes,    Routine Base: Status_TEXT + 0000

029D                          StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & ):
029D    53                        PUSH        BX 
029E    51                        PUSH        CX 
029F    56                        PUSH        SI 
02A0    9A 00 00 00 00            CALL        StatusBarNode::Data far * far Allocator::Alloc<StatusBarNode::Data far >() 
02A5    89 C1                     MOV         CX,AX 
02A7    89 D6                     MOV         SI,DX 
02A9    85 D2                     TEST        DX,DX 
02AB    75 04                     JNE         L$19 
02AD    85 C0                     TEST        AX,AX 
02AF    74 09                     JE          L$20 
02B1                          L$19:
02B1    05 DC 00                  ADD         AX,0x00dc 
02B4    BB 14 00                  MOV         BX,0x0014 
02B7    E8 00 00                  CALL        void far FormatNetworkStatus( char far *, int ) 
02BA                          L$20:
02BA    89 C8                     MOV         AX,CX 
02BC    89 F2                     MOV         DX,SI 
02BE                          L$21:
02BE    5E                        POP         SI 
02BF    59                        POP         CX 
02C0    5B                        POP         BX 
02C1    CB                        RETF        

Routine Size: 37 bytes,    Routine Base: Status_TEXT + 029D

02C2                          void far StatusBarNode::Draw( DrawContext far &, Node far * ):
02C2    56                        PUSH        SI 
02C3    57                        PUSH        DI 
02C4    55                        PUSH        BP 
02C5    89 E5                     MOV         BP,SP 
02C7    83 EC 18                  SUB         SP,0x0018 
02CA    53                        PUSH        BX 
02CB    51                        PUSH        CX 
02CC    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
02CF    89 76 EE                  MOV         word ptr -0x12[BP],SI 
02D2    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
02D5    89 46 F0                  MOV         word ptr -0x10[BP],AX 
02D8    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
02DD    8E C0                     MOV         ES,AX 
02DF    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
02E3    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
02E6    7C 03                     JL          L$23 
02E8                          L$22:
02E8    E9 D9 01                  JMP         L$27 
02EB                          L$23:
02EB    06                        PUSH        ES 
02EC    1F                        POP         DS 
02ED    8B 5C 05                  MOV         BX,word ptr 0x5[SI] 
02F0    03 5C 09                  ADD         BX,word ptr 0x9[SI] 
02F3    85 DB                     TEST        BX,BX 
02F5    7E F1                     JLE         L$22 
02F7    89 F0                     MOV         AX,SI 
02F9    8C DA                     MOV         DX,DS 
02FB    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0300    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0303    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0306    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
030B    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
030E    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0311    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
0314    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0317    8E D9                     MOV         DS,CX 
0319    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
031C    C5 3F                     LDS         DI,dword ptr [BX] 
031E    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0321    89 5E EC                  MOV         word ptr -0x14[BP],BX 
0324    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0327    89 46 EA                  MOV         word ptr -0x16[BP],AX 
032A    8A 5E FE                  MOV         BL,byte ptr -0x2[BP] 
032D    30 FF                     XOR         BH,BH 
032F    53                        PUSH        BX 
0330    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0333    26 FF 74 07               PUSH        word ptr ES:0x7[SI] 
0337    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
033B    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
033F    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0342    89 F8                     MOV         AX,DI 
0344    8C DA                     MOV         DX,DS 
0346    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0349    8B 7E EC                  MOV         DI,word ptr -0x14[BP] 
034C    FF 5D 04                  CALL        dword ptr 0x4[DI] 
034F    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0352    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0355    C5 3F                     LDS         DI,dword ptr [BX] 
0357    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
035A    89 5E EC                  MOV         word ptr -0x14[BP],BX 
035D    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0360    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0363    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
0366    30 F6                     XOR         DH,DH 
0368    52                        PUSH        DX 
0369    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
036C    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
0370    48                        DEC         AX 
0371    50                        PUSH        AX 
0372    26 FF 74 07               PUSH        word ptr ES:0x7[SI] 
0376    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
037A    40                        INC         AX 
037B    50                        PUSH        AX 
037C    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
0380    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0383    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0386    89 F8                     MOV         AX,DI 
0388    8C DA                     MOV         DX,DS 
038A    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
038D    8B 7E EC                  MOV         DI,word ptr -0x14[BP] 
0390    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
0393    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0396    8D 5C 78                  LEA         BX,0x78[SI] 
0399    80 3F 00                  CMP         byte ptr [BX],0x00 
039C    74 07                     JE          L$24 
039E    8C D9                     MOV         CX,DS 
03A0    8D 44 78                  LEA         AX,0x78[SI] 
03A3    EB 05                     JMP         L$25 
03A5                          L$24:
03A5    8C D9                     MOV         CX,DS 
03A7    8D 44 14                  LEA         AX,0x14[SI] 
03AA                          L$25:
03AA    89 46 F2                  MOV         word ptr -0xe[BP],AX 
03AD    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
03B0    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
03B3    8B 3F                     MOV         DI,word ptr [BX] 
03B5    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
03B8    89 46 E8                  MOV         word ptr -0x18[BP],AX 
03BB    8E D8                     MOV         DS,AX 
03BD    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
03C0    89 5E EC                  MOV         word ptr -0x14[BP],BX 
03C3    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
03C6    89 46 EA                  MOV         word ptr -0x16[BP],AX 
03C9    89 F0                     MOV         AX,SI 
03CB    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
03CE    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
03D3    89 C3                     MOV         BX,AX 
03D5    8E DA                     MOV         DS,DX 
03D7    8A 07                     MOV         AL,byte ptr [BX] 
03D9    34 80                     XOR         AL,0x80 
03DB    04 80                     ADD         AL,0x80 
03DD    98                        CBW         
03DE    50                        PUSH        AX 
03DF    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
03E2    30 F6                     XOR         DH,DH 
03E4    52                        PUSH        DX 
03E5    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
03E8    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
03EB    40                        INC         AX 
03EC    50                        PUSH        AX 
03ED    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
03F0    40                        INC         AX 
03F1    50                        PUSH        AX 
03F2    51                        PUSH        CX 
03F3    FF 76 F2                  PUSH        word ptr -0xe[BP] 
03F6    FF 76 F6                  PUSH        word ptr -0xa[BP] 
03F9    FF 76 F4                  PUSH        word ptr -0xc[BP] 
03FC    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
03FF    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0402    89 F8                     MOV         AX,DI 
0404    C5 56 E8                  LDS         DX,dword ptr -0x18[BP] 
0407    8B 7E EC                  MOV         DI,word ptr -0x14[BP] 
040A    FF 5D 14                  CALL        dword ptr 0x14[DI] 
040D    89 F0                     MOV         AX,SI 
040F    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0412    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0417    89 C3                     MOV         BX,AX 
0419    8E DA                     MOV         DS,DX 
041B    8A 07                     MOV         AL,byte ptr [BX] 
041D    34 80                     XOR         AL,0x80 
041F    04 80                     ADD         AL,0x80 
0421    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0424    98                        CBW         
0425    89 C3                     MOV         BX,AX 
0427    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
042A    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
042D    E8 00 00                  CALL        int far GetNetworkStatusWidth( Font far *, FontStyle::Type ) 
0430    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0433    8B 5C 03                  MOV         BX,word ptr 0x3[SI] 
0436    03 5C 07                  ADD         BX,word ptr 0x7[SI] 
0439    29 C3                     SUB         BX,AX 
043B    4B                        DEC         BX 
043C    89 5E F8                  MOV         word ptr -0x8[BP],BX 
043F    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
0442    40                        INC         AX 
0443    39 D8                     CMP         AX,BX 
0445    7E 03                     JLE         L$26 
0447    89 46 F8                  MOV         word ptr -0x8[BP],AX 
044A                          L$26:
044A    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
044D    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0450    C5 3F                     LDS         DI,dword ptr [BX] 
0452    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0455    89 5E EA                  MOV         word ptr -0x16[BP],BX 
0458    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
045B    89 46 EC                  MOV         word ptr -0x14[BP],AX 
045E    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0461    30 E4                     XOR         AH,AH 
0463    50                        PUSH        AX 
0464    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0467    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
046B    48                        DEC         AX 
046C    50                        PUSH        AX 
046D    26 8B 5C 03               MOV         BX,word ptr ES:0x3[SI] 
0471    26 03 5C 07               ADD         BX,word ptr ES:0x7[SI] 
0475    2B 5E F8                  SUB         BX,word ptr -0x8[BP] 
0478    43                        INC         BX 
0479    53                        PUSH        BX 
047A    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
047E    40                        INC         AX 
047F    50                        PUSH        AX 
0480    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0483    48                        DEC         AX 
0484    50                        PUSH        AX 
0485    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0488    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
048B    89 F8                     MOV         AX,DI 
048D    8C DA                     MOV         DX,DS 
048F    C5 7E EA                  LDS         DI,dword ptr -0x16[BP] 
0492    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
0495    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0498    98                        CBW         
0499    50                        PUSH        AX 
049A    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
049D    30 F6                     XOR         DH,DH 
049F    52                        PUSH        DX 
04A0    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
04A3    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
04A6    40                        INC         AX 
04A7    50                        PUSH        AX 
04A8    FF 76 F8                  PUSH        word ptr -0x8[BP] 
04AB    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
04AE    05 DC 00                  ADD         AX,0x00dc 
04B1    FF 76 F0                  PUSH        word ptr -0x10[BP] 
04B4    50                        PUSH        AX 
04B5    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
04B8    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
04BB    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
04BE    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
04C1    E8 00 00                  CALL        void far DrawNetworkStatus( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type ) 
04C4                          L$27:
04C4    89 EC                     MOV         SP,BP 
04C6    5D                        POP         BP 
04C7    5F                        POP         DI 
04C8    5E                        POP         SI 
04C9    CA 04 00                  RETF        0x0004 

Routine Size: 522 bytes,    Routine Base: Status_TEXT + 02C2

04CC                          void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ):
04CC    56                        PUSH        SI 
04CD    57                        PUSH        DI 
04CE    55                        PUSH        BP 
04CF    89 E5                     MOV         BP,SP 
04D1    83 EC 06                  SUB         SP,0x0006 
04D4    89 C7                     MOV         DI,AX 
04D6    89 D6                     MOV         SI,DX 
04D8    89 5E FC                  MOV         word ptr -0x4[BP],BX 
04DB    89 4E FE                  MOV         word ptr -0x2[BP],CX 
04DE    8A 4E 0A                  MOV         CL,byte ptr 0xa[BP] 
04E1    8D 5D 14                  LEA         BX,0x14[DI] 
04E4    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
04E8    75 06                     JNE         L$28 
04EA    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
04EE    74 38                     JE          L$29 
04F0                          L$28:
04F0    B8 60 00                  MOV         AX,0x0060 
04F3    50                        PUSH        AX 
04F4    88 C8                     MOV         AL,CL 
04F6    98                        CBW         
04F7    BA 64 00                  MOV         DX,0x0064 
04FA    F7 EA                     IMUL        DX 
04FC    01 C3                     ADD         BX,AX 
04FE    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0501    89 F1                     MOV         CX,SI 
0503    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0506    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0509    9A 00 00 00 00            CALL        strncmp_ 
050E    85 C0                     TEST        AX,AX 
0510    74 40                     JE          L$31 
0512    B8 60 00                  MOV         AX,0x0060 
0515    50                        PUSH        AX 
0516    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0519    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
051C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
051F    89 F2                     MOV         DX,SI 
0521    9A 00 00 00 00            CALL        strncpy_ 
0526    EB 21                     JMP         L$30 
0528                          L$29:
0528    88 C8                     MOV         AL,CL 
052A    98                        CBW         
052B    BA 64 00                  MOV         DX,0x0064 
052E    F7 EA                     IMUL        DX 
0530    8E DE                     MOV         DS,SI 
0532    01 C3                     ADD         BX,AX 
0534    80 3F 00                  CMP         byte ptr [BX],0x00 
0537    74 19                     JE          L$31 
0539    88 C8                     MOV         AL,CL 
053B    98                        CBW         
053C    BA 64 00                  MOV         DX,0x0064 
053F    F7 EA                     IMUL        DX 
0541    8D 5D 14                  LEA         BX,0x14[DI] 
0544    01 C3                     ADD         BX,AX 
0546    C6 07 00                  MOV         byte ptr [BX],0x00 
0549                          L$30:
0549    89 F8                     MOV         AX,DI 
054B    89 F2                     MOV         DX,SI 
054D    9A 00 00 00 00            CALL        void far Node::Redraw() 
0552                          L$31:
0552    89 EC                     MOV         SP,BP 
0554    5D                        POP         BP 
0555    5F                        POP         DI 
0556    5E                        POP         SI 
0557    CA 02 00                  RETF        0x0002 

Routine Size: 142 bytes,    Routine Base: Status_TEXT + 04CC

055A                          void far StatusBarNode::UpdateNetworkStatus( Node far * ):
055A    53                        PUSH        BX 
055B    51                        PUSH        CX 
055C    56                        PUSH        SI 
055D    57                        PUSH        DI 
055E    55                        PUSH        BP 
055F    89 E5                     MOV         BP,SP 
0561    83 EC 16                  SUB         SP,0x0016 
0564    89 C6                     MOV         SI,AX 
0566    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0569    BB 14 00                  MOV         BX,0x0014 
056C    8C D2                     MOV         DX,SS 
056E    8D 46 EA                  LEA         AX,-0x16[BP] 
0571    E8 00 00                  CALL        void far FormatNetworkStatus( char far *, int ) 
0574    B8 14 00                  MOV         AX,0x0014 
0577    50                        PUSH        AX 
0578    8D BC DC 00               LEA         DI,0xdc[SI] 
057C    89 FB                     MOV         BX,DI 
057E    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0581    8C D2                     MOV         DX,SS 
0583    8D 46 EA                  LEA         AX,-0x16[BP] 
0586    9A 00 00 00 00            CALL        strncmp_ 
058B    85 C0                     TEST        AX,AX 
058D    74 41                     JE          L$32 
058F    B8 14 00                  MOV         AX,0x0014 
0592    50                        PUSH        AX 
0593    8C D1                     MOV         CX,SS 
0595    8D 5E EA                  LEA         BX,-0x16[BP] 
0598    89 F8                     MOV         AX,DI 
059A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
059D    9A 00 00 00 00            CALL        strncpy_ 
05A2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05A5    C6 84 EF 00 00            MOV         byte ptr 0xef[SI],0x00 
05AA    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
05AF    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
05B2    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
05B6    3B 45 02                  CMP         AX,word ptr 0x2[DI] 
05B9    7D 15                     JGE         L$32 
05BB    06                        PUSH        ES 
05BC    1F                        POP         DS 
05BD    8B 54 05                  MOV         DX,word ptr 0x5[SI] 
05C0    03 54 09                  ADD         DX,word ptr 0x9[SI] 
05C3    85 D2                     TEST        DX,DX 
05C5    7E 09                     JLE         L$32 
05C7    89 F0                     MOV         AX,SI 
05C9    8C C2                     MOV         DX,ES 
05CB    9A 00 00 00 00            CALL        void far Node::Redraw() 
05D0                          L$32:
05D0    89 EC                     MOV         SP,BP 
05D2    5D                        POP         BP 
05D3    5F                        POP         DI 
05D4    E9 E7 FC                  JMP         L$21 

Routine Size: 125 bytes,    Routine Base: Status_TEXT + 055A

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0096 00AB 00C3 
__I4M			00B9 
App far * far App::app	0135 013A 
ElementStyle const far & far Node::GetStyle()
			03CF 0413 
Font far * far Node::GetStyleFont()
			02FC 
int far Font::GetGlyphWidth( char, FontStyle::Type )
			01D8 
int far GetNetworkStatusSlotWidth( Font far *, FontStyle::Type )
			01FD 0225 
int far GetNetworkStatusWidth( Font far *, FontStyle::Type )
			042E 
snprintf_		0045 00FF 0195 
StatusBarNode::Data far * far Allocator::Alloc<StatusBarNode::Data far >()
			02A1 
strncmp_		050A 0587 
strncpy_		0522 059E 
VideoDriver far * far Platform::video
			02DB 0309 05AD 
void far App::GetNetworkStatusBarInfo( long far &, bool far &, bool far & )
			0142 
void far DrawNetworkStatus( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			04C2 
void far FormatNetworkStatus( char far *, int )
			02B8 0572 
void far FormatStatusByteValue( char far *, int, char const far * far &, long )
			015A 
void far Node::Redraw()	054E 05CC 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Status_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: far StatusBarNode::Data::Message::Message() SEGMENT ANY 'Status_TEXT' 00000014 bytes
0000                          L$33:
0000                          far StatusBarNode::Data::Message::Message():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C6 07 00                  MOV         byte ptr [BX],0x00 
0008    C7 47 62 2E 00            MOV         word ptr 0x62[BX],0x002e 
000D    C7 47 60 2E 2E            MOV         word ptr 0x60[BX],0x2e2e 
0012    5B                        POP         BX 
0013    CB                        RETF        

Routine Size: 20 bytes,    Routine Base: W?$ct:Message$:Data$:StatusBarNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: Status_DATA2 BYTE USE16 00000037 bytes
0000                          L$34:
0000    25 36 6C 64 00                                  %6ld.
0005                          L$35:
0005    62 00                                           b.
0007                          L$36:
0007    4B 62 00                                        Kb.
000A                          L$37:
000A    4D 62 00                                        Mb.
000D                          L$38:
000D    25 33 6C 64 2E 25 30 32 6C 64 00                %3ld.%02ld.
0018                          L$39:
0018    25 63 25 63 20 25 73 20 25 2D 32 73 00          %c%c %s %-2s.
0025                          L$40:
0025    53 52 30 31 32 33 34 35 36 37 38 39 2E 4B 62 4D SR0123456789.KbM
0035    20 00                                            .

File contains no line numbers.
Comdat: StatusBarNode::Data far * far Allocator::Alloc<StatusBarNode::Data far >() SEGMENT ANY 'Status_TEXT' 00000060 bytes
0000                          StatusBarNode::Data far * far Allocator::Alloc<StatusBarNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB F0 00                  MOV         BX,0x00f0 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$41 
0014    85 C0                     TEST        AX,AX 
0016    74 3F                     JE          L$43 
0018                          L$41:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 F0 00                  MOV         AX,0x00f0 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$42 
0028    85 C0                     TEST        AX,AX 
002A    74 2F                     JE          L$44 
002C                          L$42:
002C    BB 0B 00                  MOV         BX,0x000b 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    BB 00 00                  MOV         BX,seg char unsigned const far __typesig[] 
0037    53                        PUSH        BX 
0038    BB 00 00                  MOV         BX,offset char unsigned const far __typesig[] 
003B    53                        PUSH        BX 
003C    05 14 00                  ADD         AX,0x0014 
003F    BB 02 00                  MOV         BX,0x0002 
0042    9A 00 00 00 00            CALL        __wcpp_4_ctor_array__ 
0047    8E DA                     MOV         DS,DX 
0049    89 C3                     MOV         BX,AX 
004B    83 EB 14                  SUB         BX,0x0014 
004E    C6 87 DC 00 00            MOV         byte ptr 0xdc[BX],0x00 
0053    89 D8                     MOV         AX,BX 
0055    EB 04                     JMP         L$44 
0057                          L$43:
0057    31 C0                     XOR         AX,AX 
0059    31 D2                     XOR         DX,DX 
005B                          L$44:
005B    5F                        POP         DI 
005C    5E                        POP         SI 
005D    59                        POP         CX 
005E    5B                        POP         BX 
005F    CB                        RETF        

Routine Size: 96 bytes,    Routine Base: W?Alloc$::1f$Data$:StatusBarNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
__wcpp_4_ctor_array__	0043 
char unsigned const far __typesig[]
			0035 0039 
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

Segment: Status_DATA3 BYTE USE16 00000000 bytes

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Status_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$45 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$46 
0018                          L$45:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$47 
0026                          L$46:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$47:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Status_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$48 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$49 
0018                          L$48:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$50 
0026                          L$49:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$50:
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

Comdat: char unsigned const far __typesig[] SEGMENT ANY 'Status_DATA1' 00000016 bytes
0000                          char unsigned const far __typesig[]:
0000    00 01 02 00                                     ....
0004    00 00 00 00                                     DD	L$33
0008    00 00 00 00                                     DD	far StatusBarNode::Data::Message::Message( StatusBarNode::Data::Message const far & )
000C    00 00 00 00                                     DD	far StatusBarNode::Data::Message::~Message()
0010    64 00                                           d.
0012    04 00 00 00                                     DD	char unsigned far __typeid[]+0x4

Comdat: char unsigned far __typeid[] SEGMENT ANY 'Status_DATA3' 00000024 bytes
0000                          char unsigned far __typeid[]:
0000    00 00 00 00 24 4D 65 73 73 61 67 65 24 3A 44 61 ....$Message$:Da
0010    74 61 24 3A 53 74 61 74 75 73 42 61 72 4E 6F 64 ta$:StatusBarNod
0020    65 24 24 00                                     e$$.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & )
			Status_TEXT		0000029D
void far StatusBarNode::Draw( DrawContext far &, Node far * )
			Status_TEXT		000002C2
void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType )
			Status_TEXT		000004CC
void far StatusBarNode::UpdateNetworkStatus( Node far * )
			Status_TEXT		0000055A
