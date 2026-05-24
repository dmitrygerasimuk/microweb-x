Module: F:\DOS\MICROWEB\dev\src\Nodes\LinkNode.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: LinkNode_TEXT BYTE USE16 00002692 bytes
0000                          void far LinkNode::ApplyStyle( Node far * ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 06                  SUB         SP,0x0006 
0008    53                        PUSH        BX 
0009    51                        PUSH        CX 
000A    89 D8                     MOV         AX,BX 
000C    89 CA                     MOV         DX,CX 
000E    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0013    16                        PUSH        SS 
0014    07                        POP         ES 
0015    8D 7E FA                  LEA         DI,-0x6[BP] 
0018    8E DA                     MOV         DS,DX 
001A    89 C6                     MOV         SI,AX 
001C    A5                        MOVSW       
001D    A5                        MOVSW       
001E    A4                        MOVSB       
001F    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0022    34 80                     XOR         AL,0x80 
0024    04 80                     ADD         AL,0x80 
0026    0C 04                     OR          AL,0x04 
0028    80 66 FA 00               AND         byte ptr -0x6[BP],0x00 
002C    08 46 FA                  OR          byte ptr -0x6[BP],AL 
002F    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0034    8A 87 44 02               MOV         AL,byte ptr 0x244[BX] 
0038    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
003B    8C D1                     MOV         CX,SS 
003D    8D 5E FA                  LEA         BX,-0x6[BP] 
0040    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0043    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0046    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
004B                          L$1:
004B    89 EC                     MOV         SP,BP 
004D    5D                        POP         BP 
004E    5F                        POP         DI 
004F    5E                        POP         SI 
0050    CB                        RETF        

Routine Size: 81 bytes,    Routine Base: LinkNode_TEXT + 0000

0051                          LinkNode::Data far * far LinkNode::Construct( Allocator far &, char const far * ):
0051    56                        PUSH        SI 
0052    57                        PUSH        DI 
0053    55                        PUSH        BP 
0054    89 E5                     MOV         BP,SP 
0056    83 EC 0A                  SUB         SP,0x000a 
0059    89 C7                     MOV         DI,AX 
005B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
005E    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0061    8C D2                     MOV         DX,SS 
0063    8D 76 F6                  LEA         SI,-0xa[BP] 
0066    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::AllocString( char const far * ) 
006B    FF 76 FC                  PUSH        word ptr -0x4[BP] 
006E    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0071    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0074    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0077    89 F8                     MOV         AX,DI 
0079    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
007C    9A 00 00 00 00            CALL        LinkNode::Data far * far Allocator::Alloc<LinkNode::Data far,MemBlockHandle far >( MemBlockHandle ) 
0081    EB C8                     JMP         L$1 

Routine Size: 50 bytes,    Routine Base: LinkNode_TEXT + 0051

0083                          bool far LinkNode::HandleEvent( Node far *, Event const far & ):
0083    56                        PUSH        SI 
0084    57                        PUSH        DI 
0085    55                        PUSH        BP 
0086    89 E5                     MOV         BP,SP 
0088    81 EC 3A 01               SUB         SP,0x013a 
008C    50                        PUSH        AX 
008D    52                        PUSH        DX 
008E    83 ED 7C                  SUB         BP,0x007c 
0091    89 DE                     MOV         SI,BX 
0093    89 CF                     MOV         DI,CX 
0095    89 5E 48                  MOV         word ptr 0x48[BP],BX 
0098    89 4E 52                  MOV         word ptr 0x52[BP],CX 
009B    C5 9E 86 00               LDS         BX,dword ptr 0x86[BP] 
009F    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
00A2    89 F2                     MOV         DX,SI 
00A4    83 C2 14                  ADD         DX,0x0014 
00A7    89 56 FA                  MOV         word ptr -0x6[BP],DX 
00AA    3C 03                     CMP         AL,0x03 
00AC    73 03                     JAE         L$2 
00AE    E9 D7 24                  JMP         L$524 
00B1                          L$2:
00B1    77 03                     JA          L$3 
00B3    E9 EB 1B                  JMP         L$395 
00B6                          L$3:
00B6    3C 05                     CMP         AL,0x05 
00B8    75 03                     JNE         L$4 
00BA    E9 05 09                  JMP         L$133 
00BD                          L$4:
00BD    3C 04                     CMP         AL,0x04 
00BF    74 03                     JE          L$5 
00C1    E9 CB 24                  JMP         L$525 
00C4                          L$5:
00C4    89 F3                     MOV         BX,SI 
00C6    8B 86 40 FF               MOV         AX,word ptr -0xc0[BP] 
00CA    8B 96 3E FF               MOV         DX,word ptr -0xc2[BP] 
00CE    0E                        PUSH        CS 
00CF    E8 00 00                  CALL        void far LinkNode::HighlightChildren( Node far * ) 
00D2    B8 0E 00                  MOV         AX,0x000e 
00D5    50                        PUSH        AX 
00D6    BB 00 00                  MOV         BX,offset L$545 
00D9    B9 00 00                  MOV         CX,LinkNode_DATA2 
00DC    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
00DF    89 FA                     MOV         DX,DI 
00E1    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
00E6    85 D2                     TEST        DX,DX 
00E8    75 07                     JNE         L$6 
00EA    85 C0                     TEST        AX,AX 
00EC    75 03                     JNE         L$6 
00EE    E9 0C 15                  JMP         L$296 
00F1                          L$6:
00F1    B8 01 00                  MOV         AX,0x0001 
00F4    50                        PUSH        AX 
00F5    B8 0E 00                  MOV         AX,0x000e 
00F8    50                        PUSH        AX 
00F9    BB 00 00                  MOV         BX,offset L$545 
00FC    B9 00 00                  MOV         CX,LinkNode_DATA2 
00FF    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0102    89 FA                     MOV         DX,DI 
0104    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0109    89 D7                     MOV         DI,DX 
010B    36 8B 16 00 00            MOV         DX,word ptr SS:App far * far App::app 
0110    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
0115    83 C2 42                  ADD         DX,0x0042 
0118    89 56 F6                  MOV         word ptr -0xa[BP],DX 
011B    89 5E A6                  MOV         word ptr -0x5a[BP],BX 
011E    89 C6                     MOV         SI,AX 
0120    89 7E A8                  MOV         word ptr -0x58[BP],DI 
0123    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0129    75 0C                     JNE         L$7 
012B    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0131    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
0137                          L$7:
0137    BB 1B 00                  MOV         BX,offset L$546 
013A    B9 00 00                  MOV         CX,LinkNode_DATA2 
013D    89 F0                     MOV         AX,SI 
013F    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
0142    9A 00 00 00 00            CALL        strstr_ 
0147    89 C1                     MOV         CX,AX 
0149    85 D2                     TEST        DX,DX 
014B    75 04                     JNE         L$8 
014D    85 C0                     TEST        AX,AX 
014F    74 64                     JE          L$15 
0151                          L$8:
0151    BB 3F 00                  MOV         BX,0x003f 
0154    89 F0                     MOV         AX,SI 
0156    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
0159    9A 00 00 00 00            CALL        strchr_ 
015E    85 D2                     TEST        DX,DX 
0160    75 04                     JNE         L$9 
0162    85 C0                     TEST        AX,AX 
0164    74 04                     JE          L$10 
0166                          L$9:
0166    39 C1                     CMP         CX,AX 
0168    73 4B                     JAE         L$15 
016A                          L$10:
016A    89 F3                     MOV         BX,SI 
016C    8B 4E A8                  MOV         CX,word ptr -0x58[BP] 
016F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0172    8C D2                     MOV         DX,SS 
0174    9A 00 00 00 00            CALL        strcpy_ 
0179    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
017C    16                        PUSH        SS 
017D    1F                        POP         DS 
017E    EB 01                     JMP         L$12 
0180                          L$11:
0180    46                        INC         SI 
0181                          L$12:
0181    8A 04                     MOV         AL,byte ptr [SI] 
0183    84 C0                     TEST        AL,AL 
0185    74 09                     JE          L$13 
0187    3C 5C                     CMP         AL,0x5c 
0189    75 F5                     JNE         L$11 
018B    C6 04 2F                  MOV         byte ptr [SI],0x2f 
018E    EB F0                     JMP         L$11 
0190                          L$13:
0190    BB 1F 00                  MOV         BX,offset L$547 
0193    B9 00 00                  MOV         CX,LinkNode_DATA2 
0196    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0199    8C D2                     MOV         DX,SS 
019B    9A 00 00 00 00            CALL        strstr_ 
01A0    85 D2                     TEST        DX,DX 
01A2    75 04                     JNE         L$14 
01A4    85 C0                     TEST        AX,AX 
01A6    74 10                     JE          L$16 
01A8                          L$14:
01A8    89 C3                     MOV         BX,AX 
01AA    43                        INC         BX 
01AB    43                        INC         BX 
01AC    89 D1                     MOV         CX,DX 
01AE    9A 00 00 00 00            CALL        strcpy_ 
01B3    EB DB                     JMP         L$13 
01B5                          L$15:
01B5    E9 6B 01                  JMP         L$35 
01B8                          L$16:
01B8    BB 23 00                  MOV         BX,offset L$548 
01BB    B9 00 00                  MOV         CX,LinkNode_DATA2 
01BE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
01C1    8C D2                     MOV         DX,SS 
01C3    9A 00 00 00 00            CALL        strstr_ 
01C8    89 46 FC                  MOV         word ptr -0x4[BP],AX 
01CB    89 D7                     MOV         DI,DX 
01CD    BB 28 00                  MOV         BX,offset L$549 
01D0    B9 00 00                  MOV         CX,LinkNode_DATA2 
01D3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
01D6    8C D2                     MOV         DX,SS 
01D8    9A 00 00 00 00            CALL        strstr_ 
01DD    89 C6                     MOV         SI,AX 
01DF    89 46 64                  MOV         word ptr 0x64[BP],AX 
01E2    85 D2                     TEST        DX,DX 
01E4    75 04                     JNE         L$17 
01E6    85 C0                     TEST        AX,AX 
01E8    74 06                     JE          L$18 
01EA                          L$17:
01EA    83 C6 03                  ADD         SI,0x0003 
01ED    89 76 64                  MOV         word ptr 0x64[BP],SI 
01F0                          L$18:
01F0    85 FF                     TEST        DI,DI 
01F2    75 06                     JNE         L$19 
01F4    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
01F8    74 24                     JE          L$21 
01FA                          L$19:
01FA    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
01FD    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0200    76 1C                     JBE         L$21 
0202    89 7E 20                  MOV         word ptr 0x20[BP],DI 
0205    89 C6                     MOV         SI,AX 
0207    4E                        DEC         SI 
0208    8E 5E 20                  MOV         DS,word ptr 0x20[BP] 
020B                          L$20:
020B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
020F    76 0F                     JBE         L$22 
0211    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0214    74 0A                     JE          L$22 
0216    3B 76 64                  CMP         SI,word ptr 0x64[BP] 
0219    76 05                     JBE         L$22 
021B    4E                        DEC         SI 
021C    EB ED                     JMP         L$20 
021E                          L$21:
021E    EB 6A                     JMP         L$26 
0220                          L$22:
0220    8E 5E 20                  MOV         DS,word ptr 0x20[BP] 
0223    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0226    75 06                     JNE         L$23 
0228    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
022C    77 33                     JA          L$25 
022E                          L$23:
022E    85 FF                     TEST        DI,DI 
0230    75 06                     JNE         L$24 
0232    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0236    74 52                     JE          L$26 
0238                          L$24:
0238    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
023B    83 C3 03                  ADD         BX,0x0003 
023E    89 F9                     MOV         CX,DI 
0240    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0243    89 FA                     MOV         DX,DI 
0245    9A 00 00 00 00            CALL        strcpy_ 
024A    BB 31 00                  MOV         BX,offset L$551 
024D    B9 00 00                  MOV         CX,LinkNode_DATA2 
0250    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0253    8C D2                     MOV         DX,SS 
0255    9A 00 00 00 00            CALL        strstr_ 
025A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
025D    89 D7                     MOV         DI,DX 
025F    EB CD                     JMP         L$23 
0261                          L$25:
0261    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0264    83 C3 03                  ADD         BX,0x0003 
0267    89 F9                     MOV         CX,DI 
0269    89 F0                     MOV         AX,SI 
026B    8C DA                     MOV         DX,DS 
026D    9A 00 00 00 00            CALL        strcpy_ 
0272    BB 2C 00                  MOV         BX,offset L$550 
0275    B9 00 00                  MOV         CX,LinkNode_DATA2 
0278    89 F0                     MOV         AX,SI 
027A    8B 56 20                  MOV         DX,word ptr 0x20[BP] 
027D    9A 00 00 00 00            CALL        strstr_ 
0282    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0285    89 D7                     MOV         DI,DX 
0287    E9 66 FF                  JMP         L$18 
028A                          L$26:
028A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
028D    8C 56 D0                  MOV         word ptr -0x30[BP],SS 
0290    16                        PUSH        SS 
0291    07                        POP         ES 
0292    EB 2D                     JMP         L$32 
0294                          L$27:
0294    46                        INC         SI 
0295    83 FE 04                  CMP         SI,0x0004 
0298    7D 50                     JGE         L$33 
029A                          L$28:
029A    89 CF                     MOV         DI,CX 
029C    01 F7                     ADD         DI,SI 
029E    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
02A1    84 C0                     TEST        AL,AL 
02A3    74 1B                     JE          L$31 
02A5    3C 41                     CMP         AL,0x41 
02A7    72 0D                     JB          L$29 
02A9    3C 5A                     CMP         AL,0x5a 
02AB    77 09                     JA          L$29 
02AD    30 E4                     XOR         AH,AH 
02AF    89 C2                     MOV         DX,AX 
02B1    83 C2 20                  ADD         DX,0x0020 
02B4    EB 04                     JMP         L$30 
02B6                          L$29:
02B6    30 E4                     XOR         AH,AH 
02B8    89 C2                     MOV         DX,AX 
02BA                          L$30:
02BA    3A 92 72 FF               CMP         DL,byte ptr -0x8e[BP+SI] 
02BE    74 D4                     JE          L$27 
02C0                          L$31:
02C0    43                        INC         BX 
02C1                          L$32:
02C1    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
02C4    80 3F 00                  CMP         byte ptr [BX],0x00 
02C7    74 41                     JE          L$34 
02C9    89 D9                     MOV         CX,BX 
02CB    8C D8                     MOV         AX,DS 
02CD    8C 5E 4A                  MOV         word ptr 0x4a[BP],DS 
02D0    8D BE 72 FF               LEA         DI,-0x8e[BP] 
02D4    16                        PUSH        SS 
02D5    1F                        POP         DS 
02D6    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
02D9    A5                        MOVSW       
02DA    A5                        MOVSW       
02DB    A4                        MOVSB       
02DC    8E D8                     MOV         DS,AX 
02DE    80 3F 26                  CMP         byte ptr [BX],0x26 
02E1    75 DD                     JNE         L$31 
02E3    31 F6                     XOR         SI,SI 
02E5    8E 5E 4A                  MOV         DS,word ptr 0x4a[BP] 
02E8    EB B0                     JMP         L$28 
02EA                          L$33:
02EA    8D 4F 05                  LEA         CX,0x5[BX] 
02ED    89 C8                     MOV         AX,CX 
02EF    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
02F2    9A 00 00 00 00            CALL        strlen_ 
02F7    40                        INC         AX 
02F8    50                        PUSH        AX 
02F9    8D 47 01                  LEA         AX,0x1[BX] 
02FC    89 CB                     MOV         BX,CX 
02FE    8B 4E D0                  MOV         CX,word ptr -0x30[BP] 
0301    89 CA                     MOV         DX,CX 
0303    9A 00 00 00 00            CALL        memmove_ 
0308    EB 80                     JMP         L$26 
030A                          L$34:
030A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
030D    8C D1                     MOV         CX,SS 
030F    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0313    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0318    05 22 1D                  ADD         AX,0x1d22 
031B    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0320    E9 DA 12                  JMP         L$296 
0323                          L$35:
0323    BB 36 00                  MOV         BX,offset L$552 
0326    B9 00 00                  MOV         CX,LinkNode_DATA2 
0329    89 F0                     MOV         AX,SI 
032B    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
032E    9A 00 00 00 00            CALL        strstr_ 
0333    3B 56 A8                  CMP         DX,word ptr -0x58[BP] 
0336    75 5F                     JNE         L$40 
0338    39 F0                     CMP         AX,SI 
033A    75 5B                     JNE         L$40 
033C    BB 39 00                  MOV         BX,offset L$553 
033F    B9 00 00                  MOV         CX,LinkNode_DATA2 
0342    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0345    8C D2                     MOV         DX,SS 
0347    9A 00 00 00 00            CALL        strcpy_ 
034C    89 F3                     MOV         BX,SI 
034E    8B 4E A8                  MOV         CX,word ptr -0x58[BP] 
0351    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
0354    8C D2                     MOV         DX,SS 
0356    9A 00 00 00 00            CALL        strcpy_ 
035B    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
035E    16                        PUSH        SS 
035F    1F                        POP         DS 
0360    EB 01                     JMP         L$37 
0362                          L$36:
0362    47                        INC         DI 
0363                          L$37:
0363    8A 05                     MOV         AL,byte ptr [DI] 
0365    84 C0                     TEST        AL,AL 
0367    74 09                     JE          L$38 
0369    3C 5C                     CMP         AL,0x5c 
036B    75 F5                     JNE         L$36 
036D    C6 05 2F                  MOV         byte ptr [DI],0x2f 
0370    EB F0                     JMP         L$36 
0372                          L$38:
0372    BB 1F 00                  MOV         BX,offset L$547 
0375    B9 00 00                  MOV         CX,LinkNode_DATA2 
0378    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
037B    8C D2                     MOV         DX,SS 
037D    9A 00 00 00 00            CALL        strstr_ 
0382    85 D2                     TEST        DX,DX 
0384    75 04                     JNE         L$39 
0386    85 C0                     TEST        AX,AX 
0388    74 10                     JE          L$41 
038A                          L$39:
038A    89 C3                     MOV         BX,AX 
038C    43                        INC         BX 
038D    43                        INC         BX 
038E    89 D1                     MOV         CX,DX 
0390    9A 00 00 00 00            CALL        strcpy_ 
0395    EB DB                     JMP         L$38 
0397                          L$40:
0397    E9 56 01                  JMP         L$60 
039A                          L$41:
039A    BB 23 00                  MOV         BX,offset L$548 
039D    B9 00 00                  MOV         CX,LinkNode_DATA2 
03A0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
03A3    8C D2                     MOV         DX,SS 
03A5    9A 00 00 00 00            CALL        strstr_ 
03AA    89 46 B0                  MOV         word ptr -0x50[BP],AX 
03AD    89 D7                     MOV         DI,DX 
03AF    BB 28 00                  MOV         BX,offset L$549 
03B2    B9 00 00                  MOV         CX,LinkNode_DATA2 
03B5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
03B8    8C D2                     MOV         DX,SS 
03BA    9A 00 00 00 00            CALL        strstr_ 
03BF    89 C6                     MOV         SI,AX 
03C1    89 46 24                  MOV         word ptr 0x24[BP],AX 
03C4    85 D2                     TEST        DX,DX 
03C6    75 04                     JNE         L$42 
03C8    85 C0                     TEST        AX,AX 
03CA    74 06                     JE          L$43 
03CC                          L$42:
03CC    83 C6 03                  ADD         SI,0x0003 
03CF    89 76 24                  MOV         word ptr 0x24[BP],SI 
03D2                          L$43:
03D2    85 FF                     TEST        DI,DI 
03D4    75 06                     JNE         L$44 
03D6    83 7E B0 00               CMP         word ptr -0x50[BP],0x0000 
03DA    74 24                     JE          L$46 
03DC                          L$44:
03DC    8B 46 B0                  MOV         AX,word ptr -0x50[BP] 
03DF    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
03E2    76 1C                     JBE         L$46 
03E4    89 7E BA                  MOV         word ptr -0x46[BP],DI 
03E7    89 C6                     MOV         SI,AX 
03E9    4E                        DEC         SI 
03EA    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
03ED                          L$45:
03ED    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
03F1    76 0F                     JBE         L$47 
03F3    80 3C 2F                  CMP         byte ptr [SI],0x2f 
03F6    74 0A                     JE          L$47 
03F8    3B 76 24                  CMP         SI,word ptr 0x24[BP] 
03FB    76 05                     JBE         L$47 
03FD    4E                        DEC         SI 
03FE    EB ED                     JMP         L$45 
0400                          L$46:
0400    EB 6A                     JMP         L$51 
0402                          L$47:
0402    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
0405    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0408    75 06                     JNE         L$48 
040A    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
040E    77 33                     JA          L$50 
0410                          L$48:
0410    85 FF                     TEST        DI,DI 
0412    75 06                     JNE         L$49 
0414    83 7E B0 00               CMP         word ptr -0x50[BP],0x0000 
0418    74 52                     JE          L$51 
041A                          L$49:
041A    8B 5E B0                  MOV         BX,word ptr -0x50[BP] 
041D    83 C3 03                  ADD         BX,0x0003 
0420    89 F9                     MOV         CX,DI 
0422    8B 46 B0                  MOV         AX,word ptr -0x50[BP] 
0425    89 FA                     MOV         DX,DI 
0427    9A 00 00 00 00            CALL        strcpy_ 
042C    BB 31 00                  MOV         BX,offset L$551 
042F    B9 00 00                  MOV         CX,LinkNode_DATA2 
0432    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0435    8C D2                     MOV         DX,SS 
0437    9A 00 00 00 00            CALL        strstr_ 
043C    89 46 B0                  MOV         word ptr -0x50[BP],AX 
043F    89 D7                     MOV         DI,DX 
0441    EB CD                     JMP         L$48 
0443                          L$50:
0443    8B 5E B0                  MOV         BX,word ptr -0x50[BP] 
0446    83 C3 03                  ADD         BX,0x0003 
0449    89 F9                     MOV         CX,DI 
044B    89 F0                     MOV         AX,SI 
044D    8C DA                     MOV         DX,DS 
044F    9A 00 00 00 00            CALL        strcpy_ 
0454    BB 2C 00                  MOV         BX,offset L$550 
0457    B9 00 00                  MOV         CX,LinkNode_DATA2 
045A    89 F0                     MOV         AX,SI 
045C    8B 56 BA                  MOV         DX,word ptr -0x46[BP] 
045F    9A 00 00 00 00            CALL        strstr_ 
0464    89 46 B0                  MOV         word ptr -0x50[BP],AX 
0467    89 D7                     MOV         DI,DX 
0469    E9 66 FF                  JMP         L$43 
046C                          L$51:
046C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
046F    8C 56 E2                  MOV         word ptr -0x1e[BP],SS 
0472    16                        PUSH        SS 
0473    07                        POP         ES 
0474    EB 2D                     JMP         L$57 
0476                          L$52:
0476    46                        INC         SI 
0477    83 FE 04                  CMP         SI,0x0004 
047A    7D 53                     JGE         L$59 
047C                          L$53:
047C    89 CF                     MOV         DI,CX 
047E    01 F7                     ADD         DI,SI 
0480    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0483    84 C0                     TEST        AL,AL 
0485    74 1B                     JE          L$56 
0487    3C 41                     CMP         AL,0x41 
0489    72 0D                     JB          L$54 
048B    3C 5A                     CMP         AL,0x5a 
048D    77 09                     JA          L$54 
048F    30 E4                     XOR         AH,AH 
0491    89 C2                     MOV         DX,AX 
0493    83 C2 20                  ADD         DX,0x0020 
0496    EB 04                     JMP         L$55 
0498                          L$54:
0498    30 E4                     XOR         AH,AH 
049A    89 C2                     MOV         DX,AX 
049C                          L$55:
049C    3A 92 7E FF               CMP         DL,byte ptr -0x82[BP+SI] 
04A0    74 D4                     JE          L$52 
04A2                          L$56:
04A2    43                        INC         BX 
04A3                          L$57:
04A3    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
04A6    80 3F 00                  CMP         byte ptr [BX],0x00 
04A9    75 03                     JNE         L$58 
04AB    E9 5C FE                  JMP         L$34 
04AE                          L$58:
04AE    89 D9                     MOV         CX,BX 
04B0    8C D8                     MOV         AX,DS 
04B2    8C 5E 68                  MOV         word ptr 0x68[BP],DS 
04B5    8D BE 7E FF               LEA         DI,-0x82[BP] 
04B9    16                        PUSH        SS 
04BA    1F                        POP         DS 
04BB    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
04BE    A5                        MOVSW       
04BF    A5                        MOVSW       
04C0    A4                        MOVSB       
04C1    8E D8                     MOV         DS,AX 
04C3    80 3F 26                  CMP         byte ptr [BX],0x26 
04C6    75 DA                     JNE         L$56 
04C8    31 F6                     XOR         SI,SI 
04CA    8E 5E 68                  MOV         DS,word ptr 0x68[BP] 
04CD    EB AD                     JMP         L$53 
04CF                          L$59:
04CF    8D 4F 05                  LEA         CX,0x5[BX] 
04D2    89 C8                     MOV         AX,CX 
04D4    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
04D7    9A 00 00 00 00            CALL        strlen_ 
04DC    40                        INC         AX 
04DD    50                        PUSH        AX 
04DE    8D 47 01                  LEA         AX,0x1[BX] 
04E1    89 CB                     MOV         BX,CX 
04E3    8B 4E E2                  MOV         CX,word ptr -0x1e[BP] 
04E6    89 CA                     MOV         DX,CX 
04E8    9A 00 00 00 00            CALL        memmove_ 
04ED    E9 7C FF                  JMP         L$51 
04F0                          L$60:
04F0    8E 5E A8                  MOV         DS,word ptr -0x58[BP] 
04F3    80 3C 23                  CMP         byte ptr [SI],0x23 
04F6    75 5C                     JNE         L$65 
04F8    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
04FB    8B 4E A6                  MOV         CX,word ptr -0x5a[BP] 
04FE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0501    8C D2                     MOV         DX,SS 
0503    9A 00 00 00 00            CALL        strcpy_ 
0508    BB 23 00                  MOV         BX,0x0023 
050B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
050E    8C D2                     MOV         DX,SS 
0510    9A 00 00 00 00            CALL        strchr_ 
0515    89 C3                     MOV         BX,AX 
0517    85 D2                     TEST        DX,DX 
0519    75 04                     JNE         L$61 
051B    85 C0                     TEST        AX,AX 
051D    74 05                     JE          L$62 
051F                          L$61:
051F    8E DA                     MOV         DS,DX 
0521    C6 07 00                  MOV         byte ptr [BX],0x00 
0524                          L$62:
0524    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0527    8C D2                     MOV         DX,SS 
0529    9A 00 00 00 00            CALL        strlen_ 
052E    8C D2                     MOV         DX,SS 
0530    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0533    89 F3                     MOV         BX,SI 
0535    8B 4E A8                  MOV         CX,word ptr -0x58[BP] 
0538    9A 00 00 00 00            CALL        strcpy_ 
053D    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0540    16                        PUSH        SS 
0541    1F                        POP         DS 
0542    EB 01                     JMP         L$64 
0544                          L$63:
0544    47                        INC         DI 
0545                          L$64:
0545    8A 05                     MOV         AL,byte ptr [DI] 
0547    84 C0                     TEST        AL,AL 
0549    74 0C                     JE          L$66 
054B    3C 5C                     CMP         AL,0x5c 
054D    75 F5                     JNE         L$63 
054F    C6 05 2F                  MOV         byte ptr [DI],0x2f 
0552    EB F0                     JMP         L$63 
0554                          L$65:
0554    E9 79 01                  JMP         L$87 
0557                          L$66:
0557    BB 1F 00                  MOV         BX,offset L$547 
055A    B9 00 00                  MOV         CX,LinkNode_DATA2 
055D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0560    8C D2                     MOV         DX,SS 
0562    9A 00 00 00 00            CALL        strstr_ 
0567    85 D2                     TEST        DX,DX 
0569    75 04                     JNE         L$67 
056B    85 C0                     TEST        AX,AX 
056D    74 0D                     JE          L$68 
056F                          L$67:
056F    89 C3                     MOV         BX,AX 
0571    43                        INC         BX 
0572    43                        INC         BX 
0573    89 D1                     MOV         CX,DX 
0575    9A 00 00 00 00            CALL        strcpy_ 
057A    EB DB                     JMP         L$66 
057C                          L$68:
057C    BB 23 00                  MOV         BX,offset L$548 
057F    B9 00 00                  MOV         CX,LinkNode_DATA2 
0582    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0585    8C D2                     MOV         DX,SS 
0587    9A 00 00 00 00            CALL        strstr_ 
058C    89 46 28                  MOV         word ptr 0x28[BP],AX 
058F    89 D7                     MOV         DI,DX 
0591    BB 28 00                  MOV         BX,offset L$549 
0594    B9 00 00                  MOV         CX,LinkNode_DATA2 
0597    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
059A    8C D2                     MOV         DX,SS 
059C    9A 00 00 00 00            CALL        strstr_ 
05A1    89 C6                     MOV         SI,AX 
05A3    89 46 2A                  MOV         word ptr 0x2a[BP],AX 
05A6    85 D2                     TEST        DX,DX 
05A8    75 04                     JNE         L$69 
05AA    85 C0                     TEST        AX,AX 
05AC    74 06                     JE          L$70 
05AE                          L$69:
05AE    83 C6 03                  ADD         SI,0x0003 
05B1    89 76 2A                  MOV         word ptr 0x2a[BP],SI 
05B4                          L$70:
05B4    85 FF                     TEST        DI,DI 
05B6    75 06                     JNE         L$71 
05B8    83 7E 28 00               CMP         word ptr 0x28[BP],0x0000 
05BC    74 24                     JE          L$73 
05BE                          L$71:
05BE    8B 46 28                  MOV         AX,word ptr 0x28[BP] 
05C1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
05C4    76 1C                     JBE         L$73 
05C6    89 7E 2C                  MOV         word ptr 0x2c[BP],DI 
05C9    89 C6                     MOV         SI,AX 
05CB    4E                        DEC         SI 
05CC    8E 5E 2C                  MOV         DS,word ptr 0x2c[BP] 
05CF                          L$72:
05CF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
05D3    76 0F                     JBE         L$74 
05D5    80 3C 2F                  CMP         byte ptr [SI],0x2f 
05D8    74 0A                     JE          L$74 
05DA    3B 76 2A                  CMP         SI,word ptr 0x2a[BP] 
05DD    76 05                     JBE         L$74 
05DF    4E                        DEC         SI 
05E0    EB ED                     JMP         L$72 
05E2                          L$73:
05E2    EB 6A                     JMP         L$78 
05E4                          L$74:
05E4    8E 5E 2C                  MOV         DS,word ptr 0x2c[BP] 
05E7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
05EA    75 06                     JNE         L$75 
05EC    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
05F0    77 33                     JA          L$77 
05F2                          L$75:
05F2    85 FF                     TEST        DI,DI 
05F4    75 06                     JNE         L$76 
05F6    83 7E 28 00               CMP         word ptr 0x28[BP],0x0000 
05FA    74 52                     JE          L$78 
05FC                          L$76:
05FC    8B 5E 28                  MOV         BX,word ptr 0x28[BP] 
05FF    83 C3 03                  ADD         BX,0x0003 
0602    89 F9                     MOV         CX,DI 
0604    8B 46 28                  MOV         AX,word ptr 0x28[BP] 
0607    89 FA                     MOV         DX,DI 
0609    9A 00 00 00 00            CALL        strcpy_ 
060E    BB 31 00                  MOV         BX,offset L$551 
0611    B9 00 00                  MOV         CX,LinkNode_DATA2 
0614    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0617    8C D2                     MOV         DX,SS 
0619    9A 00 00 00 00            CALL        strstr_ 
061E    89 46 28                  MOV         word ptr 0x28[BP],AX 
0621    89 D7                     MOV         DI,DX 
0623    EB CD                     JMP         L$75 
0625                          L$77:
0625    8B 5E 28                  MOV         BX,word ptr 0x28[BP] 
0628    83 C3 03                  ADD         BX,0x0003 
062B    89 F9                     MOV         CX,DI 
062D    89 F0                     MOV         AX,SI 
062F    8C DA                     MOV         DX,DS 
0631    9A 00 00 00 00            CALL        strcpy_ 
0636    BB 2C 00                  MOV         BX,offset L$550 
0639    B9 00 00                  MOV         CX,LinkNode_DATA2 
063C    89 F0                     MOV         AX,SI 
063E    8B 56 2C                  MOV         DX,word ptr 0x2c[BP] 
0641    9A 00 00 00 00            CALL        strstr_ 
0646    89 46 28                  MOV         word ptr 0x28[BP],AX 
0649    89 D7                     MOV         DI,DX 
064B    E9 66 FF                  JMP         L$70 
064E                          L$78:
064E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0651    8C 56 0E                  MOV         word ptr 0xe[BP],SS 
0654    16                        PUSH        SS 
0655    07                        POP         ES 
0656    EB 2C                     JMP         L$84 
0658                          L$79:
0658    46                        INC         SI 
0659    83 FE 04                  CMP         SI,0x0004 
065C    7D 51                     JGE         L$86 
065E                          L$80:
065E    89 CF                     MOV         DI,CX 
0660    01 F7                     ADD         DI,SI 
0662    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0665    84 C0                     TEST        AL,AL 
0667    74 1A                     JE          L$83 
0669    3C 41                     CMP         AL,0x41 
066B    72 0D                     JB          L$81 
066D    3C 5A                     CMP         AL,0x5a 
066F    77 09                     JA          L$81 
0671    30 E4                     XOR         AH,AH 
0673    89 C2                     MOV         DX,AX 
0675    83 C2 20                  ADD         DX,0x0020 
0678    EB 04                     JMP         L$82 
067A                          L$81:
067A    30 E4                     XOR         AH,AH 
067C    89 C2                     MOV         DX,AX 
067E                          L$82:
067E    3A 52 8A                  CMP         DL,byte ptr -0x76[BP+SI] 
0681    74 D5                     JE          L$79 
0683                          L$83:
0683    43                        INC         BX 
0684                          L$84:
0684    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
0687    80 3F 00                  CMP         byte ptr [BX],0x00 
068A    75 03                     JNE         L$85 
068C    E9 7B FC                  JMP         L$34 
068F                          L$85:
068F    89 D9                     MOV         CX,BX 
0691    8C D8                     MOV         AX,DS 
0693    8C 5E 56                  MOV         word ptr 0x56[BP],DS 
0696    8D 7E 8A                  LEA         DI,-0x76[BP] 
0699    16                        PUSH        SS 
069A    1F                        POP         DS 
069B    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
069E    A5                        MOVSW       
069F    A5                        MOVSW       
06A0    A4                        MOVSB       
06A1    8E D8                     MOV         DS,AX 
06A3    80 3F 26                  CMP         byte ptr [BX],0x26 
06A6    75 DB                     JNE         L$83 
06A8    31 F6                     XOR         SI,SI 
06AA    8E 5E 56                  MOV         DS,word ptr 0x56[BP] 
06AD    EB AF                     JMP         L$80 
06AF                          L$86:
06AF    8D 4F 05                  LEA         CX,0x5[BX] 
06B2    89 C8                     MOV         AX,CX 
06B4    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
06B7    9A 00 00 00 00            CALL        strlen_ 
06BC    40                        INC         AX 
06BD    50                        PUSH        AX 
06BE    8D 47 01                  LEA         AX,0x1[BX] 
06C1    89 CB                     MOV         BX,CX 
06C3    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
06C6    89 CA                     MOV         DX,CX 
06C8    9A 00 00 00 00            CALL        memmove_ 
06CD    E9 7E FF                  JMP         L$78 
06D0                          L$87:
06D0    BB 3F 00                  MOV         BX,0x003f 
06D3    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
06D6    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
06D9    9A 00 00 00 00            CALL        strchr_ 
06DE    89 C1                     MOV         CX,AX 
06E0    85 D2                     TEST        DX,DX 
06E2    75 04                     JNE         L$88 
06E4    85 C0                     TEST        AX,AX 
06E6    74 3D                     JE          L$92 
06E8                          L$88:
06E8    BB 2F 00                  MOV         BX,0x002f 
06EB    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
06EE    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
06F1    9A 00 00 00 00            CALL        strchr_ 
06F6                          L$89:
06F6    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
06F9    89 56 F8                  MOV         word ptr -0x8[BP],DX 
06FC    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
0700    75 06                     JNE         L$90 
0702    83 7E D6 00               CMP         word ptr -0x2a[BP],0x0000 
0706    74 3E                     JE          L$94 
0708                          L$90:
0708    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
070B    40                        INC         AX 
070C    BB 2F 00                  MOV         BX,0x002f 
070F    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0712    9A 00 00 00 00            CALL        strchr_ 
0717    85 D2                     TEST        DX,DX 
0719    75 04                     JNE         L$91 
071B    85 C0                     TEST        AX,AX 
071D    74 62                     JE          L$97 
071F                          L$91:
071F    39 C8                     CMP         AX,CX 
0721    73 5E                     JAE         L$97 
0723    EB D1                     JMP         L$89 
0725                          L$92:
0725    BB 3F 00                  MOV         BX,offset L$554 
0728    B9 00 00                  MOV         CX,LinkNode_DATA2 
072B    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
072E    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
0731    9A 00 00 00 00            CALL        strstr_ 
0736    85 D2                     TEST        DX,DX 
0738    75 04                     JNE         L$93 
073A    85 C0                     TEST        AX,AX 
073C    74 0A                     JE          L$95 
073E                          L$93:
073E    05 03 00                  ADD         AX,0x0003 
0741    BB 2F 00                  MOV         BX,0x002f 
0744    EB 0B                     JMP         L$96 
0746                          L$94:
0746    EB 39                     JMP         L$97 
0748                          L$95:
0748    BB 2F 00                  MOV         BX,0x002f 
074B    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
074E    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
0751                          L$96:
0751    9A 00 00 00 00            CALL        strrchr_ 
0756    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
0759    89 56 F8                  MOV         word ptr -0x8[BP],DX 
075C    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
0760    75 1F                     JNE         L$97 
0762    83 7E D6 00               CMP         word ptr -0x2a[BP],0x0000 
0766    75 19                     JNE         L$97 
0768    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
076B    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
076E    9A 00 00 00 00            CALL        strlen_ 
0773    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
0776    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0779    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
077C    01 C2                     ADD         DX,AX 
077E    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
0781                          L$97:
0781    8E 5E A8                  MOV         DS,word ptr -0x58[BP] 
0784    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0787    75 3D                     JNE         L$102 
0789    8E 5E A8                  MOV         DS,word ptr -0x58[BP] 
078C                          L$98:
078C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
078F    75 03                     JNE         L$99 
0791    46                        INC         SI 
0792    EB F8                     JMP         L$98 
0794                          L$99:
0794    BB 43 00                  MOV         BX,offset L$555 
0797    B9 00 00                  MOV         CX,LinkNode_DATA2 
079A    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
079D    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
07A0    9A 00 00 00 00            CALL        strstr_ 
07A5    85 D2                     TEST        DX,DX 
07A7    75 04                     JNE         L$100 
07A9    85 C0                     TEST        AX,AX 
07AB    74 19                     JE          L$102 
07AD                          L$100:
07AD    05 03 00                  ADD         AX,0x0003 
07B0    BB 2F 00                  MOV         BX,0x002f 
07B3    9A 00 00 00 00            CALL        strchr_ 
07B8    85 D2                     TEST        DX,DX 
07BA    75 04                     JNE         L$101 
07BC    85 C0                     TEST        AX,AX 
07BE    74 06                     JE          L$102 
07C0                          L$101:
07C0    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
07C3    89 56 F8                  MOV         word ptr -0x8[BP],DX 
07C6                          L$102:
07C6    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
07CA    75 06                     JNE         L$103 
07CC    83 7E D6 00               CMP         word ptr -0x2a[BP],0x0000 
07D0    74 3F                     JE          L$108 
07D2                          L$103:
07D2    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07D5    16                        PUSH        SS 
07D6    1F                        POP         DS 
07D7    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
07DA    8B 4E A6                  MOV         CX,word ptr -0x5a[BP] 
07DD    8E C1                     MOV         ES,CX 
07DF    EB 08                     JMP         L$105 
07E1                          L$104:
07E1    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
07E4    88 05                     MOV         byte ptr [DI],AL 
07E6    89 D7                     MOV         DI,DX 
07E8    43                        INC         BX 
07E9                          L$105:
07E9    8D 55 01                  LEA         DX,0x1[DI] 
07EC    3B 4E F8                  CMP         CX,word ptr -0x8[BP] 
07EF    75 F0                     JNE         L$104 
07F1    3B 5E D6                  CMP         BX,word ptr -0x2a[BP] 
07F4    75 EB                     JNE         L$104 
07F6    C6 05 2F                  MOV         byte ptr [DI],0x2f 
07F9    8B 5E A8                  MOV         BX,word ptr -0x58[BP] 
07FC    89 D7                     MOV         DI,DX 
07FE    8E C3                     MOV         ES,BX 
0800    EB 04                     JMP         L$107 
0802                          L$106:
0802    88 05                     MOV         byte ptr [DI],AL 
0804    47                        INC         DI 
0805    46                        INC         SI 
0806                          L$107:
0806    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0809    84 C0                     TEST        AL,AL 
080B    75 F5                     JNE         L$106 
080D    88 05                     MOV         byte ptr [DI],AL 
080F    EB 1F                     JMP         L$109 
0811                          L$108:
0811    BB 47 00                  MOV         BX,offset L$556 
0814    B9 00 00                  MOV         CX,LinkNode_DATA2 
0817    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
081A    8C D2                     MOV         DX,SS 
081C    9A 00 00 00 00            CALL        strcpy_ 
0821    89 F3                     MOV         BX,SI 
0823    8B 4E A8                  MOV         CX,word ptr -0x58[BP] 
0826    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
0829    8C D2                     MOV         DX,SS 
082B    9A 00 00 00 00            CALL        strcpy_ 
0830                          L$109:
0830    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0833    16                        PUSH        SS 
0834    1F                        POP         DS 
0835    EB 01                     JMP         L$111 
0837                          L$110:
0837    43                        INC         BX 
0838                          L$111:
0838    8A 07                     MOV         AL,byte ptr [BX] 
083A    84 C0                     TEST        AL,AL 
083C    74 09                     JE          L$112 
083E    3C 5C                     CMP         AL,0x5c 
0840    75 F5                     JNE         L$110 
0842    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0845    EB F0                     JMP         L$110 
0847                          L$112:
0847    BB 1F 00                  MOV         BX,offset L$547 
084A    B9 00 00                  MOV         CX,LinkNode_DATA2 
084D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0850    8C D2                     MOV         DX,SS 
0852    9A 00 00 00 00            CALL        strstr_ 
0857    85 D2                     TEST        DX,DX 
0859    75 04                     JNE         L$113 
085B    85 C0                     TEST        AX,AX 
085D    74 0D                     JE          L$114 
085F                          L$113:
085F    89 C3                     MOV         BX,AX 
0861    43                        INC         BX 
0862    43                        INC         BX 
0863    89 D1                     MOV         CX,DX 
0865    9A 00 00 00 00            CALL        strcpy_ 
086A    EB DB                     JMP         L$112 
086C                          L$114:
086C    BB 23 00                  MOV         BX,offset L$548 
086F    B9 00 00                  MOV         CX,LinkNode_DATA2 
0872    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0875    8C D2                     MOV         DX,SS 
0877    9A 00 00 00 00            CALL        strstr_ 
087C    89 46 FE                  MOV         word ptr -0x2[BP],AX 
087F    89 D7                     MOV         DI,DX 
0881    BB 28 00                  MOV         BX,offset L$549 
0884    B9 00 00                  MOV         CX,LinkNode_DATA2 
0887    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
088A    8C D2                     MOV         DX,SS 
088C    9A 00 00 00 00            CALL        strstr_ 
0891    89 C6                     MOV         SI,AX 
0893    89 46 60                  MOV         word ptr 0x60[BP],AX 
0896    85 D2                     TEST        DX,DX 
0898    75 04                     JNE         L$115 
089A    85 C0                     TEST        AX,AX 
089C    74 06                     JE          L$116 
089E                          L$115:
089E    83 C6 03                  ADD         SI,0x0003 
08A1    89 76 60                  MOV         word ptr 0x60[BP],SI 
08A4                          L$116:
08A4    85 FF                     TEST        DI,DI 
08A6    75 06                     JNE         L$117 
08A8    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
08AC    74 24                     JE          L$119 
08AE                          L$117:
08AE    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
08B1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08B4    76 1C                     JBE         L$119 
08B6    89 7E B8                  MOV         word ptr -0x48[BP],DI 
08B9    89 C6                     MOV         SI,AX 
08BB    4E                        DEC         SI 
08BC    8E 5E B8                  MOV         DS,word ptr -0x48[BP] 
08BF                          L$118:
08BF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08C3    76 0F                     JBE         L$120 
08C5    80 3C 2F                  CMP         byte ptr [SI],0x2f 
08C8    74 0A                     JE          L$120 
08CA    3B 76 60                  CMP         SI,word ptr 0x60[BP] 
08CD    76 05                     JBE         L$120 
08CF    4E                        DEC         SI 
08D0    EB ED                     JMP         L$118 
08D2                          L$119:
08D2    EB 6A                     JMP         L$124 
08D4                          L$120:
08D4    8E 5E B8                  MOV         DS,word ptr -0x48[BP] 
08D7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
08DA    75 06                     JNE         L$121 
08DC    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08E0    77 33                     JA          L$123 
08E2                          L$121:
08E2    85 FF                     TEST        DI,DI 
08E4    75 06                     JNE         L$122 
08E6    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
08EA    74 52                     JE          L$124 
08EC                          L$122:
08EC    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
08EF    83 C3 03                  ADD         BX,0x0003 
08F2    89 F9                     MOV         CX,DI 
08F4    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
08F7    89 FA                     MOV         DX,DI 
08F9    9A 00 00 00 00            CALL        strcpy_ 
08FE    BB 31 00                  MOV         BX,offset L$551 
0901    B9 00 00                  MOV         CX,LinkNode_DATA2 
0904    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0907    8C D2                     MOV         DX,SS 
0909    9A 00 00 00 00            CALL        strstr_ 
090E    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0911    89 D7                     MOV         DI,DX 
0913    EB CD                     JMP         L$121 
0915                          L$123:
0915    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0918    83 C3 03                  ADD         BX,0x0003 
091B    89 F9                     MOV         CX,DI 
091D    89 F0                     MOV         AX,SI 
091F    8C DA                     MOV         DX,DS 
0921    9A 00 00 00 00            CALL        strcpy_ 
0926    BB 2C 00                  MOV         BX,offset L$550 
0929    B9 00 00                  MOV         CX,LinkNode_DATA2 
092C    89 F0                     MOV         AX,SI 
092E    8B 56 B8                  MOV         DX,word ptr -0x48[BP] 
0931    9A 00 00 00 00            CALL        strstr_ 
0936    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0939    89 D7                     MOV         DI,DX 
093B    E9 66 FF                  JMP         L$116 
093E                          L$124:
093E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0941    8C 56 30                  MOV         word ptr 0x30[BP],SS 
0944    16                        PUSH        SS 
0945    07                        POP         ES 
0946    EB 2D                     JMP         L$130 
0948                          L$125:
0948    46                        INC         SI 
0949    83 FE 04                  CMP         SI,0x0004 
094C    7D 53                     JGE         L$132 
094E                          L$126:
094E    89 CF                     MOV         DI,CX 
0950    01 F7                     ADD         DI,SI 
0952    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0955    84 C0                     TEST        AL,AL 
0957    74 1B                     JE          L$129 
0959    3C 41                     CMP         AL,0x41 
095B    72 0D                     JB          L$127 
095D    3C 5A                     CMP         AL,0x5a 
095F    77 09                     JA          L$127 
0961    30 E4                     XOR         AH,AH 
0963    89 C2                     MOV         DX,AX 
0965    83 C2 20                  ADD         DX,0x0020 
0968    EB 04                     JMP         L$128 
096A                          L$127:
096A    30 E4                     XOR         AH,AH 
096C    89 C2                     MOV         DX,AX 
096E                          L$128:
096E    3A 92 66 FF               CMP         DL,byte ptr -0x9a[BP+SI] 
0972    74 D4                     JE          L$125 
0974                          L$129:
0974    43                        INC         BX 
0975                          L$130:
0975    8E 5E 30                  MOV         DS,word ptr 0x30[BP] 
0978    80 3F 00                  CMP         byte ptr [BX],0x00 
097B    75 03                     JNE         L$131 
097D    E9 8A F9                  JMP         L$34 
0980                          L$131:
0980    89 D9                     MOV         CX,BX 
0982    8C D8                     MOV         AX,DS 
0984    8C 5E 54                  MOV         word ptr 0x54[BP],DS 
0987    8D BE 66 FF               LEA         DI,-0x9a[BP] 
098B    16                        PUSH        SS 
098C    1F                        POP         DS 
098D    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0990    A5                        MOVSW       
0991    A5                        MOVSW       
0992    A4                        MOVSB       
0993    8E D8                     MOV         DS,AX 
0995    80 3F 26                  CMP         byte ptr [BX],0x26 
0998    75 DA                     JNE         L$129 
099A    31 F6                     XOR         SI,SI 
099C    8E 5E 54                  MOV         DS,word ptr 0x54[BP] 
099F    EB AD                     JMP         L$126 
09A1                          L$132:
09A1    8D 4F 05                  LEA         CX,0x5[BX] 
09A4    89 C8                     MOV         AX,CX 
09A6    8B 56 30                  MOV         DX,word ptr 0x30[BP] 
09A9    9A 00 00 00 00            CALL        strlen_ 
09AE    40                        INC         AX 
09AF    50                        PUSH        AX 
09B0    8D 47 01                  LEA         AX,0x1[BX] 
09B3    89 CB                     MOV         BX,CX 
09B5    8B 4E 30                  MOV         CX,word ptr 0x30[BP] 
09B8    89 CA                     MOV         DX,CX 
09BA    9A 00 00 00 00            CALL        memmove_ 
09BF    E9 7C FF                  JMP         L$124 
09C2                          L$133:
09C2    89 F3                     MOV         BX,SI 
09C4    8B 86 40 FF               MOV         AX,word ptr -0xc0[BP] 
09C8    8B 96 3E FF               MOV         DX,word ptr -0xc2[BP] 
09CC    0E                        PUSH        CS 
09CD    E8 00 00                  CALL        void far LinkNode::HighlightChildren( Node far * ) 
09D0    B8 0E 00                  MOV         AX,0x000e 
09D3    50                        PUSH        AX 
09D4    BB 00 00                  MOV         BX,offset L$545 
09D7    B9 00 00                  MOV         CX,LinkNode_DATA2 
09DA    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
09DD    89 FA                     MOV         DX,DI 
09DF    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
09E4    85 D2                     TEST        DX,DX 
09E6    75 04                     JNE         L$134 
09E8    85 C0                     TEST        AX,AX 
09EA    74 14                     JE          L$135 
09EC                          L$134:
09EC    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
09F0    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
09F5    05 22 1D                  ADD         AX,0x1d22 
09F8    BB 01 00                  MOV         BX,0x0001 
09FB    9A 00 00 00 00            CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
0A00                          L$135:
0A00    E9 FA 0B                  JMP         L$296 
0A03                          L$136:
0A03    B8 0E 00                  MOV         AX,0x000e 
0A06    50                        PUSH        AX 
0A07    BB 00 00                  MOV         BX,offset L$545 
0A0A    B9 00 00                  MOV         CX,LinkNode_DATA2 
0A0D    89 D0                     MOV         AX,DX 
0A0F    89 FA                     MOV         DX,DI 
0A11    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0A16    85 D2                     TEST        DX,DX 
0A18    75 04                     JNE         L$137 
0A1A    85 C0                     TEST        AX,AX 
0A1C    74 E2                     JE          L$135 
0A1E                          L$137:
0A1E    C5 9E 86 00               LDS         BX,dword ptr 0x86[BP] 
0A22    FF 77 0A                  PUSH        word ptr 0xa[BX] 
0A25    FF 77 08                  PUSH        word ptr 0x8[BX] 
0A28    89 F3                     MOV         BX,SI 
0A2A    89 F9                     MOV         CX,DI 
0A2C    8B 86 40 FF               MOV         AX,word ptr -0xc0[BP] 
0A30    8B 96 3E FF               MOV         DX,word ptr -0xc2[BP] 
0A34    9A 00 00 00 00            CALL        Node far * far NodeHandler::PickLeafChild( Node far *, int, int ) 
0A39    89 C6                     MOV         SI,AX 
0A3B    89 56 AA                  MOV         word ptr -0x56[BP],DX 
0A3E    85 D2                     TEST        DX,DX 
0A40    75 07                     JNE         L$139 
0A42    85 C0                     TEST        AX,AX 
0A44    75 03                     JNE         L$139 
0A46                          L$138:
0A46    E9 80 09                  JMP         L$266 
0A49                          L$139:
0A49    8E DA                     MOV         DS,DX 
0A4B    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0A4E    24 7F                     AND         AL,0x7f 
0A50    34 C0                     XOR         AL,0xc0 
0A52    04 40                     ADD         AL,0x40 
0A54    3C 03                     CMP         AL,0x03 
0A56    75 EE                     JNE         L$138 
0A58    80 7C 33 00               CMP         byte ptr 0x33[SI],0x00 
0A5C    74 E8                     JE          L$138 
0A5E    C5 9E 86 00               LDS         BX,dword ptr 0x86[BP] 
0A62    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0A65    8E DA                     MOV         DS,DX 
0A67    2B 44 03                  SUB         AX,word ptr 0x3[SI] 
0A6A    8E 9E 88 00               MOV         DS,word ptr 0x88[BP] 
0A6E    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
0A71    89 56 40                  MOV         word ptr 0x40[BP],DX 
0A74    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0A77    8B 54 05                  MOV         DX,word ptr 0x5[SI] 
0A7A    29 56 40                  SUB         word ptr 0x40[BP],DX 
0A7D    8B 5C 24                  MOV         BX,word ptr 0x24[SI] 
0A80    99                        CWD         
0A81    31 C9                     XOR         CX,CX 
0A83    9A 00 00 00 00            CALL        __I4M 
0A88    89 C3                     MOV         BX,AX 
0A8A    89 56 34                  MOV         word ptr 0x34[BP],DX 
0A8D    8B 44 07                  MOV         AX,word ptr 0x7[SI] 
0A90    99                        CWD         
0A91    89 46 AC                  MOV         word ptr -0x54[BP],AX 
0A94    89 D1                     MOV         CX,DX 
0A96    89 D8                     MOV         AX,BX 
0A98    8B 56 34                  MOV         DX,word ptr 0x34[BP] 
0A9B    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0A9E    9A 00 00 00 00            CALL        __I4D 
0AA3    89 46 78                  MOV         word ptr 0x78[BP],AX 
0AA6    8B 5C 26                  MOV         BX,word ptr 0x26[SI] 
0AA9    8B 46 40                  MOV         AX,word ptr 0x40[BP] 
0AAC    99                        CWD         
0AAD    31 C9                     XOR         CX,CX 
0AAF    9A 00 00 00 00            CALL        __I4M 
0AB4    89 C1                     MOV         CX,AX 
0AB6    89 D3                     MOV         BX,DX 
0AB8    8B 44 09                  MOV         AX,word ptr 0x9[SI] 
0ABB    99                        CWD         
0ABC    89 46 34                  MOV         word ptr 0x34[BP],AX 
0ABF    89 D6                     MOV         SI,DX 
0AC1    89 C8                     MOV         AX,CX 
0AC3    89 DA                     MOV         DX,BX 
0AC5    8B 5E 34                  MOV         BX,word ptr 0x34[BP] 
0AC8    89 F1                     MOV         CX,SI 
0ACA    9A 00 00 00 00            CALL        __I4D 
0ACF    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
0AD2    B8 0E 00                  MOV         AX,0x000e 
0AD5    50                        PUSH        AX 
0AD6    BB 00 00                  MOV         BX,offset L$545 
0AD9    B9 00 00                  MOV         CX,LinkNode_DATA2 
0ADC    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0ADF    89 FA                     MOV         DX,DI 
0AE1    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0AE6    89 D7                     MOV         DI,DX 
0AE8    36 8B 16 00 00            MOV         DX,word ptr SS:App far * far App::app 
0AED    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
0AF2    83 C2 42                  ADD         DX,0x0042 
0AF5    89 56 18                  MOV         word ptr 0x18[BP],DX 
0AF8    89 5E 36                  MOV         word ptr 0x36[BP],BX 
0AFB    89 C6                     MOV         SI,AX 
0AFD    89 7E E8                  MOV         word ptr -0x18[BP],DI 
0B00    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0B06    75 0C                     JNE         L$140 
0B08    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0B0E    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
0B14                          L$140:
0B14    BB 1B 00                  MOV         BX,offset L$546 
0B17    B9 00 00                  MOV         CX,LinkNode_DATA2 
0B1A    89 F0                     MOV         AX,SI 
0B1C    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
0B1F    9A 00 00 00 00            CALL        strstr_ 
0B24    89 C1                     MOV         CX,AX 
0B26    85 D2                     TEST        DX,DX 
0B28    75 04                     JNE         L$141 
0B2A    85 C0                     TEST        AX,AX 
0B2C    74 64                     JE          L$148 
0B2E                          L$141:
0B2E    BB 3F 00                  MOV         BX,0x003f 
0B31    89 F0                     MOV         AX,SI 
0B33    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
0B36    9A 00 00 00 00            CALL        strchr_ 
0B3B    85 D2                     TEST        DX,DX 
0B3D    75 04                     JNE         L$142 
0B3F    85 C0                     TEST        AX,AX 
0B41    74 04                     JE          L$143 
0B43                          L$142:
0B43    39 C1                     CMP         CX,AX 
0B45    73 4B                     JAE         L$148 
0B47                          L$143:
0B47    89 F3                     MOV         BX,SI 
0B49    8B 4E E8                  MOV         CX,word ptr -0x18[BP] 
0B4C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B4F    8C D2                     MOV         DX,SS 
0B51    9A 00 00 00 00            CALL        strcpy_ 
0B56    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B59    16                        PUSH        SS 
0B5A    1F                        POP         DS 
0B5B    EB 01                     JMP         L$145 
0B5D                          L$144:
0B5D    47                        INC         DI 
0B5E                          L$145:
0B5E    8A 05                     MOV         AL,byte ptr [DI] 
0B60    84 C0                     TEST        AL,AL 
0B62    74 09                     JE          L$146 
0B64    3C 5C                     CMP         AL,0x5c 
0B66    75 F5                     JNE         L$144 
0B68    C6 05 2F                  MOV         byte ptr [DI],0x2f 
0B6B    EB F0                     JMP         L$144 
0B6D                          L$146:
0B6D    BB 1F 00                  MOV         BX,offset L$547 
0B70    B9 00 00                  MOV         CX,LinkNode_DATA2 
0B73    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B76    8C D2                     MOV         DX,SS 
0B78    9A 00 00 00 00            CALL        strstr_ 
0B7D    85 D2                     TEST        DX,DX 
0B7F    75 04                     JNE         L$147 
0B81    85 C0                     TEST        AX,AX 
0B83    74 10                     JE          L$149 
0B85                          L$147:
0B85    89 C3                     MOV         BX,AX 
0B87    43                        INC         BX 
0B88    43                        INC         BX 
0B89    89 D1                     MOV         CX,DX 
0B8B    9A 00 00 00 00            CALL        strcpy_ 
0B90    EB DB                     JMP         L$146 
0B92                          L$148:
0B92    E9 95 01                  JMP         L$168 
0B95                          L$149:
0B95    BB 23 00                  MOV         BX,offset L$548 
0B98    B9 00 00                  MOV         CX,LinkNode_DATA2 
0B9B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B9E    8C D2                     MOV         DX,SS 
0BA0    9A 00 00 00 00            CALL        strstr_ 
0BA5    89 46 B6                  MOV         word ptr -0x4a[BP],AX 
0BA8    89 D7                     MOV         DI,DX 
0BAA    BB 28 00                  MOV         BX,offset L$549 
0BAD    B9 00 00                  MOV         CX,LinkNode_DATA2 
0BB0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0BB3    8C D2                     MOV         DX,SS 
0BB5    9A 00 00 00 00            CALL        strstr_ 
0BBA    89 C6                     MOV         SI,AX 
0BBC    89 46 3C                  MOV         word ptr 0x3c[BP],AX 
0BBF    85 D2                     TEST        DX,DX 
0BC1    75 04                     JNE         L$150 
0BC3    85 C0                     TEST        AX,AX 
0BC5    74 06                     JE          L$151 
0BC7                          L$150:
0BC7    83 C6 03                  ADD         SI,0x0003 
0BCA    89 76 3C                  MOV         word ptr 0x3c[BP],SI 
0BCD                          L$151:
0BCD    85 FF                     TEST        DI,DI 
0BCF    75 06                     JNE         L$152 
0BD1    83 7E B6 00               CMP         word ptr -0x4a[BP],0x0000 
0BD5    74 24                     JE          L$154 
0BD7                          L$152:
0BD7    8B 46 B6                  MOV         AX,word ptr -0x4a[BP] 
0BDA    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0BDD    76 1C                     JBE         L$154 
0BDF    89 7E F0                  MOV         word ptr -0x10[BP],DI 
0BE2    89 C6                     MOV         SI,AX 
0BE4    4E                        DEC         SI 
0BE5    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0BE8                          L$153:
0BE8    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0BEC    76 0F                     JBE         L$155 
0BEE    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0BF1    74 0A                     JE          L$155 
0BF3    3B 76 3C                  CMP         SI,word ptr 0x3c[BP] 
0BF6    76 05                     JBE         L$155 
0BF8    4E                        DEC         SI 
0BF9    EB ED                     JMP         L$153 
0BFB                          L$154:
0BFB    EB 6A                     JMP         L$159 
0BFD                          L$155:
0BFD    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0C00    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0C03    75 06                     JNE         L$156 
0C05    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C09    77 33                     JA          L$158 
0C0B                          L$156:
0C0B    85 FF                     TEST        DI,DI 
0C0D    75 06                     JNE         L$157 
0C0F    83 7E B6 00               CMP         word ptr -0x4a[BP],0x0000 
0C13    74 52                     JE          L$159 
0C15                          L$157:
0C15    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
0C18    83 C3 03                  ADD         BX,0x0003 
0C1B    89 F9                     MOV         CX,DI 
0C1D    8B 46 B6                  MOV         AX,word ptr -0x4a[BP] 
0C20    89 FA                     MOV         DX,DI 
0C22    9A 00 00 00 00            CALL        strcpy_ 
0C27    BB 31 00                  MOV         BX,offset L$551 
0C2A    B9 00 00                  MOV         CX,LinkNode_DATA2 
0C2D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C30    8C D2                     MOV         DX,SS 
0C32    9A 00 00 00 00            CALL        strstr_ 
0C37    89 46 B6                  MOV         word ptr -0x4a[BP],AX 
0C3A    89 D7                     MOV         DI,DX 
0C3C    EB CD                     JMP         L$156 
0C3E                          L$158:
0C3E    8B 5E B6                  MOV         BX,word ptr -0x4a[BP] 
0C41    83 C3 03                  ADD         BX,0x0003 
0C44    89 F9                     MOV         CX,DI 
0C46    89 F0                     MOV         AX,SI 
0C48    8C DA                     MOV         DX,DS 
0C4A    9A 00 00 00 00            CALL        strcpy_ 
0C4F    BB 2C 00                  MOV         BX,offset L$550 
0C52    B9 00 00                  MOV         CX,LinkNode_DATA2 
0C55    89 F0                     MOV         AX,SI 
0C57    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0C5A    9A 00 00 00 00            CALL        strstr_ 
0C5F    89 46 B6                  MOV         word ptr -0x4a[BP],AX 
0C62    89 D7                     MOV         DI,DX 
0C64    E9 66 FF                  JMP         L$151 
0C67                          L$159:
0C67    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C6A    8C 56 3E                  MOV         word ptr 0x3e[BP],SS 
0C6D    16                        PUSH        SS 
0C6E    07                        POP         ES 
0C6F    EB 2D                     JMP         L$165 
0C71                          L$160:
0C71    46                        INC         SI 
0C72    83 FE 04                  CMP         SI,0x0004 
0C75    7D 50                     JGE         L$166 
0C77                          L$161:
0C77    89 CF                     MOV         DI,CX 
0C79    01 F7                     ADD         DI,SI 
0C7B    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0C7E    84 C0                     TEST        AL,AL 
0C80    74 1B                     JE          L$164 
0C82    3C 41                     CMP         AL,0x41 
0C84    72 0D                     JB          L$162 
0C86    3C 5A                     CMP         AL,0x5a 
0C88    77 09                     JA          L$162 
0C8A    30 E4                     XOR         AH,AH 
0C8C    89 C2                     MOV         DX,AX 
0C8E    83 C2 20                  ADD         DX,0x0020 
0C91    EB 04                     JMP         L$163 
0C93                          L$162:
0C93    30 E4                     XOR         AH,AH 
0C95    89 C2                     MOV         DX,AX 
0C97                          L$163:
0C97    3A 92 6C FF               CMP         DL,byte ptr -0x94[BP+SI] 
0C9B    74 D4                     JE          L$160 
0C9D                          L$164:
0C9D    43                        INC         BX 
0C9E                          L$165:
0C9E    8E 5E 3E                  MOV         DS,word ptr 0x3e[BP] 
0CA1    80 3F 00                  CMP         byte ptr [BX],0x00 
0CA4    74 41                     JE          L$167 
0CA6    89 D9                     MOV         CX,BX 
0CA8    8C D8                     MOV         AX,DS 
0CAA    8C 5E 74                  MOV         word ptr 0x74[BP],DS 
0CAD    8D BE 6C FF               LEA         DI,-0x94[BP] 
0CB1    16                        PUSH        SS 
0CB2    1F                        POP         DS 
0CB3    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0CB6    A5                        MOVSW       
0CB7    A5                        MOVSW       
0CB8    A4                        MOVSB       
0CB9    8E D8                     MOV         DS,AX 
0CBB    80 3F 26                  CMP         byte ptr [BX],0x26 
0CBE    75 DD                     JNE         L$164 
0CC0    31 F6                     XOR         SI,SI 
0CC2    8E 5E 74                  MOV         DS,word ptr 0x74[BP] 
0CC5    EB B0                     JMP         L$161 
0CC7                          L$166:
0CC7    8D 4F 05                  LEA         CX,0x5[BX] 
0CCA    89 C8                     MOV         AX,CX 
0CCC    8B 56 3E                  MOV         DX,word ptr 0x3e[BP] 
0CCF    9A 00 00 00 00            CALL        strlen_ 
0CD4    40                        INC         AX 
0CD5    50                        PUSH        AX 
0CD6    8D 47 01                  LEA         AX,0x1[BX] 
0CD9    89 CB                     MOV         BX,CX 
0CDB    8B 4E 3E                  MOV         CX,word ptr 0x3e[BP] 
0CDE    89 CA                     MOV         DX,CX 
0CE0    9A 00 00 00 00            CALL        memmove_ 
0CE5    EB 80                     JMP         L$159 
0CE7                          L$167:
0CE7    B9 00 00                  MOV         CX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CEA    8C D3                     MOV         BX,SS 
0CEC    89 C8                     MOV         AX,CX 
0CEE    89 DA                     MOV         DX,BX 
0CF0    9A 00 00 00 00            CALL        strlen_ 
0CF5    BA 00 02                  MOV         DX,0x0200 
0CF8    29 C2                     SUB         DX,AX 
0CFA    89 D0                     MOV         AX,DX 
0CFC    48                        DEC         AX 
0CFD    FF 76 5A                  PUSH        word ptr 0x5a[BP] 
0D00    FF 76 78                  PUSH        word ptr 0x78[BP] 
0D03    BA 00 00                  MOV         DX,LinkNode_DATA2 
0D06    52                        PUSH        DX 
0D07    BA 4F 00                  MOV         DX,offset L$557 
0D0A    52                        PUSH        DX 
0D0B    50                        PUSH        AX 
0D0C    89 C8                     MOV         AX,CX 
0D0E    89 DA                     MOV         DX,BX 
0D10    9A 00 00 00 00            CALL        strlen_ 
0D15    01 C8                     ADD         AX,CX 
0D17    53                        PUSH        BX 
0D18    50                        PUSH        AX 
0D19    9A 00 00 00 00            CALL        snprintf_ 
0D1E    83 C4 0E                  ADD         SP,0x000e 
0D21    31 C0                     XOR         AX,AX 
0D23    50                        PUSH        AX 
0D24    50                        PUSH        AX 
0D25    53                        PUSH        BX 
0D26    51                        PUSH        CX 
0D27    E9 C3 08                  JMP         L$295 
0D2A                          L$168:
0D2A    BB 36 00                  MOV         BX,offset L$552 
0D2D    B9 00 00                  MOV         CX,LinkNode_DATA2 
0D30    89 F0                     MOV         AX,SI 
0D32    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
0D35    9A 00 00 00 00            CALL        strstr_ 
0D3A    3B 56 E8                  CMP         DX,word ptr -0x18[BP] 
0D3D    75 5F                     JNE         L$173 
0D3F    39 F0                     CMP         AX,SI 
0D41    75 5B                     JNE         L$173 
0D43    BB 39 00                  MOV         BX,offset L$553 
0D46    B9 00 00                  MOV         CX,LinkNode_DATA2 
0D49    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D4C    8C D2                     MOV         DX,SS 
0D4E    9A 00 00 00 00            CALL        strcpy_ 
0D53    89 F3                     MOV         BX,SI 
0D55    8B 4E E8                  MOV         CX,word ptr -0x18[BP] 
0D58    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
0D5B    8C D2                     MOV         DX,SS 
0D5D    9A 00 00 00 00            CALL        strcpy_ 
0D62    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D65    16                        PUSH        SS 
0D66    1F                        POP         DS 
0D67    EB 01                     JMP         L$170 
0D69                          L$169:
0D69    47                        INC         DI 
0D6A                          L$170:
0D6A    8A 05                     MOV         AL,byte ptr [DI] 
0D6C    84 C0                     TEST        AL,AL 
0D6E    74 09                     JE          L$171 
0D70    3C 5C                     CMP         AL,0x5c 
0D72    75 F5                     JNE         L$169 
0D74    C6 05 2F                  MOV         byte ptr [DI],0x2f 
0D77    EB F0                     JMP         L$169 
0D79                          L$171:
0D79    BB 1F 00                  MOV         BX,offset L$547 
0D7C    B9 00 00                  MOV         CX,LinkNode_DATA2 
0D7F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D82    8C D2                     MOV         DX,SS 
0D84    9A 00 00 00 00            CALL        strstr_ 
0D89    85 D2                     TEST        DX,DX 
0D8B    75 04                     JNE         L$172 
0D8D    85 C0                     TEST        AX,AX 
0D8F    74 10                     JE          L$174 
0D91                          L$172:
0D91    89 C3                     MOV         BX,AX 
0D93    43                        INC         BX 
0D94    43                        INC         BX 
0D95    89 D1                     MOV         CX,DX 
0D97    9A 00 00 00 00            CALL        strcpy_ 
0D9C    EB DB                     JMP         L$171 
0D9E                          L$173:
0D9E    E9 56 01                  JMP         L$193 
0DA1                          L$174:
0DA1    BB 23 00                  MOV         BX,offset L$548 
0DA4    B9 00 00                  MOV         CX,LinkNode_DATA2 
0DA7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DAA    8C D2                     MOV         DX,SS 
0DAC    9A 00 00 00 00            CALL        strstr_ 
0DB1    89 46 00                  MOV         word ptr [BP],AX 
0DB4    89 D7                     MOV         DI,DX 
0DB6    BB 28 00                  MOV         BX,offset L$549 
0DB9    B9 00 00                  MOV         CX,LinkNode_DATA2 
0DBC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DBF    8C D2                     MOV         DX,SS 
0DC1    9A 00 00 00 00            CALL        strstr_ 
0DC6    89 C6                     MOV         SI,AX 
0DC8    89 46 A4                  MOV         word ptr -0x5c[BP],AX 
0DCB    85 D2                     TEST        DX,DX 
0DCD    75 04                     JNE         L$175 
0DCF    85 C0                     TEST        AX,AX 
0DD1    74 06                     JE          L$176 
0DD3                          L$175:
0DD3    83 C6 03                  ADD         SI,0x0003 
0DD6    89 76 A4                  MOV         word ptr -0x5c[BP],SI 
0DD9                          L$176:
0DD9    85 FF                     TEST        DI,DI 
0DDB    75 06                     JNE         L$177 
0DDD    83 7E 00 00               CMP         word ptr [BP],0x0000 
0DE1    74 24                     JE          L$179 
0DE3                          L$177:
0DE3    8B 46 00                  MOV         AX,word ptr [BP] 
0DE6    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DE9    76 1C                     JBE         L$179 
0DEB    89 7E CC                  MOV         word ptr -0x34[BP],DI 
0DEE    89 C6                     MOV         SI,AX 
0DF0    4E                        DEC         SI 
0DF1    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0DF4                          L$178:
0DF4    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DF8    76 0F                     JBE         L$180 
0DFA    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0DFD    74 0A                     JE          L$180 
0DFF    3B 76 A4                  CMP         SI,word ptr -0x5c[BP] 
0E02    76 05                     JBE         L$180 
0E04    4E                        DEC         SI 
0E05    EB ED                     JMP         L$178 
0E07                          L$179:
0E07    EB 6A                     JMP         L$184 
0E09                          L$180:
0E09    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0E0C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0E0F    75 06                     JNE         L$181 
0E11    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E15    77 33                     JA          L$183 
0E17                          L$181:
0E17    85 FF                     TEST        DI,DI 
0E19    75 06                     JNE         L$182 
0E1B    83 7E 00 00               CMP         word ptr [BP],0x0000 
0E1F    74 52                     JE          L$184 
0E21                          L$182:
0E21    8B 5E 00                  MOV         BX,word ptr [BP] 
0E24    83 C3 03                  ADD         BX,0x0003 
0E27    89 F9                     MOV         CX,DI 
0E29    8B 46 00                  MOV         AX,word ptr [BP] 
0E2C    89 FA                     MOV         DX,DI 
0E2E    9A 00 00 00 00            CALL        strcpy_ 
0E33    BB 31 00                  MOV         BX,offset L$551 
0E36    B9 00 00                  MOV         CX,LinkNode_DATA2 
0E39    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E3C    8C D2                     MOV         DX,SS 
0E3E    9A 00 00 00 00            CALL        strstr_ 
0E43    89 46 00                  MOV         word ptr [BP],AX 
0E46    89 D7                     MOV         DI,DX 
0E48    EB CD                     JMP         L$181 
0E4A                          L$183:
0E4A    8B 5E 00                  MOV         BX,word ptr [BP] 
0E4D    83 C3 03                  ADD         BX,0x0003 
0E50    89 F9                     MOV         CX,DI 
0E52    89 F0                     MOV         AX,SI 
0E54    8C DA                     MOV         DX,DS 
0E56    9A 00 00 00 00            CALL        strcpy_ 
0E5B    BB 2C 00                  MOV         BX,offset L$550 
0E5E    B9 00 00                  MOV         CX,LinkNode_DATA2 
0E61    89 F0                     MOV         AX,SI 
0E63    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
0E66    9A 00 00 00 00            CALL        strstr_ 
0E6B    89 46 00                  MOV         word ptr [BP],AX 
0E6E    89 D7                     MOV         DI,DX 
0E70    E9 66 FF                  JMP         L$176 
0E73                          L$184:
0E73    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E76    8C 56 42                  MOV         word ptr 0x42[BP],SS 
0E79    16                        PUSH        SS 
0E7A    07                        POP         ES 
0E7B    EB 2D                     JMP         L$190 
0E7D                          L$185:
0E7D    46                        INC         SI 
0E7E    83 FE 04                  CMP         SI,0x0004 
0E81    7D 53                     JGE         L$192 
0E83                          L$186:
0E83    89 CF                     MOV         DI,CX 
0E85    01 F7                     ADD         DI,SI 
0E87    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0E8A    84 C0                     TEST        AL,AL 
0E8C    74 1B                     JE          L$189 
0E8E    3C 41                     CMP         AL,0x41 
0E90    72 0D                     JB          L$187 
0E92    3C 5A                     CMP         AL,0x5a 
0E94    77 09                     JA          L$187 
0E96    30 E4                     XOR         AH,AH 
0E98    89 C2                     MOV         DX,AX 
0E9A    83 C2 20                  ADD         DX,0x0020 
0E9D    EB 04                     JMP         L$188 
0E9F                          L$187:
0E9F    30 E4                     XOR         AH,AH 
0EA1    89 C2                     MOV         DX,AX 
0EA3                          L$188:
0EA3    3A 92 48 FF               CMP         DL,byte ptr -0xb8[BP+SI] 
0EA7    74 D4                     JE          L$185 
0EA9                          L$189:
0EA9    43                        INC         BX 
0EAA                          L$190:
0EAA    8E 5E 42                  MOV         DS,word ptr 0x42[BP] 
0EAD    80 3F 00                  CMP         byte ptr [BX],0x00 
0EB0    75 03                     JNE         L$191 
0EB2    E9 32 FE                  JMP         L$167 
0EB5                          L$191:
0EB5    89 D9                     MOV         CX,BX 
0EB7    8C D8                     MOV         AX,DS 
0EB9    8C 5E 76                  MOV         word ptr 0x76[BP],DS 
0EBC    8D BE 48 FF               LEA         DI,-0xb8[BP] 
0EC0    16                        PUSH        SS 
0EC1    1F                        POP         DS 
0EC2    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0EC5    A5                        MOVSW       
0EC6    A5                        MOVSW       
0EC7    A4                        MOVSB       
0EC8    8E D8                     MOV         DS,AX 
0ECA    80 3F 26                  CMP         byte ptr [BX],0x26 
0ECD    75 DA                     JNE         L$189 
0ECF    31 F6                     XOR         SI,SI 
0ED1    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
0ED4    EB AD                     JMP         L$186 
0ED6                          L$192:
0ED6    8D 4F 05                  LEA         CX,0x5[BX] 
0ED9    89 C8                     MOV         AX,CX 
0EDB    8B 56 42                  MOV         DX,word ptr 0x42[BP] 
0EDE    9A 00 00 00 00            CALL        strlen_ 
0EE3    40                        INC         AX 
0EE4    50                        PUSH        AX 
0EE5    8D 47 01                  LEA         AX,0x1[BX] 
0EE8    89 CB                     MOV         BX,CX 
0EEA    8B 4E 42                  MOV         CX,word ptr 0x42[BP] 
0EED    89 CA                     MOV         DX,CX 
0EEF    9A 00 00 00 00            CALL        memmove_ 
0EF4    E9 7C FF                  JMP         L$184 
0EF7                          L$193:
0EF7    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0EFA    80 3C 23                  CMP         byte ptr [SI],0x23 
0EFD    75 5C                     JNE         L$198 
0EFF    8B 5E 18                  MOV         BX,word ptr 0x18[BP] 
0F02    8B 4E 36                  MOV         CX,word ptr 0x36[BP] 
0F05    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F08    8C D2                     MOV         DX,SS 
0F0A    9A 00 00 00 00            CALL        strcpy_ 
0F0F    BB 23 00                  MOV         BX,0x0023 
0F12    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F15    8C D2                     MOV         DX,SS 
0F17    9A 00 00 00 00            CALL        strchr_ 
0F1C    89 C3                     MOV         BX,AX 
0F1E    85 D2                     TEST        DX,DX 
0F20    75 04                     JNE         L$194 
0F22    85 C0                     TEST        AX,AX 
0F24    74 05                     JE          L$195 
0F26                          L$194:
0F26    8E DA                     MOV         DS,DX 
0F28    C6 07 00                  MOV         byte ptr [BX],0x00 
0F2B                          L$195:
0F2B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F2E    8C D2                     MOV         DX,SS 
0F30    9A 00 00 00 00            CALL        strlen_ 
0F35    8C D2                     MOV         DX,SS 
0F37    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F3A    89 F3                     MOV         BX,SI 
0F3C    8B 4E E8                  MOV         CX,word ptr -0x18[BP] 
0F3F    9A 00 00 00 00            CALL        strcpy_ 
0F44    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F47    16                        PUSH        SS 
0F48    1F                        POP         DS 
0F49    EB 01                     JMP         L$197 
0F4B                          L$196:
0F4B    47                        INC         DI 
0F4C                          L$197:
0F4C    8A 05                     MOV         AL,byte ptr [DI] 
0F4E    84 C0                     TEST        AL,AL 
0F50    74 0C                     JE          L$199 
0F52    3C 5C                     CMP         AL,0x5c 
0F54    75 F5                     JNE         L$196 
0F56    C6 05 2F                  MOV         byte ptr [DI],0x2f 
0F59    EB F0                     JMP         L$196 
0F5B                          L$198:
0F5B    E9 79 01                  JMP         L$220 
0F5E                          L$199:
0F5E    BB 1F 00                  MOV         BX,offset L$547 
0F61    B9 00 00                  MOV         CX,LinkNode_DATA2 
0F64    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F67    8C D2                     MOV         DX,SS 
0F69    9A 00 00 00 00            CALL        strstr_ 
0F6E    85 D2                     TEST        DX,DX 
0F70    75 04                     JNE         L$200 
0F72    85 C0                     TEST        AX,AX 
0F74    74 0D                     JE          L$201 
0F76                          L$200:
0F76    89 C3                     MOV         BX,AX 
0F78    43                        INC         BX 
0F79    43                        INC         BX 
0F7A    89 D1                     MOV         CX,DX 
0F7C    9A 00 00 00 00            CALL        strcpy_ 
0F81    EB DB                     JMP         L$199 
0F83                          L$201:
0F83    BB 23 00                  MOV         BX,offset L$548 
0F86    B9 00 00                  MOV         CX,LinkNode_DATA2 
0F89    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F8C    8C D2                     MOV         DX,SS 
0F8E    9A 00 00 00 00            CALL        strstr_ 
0F93    89 46 DE                  MOV         word ptr -0x22[BP],AX 
0F96    89 D7                     MOV         DI,DX 
0F98    BB 28 00                  MOV         BX,offset L$549 
0F9B    B9 00 00                  MOV         CX,LinkNode_DATA2 
0F9E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FA1    8C D2                     MOV         DX,SS 
0FA3    9A 00 00 00 00            CALL        strstr_ 
0FA8    89 C6                     MOV         SI,AX 
0FAA    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
0FAD    85 D2                     TEST        DX,DX 
0FAF    75 04                     JNE         L$202 
0FB1    85 C0                     TEST        AX,AX 
0FB3    74 06                     JE          L$203 
0FB5                          L$202:
0FB5    83 C6 03                  ADD         SI,0x0003 
0FB8    89 76 6A                  MOV         word ptr 0x6a[BP],SI 
0FBB                          L$203:
0FBB    85 FF                     TEST        DI,DI 
0FBD    75 06                     JNE         L$204 
0FBF    83 7E DE 00               CMP         word ptr -0x22[BP],0x0000 
0FC3    74 24                     JE          L$206 
0FC5                          L$204:
0FC5    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
0FC8    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FCB    76 1C                     JBE         L$206 
0FCD    89 7E 06                  MOV         word ptr 0x6[BP],DI 
0FD0    89 C6                     MOV         SI,AX 
0FD2    4E                        DEC         SI 
0FD3    8E 5E 06                  MOV         DS,word ptr 0x6[BP] 
0FD6                          L$205:
0FD6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FDA    76 0F                     JBE         L$207 
0FDC    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0FDF    74 0A                     JE          L$207 
0FE1    3B 76 6A                  CMP         SI,word ptr 0x6a[BP] 
0FE4    76 05                     JBE         L$207 
0FE6    4E                        DEC         SI 
0FE7    EB ED                     JMP         L$205 
0FE9                          L$206:
0FE9    EB 6A                     JMP         L$211 
0FEB                          L$207:
0FEB    8E 5E 06                  MOV         DS,word ptr 0x6[BP] 
0FEE    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0FF1    75 06                     JNE         L$208 
0FF3    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FF7    77 33                     JA          L$210 
0FF9                          L$208:
0FF9    85 FF                     TEST        DI,DI 
0FFB    75 06                     JNE         L$209 
0FFD    83 7E DE 00               CMP         word ptr -0x22[BP],0x0000 
1001    74 52                     JE          L$211 
1003                          L$209:
1003    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
1006    83 C3 03                  ADD         BX,0x0003 
1009    89 F9                     MOV         CX,DI 
100B    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
100E    89 FA                     MOV         DX,DI 
1010    9A 00 00 00 00            CALL        strcpy_ 
1015    BB 31 00                  MOV         BX,offset L$551 
1018    B9 00 00                  MOV         CX,LinkNode_DATA2 
101B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
101E    8C D2                     MOV         DX,SS 
1020    9A 00 00 00 00            CALL        strstr_ 
1025    89 46 DE                  MOV         word ptr -0x22[BP],AX 
1028    89 D7                     MOV         DI,DX 
102A    EB CD                     JMP         L$208 
102C                          L$210:
102C    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
102F    83 C3 03                  ADD         BX,0x0003 
1032    89 F9                     MOV         CX,DI 
1034    89 F0                     MOV         AX,SI 
1036    8C DA                     MOV         DX,DS 
1038    9A 00 00 00 00            CALL        strcpy_ 
103D    BB 2C 00                  MOV         BX,offset L$550 
1040    B9 00 00                  MOV         CX,LinkNode_DATA2 
1043    89 F0                     MOV         AX,SI 
1045    8B 56 06                  MOV         DX,word ptr 0x6[BP] 
1048    9A 00 00 00 00            CALL        strstr_ 
104D    89 46 DE                  MOV         word ptr -0x22[BP],AX 
1050    89 D7                     MOV         DI,DX 
1052    E9 66 FF                  JMP         L$203 
1055                          L$211:
1055    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1058    8C 56 44                  MOV         word ptr 0x44[BP],SS 
105B    16                        PUSH        SS 
105C    07                        POP         ES 
105D    EB 2C                     JMP         L$217 
105F                          L$212:
105F    46                        INC         SI 
1060    83 FE 04                  CMP         SI,0x0004 
1063    7D 51                     JGE         L$219 
1065                          L$213:
1065    89 CF                     MOV         DI,CX 
1067    01 F7                     ADD         DI,SI 
1069    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
106C    84 C0                     TEST        AL,AL 
106E    74 1A                     JE          L$216 
1070    3C 41                     CMP         AL,0x41 
1072    72 0D                     JB          L$214 
1074    3C 5A                     CMP         AL,0x5a 
1076    77 09                     JA          L$214 
1078    30 E4                     XOR         AH,AH 
107A    89 C2                     MOV         DX,AX 
107C    83 C2 20                  ADD         DX,0x0020 
107F    EB 04                     JMP         L$215 
1081                          L$214:
1081    30 E4                     XOR         AH,AH 
1083    89 C2                     MOV         DX,AX 
1085                          L$215:
1085    3A 52 96                  CMP         DL,byte ptr -0x6a[BP+SI] 
1088    74 D5                     JE          L$212 
108A                          L$216:
108A    43                        INC         BX 
108B                          L$217:
108B    8E 5E 44                  MOV         DS,word ptr 0x44[BP] 
108E    80 3F 00                  CMP         byte ptr [BX],0x00 
1091    75 03                     JNE         L$218 
1093    E9 51 FC                  JMP         L$167 
1096                          L$218:
1096    89 D9                     MOV         CX,BX 
1098    8C D8                     MOV         AX,DS 
109A    8C 5E 70                  MOV         word ptr 0x70[BP],DS 
109D    8D 7E 96                  LEA         DI,-0x6a[BP] 
10A0    16                        PUSH        SS 
10A1    1F                        POP         DS 
10A2    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
10A5    A5                        MOVSW       
10A6    A5                        MOVSW       
10A7    A4                        MOVSB       
10A8    8E D8                     MOV         DS,AX 
10AA    80 3F 26                  CMP         byte ptr [BX],0x26 
10AD    75 DB                     JNE         L$216 
10AF    31 F6                     XOR         SI,SI 
10B1    8E 5E 70                  MOV         DS,word ptr 0x70[BP] 
10B4    EB AF                     JMP         L$213 
10B6                          L$219:
10B6    8D 4F 05                  LEA         CX,0x5[BX] 
10B9    89 C8                     MOV         AX,CX 
10BB    8B 56 44                  MOV         DX,word ptr 0x44[BP] 
10BE    9A 00 00 00 00            CALL        strlen_ 
10C3    40                        INC         AX 
10C4    50                        PUSH        AX 
10C5    8D 47 01                  LEA         AX,0x1[BX] 
10C8    89 CB                     MOV         BX,CX 
10CA    8B 4E 44                  MOV         CX,word ptr 0x44[BP] 
10CD    89 CA                     MOV         DX,CX 
10CF    9A 00 00 00 00            CALL        memmove_ 
10D4    E9 7E FF                  JMP         L$211 
10D7                          L$220:
10D7    BB 3F 00                  MOV         BX,0x003f 
10DA    8B 46 18                  MOV         AX,word ptr 0x18[BP] 
10DD    8B 56 36                  MOV         DX,word ptr 0x36[BP] 
10E0    9A 00 00 00 00            CALL        strchr_ 
10E5    89 C1                     MOV         CX,AX 
10E7    85 D2                     TEST        DX,DX 
10E9    75 04                     JNE         L$221 
10EB    85 C0                     TEST        AX,AX 
10ED    74 3D                     JE          L$225 
10EF                          L$221:
10EF    BB 2F 00                  MOV         BX,0x002f 
10F2    8B 46 18                  MOV         AX,word ptr 0x18[BP] 
10F5    8B 56 36                  MOV         DX,word ptr 0x36[BP] 
10F8    9A 00 00 00 00            CALL        strchr_ 
10FD                          L$222:
10FD    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
1100    89 56 38                  MOV         word ptr 0x38[BP],DX 
1103    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
1107    75 06                     JNE         L$223 
1109    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
110D    74 3E                     JE          L$227 
110F                          L$223:
110F    8B 46 3A                  MOV         AX,word ptr 0x3a[BP] 
1112    40                        INC         AX 
1113    BB 2F 00                  MOV         BX,0x002f 
1116    8B 56 38                  MOV         DX,word ptr 0x38[BP] 
1119    9A 00 00 00 00            CALL        strchr_ 
111E    85 D2                     TEST        DX,DX 
1120    75 04                     JNE         L$224 
1122    85 C0                     TEST        AX,AX 
1124    74 62                     JE          L$230 
1126                          L$224:
1126    39 C8                     CMP         AX,CX 
1128    73 5E                     JAE         L$230 
112A    EB D1                     JMP         L$222 
112C                          L$225:
112C    BB 3F 00                  MOV         BX,offset L$554 
112F    B9 00 00                  MOV         CX,LinkNode_DATA2 
1132    8B 46 18                  MOV         AX,word ptr 0x18[BP] 
1135    8B 56 36                  MOV         DX,word ptr 0x36[BP] 
1138    9A 00 00 00 00            CALL        strstr_ 
113D    85 D2                     TEST        DX,DX 
113F    75 04                     JNE         L$226 
1141    85 C0                     TEST        AX,AX 
1143    74 0A                     JE          L$228 
1145                          L$226:
1145    05 03 00                  ADD         AX,0x0003 
1148    BB 2F 00                  MOV         BX,0x002f 
114B    EB 0B                     JMP         L$229 
114D                          L$227:
114D    EB 39                     JMP         L$230 
114F                          L$228:
114F    BB 2F 00                  MOV         BX,0x002f 
1152    8B 46 18                  MOV         AX,word ptr 0x18[BP] 
1155    8B 56 36                  MOV         DX,word ptr 0x36[BP] 
1158                          L$229:
1158    9A 00 00 00 00            CALL        strrchr_ 
115D    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
1160    89 56 38                  MOV         word ptr 0x38[BP],DX 
1163    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
1167    75 1F                     JNE         L$230 
1169    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
116D    75 19                     JNE         L$230 
116F    8B 46 18                  MOV         AX,word ptr 0x18[BP] 
1172    8B 56 36                  MOV         DX,word ptr 0x36[BP] 
1175    9A 00 00 00 00            CALL        strlen_ 
117A    8B 56 36                  MOV         DX,word ptr 0x36[BP] 
117D    89 56 38                  MOV         word ptr 0x38[BP],DX 
1180    8B 56 18                  MOV         DX,word ptr 0x18[BP] 
1183    01 C2                     ADD         DX,AX 
1185    89 56 3A                  MOV         word ptr 0x3a[BP],DX 
1188                          L$230:
1188    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
118B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
118E    75 3D                     JNE         L$235 
1190    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
1193                          L$231:
1193    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1196    75 03                     JNE         L$232 
1198    46                        INC         SI 
1199    EB F8                     JMP         L$231 
119B                          L$232:
119B    BB 43 00                  MOV         BX,offset L$555 
119E    B9 00 00                  MOV         CX,LinkNode_DATA2 
11A1    8B 46 18                  MOV         AX,word ptr 0x18[BP] 
11A4    8B 56 36                  MOV         DX,word ptr 0x36[BP] 
11A7    9A 00 00 00 00            CALL        strstr_ 
11AC    85 D2                     TEST        DX,DX 
11AE    75 04                     JNE         L$233 
11B0    85 C0                     TEST        AX,AX 
11B2    74 19                     JE          L$235 
11B4                          L$233:
11B4    05 03 00                  ADD         AX,0x0003 
11B7    BB 2F 00                  MOV         BX,0x002f 
11BA    9A 00 00 00 00            CALL        strchr_ 
11BF    85 D2                     TEST        DX,DX 
11C1    75 04                     JNE         L$234 
11C3    85 C0                     TEST        AX,AX 
11C5    74 06                     JE          L$235 
11C7                          L$234:
11C7    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
11CA    89 56 38                  MOV         word ptr 0x38[BP],DX 
11CD                          L$235:
11CD    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
11D1    75 06                     JNE         L$236 
11D3    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
11D7    74 3F                     JE          L$241 
11D9                          L$236:
11D9    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
11DC    16                        PUSH        SS 
11DD    1F                        POP         DS 
11DE    8B 5E 18                  MOV         BX,word ptr 0x18[BP] 
11E1    8B 4E 36                  MOV         CX,word ptr 0x36[BP] 
11E4    8E C1                     MOV         ES,CX 
11E6    EB 08                     JMP         L$238 
11E8                          L$237:
11E8    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
11EB    88 05                     MOV         byte ptr [DI],AL 
11ED    89 D7                     MOV         DI,DX 
11EF    43                        INC         BX 
11F0                          L$238:
11F0    8D 55 01                  LEA         DX,0x1[DI] 
11F3    3B 4E 38                  CMP         CX,word ptr 0x38[BP] 
11F6    75 F0                     JNE         L$237 
11F8    3B 5E 3A                  CMP         BX,word ptr 0x3a[BP] 
11FB    75 EB                     JNE         L$237 
11FD    C6 05 2F                  MOV         byte ptr [DI],0x2f 
1200    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
1203    89 D7                     MOV         DI,DX 
1205    8E C3                     MOV         ES,BX 
1207    EB 04                     JMP         L$240 
1209                          L$239:
1209    88 05                     MOV         byte ptr [DI],AL 
120B    47                        INC         DI 
120C    46                        INC         SI 
120D                          L$240:
120D    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1210    84 C0                     TEST        AL,AL 
1212    75 F5                     JNE         L$239 
1214    88 05                     MOV         byte ptr [DI],AL 
1216    EB 1F                     JMP         L$242 
1218                          L$241:
1218    BB 47 00                  MOV         BX,offset L$556 
121B    B9 00 00                  MOV         CX,LinkNode_DATA2 
121E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1221    8C D2                     MOV         DX,SS 
1223    9A 00 00 00 00            CALL        strcpy_ 
1228    89 F3                     MOV         BX,SI 
122A    8B 4E E8                  MOV         CX,word ptr -0x18[BP] 
122D    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
1230    8C D2                     MOV         DX,SS 
1232    9A 00 00 00 00            CALL        strcpy_ 
1237                          L$242:
1237    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
123A    16                        PUSH        SS 
123B    1F                        POP         DS 
123C    EB 01                     JMP         L$244 
123E                          L$243:
123E    43                        INC         BX 
123F                          L$244:
123F    8A 07                     MOV         AL,byte ptr [BX] 
1241    84 C0                     TEST        AL,AL 
1243    74 09                     JE          L$245 
1245    3C 5C                     CMP         AL,0x5c 
1247    75 F5                     JNE         L$243 
1249    C6 07 2F                  MOV         byte ptr [BX],0x2f 
124C    EB F0                     JMP         L$243 
124E                          L$245:
124E    BB 1F 00                  MOV         BX,offset L$547 
1251    B9 00 00                  MOV         CX,LinkNode_DATA2 
1254    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1257    8C D2                     MOV         DX,SS 
1259    9A 00 00 00 00            CALL        strstr_ 
125E    85 D2                     TEST        DX,DX 
1260    75 04                     JNE         L$246 
1262    85 C0                     TEST        AX,AX 
1264    74 0D                     JE          L$247 
1266                          L$246:
1266    89 C3                     MOV         BX,AX 
1268    43                        INC         BX 
1269    43                        INC         BX 
126A    89 D1                     MOV         CX,DX 
126C    9A 00 00 00 00            CALL        strcpy_ 
1271    EB DB                     JMP         L$245 
1273                          L$247:
1273    BB 23 00                  MOV         BX,offset L$548 
1276    B9 00 00                  MOV         CX,LinkNode_DATA2 
1279    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
127C    8C D2                     MOV         DX,SS 
127E    9A 00 00 00 00            CALL        strstr_ 
1283    89 46 10                  MOV         word ptr 0x10[BP],AX 
1286    89 D7                     MOV         DI,DX 
1288    BB 28 00                  MOV         BX,offset L$549 
128B    B9 00 00                  MOV         CX,LinkNode_DATA2 
128E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1291    8C D2                     MOV         DX,SS 
1293    9A 00 00 00 00            CALL        strstr_ 
1298    89 C6                     MOV         SI,AX 
129A    89 46 46                  MOV         word ptr 0x46[BP],AX 
129D    85 D2                     TEST        DX,DX 
129F    75 04                     JNE         L$248 
12A1    85 C0                     TEST        AX,AX 
12A3    74 06                     JE          L$249 
12A5                          L$248:
12A5    83 C6 03                  ADD         SI,0x0003 
12A8    89 76 46                  MOV         word ptr 0x46[BP],SI 
12AB                          L$249:
12AB    85 FF                     TEST        DI,DI 
12AD    75 06                     JNE         L$250 
12AF    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
12B3    74 24                     JE          L$252 
12B5                          L$250:
12B5    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
12B8    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12BB    76 1C                     JBE         L$252 
12BD    89 7E A2                  MOV         word ptr -0x5e[BP],DI 
12C0    89 C6                     MOV         SI,AX 
12C2    4E                        DEC         SI 
12C3    8E 5E A2                  MOV         DS,word ptr -0x5e[BP] 
12C6                          L$251:
12C6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12CA    76 0F                     JBE         L$253 
12CC    80 3C 2F                  CMP         byte ptr [SI],0x2f 
12CF    74 0A                     JE          L$253 
12D1    3B 76 46                  CMP         SI,word ptr 0x46[BP] 
12D4    76 05                     JBE         L$253 
12D6    4E                        DEC         SI 
12D7    EB ED                     JMP         L$251 
12D9                          L$252:
12D9    EB 6A                     JMP         L$257 
12DB                          L$253:
12DB    8E 5E A2                  MOV         DS,word ptr -0x5e[BP] 
12DE    80 3C 2F                  CMP         byte ptr [SI],0x2f 
12E1    75 06                     JNE         L$254 
12E3    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12E7    77 33                     JA          L$256 
12E9                          L$254:
12E9    85 FF                     TEST        DI,DI 
12EB    75 06                     JNE         L$255 
12ED    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
12F1    74 52                     JE          L$257 
12F3                          L$255:
12F3    8B 5E 10                  MOV         BX,word ptr 0x10[BP] 
12F6    83 C3 03                  ADD         BX,0x0003 
12F9    89 F9                     MOV         CX,DI 
12FB    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
12FE    89 FA                     MOV         DX,DI 
1300    9A 00 00 00 00            CALL        strcpy_ 
1305    BB 31 00                  MOV         BX,offset L$551 
1308    B9 00 00                  MOV         CX,LinkNode_DATA2 
130B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
130E    8C D2                     MOV         DX,SS 
1310    9A 00 00 00 00            CALL        strstr_ 
1315    89 46 10                  MOV         word ptr 0x10[BP],AX 
1318    89 D7                     MOV         DI,DX 
131A    EB CD                     JMP         L$254 
131C                          L$256:
131C    8B 5E 10                  MOV         BX,word ptr 0x10[BP] 
131F    83 C3 03                  ADD         BX,0x0003 
1322    89 F9                     MOV         CX,DI 
1324    89 F0                     MOV         AX,SI 
1326    8C DA                     MOV         DX,DS 
1328    9A 00 00 00 00            CALL        strcpy_ 
132D    BB 2C 00                  MOV         BX,offset L$550 
1330    B9 00 00                  MOV         CX,LinkNode_DATA2 
1333    89 F0                     MOV         AX,SI 
1335    8B 56 A2                  MOV         DX,word ptr -0x5e[BP] 
1338    9A 00 00 00 00            CALL        strstr_ 
133D    89 46 10                  MOV         word ptr 0x10[BP],AX 
1340    89 D7                     MOV         DI,DX 
1342    E9 66 FF                  JMP         L$249 
1345                          L$257:
1345    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1348    8C 56 14                  MOV         word ptr 0x14[BP],SS 
134B    16                        PUSH        SS 
134C    07                        POP         ES 
134D    EB 2D                     JMP         L$263 
134F                          L$258:
134F    46                        INC         SI 
1350    83 FE 04                  CMP         SI,0x0004 
1353    7D 53                     JGE         L$265 
1355                          L$259:
1355    89 CF                     MOV         DI,CX 
1357    01 F7                     ADD         DI,SI 
1359    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
135C    84 C0                     TEST        AL,AL 
135E    74 1B                     JE          L$262 
1360    3C 41                     CMP         AL,0x41 
1362    72 0D                     JB          L$260 
1364    3C 5A                     CMP         AL,0x5a 
1366    77 09                     JA          L$260 
1368    30 E4                     XOR         AH,AH 
136A    89 C2                     MOV         DX,AX 
136C    83 C2 20                  ADD         DX,0x0020 
136F    EB 04                     JMP         L$261 
1371                          L$260:
1371    30 E4                     XOR         AH,AH 
1373    89 C2                     MOV         DX,AX 
1375                          L$261:
1375    3A 92 78 FF               CMP         DL,byte ptr -0x88[BP+SI] 
1379    74 D4                     JE          L$258 
137B                          L$262:
137B    43                        INC         BX 
137C                          L$263:
137C    8E 5E 14                  MOV         DS,word ptr 0x14[BP] 
137F    80 3F 00                  CMP         byte ptr [BX],0x00 
1382    75 03                     JNE         L$264 
1384    E9 60 F9                  JMP         L$167 
1387                          L$264:
1387    89 D9                     MOV         CX,BX 
1389    8C D8                     MOV         AX,DS 
138B    8C 5E 72                  MOV         word ptr 0x72[BP],DS 
138E    8D BE 78 FF               LEA         DI,-0x88[BP] 
1392    16                        PUSH        SS 
1393    1F                        POP         DS 
1394    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1397    A5                        MOVSW       
1398    A5                        MOVSW       
1399    A4                        MOVSB       
139A    8E D8                     MOV         DS,AX 
139C    80 3F 26                  CMP         byte ptr [BX],0x26 
139F    75 DA                     JNE         L$262 
13A1    31 F6                     XOR         SI,SI 
13A3    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
13A6    EB AD                     JMP         L$259 
13A8                          L$265:
13A8    8D 4F 05                  LEA         CX,0x5[BX] 
13AB    89 C8                     MOV         AX,CX 
13AD    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
13B0    9A 00 00 00 00            CALL        strlen_ 
13B5    40                        INC         AX 
13B6    50                        PUSH        AX 
13B7    8D 47 01                  LEA         AX,0x1[BX] 
13BA    89 CB                     MOV         BX,CX 
13BC    8B 4E 14                  MOV         CX,word ptr 0x14[BP] 
13BF    89 CA                     MOV         DX,CX 
13C1    9A 00 00 00 00            CALL        memmove_ 
13C6    E9 7C FF                  JMP         L$257 
13C9                          L$266:
13C9    31 C0                     XOR         AX,AX 
13CB    50                        PUSH        AX 
13CC    50                        PUSH        AX 
13CD    8B 46 48                  MOV         AX,word ptr 0x48[BP] 
13D0    05 14 00                  ADD         AX,0x0014 
13D3    BA 0E 00                  MOV         DX,0x000e 
13D6    52                        PUSH        DX 
13D7    BB 00 00                  MOV         BX,offset L$545 
13DA    B9 00 00                  MOV         CX,LinkNode_DATA2 
13DD    8B 56 52                  MOV         DX,word ptr 0x52[BP] 
13E0    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
13E5    89 D7                     MOV         DI,DX 
13E7    36 8B 16 00 00            MOV         DX,word ptr SS:App far * far App::app 
13EC    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
13F1    83 C2 42                  ADD         DX,0x0042 
13F4    89 56 22                  MOV         word ptr 0x22[BP],DX 
13F7    89 5E D2                  MOV         word ptr -0x2e[BP],BX 
13FA    89 C6                     MOV         SI,AX 
13FC    89 7E D4                  MOV         word ptr -0x2c[BP],DI 
13FF    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
1405    75 0C                     JNE         L$267 
1407    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
140D    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
1413                          L$267:
1413    BB 1B 00                  MOV         BX,offset L$546 
1416    B9 00 00                  MOV         CX,LinkNode_DATA2 
1419    89 F0                     MOV         AX,SI 
141B    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
141E    9A 00 00 00 00            CALL        strstr_ 
1423    89 C1                     MOV         CX,AX 
1425    85 D2                     TEST        DX,DX 
1427    75 04                     JNE         L$268 
1429    85 C0                     TEST        AX,AX 
142B    74 64                     JE          L$275 
142D                          L$268:
142D    BB 3F 00                  MOV         BX,0x003f 
1430    89 F0                     MOV         AX,SI 
1432    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
1435    9A 00 00 00 00            CALL        strchr_ 
143A    85 D2                     TEST        DX,DX 
143C    75 04                     JNE         L$269 
143E    85 C0                     TEST        AX,AX 
1440    74 04                     JE          L$270 
1442                          L$269:
1442    39 C1                     CMP         CX,AX 
1444    73 4B                     JAE         L$275 
1446                          L$270:
1446    89 F3                     MOV         BX,SI 
1448    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
144B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
144E    8C D2                     MOV         DX,SS 
1450    9A 00 00 00 00            CALL        strcpy_ 
1455    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1458    16                        PUSH        SS 
1459    1F                        POP         DS 
145A    EB 01                     JMP         L$272 
145C                          L$271:
145C    47                        INC         DI 
145D                          L$272:
145D    8A 05                     MOV         AL,byte ptr [DI] 
145F    84 C0                     TEST        AL,AL 
1461    74 09                     JE          L$273 
1463    3C 5C                     CMP         AL,0x5c 
1465    75 F5                     JNE         L$271 
1467    C6 05 2F                  MOV         byte ptr [DI],0x2f 
146A    EB F0                     JMP         L$271 
146C                          L$273:
146C    BB 1F 00                  MOV         BX,offset L$547 
146F    B9 00 00                  MOV         CX,LinkNode_DATA2 
1472    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1475    8C D2                     MOV         DX,SS 
1477    9A 00 00 00 00            CALL        strstr_ 
147C    85 D2                     TEST        DX,DX 
147E    75 04                     JNE         L$274 
1480    85 C0                     TEST        AX,AX 
1482    74 10                     JE          L$276 
1484                          L$274:
1484    89 C3                     MOV         BX,AX 
1486    43                        INC         BX 
1487    43                        INC         BX 
1488    89 D1                     MOV         CX,DX 
148A    9A 00 00 00 00            CALL        strcpy_ 
148F    EB DB                     JMP         L$273 
1491                          L$275:
1491    E9 6E 01                  JMP         L$297 
1494                          L$276:
1494    BB 23 00                  MOV         BX,offset L$548 
1497    B9 00 00                  MOV         CX,LinkNode_DATA2 
149A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
149D    8C D2                     MOV         DX,SS 
149F    9A 00 00 00 00            CALL        strstr_ 
14A4    89 46 16                  MOV         word ptr 0x16[BP],AX 
14A7    89 D7                     MOV         DI,DX 
14A9    BB 28 00                  MOV         BX,offset L$549 
14AC    B9 00 00                  MOV         CX,LinkNode_DATA2 
14AF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
14B2    8C D2                     MOV         DX,SS 
14B4    9A 00 00 00 00            CALL        strstr_ 
14B9    89 C6                     MOV         SI,AX 
14BB    89 46 6C                  MOV         word ptr 0x6c[BP],AX 
14BE    85 D2                     TEST        DX,DX 
14C0    75 04                     JNE         L$277 
14C2    85 C0                     TEST        AX,AX 
14C4    74 06                     JE          L$278 
14C6                          L$277:
14C6    83 C6 03                  ADD         SI,0x0003 
14C9    89 76 6C                  MOV         word ptr 0x6c[BP],SI 
14CC                          L$278:
14CC    85 FF                     TEST        DI,DI 
14CE    75 06                     JNE         L$279 
14D0    83 7E 16 00               CMP         word ptr 0x16[BP],0x0000 
14D4    74 24                     JE          L$281 
14D6                          L$279:
14D6    8B 46 16                  MOV         AX,word ptr 0x16[BP] 
14D9    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
14DC    76 1C                     JBE         L$281 
14DE    89 7E B4                  MOV         word ptr -0x4c[BP],DI 
14E1    89 C6                     MOV         SI,AX 
14E3    4E                        DEC         SI 
14E4    8E 5E B4                  MOV         DS,word ptr -0x4c[BP] 
14E7                          L$280:
14E7    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
14EB    76 0F                     JBE         L$282 
14ED    80 3C 2F                  CMP         byte ptr [SI],0x2f 
14F0    74 0A                     JE          L$282 
14F2    3B 76 6C                  CMP         SI,word ptr 0x6c[BP] 
14F5    76 05                     JBE         L$282 
14F7    4E                        DEC         SI 
14F8    EB ED                     JMP         L$280 
14FA                          L$281:
14FA    EB 6A                     JMP         L$286 
14FC                          L$282:
14FC    8E 5E B4                  MOV         DS,word ptr -0x4c[BP] 
14FF    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1502    75 06                     JNE         L$283 
1504    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1508    77 33                     JA          L$285 
150A                          L$283:
150A    85 FF                     TEST        DI,DI 
150C    75 06                     JNE         L$284 
150E    83 7E 16 00               CMP         word ptr 0x16[BP],0x0000 
1512    74 52                     JE          L$286 
1514                          L$284:
1514    8B 5E 16                  MOV         BX,word ptr 0x16[BP] 
1517    83 C3 03                  ADD         BX,0x0003 
151A    89 F9                     MOV         CX,DI 
151C    8B 46 16                  MOV         AX,word ptr 0x16[BP] 
151F    89 FA                     MOV         DX,DI 
1521    9A 00 00 00 00            CALL        strcpy_ 
1526    BB 31 00                  MOV         BX,offset L$551 
1529    B9 00 00                  MOV         CX,LinkNode_DATA2 
152C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
152F    8C D2                     MOV         DX,SS 
1531    9A 00 00 00 00            CALL        strstr_ 
1536    89 46 16                  MOV         word ptr 0x16[BP],AX 
1539    89 D7                     MOV         DI,DX 
153B    EB CD                     JMP         L$283 
153D                          L$285:
153D    8B 5E 16                  MOV         BX,word ptr 0x16[BP] 
1540    83 C3 03                  ADD         BX,0x0003 
1543    89 F9                     MOV         CX,DI 
1545    89 F0                     MOV         AX,SI 
1547    8C DA                     MOV         DX,DS 
1549    9A 00 00 00 00            CALL        strcpy_ 
154E    BB 2C 00                  MOV         BX,offset L$550 
1551    B9 00 00                  MOV         CX,LinkNode_DATA2 
1554    89 F0                     MOV         AX,SI 
1556    8B 56 B4                  MOV         DX,word ptr -0x4c[BP] 
1559    9A 00 00 00 00            CALL        strstr_ 
155E    89 46 16                  MOV         word ptr 0x16[BP],AX 
1561    89 D7                     MOV         DI,DX 
1563    E9 66 FF                  JMP         L$278 
1566                          L$286:
1566    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1569    8C 56 BC                  MOV         word ptr -0x44[BP],SS 
156C    16                        PUSH        SS 
156D    07                        POP         ES 
156E    EB 2D                     JMP         L$292 
1570                          L$287:
1570    46                        INC         SI 
1571    83 FE 04                  CMP         SI,0x0004 
1574    7D 50                     JGE         L$293 
1576                          L$288:
1576    89 CF                     MOV         DI,CX 
1578    01 F7                     ADD         DI,SI 
157A    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
157D    84 C0                     TEST        AL,AL 
157F    74 1B                     JE          L$291 
1581    3C 41                     CMP         AL,0x41 
1583    72 0D                     JB          L$289 
1585    3C 5A                     CMP         AL,0x5a 
1587    77 09                     JA          L$289 
1589    30 E4                     XOR         AH,AH 
158B    89 C2                     MOV         DX,AX 
158D    83 C2 20                  ADD         DX,0x0020 
1590    EB 04                     JMP         L$290 
1592                          L$289:
1592    30 E4                     XOR         AH,AH 
1594    89 C2                     MOV         DX,AX 
1596                          L$290:
1596    3A 92 5A FF               CMP         DL,byte ptr -0xa6[BP+SI] 
159A    74 D4                     JE          L$287 
159C                          L$291:
159C    43                        INC         BX 
159D                          L$292:
159D    8E 5E BC                  MOV         DS,word ptr -0x44[BP] 
15A0    80 3F 00                  CMP         byte ptr [BX],0x00 
15A3    74 41                     JE          L$294 
15A5    89 D9                     MOV         CX,BX 
15A7    8C D8                     MOV         AX,DS 
15A9    8C 5E 5E                  MOV         word ptr 0x5e[BP],DS 
15AC    8D BE 5A FF               LEA         DI,-0xa6[BP] 
15B0    16                        PUSH        SS 
15B1    1F                        POP         DS 
15B2    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
15B5    A5                        MOVSW       
15B6    A5                        MOVSW       
15B7    A4                        MOVSB       
15B8    8E D8                     MOV         DS,AX 
15BA    80 3F 26                  CMP         byte ptr [BX],0x26 
15BD    75 DD                     JNE         L$291 
15BF    31 F6                     XOR         SI,SI 
15C1    8E 5E 5E                  MOV         DS,word ptr 0x5e[BP] 
15C4    EB B0                     JMP         L$288 
15C6                          L$293:
15C6    8D 4F 05                  LEA         CX,0x5[BX] 
15C9    89 C8                     MOV         AX,CX 
15CB    8B 56 BC                  MOV         DX,word ptr -0x44[BP] 
15CE    9A 00 00 00 00            CALL        strlen_ 
15D3    40                        INC         AX 
15D4    50                        PUSH        AX 
15D5    8D 47 01                  LEA         AX,0x1[BX] 
15D8    89 CB                     MOV         BX,CX 
15DA    8B 4E BC                  MOV         CX,word ptr -0x44[BP] 
15DD    89 CA                     MOV         DX,CX 
15DF    9A 00 00 00 00            CALL        memmove_ 
15E4    EB 80                     JMP         L$286 
15E6                          L$294:
15E6    BA 00 00                  MOV         DX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15E9    8C D0                     MOV         AX,SS 
15EB    50                        PUSH        AX 
15EC    52                        PUSH        DX 
15ED                          L$295:
15ED    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
15F1    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
15F6    31 DB                     XOR         BX,BX 
15F8    9A 00 00 00 00            CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
15FD                          L$296:
15FD    B0 01                     MOV         AL,0x01 
15FF    E9 8F 0F                  JMP         L$526 
1602                          L$297:
1602    BB 36 00                  MOV         BX,offset L$552 
1605    B9 00 00                  MOV         CX,LinkNode_DATA2 
1608    89 F0                     MOV         AX,SI 
160A    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
160D    9A 00 00 00 00            CALL        strstr_ 
1612    3B 56 D4                  CMP         DX,word ptr -0x2c[BP] 
1615    75 5F                     JNE         L$302 
1617    39 F0                     CMP         AX,SI 
1619    75 5B                     JNE         L$302 
161B    BB 39 00                  MOV         BX,offset L$553 
161E    B9 00 00                  MOV         CX,LinkNode_DATA2 
1621    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1624    8C D2                     MOV         DX,SS 
1626    9A 00 00 00 00            CALL        strcpy_ 
162B    89 F3                     MOV         BX,SI 
162D    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
1630    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
1633    8C D2                     MOV         DX,SS 
1635    9A 00 00 00 00            CALL        strcpy_ 
163A    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
163D    16                        PUSH        SS 
163E    1F                        POP         DS 
163F    EB 01                     JMP         L$299 
1641                          L$298:
1641    47                        INC         DI 
1642                          L$299:
1642    8A 05                     MOV         AL,byte ptr [DI] 
1644    84 C0                     TEST        AL,AL 
1646    74 09                     JE          L$300 
1648    3C 5C                     CMP         AL,0x5c 
164A    75 F5                     JNE         L$298 
164C    C6 05 2F                  MOV         byte ptr [DI],0x2f 
164F    EB F0                     JMP         L$298 
1651                          L$300:
1651    BB 1F 00                  MOV         BX,offset L$547 
1654    B9 00 00                  MOV         CX,LinkNode_DATA2 
1657    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
165A    8C D2                     MOV         DX,SS 
165C    9A 00 00 00 00            CALL        strstr_ 
1661    85 D2                     TEST        DX,DX 
1663    75 04                     JNE         L$301 
1665    85 C0                     TEST        AX,AX 
1667    74 10                     JE          L$303 
1669                          L$301:
1669    89 C3                     MOV         BX,AX 
166B    43                        INC         BX 
166C    43                        INC         BX 
166D    89 D1                     MOV         CX,DX 
166F    9A 00 00 00 00            CALL        strcpy_ 
1674    EB DB                     JMP         L$300 
1676                          L$302:
1676    E9 54 01                  JMP         L$322 
1679                          L$303:
1679    BB 23 00                  MOV         BX,offset L$548 
167C    B9 00 00                  MOV         CX,LinkNode_DATA2 
167F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1682    8C D2                     MOV         DX,SS 
1684    9A 00 00 00 00            CALL        strstr_ 
1689    89 46 BE                  MOV         word ptr -0x42[BP],AX 
168C    89 D7                     MOV         DI,DX 
168E    BB 28 00                  MOV         BX,offset L$549 
1691    B9 00 00                  MOV         CX,LinkNode_DATA2 
1694    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1697    8C D2                     MOV         DX,SS 
1699    9A 00 00 00 00            CALL        strstr_ 
169E    89 C6                     MOV         SI,AX 
16A0    89 46 B2                  MOV         word ptr -0x4e[BP],AX 
16A3    85 D2                     TEST        DX,DX 
16A5    75 04                     JNE         L$304 
16A7    85 C0                     TEST        AX,AX 
16A9    74 06                     JE          L$305 
16AB                          L$304:
16AB    83 C6 03                  ADD         SI,0x0003 
16AE    89 76 B2                  MOV         word ptr -0x4e[BP],SI 
16B1                          L$305:
16B1    85 FF                     TEST        DI,DI 
16B3    75 06                     JNE         L$306 
16B5    83 7E BE 00               CMP         word ptr -0x42[BP],0x0000 
16B9    74 24                     JE          L$308 
16BB                          L$306:
16BB    8B 46 BE                  MOV         AX,word ptr -0x42[BP] 
16BE    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
16C1    76 1C                     JBE         L$308 
16C3    89 7E C0                  MOV         word ptr -0x40[BP],DI 
16C6    89 C6                     MOV         SI,AX 
16C8    4E                        DEC         SI 
16C9    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
16CC                          L$307:
16CC    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
16D0    76 0F                     JBE         L$309 
16D2    80 3C 2F                  CMP         byte ptr [SI],0x2f 
16D5    74 0A                     JE          L$309 
16D7    3B 76 B2                  CMP         SI,word ptr -0x4e[BP] 
16DA    76 05                     JBE         L$309 
16DC    4E                        DEC         SI 
16DD    EB ED                     JMP         L$307 
16DF                          L$308:
16DF    EB 6A                     JMP         L$313 
16E1                          L$309:
16E1    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
16E4    80 3C 2F                  CMP         byte ptr [SI],0x2f 
16E7    75 06                     JNE         L$310 
16E9    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
16ED    77 33                     JA          L$312 
16EF                          L$310:
16EF    85 FF                     TEST        DI,DI 
16F1    75 06                     JNE         L$311 
16F3    83 7E BE 00               CMP         word ptr -0x42[BP],0x0000 
16F7    74 52                     JE          L$313 
16F9                          L$311:
16F9    8B 5E BE                  MOV         BX,word ptr -0x42[BP] 
16FC    83 C3 03                  ADD         BX,0x0003 
16FF    89 F9                     MOV         CX,DI 
1701    8B 46 BE                  MOV         AX,word ptr -0x42[BP] 
1704    89 FA                     MOV         DX,DI 
1706    9A 00 00 00 00            CALL        strcpy_ 
170B    BB 31 00                  MOV         BX,offset L$551 
170E    B9 00 00                  MOV         CX,LinkNode_DATA2 
1711    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1714    8C D2                     MOV         DX,SS 
1716    9A 00 00 00 00            CALL        strstr_ 
171B    89 46 BE                  MOV         word ptr -0x42[BP],AX 
171E    89 D7                     MOV         DI,DX 
1720    EB CD                     JMP         L$310 
1722                          L$312:
1722    8B 5E BE                  MOV         BX,word ptr -0x42[BP] 
1725    83 C3 03                  ADD         BX,0x0003 
1728    89 F9                     MOV         CX,DI 
172A    89 F0                     MOV         AX,SI 
172C    8C DA                     MOV         DX,DS 
172E    9A 00 00 00 00            CALL        strcpy_ 
1733    BB 2C 00                  MOV         BX,offset L$550 
1736    B9 00 00                  MOV         CX,LinkNode_DATA2 
1739    89 F0                     MOV         AX,SI 
173B    8B 56 C0                  MOV         DX,word ptr -0x40[BP] 
173E    9A 00 00 00 00            CALL        strstr_ 
1743    89 46 BE                  MOV         word ptr -0x42[BP],AX 
1746    89 D7                     MOV         DI,DX 
1748    E9 66 FF                  JMP         L$305 
174B                          L$313:
174B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
174E    8C 56 EA                  MOV         word ptr -0x16[BP],SS 
1751    16                        PUSH        SS 
1752    07                        POP         ES 
1753    EB 2C                     JMP         L$319 
1755                          L$314:
1755    46                        INC         SI 
1756    83 FE 04                  CMP         SI,0x0004 
1759    7D 51                     JGE         L$321 
175B                          L$315:
175B    89 CF                     MOV         DI,CX 
175D    01 F7                     ADD         DI,SI 
175F    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1762    84 C0                     TEST        AL,AL 
1764    74 1A                     JE          L$318 
1766    3C 41                     CMP         AL,0x41 
1768    72 0D                     JB          L$316 
176A    3C 5A                     CMP         AL,0x5a 
176C    77 09                     JA          L$316 
176E    30 E4                     XOR         AH,AH 
1770    89 C2                     MOV         DX,AX 
1772    83 C2 20                  ADD         DX,0x0020 
1775    EB 04                     JMP         L$317 
1777                          L$316:
1777    30 E4                     XOR         AH,AH 
1779    89 C2                     MOV         DX,AX 
177B                          L$317:
177B    3A 52 9C                  CMP         DL,byte ptr -0x64[BP+SI] 
177E    74 D5                     JE          L$314 
1780                          L$318:
1780    43                        INC         BX 
1781                          L$319:
1781    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
1784    80 3F 00                  CMP         byte ptr [BX],0x00 
1787    75 03                     JNE         L$320 
1789    E9 5A FE                  JMP         L$294 
178C                          L$320:
178C    89 D9                     MOV         CX,BX 
178E    8C D8                     MOV         AX,DS 
1790    8C 5E 50                  MOV         word ptr 0x50[BP],DS 
1793    8D 7E 9C                  LEA         DI,-0x64[BP] 
1796    16                        PUSH        SS 
1797    1F                        POP         DS 
1798    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
179B    A5                        MOVSW       
179C    A5                        MOVSW       
179D    A4                        MOVSB       
179E    8E D8                     MOV         DS,AX 
17A0    80 3F 26                  CMP         byte ptr [BX],0x26 
17A3    75 DB                     JNE         L$318 
17A5    31 F6                     XOR         SI,SI 
17A7    8E 5E 50                  MOV         DS,word ptr 0x50[BP] 
17AA    EB AF                     JMP         L$315 
17AC                          L$321:
17AC    8D 4F 05                  LEA         CX,0x5[BX] 
17AF    89 C8                     MOV         AX,CX 
17B1    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
17B4    9A 00 00 00 00            CALL        strlen_ 
17B9    40                        INC         AX 
17BA    50                        PUSH        AX 
17BB    8D 47 01                  LEA         AX,0x1[BX] 
17BE    89 CB                     MOV         BX,CX 
17C0    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
17C3    89 CA                     MOV         DX,CX 
17C5    9A 00 00 00 00            CALL        memmove_ 
17CA    E9 7E FF                  JMP         L$313 
17CD                          L$322:
17CD    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
17D0    80 3C 23                  CMP         byte ptr [SI],0x23 
17D3    75 5C                     JNE         L$327 
17D5    8B 5E 22                  MOV         BX,word ptr 0x22[BP] 
17D8    8B 4E D2                  MOV         CX,word ptr -0x2e[BP] 
17DB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17DE    8C D2                     MOV         DX,SS 
17E0    9A 00 00 00 00            CALL        strcpy_ 
17E5    BB 23 00                  MOV         BX,0x0023 
17E8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17EB    8C D2                     MOV         DX,SS 
17ED    9A 00 00 00 00            CALL        strchr_ 
17F2    89 C3                     MOV         BX,AX 
17F4    85 D2                     TEST        DX,DX 
17F6    75 04                     JNE         L$323 
17F8    85 C0                     TEST        AX,AX 
17FA    74 05                     JE          L$324 
17FC                          L$323:
17FC    8E DA                     MOV         DS,DX 
17FE    C6 07 00                  MOV         byte ptr [BX],0x00 
1801                          L$324:
1801    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1804    8C D2                     MOV         DX,SS 
1806    9A 00 00 00 00            CALL        strlen_ 
180B    8C D2                     MOV         DX,SS 
180D    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1810    89 F3                     MOV         BX,SI 
1812    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
1815    9A 00 00 00 00            CALL        strcpy_ 
181A    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
181D    16                        PUSH        SS 
181E    1F                        POP         DS 
181F    EB 01                     JMP         L$326 
1821                          L$325:
1821    47                        INC         DI 
1822                          L$326:
1822    8A 05                     MOV         AL,byte ptr [DI] 
1824    84 C0                     TEST        AL,AL 
1826    74 0C                     JE          L$328 
1828    3C 5C                     CMP         AL,0x5c 
182A    75 F5                     JNE         L$325 
182C    C6 05 2F                  MOV         byte ptr [DI],0x2f 
182F    EB F0                     JMP         L$325 
1831                          L$327:
1831    E9 7B 01                  JMP         L$349 
1834                          L$328:
1834    BB 1F 00                  MOV         BX,offset L$547 
1837    B9 00 00                  MOV         CX,LinkNode_DATA2 
183A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
183D    8C D2                     MOV         DX,SS 
183F    9A 00 00 00 00            CALL        strstr_ 
1844    85 D2                     TEST        DX,DX 
1846    75 04                     JNE         L$329 
1848    85 C0                     TEST        AX,AX 
184A    74 0D                     JE          L$330 
184C                          L$329:
184C    89 C3                     MOV         BX,AX 
184E    43                        INC         BX 
184F    43                        INC         BX 
1850    89 D1                     MOV         CX,DX 
1852    9A 00 00 00 00            CALL        strcpy_ 
1857    EB DB                     JMP         L$328 
1859                          L$330:
1859    BB 23 00                  MOV         BX,offset L$548 
185C    B9 00 00                  MOV         CX,LinkNode_DATA2 
185F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1862    8C D2                     MOV         DX,SS 
1864    9A 00 00 00 00            CALL        strstr_ 
1869    89 46 1C                  MOV         word ptr 0x1c[BP],AX 
186C    89 D7                     MOV         DI,DX 
186E    BB 28 00                  MOV         BX,offset L$549 
1871    B9 00 00                  MOV         CX,LinkNode_DATA2 
1874    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1877    8C D2                     MOV         DX,SS 
1879    9A 00 00 00 00            CALL        strstr_ 
187E    89 C6                     MOV         SI,AX 
1880    89 46 C6                  MOV         word ptr -0x3a[BP],AX 
1883    85 D2                     TEST        DX,DX 
1885    75 04                     JNE         L$331 
1887    85 C0                     TEST        AX,AX 
1889    74 06                     JE          L$332 
188B                          L$331:
188B    83 C6 03                  ADD         SI,0x0003 
188E    89 76 C6                  MOV         word ptr -0x3a[BP],SI 
1891                          L$332:
1891    85 FF                     TEST        DI,DI 
1893    75 06                     JNE         L$333 
1895    83 7E 1C 00               CMP         word ptr 0x1c[BP],0x0000 
1899    74 24                     JE          L$335 
189B                          L$333:
189B    8B 46 1C                  MOV         AX,word ptr 0x1c[BP] 
189E    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18A1    76 1C                     JBE         L$335 
18A3    89 7E F4                  MOV         word ptr -0xc[BP],DI 
18A6    89 C6                     MOV         SI,AX 
18A8    4E                        DEC         SI 
18A9    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
18AC                          L$334:
18AC    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18B0    76 0F                     JBE         L$336 
18B2    80 3C 2F                  CMP         byte ptr [SI],0x2f 
18B5    74 0A                     JE          L$336 
18B7    3B 76 C6                  CMP         SI,word ptr -0x3a[BP] 
18BA    76 05                     JBE         L$336 
18BC    4E                        DEC         SI 
18BD    EB ED                     JMP         L$334 
18BF                          L$335:
18BF    EB 6A                     JMP         L$340 
18C1                          L$336:
18C1    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
18C4    80 3C 2F                  CMP         byte ptr [SI],0x2f 
18C7    75 06                     JNE         L$337 
18C9    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18CD    77 33                     JA          L$339 
18CF                          L$337:
18CF    85 FF                     TEST        DI,DI 
18D1    75 06                     JNE         L$338 
18D3    83 7E 1C 00               CMP         word ptr 0x1c[BP],0x0000 
18D7    74 52                     JE          L$340 
18D9                          L$338:
18D9    8B 5E 1C                  MOV         BX,word ptr 0x1c[BP] 
18DC    83 C3 03                  ADD         BX,0x0003 
18DF    89 F9                     MOV         CX,DI 
18E1    8B 46 1C                  MOV         AX,word ptr 0x1c[BP] 
18E4    89 FA                     MOV         DX,DI 
18E6    9A 00 00 00 00            CALL        strcpy_ 
18EB    BB 31 00                  MOV         BX,offset L$551 
18EE    B9 00 00                  MOV         CX,LinkNode_DATA2 
18F1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18F4    8C D2                     MOV         DX,SS 
18F6    9A 00 00 00 00            CALL        strstr_ 
18FB    89 46 1C                  MOV         word ptr 0x1c[BP],AX 
18FE    89 D7                     MOV         DI,DX 
1900    EB CD                     JMP         L$337 
1902                          L$339:
1902    8B 5E 1C                  MOV         BX,word ptr 0x1c[BP] 
1905    83 C3 03                  ADD         BX,0x0003 
1908    89 F9                     MOV         CX,DI 
190A    89 F0                     MOV         AX,SI 
190C    8C DA                     MOV         DX,DS 
190E    9A 00 00 00 00            CALL        strcpy_ 
1913    BB 2C 00                  MOV         BX,offset L$550 
1916    B9 00 00                  MOV         CX,LinkNode_DATA2 
1919    89 F0                     MOV         AX,SI 
191B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
191E    9A 00 00 00 00            CALL        strstr_ 
1923    89 46 1C                  MOV         word ptr 0x1c[BP],AX 
1926    89 D7                     MOV         DI,DX 
1928    E9 66 FF                  JMP         L$332 
192B                          L$340:
192B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
192E    8C 56 1E                  MOV         word ptr 0x1e[BP],SS 
1931    16                        PUSH        SS 
1932    07                        POP         ES 
1933    EB 2D                     JMP         L$346 
1935                          L$341:
1935    46                        INC         SI 
1936    83 FE 04                  CMP         SI,0x0004 
1939    7D 53                     JGE         L$348 
193B                          L$342:
193B    89 CF                     MOV         DI,CX 
193D    01 F7                     ADD         DI,SI 
193F    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1942    84 C0                     TEST        AL,AL 
1944    74 1B                     JE          L$345 
1946    3C 41                     CMP         AL,0x41 
1948    72 0D                     JB          L$343 
194A    3C 5A                     CMP         AL,0x5a 
194C    77 09                     JA          L$343 
194E    30 E4                     XOR         AH,AH 
1950    89 C2                     MOV         DX,AX 
1952    83 C2 20                  ADD         DX,0x0020 
1955    EB 04                     JMP         L$344 
1957                          L$343:
1957    30 E4                     XOR         AH,AH 
1959    89 C2                     MOV         DX,AX 
195B                          L$344:
195B    3A 92 60 FF               CMP         DL,byte ptr -0xa0[BP+SI] 
195F    74 D4                     JE          L$341 
1961                          L$345:
1961    43                        INC         BX 
1962                          L$346:
1962    8E 5E 1E                  MOV         DS,word ptr 0x1e[BP] 
1965    80 3F 00                  CMP         byte ptr [BX],0x00 
1968    75 03                     JNE         L$347 
196A    E9 79 FC                  JMP         L$294 
196D                          L$347:
196D    89 D9                     MOV         CX,BX 
196F    8C D8                     MOV         AX,DS 
1971    8C 5E 4C                  MOV         word ptr 0x4c[BP],DS 
1974    8D BE 60 FF               LEA         DI,-0xa0[BP] 
1978    16                        PUSH        SS 
1979    1F                        POP         DS 
197A    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
197D    A5                        MOVSW       
197E    A5                        MOVSW       
197F    A4                        MOVSB       
1980    8E D8                     MOV         DS,AX 
1982    80 3F 26                  CMP         byte ptr [BX],0x26 
1985    75 DA                     JNE         L$345 
1987    31 F6                     XOR         SI,SI 
1989    8E 5E 4C                  MOV         DS,word ptr 0x4c[BP] 
198C    EB AD                     JMP         L$342 
198E                          L$348:
198E    8D 4F 05                  LEA         CX,0x5[BX] 
1991    89 C8                     MOV         AX,CX 
1993    8B 56 1E                  MOV         DX,word ptr 0x1e[BP] 
1996    9A 00 00 00 00            CALL        strlen_ 
199B    40                        INC         AX 
199C    50                        PUSH        AX 
199D    8D 47 01                  LEA         AX,0x1[BX] 
19A0    89 CB                     MOV         BX,CX 
19A2    8B 4E 1E                  MOV         CX,word ptr 0x1e[BP] 
19A5    89 CA                     MOV         DX,CX 
19A7    9A 00 00 00 00            CALL        memmove_ 
19AC    E9 7C FF                  JMP         L$340 
19AF                          L$349:
19AF    BB 3F 00                  MOV         BX,0x003f 
19B2    8B 46 22                  MOV         AX,word ptr 0x22[BP] 
19B5    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
19B8    9A 00 00 00 00            CALL        strchr_ 
19BD    89 C1                     MOV         CX,AX 
19BF    85 D2                     TEST        DX,DX 
19C1    75 04                     JNE         L$350 
19C3    85 C0                     TEST        AX,AX 
19C5    74 3D                     JE          L$354 
19C7                          L$350:
19C7    BB 2F 00                  MOV         BX,0x002f 
19CA    8B 46 22                  MOV         AX,word ptr 0x22[BP] 
19CD    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
19D0    9A 00 00 00 00            CALL        strchr_ 
19D5                          L$351:
19D5    89 46 04                  MOV         word ptr 0x4[BP],AX 
19D8    89 56 C4                  MOV         word ptr -0x3c[BP],DX 
19DB    83 7E C4 00               CMP         word ptr -0x3c[BP],0x0000 
19DF    75 06                     JNE         L$352 
19E1    83 7E 04 00               CMP         word ptr 0x4[BP],0x0000 
19E5    74 3E                     JE          L$356 
19E7                          L$352:
19E7    8B 46 04                  MOV         AX,word ptr 0x4[BP] 
19EA    40                        INC         AX 
19EB    BB 2F 00                  MOV         BX,0x002f 
19EE    8B 56 C4                  MOV         DX,word ptr -0x3c[BP] 
19F1    9A 00 00 00 00            CALL        strchr_ 
19F6    85 D2                     TEST        DX,DX 
19F8    75 04                     JNE         L$353 
19FA    85 C0                     TEST        AX,AX 
19FC    74 62                     JE          L$359 
19FE                          L$353:
19FE    39 C8                     CMP         AX,CX 
1A00    73 5E                     JAE         L$359 
1A02    EB D1                     JMP         L$351 
1A04                          L$354:
1A04    BB 3F 00                  MOV         BX,offset L$554 
1A07    B9 00 00                  MOV         CX,LinkNode_DATA2 
1A0A    8B 46 22                  MOV         AX,word ptr 0x22[BP] 
1A0D    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
1A10    9A 00 00 00 00            CALL        strstr_ 
1A15    85 D2                     TEST        DX,DX 
1A17    75 04                     JNE         L$355 
1A19    85 C0                     TEST        AX,AX 
1A1B    74 0A                     JE          L$357 
1A1D                          L$355:
1A1D    05 03 00                  ADD         AX,0x0003 
1A20    BB 2F 00                  MOV         BX,0x002f 
1A23    EB 0B                     JMP         L$358 
1A25                          L$356:
1A25    EB 39                     JMP         L$359 
1A27                          L$357:
1A27    BB 2F 00                  MOV         BX,0x002f 
1A2A    8B 46 22                  MOV         AX,word ptr 0x22[BP] 
1A2D    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
1A30                          L$358:
1A30    9A 00 00 00 00            CALL        strrchr_ 
1A35    89 46 04                  MOV         word ptr 0x4[BP],AX 
1A38    89 56 C4                  MOV         word ptr -0x3c[BP],DX 
1A3B    83 7E C4 00               CMP         word ptr -0x3c[BP],0x0000 
1A3F    75 1F                     JNE         L$359 
1A41    83 7E 04 00               CMP         word ptr 0x4[BP],0x0000 
1A45    75 19                     JNE         L$359 
1A47    8B 46 22                  MOV         AX,word ptr 0x22[BP] 
1A4A    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
1A4D    9A 00 00 00 00            CALL        strlen_ 
1A52    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
1A55    89 56 C4                  MOV         word ptr -0x3c[BP],DX 
1A58    8B 56 22                  MOV         DX,word ptr 0x22[BP] 
1A5B    01 C2                     ADD         DX,AX 
1A5D    89 56 04                  MOV         word ptr 0x4[BP],DX 
1A60                          L$359:
1A60    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
1A63    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1A66    75 3D                     JNE         L$364 
1A68    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
1A6B                          L$360:
1A6B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1A6E    75 03                     JNE         L$361 
1A70    46                        INC         SI 
1A71    EB F8                     JMP         L$360 
1A73                          L$361:
1A73    BB 43 00                  MOV         BX,offset L$555 
1A76    B9 00 00                  MOV         CX,LinkNode_DATA2 
1A79    8B 46 22                  MOV         AX,word ptr 0x22[BP] 
1A7C    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
1A7F    9A 00 00 00 00            CALL        strstr_ 
1A84    85 D2                     TEST        DX,DX 
1A86    75 04                     JNE         L$362 
1A88    85 C0                     TEST        AX,AX 
1A8A    74 19                     JE          L$364 
1A8C                          L$362:
1A8C    05 03 00                  ADD         AX,0x0003 
1A8F    BB 2F 00                  MOV         BX,0x002f 
1A92    9A 00 00 00 00            CALL        strchr_ 
1A97    85 D2                     TEST        DX,DX 
1A99    75 04                     JNE         L$363 
1A9B    85 C0                     TEST        AX,AX 
1A9D    74 06                     JE          L$364 
1A9F                          L$363:
1A9F    89 46 04                  MOV         word ptr 0x4[BP],AX 
1AA2    89 56 C4                  MOV         word ptr -0x3c[BP],DX 
1AA5                          L$364:
1AA5    83 7E C4 00               CMP         word ptr -0x3c[BP],0x0000 
1AA9    75 06                     JNE         L$365 
1AAB    83 7E 04 00               CMP         word ptr 0x4[BP],0x0000 
1AAF    74 3F                     JE          L$370 
1AB1                          L$365:
1AB1    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AB4    16                        PUSH        SS 
1AB5    1F                        POP         DS 
1AB6    8B 5E 22                  MOV         BX,word ptr 0x22[BP] 
1AB9    8B 4E D2                  MOV         CX,word ptr -0x2e[BP] 
1ABC    8E C1                     MOV         ES,CX 
1ABE    EB 08                     JMP         L$367 
1AC0                          L$366:
1AC0    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
1AC3    88 05                     MOV         byte ptr [DI],AL 
1AC5    89 D7                     MOV         DI,DX 
1AC7    43                        INC         BX 
1AC8                          L$367:
1AC8    8D 55 01                  LEA         DX,0x1[DI] 
1ACB    3B 4E C4                  CMP         CX,word ptr -0x3c[BP] 
1ACE    75 F0                     JNE         L$366 
1AD0    3B 5E 04                  CMP         BX,word ptr 0x4[BP] 
1AD3    75 EB                     JNE         L$366 
1AD5    C6 05 2F                  MOV         byte ptr [DI],0x2f 
1AD8    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1ADB    89 D7                     MOV         DI,DX 
1ADD    8E C3                     MOV         ES,BX 
1ADF    EB 04                     JMP         L$369 
1AE1                          L$368:
1AE1    88 05                     MOV         byte ptr [DI],AL 
1AE3    47                        INC         DI 
1AE4    46                        INC         SI 
1AE5                          L$369:
1AE5    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1AE8    84 C0                     TEST        AL,AL 
1AEA    75 F5                     JNE         L$368 
1AEC    88 05                     MOV         byte ptr [DI],AL 
1AEE    EB 1F                     JMP         L$371 
1AF0                          L$370:
1AF0    BB 47 00                  MOV         BX,offset L$556 
1AF3    B9 00 00                  MOV         CX,LinkNode_DATA2 
1AF6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AF9    8C D2                     MOV         DX,SS 
1AFB    9A 00 00 00 00            CALL        strcpy_ 
1B00    89 F3                     MOV         BX,SI 
1B02    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
1B05    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
1B08    8C D2                     MOV         DX,SS 
1B0A    9A 00 00 00 00            CALL        strcpy_ 
1B0F                          L$371:
1B0F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B12    16                        PUSH        SS 
1B13    1F                        POP         DS 
1B14    EB 01                     JMP         L$373 
1B16                          L$372:
1B16    43                        INC         BX 
1B17                          L$373:
1B17    8A 07                     MOV         AL,byte ptr [BX] 
1B19    84 C0                     TEST        AL,AL 
1B1B    74 09                     JE          L$374 
1B1D    3C 5C                     CMP         AL,0x5c 
1B1F    75 F5                     JNE         L$372 
1B21    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1B24    EB F0                     JMP         L$372 
1B26                          L$374:
1B26    BB 1F 00                  MOV         BX,offset L$547 
1B29    B9 00 00                  MOV         CX,LinkNode_DATA2 
1B2C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B2F    8C D2                     MOV         DX,SS 
1B31    9A 00 00 00 00            CALL        strstr_ 
1B36    85 D2                     TEST        DX,DX 
1B38    75 04                     JNE         L$375 
1B3A    85 C0                     TEST        AX,AX 
1B3C    74 0D                     JE          L$376 
1B3E                          L$375:
1B3E    89 C3                     MOV         BX,AX 
1B40    43                        INC         BX 
1B41    43                        INC         BX 
1B42    89 D1                     MOV         CX,DX 
1B44    9A 00 00 00 00            CALL        strcpy_ 
1B49    EB DB                     JMP         L$374 
1B4B                          L$376:
1B4B    BB 23 00                  MOV         BX,offset L$548 
1B4E    B9 00 00                  MOV         CX,LinkNode_DATA2 
1B51    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B54    8C D2                     MOV         DX,SS 
1B56    9A 00 00 00 00            CALL        strstr_ 
1B5B    89 46 D8                  MOV         word ptr -0x28[BP],AX 
1B5E    89 D7                     MOV         DI,DX 
1B60    BB 28 00                  MOV         BX,offset L$549 
1B63    B9 00 00                  MOV         CX,LinkNode_DATA2 
1B66    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B69    8C D2                     MOV         DX,SS 
1B6B    9A 00 00 00 00            CALL        strstr_ 
1B70    89 C6                     MOV         SI,AX 
1B72    89 46 AE                  MOV         word ptr -0x52[BP],AX 
1B75    85 D2                     TEST        DX,DX 
1B77    75 04                     JNE         L$377 
1B79    85 C0                     TEST        AX,AX 
1B7B    74 06                     JE          L$378 
1B7D                          L$377:
1B7D    83 C6 03                  ADD         SI,0x0003 
1B80    89 76 AE                  MOV         word ptr -0x52[BP],SI 
1B83                          L$378:
1B83    85 FF                     TEST        DI,DI 
1B85    75 06                     JNE         L$379 
1B87    83 7E D8 00               CMP         word ptr -0x28[BP],0x0000 
1B8B    74 24                     JE          L$381 
1B8D                          L$379:
1B8D    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
1B90    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B93    76 1C                     JBE         L$381 
1B95    89 7E 26                  MOV         word ptr 0x26[BP],DI 
1B98    89 C6                     MOV         SI,AX 
1B9A    4E                        DEC         SI 
1B9B    8E 5E 26                  MOV         DS,word ptr 0x26[BP] 
1B9E                          L$380:
1B9E    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1BA2    76 0F                     JBE         L$382 
1BA4    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1BA7    74 0A                     JE          L$382 
1BA9    3B 76 AE                  CMP         SI,word ptr -0x52[BP] 
1BAC    76 05                     JBE         L$382 
1BAE    4E                        DEC         SI 
1BAF    EB ED                     JMP         L$380 
1BB1                          L$381:
1BB1    EB 6A                     JMP         L$386 
1BB3                          L$382:
1BB3    8E 5E 26                  MOV         DS,word ptr 0x26[BP] 
1BB6    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1BB9    75 06                     JNE         L$383 
1BBB    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1BBF    77 33                     JA          L$385 
1BC1                          L$383:
1BC1    85 FF                     TEST        DI,DI 
1BC3    75 06                     JNE         L$384 
1BC5    83 7E D8 00               CMP         word ptr -0x28[BP],0x0000 
1BC9    74 52                     JE          L$386 
1BCB                          L$384:
1BCB    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
1BCE    83 C3 03                  ADD         BX,0x0003 
1BD1    89 F9                     MOV         CX,DI 
1BD3    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
1BD6    89 FA                     MOV         DX,DI 
1BD8    9A 00 00 00 00            CALL        strcpy_ 
1BDD    BB 31 00                  MOV         BX,offset L$551 
1BE0    B9 00 00                  MOV         CX,LinkNode_DATA2 
1BE3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1BE6    8C D2                     MOV         DX,SS 
1BE8    9A 00 00 00 00            CALL        strstr_ 
1BED    89 46 D8                  MOV         word ptr -0x28[BP],AX 
1BF0    89 D7                     MOV         DI,DX 
1BF2    EB CD                     JMP         L$383 
1BF4                          L$385:
1BF4    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
1BF7    83 C3 03                  ADD         BX,0x0003 
1BFA    89 F9                     MOV         CX,DI 
1BFC    89 F0                     MOV         AX,SI 
1BFE    8C DA                     MOV         DX,DS 
1C00    9A 00 00 00 00            CALL        strcpy_ 
1C05    BB 2C 00                  MOV         BX,offset L$550 
1C08    B9 00 00                  MOV         CX,LinkNode_DATA2 
1C0B    89 F0                     MOV         AX,SI 
1C0D    8B 56 26                  MOV         DX,word ptr 0x26[BP] 
1C10    9A 00 00 00 00            CALL        strstr_ 
1C15    89 46 D8                  MOV         word ptr -0x28[BP],AX 
1C18    89 D7                     MOV         DI,DX 
1C1A    E9 66 FF                  JMP         L$378 
1C1D                          L$386:
1C1D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C20    8C 56 E0                  MOV         word ptr -0x20[BP],SS 
1C23    16                        PUSH        SS 
1C24    07                        POP         ES 
1C25    EB 2D                     JMP         L$392 
1C27                          L$387:
1C27    46                        INC         SI 
1C28    83 FE 04                  CMP         SI,0x0004 
1C2B    7D 53                     JGE         L$394 
1C2D                          L$388:
1C2D    89 CF                     MOV         DI,CX 
1C2F    01 F7                     ADD         DI,SI 
1C31    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1C34    84 C0                     TEST        AL,AL 
1C36    74 1B                     JE          L$391 
1C38    3C 41                     CMP         AL,0x41 
1C3A    72 0D                     JB          L$389 
1C3C    3C 5A                     CMP         AL,0x5a 
1C3E    77 09                     JA          L$389 
1C40    30 E4                     XOR         AH,AH 
1C42    89 C2                     MOV         DX,AX 
1C44    83 C2 20                  ADD         DX,0x0020 
1C47    EB 04                     JMP         L$390 
1C49                          L$389:
1C49    30 E4                     XOR         AH,AH 
1C4B    89 C2                     MOV         DX,AX 
1C4D                          L$390:
1C4D    3A 92 54 FF               CMP         DL,byte ptr -0xac[BP+SI] 
1C51    74 D4                     JE          L$387 
1C53                          L$391:
1C53    43                        INC         BX 
1C54                          L$392:
1C54    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
1C57    80 3F 00                  CMP         byte ptr [BX],0x00 
1C5A    75 03                     JNE         L$393 
1C5C    E9 87 F9                  JMP         L$294 
1C5F                          L$393:
1C5F    89 D9                     MOV         CX,BX 
1C61    8C D8                     MOV         AX,DS 
1C63    8C 5E 58                  MOV         word ptr 0x58[BP],DS 
1C66    8D BE 54 FF               LEA         DI,-0xac[BP] 
1C6A    16                        PUSH        SS 
1C6B    1F                        POP         DS 
1C6C    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1C6F    A5                        MOVSW       
1C70    A5                        MOVSW       
1C71    A4                        MOVSB       
1C72    8E D8                     MOV         DS,AX 
1C74    80 3F 26                  CMP         byte ptr [BX],0x26 
1C77    75 DA                     JNE         L$391 
1C79    31 F6                     XOR         SI,SI 
1C7B    8E 5E 58                  MOV         DS,word ptr 0x58[BP] 
1C7E    EB AD                     JMP         L$388 
1C80                          L$394:
1C80    8D 4F 05                  LEA         CX,0x5[BX] 
1C83    89 C8                     MOV         AX,CX 
1C85    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1C88    9A 00 00 00 00            CALL        strlen_ 
1C8D    40                        INC         AX 
1C8E    50                        PUSH        AX 
1C8F    8D 47 01                  LEA         AX,0x1[BX] 
1C92    89 CB                     MOV         BX,CX 
1C94    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
1C97    89 CA                     MOV         DX,CX 
1C99    9A 00 00 00 00            CALL        memmove_ 
1C9E    E9 7C FF                  JMP         L$386 
1CA1                          L$395:
1CA1    83 7F 06 0D               CMP         word ptr 0x6[BX],0x000d 
1CA5    74 03                     JE          L$396 
1CA7    E9 E5 08                  JMP         L$525 
1CAA                          L$396:
1CAA    B8 0E 00                  MOV         AX,0x000e 
1CAD    50                        PUSH        AX 
1CAE    BB 00 00                  MOV         BX,offset L$545 
1CB1    B9 00 00                  MOV         CX,LinkNode_DATA2 
1CB4    89 D0                     MOV         AX,DX 
1CB6    89 FA                     MOV         DX,DI 
1CB8    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
1CBD    85 D2                     TEST        DX,DX 
1CBF    75 07                     JNE         L$397 
1CC1    85 C0                     TEST        AX,AX 
1CC3    75 03                     JNE         L$397 
1CC5    E9 35 F9                  JMP         L$296 
1CC8                          L$397:
1CC8    31 C0                     XOR         AX,AX 
1CCA    50                        PUSH        AX 
1CCB    50                        PUSH        AX 
1CCC    B8 0E 00                  MOV         AX,0x000e 
1CCF    50                        PUSH        AX 
1CD0    BB 00 00                  MOV         BX,offset L$545 
1CD3    B9 00 00                  MOV         CX,LinkNode_DATA2 
1CD6    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1CD9    89 FA                     MOV         DX,DI 
1CDB    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
1CE0    89 D7                     MOV         DI,DX 
1CE2    36 8B 16 00 00            MOV         DX,word ptr SS:App far * far App::app 
1CE7    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
1CEC    83 C2 42                  ADD         DX,0x0042 
1CEF    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
1CF2    89 5E 0A                  MOV         word ptr 0xa[BP],BX 
1CF5    89 C6                     MOV         SI,AX 
1CF7    89 7E E6                  MOV         word ptr -0x1a[BP],DI 
1CFA    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
1D00    75 0C                     JNE         L$398 
1D02    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
1D08    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
1D0E                          L$398:
1D0E    BB 1B 00                  MOV         BX,offset L$546 
1D11    B9 00 00                  MOV         CX,LinkNode_DATA2 
1D14    89 F0                     MOV         AX,SI 
1D16    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1D19    9A 00 00 00 00            CALL        strstr_ 
1D1E    89 C1                     MOV         CX,AX 
1D20    85 D2                     TEST        DX,DX 
1D22    75 04                     JNE         L$399 
1D24    85 C0                     TEST        AX,AX 
1D26    74 64                     JE          L$406 
1D28                          L$399:
1D28    BB 3F 00                  MOV         BX,0x003f 
1D2B    89 F0                     MOV         AX,SI 
1D2D    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1D30    9A 00 00 00 00            CALL        strchr_ 
1D35    85 D2                     TEST        DX,DX 
1D37    75 04                     JNE         L$400 
1D39    85 C0                     TEST        AX,AX 
1D3B    74 04                     JE          L$401 
1D3D                          L$400:
1D3D    39 C1                     CMP         CX,AX 
1D3F    73 4B                     JAE         L$406 
1D41                          L$401:
1D41    89 F3                     MOV         BX,SI 
1D43    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
1D46    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D49    8C D2                     MOV         DX,SS 
1D4B    9A 00 00 00 00            CALL        strcpy_ 
1D50    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D53    16                        PUSH        SS 
1D54    1F                        POP         DS 
1D55    EB 01                     JMP         L$403 
1D57                          L$402:
1D57    47                        INC         DI 
1D58                          L$403:
1D58    8A 05                     MOV         AL,byte ptr [DI] 
1D5A    84 C0                     TEST        AL,AL 
1D5C    74 09                     JE          L$404 
1D5E    3C 5C                     CMP         AL,0x5c 
1D60    75 F5                     JNE         L$402 
1D62    C6 05 2F                  MOV         byte ptr [DI],0x2f 
1D65    EB F0                     JMP         L$402 
1D67                          L$404:
1D67    BB 1F 00                  MOV         BX,offset L$547 
1D6A    B9 00 00                  MOV         CX,LinkNode_DATA2 
1D6D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D70    8C D2                     MOV         DX,SS 
1D72    9A 00 00 00 00            CALL        strstr_ 
1D77    85 D2                     TEST        DX,DX 
1D79    75 04                     JNE         L$405 
1D7B    85 C0                     TEST        AX,AX 
1D7D    74 10                     JE          L$407 
1D7F                          L$405:
1D7F    89 C3                     MOV         BX,AX 
1D81    43                        INC         BX 
1D82    43                        INC         BX 
1D83    89 D1                     MOV         CX,DX 
1D85    9A 00 00 00 00            CALL        strcpy_ 
1D8A    EB DB                     JMP         L$404 
1D8C                          L$406:
1D8C    E9 5A 01                  JMP         L$426 
1D8F                          L$407:
1D8F    BB 23 00                  MOV         BX,offset L$548 
1D92    B9 00 00                  MOV         CX,LinkNode_DATA2 
1D95    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D98    8C D2                     MOV         DX,SS 
1D9A    9A 00 00 00 00            CALL        strstr_ 
1D9F    89 46 CA                  MOV         word ptr -0x36[BP],AX 
1DA2    89 D7                     MOV         DI,DX 
1DA4    BB 28 00                  MOV         BX,offset L$549 
1DA7    B9 00 00                  MOV         CX,LinkNode_DATA2 
1DAA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1DAD    8C D2                     MOV         DX,SS 
1DAF    9A 00 00 00 00            CALL        strstr_ 
1DB4    89 C6                     MOV         SI,AX 
1DB6    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1DB9    85 D2                     TEST        DX,DX 
1DBB    75 04                     JNE         L$408 
1DBD    85 C0                     TEST        AX,AX 
1DBF    74 06                     JE          L$409 
1DC1                          L$408:
1DC1    83 C6 03                  ADD         SI,0x0003 
1DC4    89 76 EC                  MOV         word ptr -0x14[BP],SI 
1DC7                          L$409:
1DC7    85 FF                     TEST        DI,DI 
1DC9    75 06                     JNE         L$410 
1DCB    83 7E CA 00               CMP         word ptr -0x36[BP],0x0000 
1DCF    74 24                     JE          L$412 
1DD1                          L$410:
1DD1    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
1DD4    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1DD7    76 1C                     JBE         L$412 
1DD9    89 7E 12                  MOV         word ptr 0x12[BP],DI 
1DDC    89 C6                     MOV         SI,AX 
1DDE    4E                        DEC         SI 
1DDF    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
1DE2                          L$411:
1DE2    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1DE6    76 0F                     JBE         L$413 
1DE8    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1DEB    74 0A                     JE          L$413 
1DED    3B 76 EC                  CMP         SI,word ptr -0x14[BP] 
1DF0    76 05                     JBE         L$413 
1DF2    4E                        DEC         SI 
1DF3    EB ED                     JMP         L$411 
1DF5                          L$412:
1DF5    EB 6A                     JMP         L$417 
1DF7                          L$413:
1DF7    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
1DFA    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1DFD    75 06                     JNE         L$414 
1DFF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E03    77 33                     JA          L$416 
1E05                          L$414:
1E05    85 FF                     TEST        DI,DI 
1E07    75 06                     JNE         L$415 
1E09    83 7E CA 00               CMP         word ptr -0x36[BP],0x0000 
1E0D    74 52                     JE          L$417 
1E0F                          L$415:
1E0F    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
1E12    83 C3 03                  ADD         BX,0x0003 
1E15    89 F9                     MOV         CX,DI 
1E17    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
1E1A    89 FA                     MOV         DX,DI 
1E1C    9A 00 00 00 00            CALL        strcpy_ 
1E21    BB 31 00                  MOV         BX,offset L$551 
1E24    B9 00 00                  MOV         CX,LinkNode_DATA2 
1E27    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E2A    8C D2                     MOV         DX,SS 
1E2C    9A 00 00 00 00            CALL        strstr_ 
1E31    89 46 CA                  MOV         word ptr -0x36[BP],AX 
1E34    89 D7                     MOV         DI,DX 
1E36    EB CD                     JMP         L$414 
1E38                          L$416:
1E38    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
1E3B    83 C3 03                  ADD         BX,0x0003 
1E3E    89 F9                     MOV         CX,DI 
1E40    89 F0                     MOV         AX,SI 
1E42    8C DA                     MOV         DX,DS 
1E44    9A 00 00 00 00            CALL        strcpy_ 
1E49    BB 2C 00                  MOV         BX,offset L$550 
1E4C    B9 00 00                  MOV         CX,LinkNode_DATA2 
1E4F    89 F0                     MOV         AX,SI 
1E51    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
1E54    9A 00 00 00 00            CALL        strstr_ 
1E59    89 46 CA                  MOV         word ptr -0x36[BP],AX 
1E5C    89 D7                     MOV         DI,DX 
1E5E    E9 66 FF                  JMP         L$409 
1E61                          L$417:
1E61    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E64    8C 56 C8                  MOV         word ptr -0x38[BP],SS 
1E67    16                        PUSH        SS 
1E68    07                        POP         ES 
1E69    EB 2C                     JMP         L$423 
1E6B                          L$418:
1E6B    46                        INC         SI 
1E6C    83 FE 04                  CMP         SI,0x0004 
1E6F    7D 4E                     JGE         L$424 
1E71                          L$419:
1E71    89 CF                     MOV         DI,CX 
1E73    01 F7                     ADD         DI,SI 
1E75    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1E78    84 C0                     TEST        AL,AL 
1E7A    74 1A                     JE          L$422 
1E7C    3C 41                     CMP         AL,0x41 
1E7E    72 0D                     JB          L$420 
1E80    3C 5A                     CMP         AL,0x5a 
1E82    77 09                     JA          L$420 
1E84    30 E4                     XOR         AH,AH 
1E86    89 C2                     MOV         DX,AX 
1E88    83 C2 20                  ADD         DX,0x0020 
1E8B    EB 04                     JMP         L$421 
1E8D                          L$420:
1E8D    30 E4                     XOR         AH,AH 
1E8F    89 C2                     MOV         DX,AX 
1E91                          L$421:
1E91    3A 52 90                  CMP         DL,byte ptr -0x70[BP+SI] 
1E94    74 D5                     JE          L$418 
1E96                          L$422:
1E96    43                        INC         BX 
1E97                          L$423:
1E97    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
1E9A    80 3F 00                  CMP         byte ptr [BX],0x00 
1E9D    74 40                     JE          L$425 
1E9F    89 D9                     MOV         CX,BX 
1EA1    8C D8                     MOV         AX,DS 
1EA3    8C 5E 5C                  MOV         word ptr 0x5c[BP],DS 
1EA6    8D 7E 90                  LEA         DI,-0x70[BP] 
1EA9    16                        PUSH        SS 
1EAA    1F                        POP         DS 
1EAB    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1EAE    A5                        MOVSW       
1EAF    A5                        MOVSW       
1EB0    A4                        MOVSB       
1EB1    8E D8                     MOV         DS,AX 
1EB3    80 3F 26                  CMP         byte ptr [BX],0x26 
1EB6    75 DE                     JNE         L$422 
1EB8    31 F6                     XOR         SI,SI 
1EBA    8E 5E 5C                  MOV         DS,word ptr 0x5c[BP] 
1EBD    EB B2                     JMP         L$419 
1EBF                          L$424:
1EBF    8D 4F 05                  LEA         CX,0x5[BX] 
1EC2    89 C8                     MOV         AX,CX 
1EC4    8B 56 C8                  MOV         DX,word ptr -0x38[BP] 
1EC7    9A 00 00 00 00            CALL        strlen_ 
1ECC    40                        INC         AX 
1ECD    50                        PUSH        AX 
1ECE    8D 47 01                  LEA         AX,0x1[BX] 
1ED1    89 CB                     MOV         BX,CX 
1ED3    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
1ED6    89 CA                     MOV         DX,CX 
1ED8    9A 00 00 00 00            CALL        memmove_ 
1EDD    EB 82                     JMP         L$417 
1EDF                          L$425:
1EDF    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1EE2    8C D0                     MOV         AX,SS 
1EE4    50                        PUSH        AX 
1EE5    56                        PUSH        SI 
1EE6    E9 04 F7                  JMP         L$295 
1EE9                          L$426:
1EE9    BB 36 00                  MOV         BX,offset L$552 
1EEC    B9 00 00                  MOV         CX,LinkNode_DATA2 
1EEF    89 F0                     MOV         AX,SI 
1EF1    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1EF4    9A 00 00 00 00            CALL        strstr_ 
1EF9    3B 56 E6                  CMP         DX,word ptr -0x1a[BP] 
1EFC    75 5F                     JNE         L$431 
1EFE    39 F0                     CMP         AX,SI 
1F00    75 5B                     JNE         L$431 
1F02    BB 39 00                  MOV         BX,offset L$553 
1F05    B9 00 00                  MOV         CX,LinkNode_DATA2 
1F08    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1F0B    8C D2                     MOV         DX,SS 
1F0D    9A 00 00 00 00            CALL        strcpy_ 
1F12    89 F3                     MOV         BX,SI 
1F14    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
1F17    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
1F1A    8C D2                     MOV         DX,SS 
1F1C    9A 00 00 00 00            CALL        strcpy_ 
1F21    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1F24    16                        PUSH        SS 
1F25    1F                        POP         DS 
1F26    EB 01                     JMP         L$428 
1F28                          L$427:
1F28    47                        INC         DI 
1F29                          L$428:
1F29    8A 05                     MOV         AL,byte ptr [DI] 
1F2B    84 C0                     TEST        AL,AL 
1F2D    74 09                     JE          L$429 
1F2F    3C 5C                     CMP         AL,0x5c 
1F31    75 F5                     JNE         L$427 
1F33    C6 05 2F                  MOV         byte ptr [DI],0x2f 
1F36    EB F0                     JMP         L$427 
1F38                          L$429:
1F38    BB 1F 00                  MOV         BX,offset L$547 
1F3B    B9 00 00                  MOV         CX,LinkNode_DATA2 
1F3E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1F41    8C D2                     MOV         DX,SS 
1F43    9A 00 00 00 00            CALL        strstr_ 
1F48    85 D2                     TEST        DX,DX 
1F4A    75 04                     JNE         L$430 
1F4C    85 C0                     TEST        AX,AX 
1F4E    74 10                     JE          L$432 
1F50                          L$430:
1F50    89 C3                     MOV         BX,AX 
1F52    43                        INC         BX 
1F53    43                        INC         BX 
1F54    89 D1                     MOV         CX,DX 
1F56    9A 00 00 00 00            CALL        strcpy_ 
1F5B    EB DB                     JMP         L$429 
1F5D                          L$431:
1F5D    E9 56 01                  JMP         L$451 
1F60                          L$432:
1F60    BB 23 00                  MOV         BX,offset L$548 
1F63    B9 00 00                  MOV         CX,LinkNode_DATA2 
1F66    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1F69    8C D2                     MOV         DX,SS 
1F6B    9A 00 00 00 00            CALL        strstr_ 
1F70    89 46 2E                  MOV         word ptr 0x2e[BP],AX 
1F73    89 D7                     MOV         DI,DX 
1F75    BB 28 00                  MOV         BX,offset L$549 
1F78    B9 00 00                  MOV         CX,LinkNode_DATA2 
1F7B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1F7E    8C D2                     MOV         DX,SS 
1F80    9A 00 00 00 00            CALL        strstr_ 
1F85    89 C6                     MOV         SI,AX 
1F87    89 46 62                  MOV         word ptr 0x62[BP],AX 
1F8A    85 D2                     TEST        DX,DX 
1F8C    75 04                     JNE         L$433 
1F8E    85 C0                     TEST        AX,AX 
1F90    74 06                     JE          L$434 
1F92                          L$433:
1F92    83 C6 03                  ADD         SI,0x0003 
1F95    89 76 62                  MOV         word ptr 0x62[BP],SI 
1F98                          L$434:
1F98    85 FF                     TEST        DI,DI 
1F9A    75 06                     JNE         L$435 
1F9C    83 7E 2E 00               CMP         word ptr 0x2e[BP],0x0000 
1FA0    74 24                     JE          L$437 
1FA2                          L$435:
1FA2    8B 46 2E                  MOV         AX,word ptr 0x2e[BP] 
1FA5    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1FA8    76 1C                     JBE         L$437 
1FAA    89 7E 02                  MOV         word ptr 0x2[BP],DI 
1FAD    89 C6                     MOV         SI,AX 
1FAF    4E                        DEC         SI 
1FB0    8E 5E 02                  MOV         DS,word ptr 0x2[BP] 
1FB3                          L$436:
1FB3    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1FB7    76 0F                     JBE         L$438 
1FB9    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1FBC    74 0A                     JE          L$438 
1FBE    3B 76 62                  CMP         SI,word ptr 0x62[BP] 
1FC1    76 05                     JBE         L$438 
1FC3    4E                        DEC         SI 
1FC4    EB ED                     JMP         L$436 
1FC6                          L$437:
1FC6    EB 6A                     JMP         L$442 
1FC8                          L$438:
1FC8    8E 5E 02                  MOV         DS,word ptr 0x2[BP] 
1FCB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1FCE    75 06                     JNE         L$439 
1FD0    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1FD4    77 33                     JA          L$441 
1FD6                          L$439:
1FD6    85 FF                     TEST        DI,DI 
1FD8    75 06                     JNE         L$440 
1FDA    83 7E 2E 00               CMP         word ptr 0x2e[BP],0x0000 
1FDE    74 52                     JE          L$442 
1FE0                          L$440:
1FE0    8B 5E 2E                  MOV         BX,word ptr 0x2e[BP] 
1FE3    83 C3 03                  ADD         BX,0x0003 
1FE6    89 F9                     MOV         CX,DI 
1FE8    8B 46 2E                  MOV         AX,word ptr 0x2e[BP] 
1FEB    89 FA                     MOV         DX,DI 
1FED    9A 00 00 00 00            CALL        strcpy_ 
1FF2    BB 31 00                  MOV         BX,offset L$551 
1FF5    B9 00 00                  MOV         CX,LinkNode_DATA2 
1FF8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1FFB    8C D2                     MOV         DX,SS 
1FFD    9A 00 00 00 00            CALL        strstr_ 
2002    89 46 2E                  MOV         word ptr 0x2e[BP],AX 
2005    89 D7                     MOV         DI,DX 
2007    EB CD                     JMP         L$439 
2009                          L$441:
2009    8B 5E 2E                  MOV         BX,word ptr 0x2e[BP] 
200C    83 C3 03                  ADD         BX,0x0003 
200F    89 F9                     MOV         CX,DI 
2011    89 F0                     MOV         AX,SI 
2013    8C DA                     MOV         DX,DS 
2015    9A 00 00 00 00            CALL        strcpy_ 
201A    BB 2C 00                  MOV         BX,offset L$550 
201D    B9 00 00                  MOV         CX,LinkNode_DATA2 
2020    89 F0                     MOV         AX,SI 
2022    8B 56 02                  MOV         DX,word ptr 0x2[BP] 
2025    9A 00 00 00 00            CALL        strstr_ 
202A    89 46 2E                  MOV         word ptr 0x2e[BP],AX 
202D    89 D7                     MOV         DI,DX 
202F    E9 66 FF                  JMP         L$434 
2032                          L$442:
2032    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2035    8C 56 CE                  MOV         word ptr -0x32[BP],SS 
2038    16                        PUSH        SS 
2039    07                        POP         ES 
203A    EB 2D                     JMP         L$448 
203C                          L$443:
203C    46                        INC         SI 
203D    83 FE 04                  CMP         SI,0x0004 
2040    7D 53                     JGE         L$450 
2042                          L$444:
2042    89 CF                     MOV         DI,CX 
2044    01 F7                     ADD         DI,SI 
2046    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2049    84 C0                     TEST        AL,AL 
204B    74 1B                     JE          L$447 
204D    3C 41                     CMP         AL,0x41 
204F    72 0D                     JB          L$445 
2051    3C 5A                     CMP         AL,0x5a 
2053    77 09                     JA          L$445 
2055    30 E4                     XOR         AH,AH 
2057    89 C2                     MOV         DX,AX 
2059    83 C2 20                  ADD         DX,0x0020 
205C    EB 04                     JMP         L$446 
205E                          L$445:
205E    30 E4                     XOR         AH,AH 
2060    89 C2                     MOV         DX,AX 
2062                          L$446:
2062    3A 92 4E FF               CMP         DL,byte ptr -0xb2[BP+SI] 
2066    74 D4                     JE          L$443 
2068                          L$447:
2068    43                        INC         BX 
2069                          L$448:
2069    8E 5E CE                  MOV         DS,word ptr -0x32[BP] 
206C    80 3F 00                  CMP         byte ptr [BX],0x00 
206F    75 03                     JNE         L$449 
2071    E9 6B FE                  JMP         L$425 
2074                          L$449:
2074    89 D9                     MOV         CX,BX 
2076    8C D8                     MOV         AX,DS 
2078    8C 5E 7A                  MOV         word ptr 0x7a[BP],DS 
207B    8D BE 4E FF               LEA         DI,-0xb2[BP] 
207F    16                        PUSH        SS 
2080    1F                        POP         DS 
2081    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2084    A5                        MOVSW       
2085    A5                        MOVSW       
2086    A4                        MOVSB       
2087    8E D8                     MOV         DS,AX 
2089    80 3F 26                  CMP         byte ptr [BX],0x26 
208C    75 DA                     JNE         L$447 
208E    31 F6                     XOR         SI,SI 
2090    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
2093    EB AD                     JMP         L$444 
2095                          L$450:
2095    8D 4F 05                  LEA         CX,0x5[BX] 
2098    89 C8                     MOV         AX,CX 
209A    8B 56 CE                  MOV         DX,word ptr -0x32[BP] 
209D    9A 00 00 00 00            CALL        strlen_ 
20A2    40                        INC         AX 
20A3    50                        PUSH        AX 
20A4    8D 47 01                  LEA         AX,0x1[BX] 
20A7    89 CB                     MOV         BX,CX 
20A9    8B 4E CE                  MOV         CX,word ptr -0x32[BP] 
20AC    89 CA                     MOV         DX,CX 
20AE    9A 00 00 00 00            CALL        memmove_ 
20B3    E9 7C FF                  JMP         L$442 
20B6                          L$451:
20B6    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
20B9    80 3C 23                  CMP         byte ptr [SI],0x23 
20BC    75 5C                     JNE         L$456 
20BE    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
20C1    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
20C4    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20C7    8C D2                     MOV         DX,SS 
20C9    9A 00 00 00 00            CALL        strcpy_ 
20CE    BB 23 00                  MOV         BX,0x0023 
20D1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20D4    8C D2                     MOV         DX,SS 
20D6    9A 00 00 00 00            CALL        strchr_ 
20DB    89 C3                     MOV         BX,AX 
20DD    85 D2                     TEST        DX,DX 
20DF    75 04                     JNE         L$452 
20E1    85 C0                     TEST        AX,AX 
20E3    74 05                     JE          L$453 
20E5                          L$452:
20E5    8E DA                     MOV         DS,DX 
20E7    C6 07 00                  MOV         byte ptr [BX],0x00 
20EA                          L$453:
20EA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20ED    8C D2                     MOV         DX,SS 
20EF    9A 00 00 00 00            CALL        strlen_ 
20F4    8C D2                     MOV         DX,SS 
20F6    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20F9    89 F3                     MOV         BX,SI 
20FB    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
20FE    9A 00 00 00 00            CALL        strcpy_ 
2103    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2106    16                        PUSH        SS 
2107    1F                        POP         DS 
2108    EB 01                     JMP         L$455 
210A                          L$454:
210A    47                        INC         DI 
210B                          L$455:
210B    8A 05                     MOV         AL,byte ptr [DI] 
210D    84 C0                     TEST        AL,AL 
210F    74 0C                     JE          L$457 
2111    3C 5C                     CMP         AL,0x5c 
2113    75 F5                     JNE         L$454 
2115    C6 05 2F                  MOV         byte ptr [DI],0x2f 
2118    EB F0                     JMP         L$454 
211A                          L$456:
211A    E9 79 01                  JMP         L$478 
211D                          L$457:
211D    BB 1F 00                  MOV         BX,offset L$547 
2120    B9 00 00                  MOV         CX,LinkNode_DATA2 
2123    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2126    8C D2                     MOV         DX,SS 
2128    9A 00 00 00 00            CALL        strstr_ 
212D    85 D2                     TEST        DX,DX 
212F    75 04                     JNE         L$458 
2131    85 C0                     TEST        AX,AX 
2133    74 0D                     JE          L$459 
2135                          L$458:
2135    89 C3                     MOV         BX,AX 
2137    43                        INC         BX 
2138    43                        INC         BX 
2139    89 D1                     MOV         CX,DX 
213B    9A 00 00 00 00            CALL        strcpy_ 
2140    EB DB                     JMP         L$457 
2142                          L$459:
2142    BB 23 00                  MOV         BX,offset L$548 
2145    B9 00 00                  MOV         CX,LinkNode_DATA2 
2148    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
214B    8C D2                     MOV         DX,SS 
214D    9A 00 00 00 00            CALL        strstr_ 
2152    89 46 DA                  MOV         word ptr -0x26[BP],AX 
2155    89 D7                     MOV         DI,DX 
2157    BB 28 00                  MOV         BX,offset L$549 
215A    B9 00 00                  MOV         CX,LinkNode_DATA2 
215D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2160    8C D2                     MOV         DX,SS 
2162    9A 00 00 00 00            CALL        strstr_ 
2167    89 C6                     MOV         SI,AX 
2169    89 46 DC                  MOV         word ptr -0x24[BP],AX 
216C    85 D2                     TEST        DX,DX 
216E    75 04                     JNE         L$460 
2170    85 C0                     TEST        AX,AX 
2172    74 06                     JE          L$461 
2174                          L$460:
2174    83 C6 03                  ADD         SI,0x0003 
2177    89 76 DC                  MOV         word ptr -0x24[BP],SI 
217A                          L$461:
217A    85 FF                     TEST        DI,DI 
217C    75 06                     JNE         L$462 
217E    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
2182    74 24                     JE          L$464 
2184                          L$462:
2184    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
2187    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
218A    76 1C                     JBE         L$464 
218C    89 7E 32                  MOV         word ptr 0x32[BP],DI 
218F    89 C6                     MOV         SI,AX 
2191    4E                        DEC         SI 
2192    8E 5E 32                  MOV         DS,word ptr 0x32[BP] 
2195                          L$463:
2195    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2199    76 0F                     JBE         L$465 
219B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
219E    74 0A                     JE          L$465 
21A0    3B 76 DC                  CMP         SI,word ptr -0x24[BP] 
21A3    76 05                     JBE         L$465 
21A5    4E                        DEC         SI 
21A6    EB ED                     JMP         L$463 
21A8                          L$464:
21A8    EB 6A                     JMP         L$469 
21AA                          L$465:
21AA    8E 5E 32                  MOV         DS,word ptr 0x32[BP] 
21AD    80 3C 2F                  CMP         byte ptr [SI],0x2f 
21B0    75 06                     JNE         L$466 
21B2    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21B6    77 33                     JA          L$468 
21B8                          L$466:
21B8    85 FF                     TEST        DI,DI 
21BA    75 06                     JNE         L$467 
21BC    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
21C0    74 52                     JE          L$469 
21C2                          L$467:
21C2    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
21C5    83 C3 03                  ADD         BX,0x0003 
21C8    89 F9                     MOV         CX,DI 
21CA    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
21CD    89 FA                     MOV         DX,DI 
21CF    9A 00 00 00 00            CALL        strcpy_ 
21D4    BB 31 00                  MOV         BX,offset L$551 
21D7    B9 00 00                  MOV         CX,LinkNode_DATA2 
21DA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21DD    8C D2                     MOV         DX,SS 
21DF    9A 00 00 00 00            CALL        strstr_ 
21E4    89 46 DA                  MOV         word ptr -0x26[BP],AX 
21E7    89 D7                     MOV         DI,DX 
21E9    EB CD                     JMP         L$466 
21EB                          L$468:
21EB    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
21EE    83 C3 03                  ADD         BX,0x0003 
21F1    89 F9                     MOV         CX,DI 
21F3    89 F0                     MOV         AX,SI 
21F5    8C DA                     MOV         DX,DS 
21F7    9A 00 00 00 00            CALL        strcpy_ 
21FC    BB 2C 00                  MOV         BX,offset L$550 
21FF    B9 00 00                  MOV         CX,LinkNode_DATA2 
2202    89 F0                     MOV         AX,SI 
2204    8B 56 32                  MOV         DX,word ptr 0x32[BP] 
2207    9A 00 00 00 00            CALL        strstr_ 
220C    89 46 DA                  MOV         word ptr -0x26[BP],AX 
220F    89 D7                     MOV         DI,DX 
2211    E9 66 FF                  JMP         L$461 
2214                          L$469:
2214    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2217    8C 56 08                  MOV         word ptr 0x8[BP],SS 
221A    16                        PUSH        SS 
221B    07                        POP         ES 
221C    EB 2C                     JMP         L$475 
221E                          L$470:
221E    46                        INC         SI 
221F    83 FE 04                  CMP         SI,0x0004 
2222    7D 51                     JGE         L$477 
2224                          L$471:
2224    89 CF                     MOV         DI,CX 
2226    01 F7                     ADD         DI,SI 
2228    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
222B    84 C0                     TEST        AL,AL 
222D    74 1A                     JE          L$474 
222F    3C 41                     CMP         AL,0x41 
2231    72 0D                     JB          L$472 
2233    3C 5A                     CMP         AL,0x5a 
2235    77 09                     JA          L$472 
2237    30 E4                     XOR         AH,AH 
2239    89 C2                     MOV         DX,AX 
223B    83 C2 20                  ADD         DX,0x0020 
223E    EB 04                     JMP         L$473 
2240                          L$472:
2240    30 E4                     XOR         AH,AH 
2242    89 C2                     MOV         DX,AX 
2244                          L$473:
2244    3A 52 84                  CMP         DL,byte ptr -0x7c[BP+SI] 
2247    74 D5                     JE          L$470 
2249                          L$474:
2249    43                        INC         BX 
224A                          L$475:
224A    8E 5E 08                  MOV         DS,word ptr 0x8[BP] 
224D    80 3F 00                  CMP         byte ptr [BX],0x00 
2250    75 03                     JNE         L$476 
2252    E9 8A FC                  JMP         L$425 
2255                          L$476:
2255    89 D9                     MOV         CX,BX 
2257    8C D8                     MOV         AX,DS 
2259    8C 5E 4E                  MOV         word ptr 0x4e[BP],DS 
225C    8D 7E 84                  LEA         DI,-0x7c[BP] 
225F    16                        PUSH        SS 
2260    1F                        POP         DS 
2261    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2264    A5                        MOVSW       
2265    A5                        MOVSW       
2266    A4                        MOVSB       
2267    8E D8                     MOV         DS,AX 
2269    80 3F 26                  CMP         byte ptr [BX],0x26 
226C    75 DB                     JNE         L$474 
226E    31 F6                     XOR         SI,SI 
2270    8E 5E 4E                  MOV         DS,word ptr 0x4e[BP] 
2273    EB AF                     JMP         L$471 
2275                          L$477:
2275    8D 4F 05                  LEA         CX,0x5[BX] 
2278    89 C8                     MOV         AX,CX 
227A    8B 56 08                  MOV         DX,word ptr 0x8[BP] 
227D    9A 00 00 00 00            CALL        strlen_ 
2282    40                        INC         AX 
2283    50                        PUSH        AX 
2284    8D 47 01                  LEA         AX,0x1[BX] 
2287    89 CB                     MOV         BX,CX 
2289    8B 4E 08                  MOV         CX,word ptr 0x8[BP] 
228C    89 CA                     MOV         DX,CX 
228E    9A 00 00 00 00            CALL        memmove_ 
2293    E9 7E FF                  JMP         L$469 
2296                          L$478:
2296    BB 3F 00                  MOV         BX,0x003f 
2299    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
229C    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
229F    9A 00 00 00 00            CALL        strchr_ 
22A4    89 C1                     MOV         CX,AX 
22A6    85 D2                     TEST        DX,DX 
22A8    75 04                     JNE         L$479 
22AA    85 C0                     TEST        AX,AX 
22AC    74 3D                     JE          L$483 
22AE                          L$479:
22AE    BB 2F 00                  MOV         BX,0x002f 
22B1    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
22B4    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
22B7    9A 00 00 00 00            CALL        strchr_ 
22BC                          L$480:
22BC    89 46 0C                  MOV         word ptr 0xc[BP],AX 
22BF    89 56 C2                  MOV         word ptr -0x3e[BP],DX 
22C2    83 7E C2 00               CMP         word ptr -0x3e[BP],0x0000 
22C6    75 06                     JNE         L$481 
22C8    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
22CC    74 3E                     JE          L$485 
22CE                          L$481:
22CE    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
22D1    40                        INC         AX 
22D2    BB 2F 00                  MOV         BX,0x002f 
22D5    8B 56 C2                  MOV         DX,word ptr -0x3e[BP] 
22D8    9A 00 00 00 00            CALL        strchr_ 
22DD    85 D2                     TEST        DX,DX 
22DF    75 04                     JNE         L$482 
22E1    85 C0                     TEST        AX,AX 
22E3    74 62                     JE          L$488 
22E5                          L$482:
22E5    39 C8                     CMP         AX,CX 
22E7    73 5E                     JAE         L$488 
22E9    EB D1                     JMP         L$480 
22EB                          L$483:
22EB    BB 3F 00                  MOV         BX,offset L$554 
22EE    B9 00 00                  MOV         CX,LinkNode_DATA2 
22F1    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
22F4    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
22F7    9A 00 00 00 00            CALL        strstr_ 
22FC    85 D2                     TEST        DX,DX 
22FE    75 04                     JNE         L$484 
2300    85 C0                     TEST        AX,AX 
2302    74 0A                     JE          L$486 
2304                          L$484:
2304    05 03 00                  ADD         AX,0x0003 
2307    BB 2F 00                  MOV         BX,0x002f 
230A    EB 0B                     JMP         L$487 
230C                          L$485:
230C    EB 39                     JMP         L$488 
230E                          L$486:
230E    BB 2F 00                  MOV         BX,0x002f 
2311    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
2314    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
2317                          L$487:
2317    9A 00 00 00 00            CALL        strrchr_ 
231C    89 46 0C                  MOV         word ptr 0xc[BP],AX 
231F    89 56 C2                  MOV         word ptr -0x3e[BP],DX 
2322    83 7E C2 00               CMP         word ptr -0x3e[BP],0x0000 
2326    75 1F                     JNE         L$488 
2328    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
232C    75 19                     JNE         L$488 
232E    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
2331    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
2334    9A 00 00 00 00            CALL        strlen_ 
2339    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
233C    89 56 C2                  MOV         word ptr -0x3e[BP],DX 
233F    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2342    01 C2                     ADD         DX,AX 
2344    89 56 0C                  MOV         word ptr 0xc[BP],DX 
2347                          L$488:
2347    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
234A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
234D    75 3D                     JNE         L$493 
234F    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
2352                          L$489:
2352    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2355    75 03                     JNE         L$490 
2357    46                        INC         SI 
2358    EB F8                     JMP         L$489 
235A                          L$490:
235A    BB 43 00                  MOV         BX,offset L$555 
235D    B9 00 00                  MOV         CX,LinkNode_DATA2 
2360    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
2363    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
2366    9A 00 00 00 00            CALL        strstr_ 
236B    85 D2                     TEST        DX,DX 
236D    75 04                     JNE         L$491 
236F    85 C0                     TEST        AX,AX 
2371    74 19                     JE          L$493 
2373                          L$491:
2373    05 03 00                  ADD         AX,0x0003 
2376    BB 2F 00                  MOV         BX,0x002f 
2379    9A 00 00 00 00            CALL        strchr_ 
237E    85 D2                     TEST        DX,DX 
2380    75 04                     JNE         L$492 
2382    85 C0                     TEST        AX,AX 
2384    74 06                     JE          L$493 
2386                          L$492:
2386    89 46 0C                  MOV         word ptr 0xc[BP],AX 
2389    89 56 C2                  MOV         word ptr -0x3e[BP],DX 
238C                          L$493:
238C    83 7E C2 00               CMP         word ptr -0x3e[BP],0x0000 
2390    75 06                     JNE         L$494 
2392    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
2396    74 3F                     JE          L$499 
2398                          L$494:
2398    BF 00 00                  MOV         DI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
239B    16                        PUSH        SS 
239C    1F                        POP         DS 
239D    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
23A0    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
23A3    8E C1                     MOV         ES,CX 
23A5    EB 08                     JMP         L$496 
23A7                          L$495:
23A7    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
23AA    88 05                     MOV         byte ptr [DI],AL 
23AC    89 D7                     MOV         DI,DX 
23AE    43                        INC         BX 
23AF                          L$496:
23AF    8D 55 01                  LEA         DX,0x1[DI] 
23B2    3B 4E C2                  CMP         CX,word ptr -0x3e[BP] 
23B5    75 F0                     JNE         L$495 
23B7    3B 5E 0C                  CMP         BX,word ptr 0xc[BP] 
23BA    75 EB                     JNE         L$495 
23BC    C6 05 2F                  MOV         byte ptr [DI],0x2f 
23BF    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
23C2    89 D7                     MOV         DI,DX 
23C4    8E C3                     MOV         ES,BX 
23C6    EB 04                     JMP         L$498 
23C8                          L$497:
23C8    88 05                     MOV         byte ptr [DI],AL 
23CA    47                        INC         DI 
23CB    46                        INC         SI 
23CC                          L$498:
23CC    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
23CF    84 C0                     TEST        AL,AL 
23D1    75 F5                     JNE         L$497 
23D3    88 05                     MOV         byte ptr [DI],AL 
23D5    EB 1F                     JMP         L$500 
23D7                          L$499:
23D7    BB 47 00                  MOV         BX,offset L$556 
23DA    B9 00 00                  MOV         CX,LinkNode_DATA2 
23DD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23E0    8C D2                     MOV         DX,SS 
23E2    9A 00 00 00 00            CALL        strcpy_ 
23E7    89 F3                     MOV         BX,SI 
23E9    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
23EC    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
23EF    8C D2                     MOV         DX,SS 
23F1    9A 00 00 00 00            CALL        strcpy_ 
23F6                          L$500:
23F6    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23F9    16                        PUSH        SS 
23FA    1F                        POP         DS 
23FB    EB 01                     JMP         L$502 
23FD                          L$501:
23FD    43                        INC         BX 
23FE                          L$502:
23FE    8A 07                     MOV         AL,byte ptr [BX] 
2400    84 C0                     TEST        AL,AL 
2402    74 09                     JE          L$503 
2404    3C 5C                     CMP         AL,0x5c 
2406    75 F5                     JNE         L$501 
2408    C6 07 2F                  MOV         byte ptr [BX],0x2f 
240B    EB F0                     JMP         L$501 
240D                          L$503:
240D    BB 1F 00                  MOV         BX,offset L$547 
2410    B9 00 00                  MOV         CX,LinkNode_DATA2 
2413    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2416    8C D2                     MOV         DX,SS 
2418    9A 00 00 00 00            CALL        strstr_ 
241D    85 D2                     TEST        DX,DX 
241F    75 04                     JNE         L$504 
2421    85 C0                     TEST        AX,AX 
2423    74 0D                     JE          L$505 
2425                          L$504:
2425    89 C3                     MOV         BX,AX 
2427    43                        INC         BX 
2428    43                        INC         BX 
2429    89 D1                     MOV         CX,DX 
242B    9A 00 00 00 00            CALL        strcpy_ 
2430    EB DB                     JMP         L$503 
2432                          L$505:
2432    BB 23 00                  MOV         BX,offset L$548 
2435    B9 00 00                  MOV         CX,LinkNode_DATA2 
2438    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
243B    8C D2                     MOV         DX,SS 
243D    9A 00 00 00 00            CALL        strstr_ 
2442    89 46 1A                  MOV         word ptr 0x1a[BP],AX 
2445    89 D7                     MOV         DI,DX 
2447    BB 28 00                  MOV         BX,offset L$549 
244A    B9 00 00                  MOV         CX,LinkNode_DATA2 
244D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2450    8C D2                     MOV         DX,SS 
2452    9A 00 00 00 00            CALL        strstr_ 
2457    89 C6                     MOV         SI,AX 
2459    89 46 66                  MOV         word ptr 0x66[BP],AX 
245C    85 D2                     TEST        DX,DX 
245E    75 04                     JNE         L$506 
2460    85 C0                     TEST        AX,AX 
2462    74 06                     JE          L$507 
2464                          L$506:
2464    83 C6 03                  ADD         SI,0x0003 
2467    89 76 66                  MOV         word ptr 0x66[BP],SI 
246A                          L$507:
246A    85 FF                     TEST        DI,DI 
246C    75 06                     JNE         L$508 
246E    83 7E 1A 00               CMP         word ptr 0x1a[BP],0x0000 
2472    74 24                     JE          L$510 
2474                          L$508:
2474    8B 46 1A                  MOV         AX,word ptr 0x1a[BP] 
2477    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
247A    76 1C                     JBE         L$510 
247C    89 7E EE                  MOV         word ptr -0x12[BP],DI 
247F    89 C6                     MOV         SI,AX 
2481    4E                        DEC         SI 
2482    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
2485                          L$509:
2485    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2489    76 0F                     JBE         L$511 
248B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
248E    74 0A                     JE          L$511 
2490    3B 76 66                  CMP         SI,word ptr 0x66[BP] 
2493    76 05                     JBE         L$511 
2495    4E                        DEC         SI 
2496    EB ED                     JMP         L$509 
2498                          L$510:
2498    EB 6A                     JMP         L$515 
249A                          L$511:
249A    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
249D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
24A0    75 06                     JNE         L$512 
24A2    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24A6    77 33                     JA          L$514 
24A8                          L$512:
24A8    85 FF                     TEST        DI,DI 
24AA    75 06                     JNE         L$513 
24AC    83 7E 1A 00               CMP         word ptr 0x1a[BP],0x0000 
24B0    74 52                     JE          L$515 
24B2                          L$513:
24B2    8B 5E 1A                  MOV         BX,word ptr 0x1a[BP] 
24B5    83 C3 03                  ADD         BX,0x0003 
24B8    89 F9                     MOV         CX,DI 
24BA    8B 46 1A                  MOV         AX,word ptr 0x1a[BP] 
24BD    89 FA                     MOV         DX,DI 
24BF    9A 00 00 00 00            CALL        strcpy_ 
24C4    BB 31 00                  MOV         BX,offset L$551 
24C7    B9 00 00                  MOV         CX,LinkNode_DATA2 
24CA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24CD    8C D2                     MOV         DX,SS 
24CF    9A 00 00 00 00            CALL        strstr_ 
24D4    89 46 1A                  MOV         word ptr 0x1a[BP],AX 
24D7    89 D7                     MOV         DI,DX 
24D9    EB CD                     JMP         L$512 
24DB                          L$514:
24DB    8B 5E 1A                  MOV         BX,word ptr 0x1a[BP] 
24DE    83 C3 03                  ADD         BX,0x0003 
24E1    89 F9                     MOV         CX,DI 
24E3    89 F0                     MOV         AX,SI 
24E5    8C DA                     MOV         DX,DS 
24E7    9A 00 00 00 00            CALL        strcpy_ 
24EC    BB 2C 00                  MOV         BX,offset L$550 
24EF    B9 00 00                  MOV         CX,LinkNode_DATA2 
24F2    89 F0                     MOV         AX,SI 
24F4    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
24F7    9A 00 00 00 00            CALL        strstr_ 
24FC    89 46 1A                  MOV         word ptr 0x1a[BP],AX 
24FF    89 D7                     MOV         DI,DX 
2501    E9 66 FF                  JMP         L$507 
2504                          L$515:
2504    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2507    8C 56 F2                  MOV         word ptr -0xe[BP],SS 
250A    16                        PUSH        SS 
250B    07                        POP         ES 
250C    EB 2D                     JMP         L$521 
250E                          L$516:
250E    46                        INC         SI 
250F    83 FE 04                  CMP         SI,0x0004 
2512    7D 53                     JGE         L$523 
2514                          L$517:
2514    89 CF                     MOV         DI,CX 
2516    01 F7                     ADD         DI,SI 
2518    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
251B    84 C0                     TEST        AL,AL 
251D    74 1B                     JE          L$520 
251F    3C 41                     CMP         AL,0x41 
2521    72 0D                     JB          L$518 
2523    3C 5A                     CMP         AL,0x5a 
2525    77 09                     JA          L$518 
2527    30 E4                     XOR         AH,AH 
2529    89 C2                     MOV         DX,AX 
252B    83 C2 20                  ADD         DX,0x0020 
252E    EB 04                     JMP         L$519 
2530                          L$518:
2530    30 E4                     XOR         AH,AH 
2532    89 C2                     MOV         DX,AX 
2534                          L$519:
2534    3A 92 42 FF               CMP         DL,byte ptr -0xbe[BP+SI] 
2538    74 D4                     JE          L$516 
253A                          L$520:
253A    43                        INC         BX 
253B                          L$521:
253B    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
253E    80 3F 00                  CMP         byte ptr [BX],0x00 
2541    75 03                     JNE         L$522 
2543    E9 99 F9                  JMP         L$425 
2546                          L$522:
2546    89 D9                     MOV         CX,BX 
2548    8C D8                     MOV         AX,DS 
254A    8C 5E 6E                  MOV         word ptr 0x6e[BP],DS 
254D    8D BE 42 FF               LEA         DI,-0xbe[BP] 
2551    16                        PUSH        SS 
2552    1F                        POP         DS 
2553    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2556    A5                        MOVSW       
2557    A5                        MOVSW       
2558    A4                        MOVSB       
2559    8E D8                     MOV         DS,AX 
255B    80 3F 26                  CMP         byte ptr [BX],0x26 
255E    75 DA                     JNE         L$520 
2560    31 F6                     XOR         SI,SI 
2562    8E 5E 6E                  MOV         DS,word ptr 0x6e[BP] 
2565    EB AD                     JMP         L$517 
2567                          L$523:
2567    8D 4F 05                  LEA         CX,0x5[BX] 
256A    89 C8                     MOV         AX,CX 
256C    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
256F    9A 00 00 00 00            CALL        strlen_ 
2574    40                        INC         AX 
2575    50                        PUSH        AX 
2576    8D 47 01                  LEA         AX,0x1[BX] 
2579    89 CB                     MOV         BX,CX 
257B    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
257E    89 CA                     MOV         DX,CX 
2580    9A 00 00 00 00            CALL        memmove_ 
2585    E9 7C FF                  JMP         L$515 
2588                          L$524:
2588    84 C0                     TEST        AL,AL 
258A    75 03                     JNE         L$525 
258C    E9 74 E4                  JMP         L$136 
258F                          L$525:
258F    30 C0                     XOR         AL,AL 
2591                          L$526:
2591    8D 66 7C                  LEA         SP,0x7c[BP] 
2594    5D                        POP         BP 
2595    5F                        POP         DI 
2596    5E                        POP         SI 
2597    CA 04 00                  RETF        0x0004 

Routine Size: 9495 bytes,    Routine Base: LinkNode_TEXT + 0083

259A                          void far LinkNode::HighlightChildren( Node far * ):
259A    56                        PUSH        SI 
259B    57                        PUSH        DI 
259C    55                        PUSH        BP 
259D    89 E5                     MOV         BP,SP 
259F    83 EC 06                  SUB         SP,0x0006 
25A2    89 DF                     MOV         DI,BX 
25A4    89 4E FA                  MOV         word ptr -0x6[BP],CX 
25A7    8E D9                     MOV         DS,CX 
25A9    83 C3 11                  ADD         BX,0x0011 
25AC    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
25AF    30 E4                     XOR         AH,AH 
25B1    8B 1F                     MOV         BX,word ptr [BX] 
25B3    89 C6                     MOV         SI,AX 
25B5    89 5E FC                  MOV         word ptr -0x4[BP],BX 
25B8    85 DB                     TEST        BX,BX 
25BA    75 07                     JNE         L$527 
25BC    85 C0                     TEST        AX,AX 
25BE    75 03                     JNE         L$527 
25C0    E9 88 DA                  JMP         L$1 
25C3                          L$527:
25C3    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
25C7    E9 70 00                  JMP         L$537 
25CA                          L$528:
25CA    8D 5C 11                  LEA         BX,0x11[SI] 
25CD    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
25D0    8B 17                     MOV         DX,word ptr [BX] 
25D2    85 D2                     TEST        DX,DX 
25D4    75 08                     JNE         L$529 
25D6    85 C0                     TEST        AX,AX 
25D8    75 04                     JNE         L$529 
25DA    B0 01                     MOV         AL,0x01 
25DC    EB 02                     JMP         L$530 
25DE                          L$529:
25DE    30 C0                     XOR         AL,AL 
25E0                          L$530:
25E0    88 C4                     MOV         AH,AL 
25E2    EB 1A                     JMP         L$532 
25E4                          L$531:
25E4    30 E4                     XOR         AH,AH 
25E6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
25E9    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
25EC    24 7F                     AND         AL,0x7f 
25EE    34 C0                     XOR         AL,0xc0 
25F0    04 40                     ADD         AL,0x40 
25F2    3C 03                     CMP         AL,0x03 
25F4    74 0C                     JE          L$533 
25F6    3C 02                     CMP         AL,0x02 
25F8    74 08                     JE          L$533 
25FA    3C 01                     CMP         AL,0x01 
25FC    74 CC                     JE          L$528 
25FE                          L$532:
25FE    84 E4                     TEST        AH,AH 
2600    74 16                     JE          L$534 
2602                          L$533:
2602    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
2606    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
260B    05 E0 02                  ADD         AX,0x02e0 
260E    89 F3                     MOV         BX,SI 
2610    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2613    9A 00 00 00 00            CALL        void far PageRenderer::InvertNode( Node far * ) 
2618                          L$534:
2618    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
261B    8D 5C 11                  LEA         BX,0x11[SI] 
261E    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2621    30 E4                     XOR         AH,AH 
2623    8B 17                     MOV         DX,word ptr [BX] 
2625    85 D2                     TEST        DX,DX 
2627    75 04                     JNE         L$535 
2629    85 C0                     TEST        AX,AX 
262B    74 24                     JE          L$539 
262D                          L$535:
262D    8D 5C 11                  LEA         BX,0x11[SI] 
2630                          L$536:
2630    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2633    8B 17                     MOV         DX,word ptr [BX] 
2635    89 C6                     MOV         SI,AX 
2637    89 56 FC                  MOV         word ptr -0x4[BP],DX 
263A                          L$537:
263A    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
263D    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
2640    75 07                     JNE         L$538 
2642    39 FE                     CMP         SI,DI 
2644    75 03                     JNE         L$538 
2646    E9 02 DA                  JMP         L$1 
2649                          L$538:
2649    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
264D    75 95                     JNE         L$531 
264F    EB 1D                     JMP         L$543 
2651                          L$539:
2651    8D 5C 0E                  LEA         BX,0xe[SI] 
2654    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2657    8B 17                     MOV         DX,word ptr [BX] 
2659    85 D2                     TEST        DX,DX 
265B    75 04                     JNE         L$540 
265D    85 C0                     TEST        AX,AX 
265F    74 05                     JE          L$541 
2661                          L$540:
2661    8D 5C 0E                  LEA         BX,0xe[SI] 
2664    EB CA                     JMP         L$536 
2666                          L$541:
2666    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
2669                          L$542:
2669    8D 5C 0B                  LEA         BX,0xb[SI] 
266C    EB C2                     JMP         L$536 
266E                          L$543:
266E    8E D8                     MOV         DS,AX 
2670    8D 5C 0E                  LEA         BX,0xe[SI] 
2673    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2676    30 E4                     XOR         AH,AH 
2678    8B 17                     MOV         DX,word ptr [BX] 
267A    85 D2                     TEST        DX,DX 
267C    75 04                     JNE         L$544 
267E    85 C0                     TEST        AX,AX 
2680    74 E7                     JE          L$542 
2682                          L$544:
2682    8D 5C 0E                  LEA         BX,0xe[SI] 
2685    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2688    8B 17                     MOV         DX,word ptr [BX] 
268A    89 C6                     MOV         SI,AX 
268C    89 56 FC                  MOV         word ptr -0x4[BP],DX 
268F    E9 31 FF                  JMP         L$527 

Routine Size: 248 bytes,    Routine Base: LinkNode_TEXT + 259A

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0A9F 0ACB 
__I4M			0A84 0AB0 
App far * far App::app	0032 010E 0113 0311 0316 09EE 09F3 0AEB 0AF0 13EA 13EF 15EF 15F4 1CE5 1CEA 2604 2609 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			02D7 04BC 069C 098E 0CB4 0EC3 10A3 1395 15B3 1799 197B 1C6D 1EAC 2082 2262 2554 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			0126 012E 0B03 0B0B 1402 140A 1CFD 1D05 
ElementStyle const far & far Node::GetStyle()
			000F 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			0134 0170 017A 0197 01BF 01D4 01FE 020D 022A 0251 028B 030B 0343 0352 035C 0379 03A1 03B6 03E0 03EF 040C 0433 046D 04FF 050C 0525 0531 053E 055E 0583 0598 05C2 05D1 05EE 0615 064F 07D3 0818 0827 0831 084E 0873 0888 08B2 08C1 08DE 0905 093F 0B11 0B4D 0B57 0B74 0B9C 0BB1 0BDB 0BEA 0C07 0C2E 0C68 0CE8 0D4A 0D59 0D63 0D80 0DA8 0DBD 0DE7 0DF6 0E13 0E3A 0E74 0F06 0F13 0F2C 0F38 0F45 0F65 0F8A 0F9F 0FC9 0FD8 0FF5 101C 1056 11DA 121F 122E 1238 1255 127A 128F 12B9 12C8 12E5 130C 1346 1410 144C 1456 1473 149B 14B0 14DA 14E9 1506 152D 1567 15E7 1622 1631 163B 1658 1680 1695 16BF 16CE 16EB 1712 174C 17DC 17E9 1802 180E 181B 183B 1860 1875 189F 18AE 18CB 18F2 192C 1AB2 1AF7 1B06 1B10 1B2D 1B52 1B67 1B91 1BA0 1BBD 1BE4 1C1E 1D0B 1D47 1D51 1D6E 1D96 1DAB 1DD5 1DE4 1E01 1E28 1E62 1EE0 1F09 1F18 1F22 1F3F 1F67 1F7C 1FA6 1FB5 1FD2 1FF9 2033 20C5 20D2 20EB 20F7 2104 2124 2149 215E 2188 2197 21B4 21DB 2215 2399 23DE 23ED 23F7 2414 2439 244E 2478 2487 24A4 24CB 2505 
LinkNode::Data far * far Allocator::Alloc<LinkNode::Data far,MemBlockHandle far >( MemBlockHandle )
			007D 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			005F 
MemBlockHandle far MemBlockAllocator::AllocString( char const far * )
			0067 
memmove_		0304 04E9 06C9 09BB 0CE1 0EF0 10D0 13C2 15E0 17C6 19A8 1C9A 1ED9 20AF 228F 2581 
Node far * far NodeHandler::PickLeafChild( Node far *, int, int )
			0A35 
snprintf_		0D1A 
strchr_			015A 0511 06DA 06F2 0713 07B4 0B37 0F18 10E1 10F9 111A 11BB 1436 17EE 19B9 19D1 19F2 1A93 1D31 20D7 22A0 22B8 22D9 237A 
strcpy_			0175 01AF 0246 026E 0348 0357 0391 0428 0450 0504 0539 0576 060A 0632 081D 082C 0866 08FA 0922 0B52 0B8C 0C23 0C4B 0D4F 0D5E 0D98 0E2F 0E57 0F0B 0F40 0F7D 1011 1039 1224 1233 126D 1301 1329 1451 148B 1522 154A 1627 1636 1670 1707 172F 17E1 1816 1853 18E7 190F 1AFC 1B0B 1B45 1BD9 1C01 1D4C 1D86 1E1D 1E45 1F0E 1F1D 1F57 1FEE 2016 20CA 20FF 213C 21D0 21F8 23E3 23F2 242C 24C0 24E8 
strlen_			02F3 04D8 052A 06B8 076F 09AA 0CD0 0CF1 0D11 0EDF 0F31 10BF 1176 13B1 15CF 17B5 1807 1997 1A4E 1C89 1EC8 209E 20F0 227E 2335 2570 
strrchr_		0752 1159 1A31 2318 
strstr_			0143 019C 01C4 01D9 0256 027E 032F 037E 03A6 03BB 0438 0460 0563 0588 059D 061A 0642 0732 07A1 0853 0878 088D 090A 0932 0B20 0B79 0BA1 0BB6 0C33 0C5B 0D36 0D85 0DAD 0DC2 0E3F 0E67 0F6A 0F8F 0FA4 1021 1049 1139 11A8 125A 127F 1294 1311 1339 141F 1478 14A0 14B5 1532 155A 160E 165D 1685 169A 1717 173F 1840 1865 187A 18F7 191F 1A11 1A80 1B32 1B57 1B6C 1BE9 1C11 1D1A 1D73 1D9B 1DB0 1E2D 1E55 1EF5 1F44 1F6C 1F81 1FFE 2026 2129 214E 2163 21E0 2208 22F8 2367 2419 243E 2453 24D0 24F8 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			00E2 0105 09E0 0A12 0AE2 13E1 1CB9 1CDC 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			15F9 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			09FC 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			031C 
void far LinkNode::HighlightChildren( Node far * )
			00D0 09CE 
void far Node::SetStyle( ElementStyle const far & )
			0047 
void far PageRenderer::InvertNode( Node far * )
			2614 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: LinkNode_DATA1 PARA USE16 00000000 bytes

Segment: LinkNode_DATA2 BYTE USE16 00000056 bytes
0000                          L$545:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
0010    4C 69 6E 6B 4E 6F 64 65 2E 68 00                LinkNode.h.
001B                          L$546:
001B    3A 2F 2F 00                                     ://.
001F                          L$547:
001F    2F 2E 2F 00                                     /./.
0023                          L$548:
0023    2F 2E 2E 2F 00                                  /../.
0028                          L$549:
0028    3A 2F 2F 00                                     ://.
002C                          L$550:
002C    2F 2E 2E 2F 00                                  /../.
0031                          L$551:
0031    2F 2E 2E 2F 00                                  /../.
0036                          L$552:
0036    2F 2F 00                                        //.
0039                          L$553:
0039    68 74 74 70 3A 00                               http:.
003F                          L$554:
003F    3A 2F 2F 00                                     ://.
0043                          L$555:
0043    3A 2F 2F 00                                     ://.
0047                          L$556:
0047    68 74 74 70 3A 2F 2F 00                         http://.
004F                          L$557:
004F    3F 25 64 2C 25 64 00                            ?%d,%d.

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'LinkNode_TEXT' 00000018 bytes
0000                          L$558:
0000                          far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E C2                     MOV         ES,DX 
0005    8E D9                     MOV         DS,CX 
0007    8A 07                     MOV         AL,byte ptr [BX] 
0009    26 88 04                  MOV         byte ptr ES:[SI],AL 
000C    43                        INC         BX 
000D    8D 44 01                  LEA         AX,0x1[SI] 
0010    9A 00 00 00 00            CALL        far MemBlockHandle::__32gpm::__32gpm( MemBlockHandle::__32gpm const far & ) 
0015    48                        DEC         AX 
0016    5E                        POP         SI 
0017    CB                        RETF        

Routine Size: 24 bytes,    Routine Base: W?$ct:MemBlockHandle$f(rfx$0$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far MemBlockHandle::__32gpm::__32gpm( MemBlockHandle::__32gpm const far & )
			0011 

File contains no line numbers.
Comdat: far MemBlockHandle::__32gpm::__32gpm( MemBlockHandle::__32gpm const far & ) SEGMENT ANY 'LinkNode_TEXT' 00000010 bytes
0000                          far MemBlockHandle::__32gpm::__32gpm( MemBlockHandle::__32gpm const far & ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    8E C2                     MOV         ES,DX 
0004    89 C7                     MOV         DI,AX 
0006    8E D9                     MOV         DS,CX 
0008    89 DE                     MOV         SI,BX 
000A    A5                        MOVSW       
000B    A5                        MOVSW       
000C    A5                        MOVSW       
000D    5F                        POP         DI 
000E    5E                        POP         SI 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:__32gpm$:MemBlockHandle$f(rfx$0:1$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: LinkNode::Data far * far Allocator::Alloc<LinkNode::Data far,MemBlockHandle far >( MemBlockHandle ) SEGMENT ANY 'LinkNode_TEXT' 00000055 bytes
0000                          LinkNode::Data far * far Allocator::Alloc<LinkNode::Data far,MemBlockHandle far >( MemBlockHandle ):
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    55                        PUSH        BP 
0005    89 E5                     MOV         BP,SP 
0007    89 C6                     MOV         SI,AX 
0009    8E DA                     MOV         DS,DX 
000B    C4 3C                     LES         DI,dword ptr [SI] 
000D    BB 1B 00                  MOV         BX,0x001b 
0010    26 FF 1D                  CALL        dword ptr ES:[DI] 
0013    85 D2                     TEST        DX,DX 
0015    75 04                     JNE         L$559 
0017    85 C0                     TEST        AX,AX 
0019    74 2E                     JE          L$561 
001B                          L$559:
001B    89 C3                     MOV         BX,AX 
001D    89 D1                     MOV         CX,DX 
001F    B8 1B 00                  MOV         AX,0x001b 
0022    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0027    85 D2                     TEST        DX,DX 
0029    75 04                     JNE         L$560 
002B    85 C0                     TEST        AX,AX 
002D    74 1E                     JE          L$562 
002F                          L$560:
002F    BB 06 00                  MOV         BX,0x0006 
0032    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0037    05 14 00                  ADD         AX,0x0014 
003A    8C D1                     MOV         CX,SS 
003C    8D 5E 0E                  LEA         BX,0xe[BP] 
003F    9A 00 00 00 00            CALL        L$558 
0044    2D 14 00                  SUB         AX,0x0014 
0047    EB 04                     JMP         L$562 
0049                          L$561:
0049    31 C0                     XOR         AX,AX 
004B    31 D2                     XOR         DX,DX 
004D                          L$562:
004D    5D                        POP         BP 
004E    5F                        POP         DI 
004F    5E                        POP         SI 
0050    59                        POP         CX 
0051    5B                        POP         BX 
0052    CA 08 00                  RETF        0x0008 

Routine Size: 85 bytes,    Routine Base: W?Alloc$::1f$Data$:LinkNode$$1f$MemBlockHandle$$:Allocator$f($3$)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0033 
void far * far operator new( int unsigned, void far * )
			0023 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'LinkNode_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$563 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$564 
0018                          L$563:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$565 
0026                          L$564:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$565:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'LinkNode_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$566 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$567 
0018                          L$566:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$568 
0026                          L$567:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$568:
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
bool far LinkNode::HandleEvent( Node far *, Event const far & )
			LinkNode_TEXT		00000083
LinkNode::Data far * far LinkNode::Construct( Allocator far &, char const far * )
			LinkNode_TEXT		00000051
void far LinkNode::ApplyStyle( Node far * )
			LinkNode_TEXT		00000000
void far LinkNode::HighlightChildren( Node far * )
			LinkNode_TEXT		0000259A
