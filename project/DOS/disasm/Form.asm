Module: F:\DOS\MICROWEB\dev\src\Nodes\Form.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Form_TEXT BYTE USE16 000020CB bytes
0000                          FormNode::Data far * far FormNode::Construct( Allocator far & ):
0000    EA 00 00 00 00            JMP         FormNode::Data far * far Allocator::Alloc<FormNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: Form_TEXT + 0000

0005                          void far FormNode::AddHiddenInput( Node far *, char far *, char far * ):
0005    56                        PUSH        SI 
0006    57                        PUSH        DI 
0007    55                        PUSH        BP 
0008    89 E5                     MOV         BP,SP 
000A    83 EC 06                  SUB         SP,0x0006 
000D    89 C6                     MOV         SI,AX 
000F    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0012    89 DF                     MOV         DI,BX 
0014    85 D2                     TEST        DX,DX 
0016    75 07                     JNE         L$1 
0018    85 C0                     TEST        AX,AX 
001A    75 03                     JNE         L$1 
001C    E9 8B 00                  JMP         L$9 
001F                          L$1:
001F    8E DA                     MOV         DS,DX 
0021    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0024    24 7F                     AND         AL,0x7f 
0026    34 C0                     XOR         AL,0xc0 
0028    04 40                     ADD         AL,0x40 
002A    3C 0A                     CMP         AL,0x0a 
002C    75 59                     JNE         L$4 
002E    85 C9                     TEST        CX,CX 
0030    75 04                     JNE         L$2 
0032    85 DB                     TEST        BX,BX 
0034    74 51                     JE          L$4 
0036                          L$2:
0036    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0039    8C D2                     MOV         DX,SS 
003B    9A 00 00 00 00            CALL        FormNode::Data::HiddenInput far * far Allocator::Alloc<FormNode::Data::HiddenInput far >() 
0040    89 C3                     MOV         BX,AX 
0042    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0045    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0048    85 D2                     TEST        DX,DX 
004A    75 04                     JNE         L$3 
004C    85 C0                     TEST        AX,AX 
004E    74 5A                     JE          L$9 
0050                          L$3:
0050    8E DA                     MOV         DS,DX 
0052    89 3F                     MOV         word ptr [BX],DI 
0054    89 4F 02                  MOV         word ptr 0x2[BX],CX 
0057    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
005A    89 57 04                  MOV         word ptr 0x4[BX],DX 
005D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0060    89 57 06                  MOV         word ptr 0x6[BX],DX 
0063    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
0068    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
006D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0070    8B 4C 1A                  MOV         CX,word ptr 0x1a[SI] 
0073    8B 54 1C                  MOV         DX,word ptr 0x1c[SI] 
0076    85 D2                     TEST        DX,DX 
0078    75 0F                     JNE         L$5 
007A    85 C9                     TEST        CX,CX 
007C    75 0B                     JNE         L$5 
007E    89 44 1A                  MOV         word ptr 0x1a[SI],AX 
0081    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0084    89 44 1C                  MOV         word ptr 0x1c[SI],AX 
0087                          L$4:
0087    EB 21                     JMP         L$9 
0089                          L$5:
0089    89 CB                     MOV         BX,CX 
008B    8E DA                     MOV         DS,DX 
008D                          L$6:
008D    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
0090    8B 4F 0A                  MOV         CX,word ptr 0xa[BX] 
0093    85 C9                     TEST        CX,CX 
0095    75 04                     JNE         L$7 
0097    85 D2                     TEST        DX,DX 
0099    74 06                     JE          L$8 
009B                          L$7:
009B    8E D9                     MOV         DS,CX 
009D    89 D3                     MOV         BX,DX 
009F    EB EC                     JMP         L$6 
00A1                          L$8:
00A1    89 47 08                  MOV         word ptr 0x8[BX],AX 
00A4    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
00A7    89 47 0A                  MOV         word ptr 0xa[BX],AX 
00AA                          L$9:
00AA    89 EC                     MOV         SP,BP 
00AC    5D                        POP         BP 
00AD    5F                        POP         DI 
00AE    5E                        POP         SI 
00AF    CA 04 00                  RETF        0x0004 

Routine Size: 173 bytes,    Routine Base: Form_TEXT + 0005

00B2                          void far FormNode::AppendParameter( char far *, char const far *, char const far *, int far &, int unsigned ):
00B2    56                        PUSH        SI 
00B3    57                        PUSH        DI 
00B4    55                        PUSH        BP 
00B5    89 E5                     MOV         BP,SP 
00B7    83 EC 10                  SUB         SP,0x0010 
00BA    50                        PUSH        AX 
00BB    52                        PUSH        DX 
00BC    89 DF                     MOV         DI,BX 
00BE    85 C9                     TEST        CX,CX 
00C0    75 04                     JNE         L$10 
00C2    85 DB                     TEST        BX,BX 
00C4    74 0E                     JE          L$11 
00C6                          L$10:
00C6    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
00C9    83 3F 00                  CMP         word ptr [BX],0x0000 
00CC    75 09                     JNE         L$12 
00CE    C6 46 FE 3F               MOV         byte ptr -0x2[BP],0x3f 
00D2    EB 07                     JMP         L$13 
00D4                          L$11:
00D4    E9 66 02                  JMP         L$35 
00D7                          L$12:
00D7    C6 46 FE 26               MOV         byte ptr -0x2[BP],0x26 
00DB                          L$13:
00DB    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
00DE    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
00E1    9A 00 00 00 00            CALL        strlen_ 
00E6    89 C3                     MOV         BX,AX 
00E8    43                        INC         BX 
00E9    3B 5E 12                  CMP         BX,word ptr 0x12[BP] 
00EC    73 E6                     JAE         L$11 
00EE    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
00F1    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
00F4    01 C3                     ADD         BX,AX 
00F6    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
00F9    88 07                     MOV         byte ptr [BX],AL 
00FB    C6 47 01 00               MOV         byte ptr 0x1[BX],0x00 
00FF    8B 76 EE                  MOV         SI,word ptr -0x12[BP] 
0102    8C DB                     MOV         BX,DS 
0104    89 7E F0                  MOV         word ptr -0x10[BP],DI 
0107    89 4E F2                  MOV         word ptr -0xe[BP],CX 
010A    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
010D    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0110    85 C9                     TEST        CX,CX 
0112    75 04                     JNE         L$14 
0114    85 FF                     TEST        DI,DI 
0116    74 55                     JE          L$20 
0118                          L$14:
0118    C5 7E F0                  LDS         DI,dword ptr -0x10[BP] 
011B    8A 05                     MOV         AL,byte ptr [DI] 
011D    84 C0                     TEST        AL,AL 
011F    74 4C                     JE          L$20 
0121    88 C5                     MOV         CH,AL 
0123    FF 46 F0                  INC         word ptr -0x10[BP] 
0126    3C 41                     CMP         AL,0x41 
0128    72 04                     JB          L$15 
012A    3C 5A                     CMP         AL,0x5a 
012C    76 20                     JBE         L$18 
012E                          L$15:
012E    3C 61                     CMP         AL,0x61 
0130    72 04                     JB          L$16 
0132    3C 7A                     CMP         AL,0x7a 
0134    76 18                     JBE         L$18 
0136                          L$16:
0136    3C 30                     CMP         AL,0x30 
0138    72 04                     JB          L$17 
013A    3C 39                     CMP         AL,0x39 
013C    76 10                     JBE         L$18 
013E                          L$17:
013E    3C 2D                     CMP         AL,0x2d 
0140    74 0C                     JE          L$18 
0142    3C 5F                     CMP         AL,0x5f 
0144    74 08                     JE          L$18 
0146    3C 2E                     CMP         AL,0x2e 
0148    74 04                     JE          L$18 
014A    3C 7E                     CMP         AL,0x7e 
014C    75 22                     JNE         L$21 
014E                          L$18:
014E    89 F0                     MOV         AX,SI 
0150    89 DA                     MOV         DX,BX 
0152    9A 00 00 00 00            CALL        strlen_ 
0157    89 C2                     MOV         DX,AX 
0159    42                        INC         DX 
015A    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
015D    73 0E                     JAE         L$20 
015F    8E DB                     MOV         DS,BX 
0161    89 F7                     MOV         DI,SI 
0163    01 C7                     ADD         DI,AX 
0165    88 2D                     MOV         byte ptr [DI],CH 
0167                          L$19:
0167    C6 45 01 00               MOV         byte ptr 0x1[DI],0x00 
016B    EB AB                     JMP         L$14 
016D                          L$20:
016D    E9 92 00                  JMP         L$23 
0170                          L$21:
0170    80 FD 20                  CMP         CH,0x20 
0173    75 1D                     JNE         L$22 
0175    89 F0                     MOV         AX,SI 
0177    89 DA                     MOV         DX,BX 
0179    9A 00 00 00 00            CALL        strlen_ 
017E    89 C2                     MOV         DX,AX 
0180    42                        INC         DX 
0181    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
0184    73 E7                     JAE         L$20 
0186    8E DB                     MOV         DS,BX 
0188    89 F7                     MOV         DI,SI 
018A    01 C7                     ADD         DI,AX 
018C    C7 05 2B 00               MOV         word ptr [DI],0x002b 
0190    EB 86                     JMP         L$14 
0192                          L$22:
0192    89 F0                     MOV         AX,SI 
0194    89 DA                     MOV         DX,BX 
0196    9A 00 00 00 00            CALL        strlen_ 
019B    89 C2                     MOV         DX,AX 
019D    42                        INC         DX 
019E    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
01A1    73 5F                     JAE         L$23 
01A3    8E DB                     MOV         DS,BX 
01A5    89 F7                     MOV         DI,SI 
01A7    01 C7                     ADD         DI,AX 
01A9    C7 05 25 00               MOV         word ptr [DI],0x0025 
01AD    88 E8                     MOV         AL,CH 
01AF    30 E4                     XOR         AH,AH 
01B1    B1 04                     MOV         CL,0x04 
01B3    89 C7                     MOV         DI,AX 
01B5    D3 FF                     SAR         DI,CL 
01B7    36 8A 8D 00 00            MOV         CL,byte ptr SS:char const far void far FormAppendUrlEncodedString( char far *, char const far *, int unsigned::.0::hex[][DI] 
01BC    89 F0                     MOV         AX,SI 
01BE    89 DA                     MOV         DX,BX 
01C0    9A 00 00 00 00            CALL        strlen_ 
01C5    89 C2                     MOV         DX,AX 
01C7    42                        INC         DX 
01C8    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
01CB    73 35                     JAE         L$23 
01CD    8E DB                     MOV         DS,BX 
01CF    89 F7                     MOV         DI,SI 
01D1    01 C7                     ADD         DI,AX 
01D3    88 0D                     MOV         byte ptr [DI],CL 
01D5    C6 45 01 00               MOV         byte ptr 0x1[DI],0x00 
01D9    88 E8                     MOV         AL,CH 
01DB    24 0F                     AND         AL,0x0f 
01DD    30 E4                     XOR         AH,AH 
01DF    89 C7                     MOV         DI,AX 
01E1    36 8A 8D 00 00            MOV         CL,byte ptr SS:char const far void far FormAppendUrlEncodedString( char far *, char const far *, int unsigned::.0::hex[][DI] 
01E6    89 F0                     MOV         AX,SI 
01E8    89 DA                     MOV         DX,BX 
01EA    9A 00 00 00 00            CALL        strlen_ 
01EF    89 C2                     MOV         DX,AX 
01F1    42                        INC         DX 
01F2    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
01F5    73 0B                     JAE         L$23 
01F7    8E DB                     MOV         DS,BX 
01F9    89 F7                     MOV         DI,SI 
01FB    01 C7                     ADD         DI,AX 
01FD    88 0D                     MOV         byte ptr [DI],CL 
01FF    E9 65 FF                  JMP         L$19 
0202                          L$23:
0202    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
0205    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0208    9A 00 00 00 00            CALL        strlen_ 
020D    89 C3                     MOV         BX,AX 
020F    43                        INC         BX 
0210    3B 5E 12                  CMP         BX,word ptr 0x12[BP] 
0213    73 0C                     JAE         L$24 
0215    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0218    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
021B    01 C3                     ADD         BX,AX 
021D    C7 07 3D 00               MOV         word ptr [BX],0x003d 
0221                          L$24:
0221    8B 76 EE                  MOV         SI,word ptr -0x12[BP] 
0224    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
0227    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
022A    89 46 F6                  MOV         word ptr -0xa[BP],AX 
022D    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0230    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0233    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0236    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0239    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
023D    75 06                     JNE         L$25 
023F    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0243    74 58                     JE          L$31 
0245                          L$25:
0245    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0248    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
024B    8A 05                     MOV         AL,byte ptr [DI] 
024D    84 C0                     TEST        AL,AL 
024F    74 4C                     JE          L$31 
0251    88 C5                     MOV         CH,AL 
0253    FF 46 F6                  INC         word ptr -0xa[BP] 
0256    3C 41                     CMP         AL,0x41 
0258    72 04                     JB          L$26 
025A    3C 5A                     CMP         AL,0x5a 
025C    76 20                     JBE         L$29 
025E                          L$26:
025E    3C 61                     CMP         AL,0x61 
0260    72 04                     JB          L$27 
0262    3C 7A                     CMP         AL,0x7a 
0264    76 18                     JBE         L$29 
0266                          L$27:
0266    3C 30                     CMP         AL,0x30 
0268    72 04                     JB          L$28 
026A    3C 39                     CMP         AL,0x39 
026C    76 10                     JBE         L$29 
026E                          L$28:
026E    3C 2D                     CMP         AL,0x2d 
0270    74 0C                     JE          L$29 
0272    3C 5F                     CMP         AL,0x5f 
0274    74 08                     JE          L$29 
0276    3C 2E                     CMP         AL,0x2e 
0278    74 04                     JE          L$29 
027A    3C 7E                     CMP         AL,0x7e 
027C    75 22                     JNE         L$32 
027E                          L$29:
027E    89 F0                     MOV         AX,SI 
0280    89 DA                     MOV         DX,BX 
0282    9A 00 00 00 00            CALL        strlen_ 
0287    89 C2                     MOV         DX,AX 
0289    42                        INC         DX 
028A    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
028D    73 0E                     JAE         L$31 
028F    8E DB                     MOV         DS,BX 
0291    89 F7                     MOV         DI,SI 
0293    01 C7                     ADD         DI,AX 
0295    88 2D                     MOV         byte ptr [DI],CH 
0297                          L$30:
0297    C6 45 01 00               MOV         byte ptr 0x1[DI],0x00 
029B    EB A8                     JMP         L$25 
029D                          L$31:
029D    E9 98 00                  JMP         L$34 
02A0                          L$32:
02A0    80 FD 20                  CMP         CH,0x20 
02A3    75 1D                     JNE         L$33 
02A5    89 F0                     MOV         AX,SI 
02A7    89 DA                     MOV         DX,BX 
02A9    9A 00 00 00 00            CALL        strlen_ 
02AE    89 C2                     MOV         DX,AX 
02B0    42                        INC         DX 
02B1    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
02B4    73 E7                     JAE         L$31 
02B6    8E DB                     MOV         DS,BX 
02B8    89 F7                     MOV         DI,SI 
02BA    01 C7                     ADD         DI,AX 
02BC    C7 05 2B 00               MOV         word ptr [DI],0x002b 
02C0    EB 83                     JMP         L$25 
02C2                          L$33:
02C2    89 F0                     MOV         AX,SI 
02C4    89 DA                     MOV         DX,BX 
02C6    9A 00 00 00 00            CALL        strlen_ 
02CB    89 C2                     MOV         DX,AX 
02CD    42                        INC         DX 
02CE    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
02D1    73 65                     JAE         L$34 
02D3    8E DB                     MOV         DS,BX 
02D5    89 F7                     MOV         DI,SI 
02D7    01 C7                     ADD         DI,AX 
02D9    C7 05 25 00               MOV         word ptr [DI],0x0025 
02DD    88 E8                     MOV         AL,CH 
02DF    30 E4                     XOR         AH,AH 
02E1    B1 04                     MOV         CL,0x04 
02E3    89 C7                     MOV         DI,AX 
02E5    D3 FF                     SAR         DI,CL 
02E7    36 8A 8D 00 00            MOV         CL,byte ptr SS:char const far void far FormAppendUrlEncodedString( char far *, char const far *, int unsigned::.0::hex[][DI] 
02EC    89 F0                     MOV         AX,SI 
02EE    89 DA                     MOV         DX,BX 
02F0    9A 00 00 00 00            CALL        strlen_ 
02F5    89 C2                     MOV         DX,AX 
02F7    42                        INC         DX 
02F8    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
02FB    73 3B                     JAE         L$34 
02FD    8E DB                     MOV         DS,BX 
02FF    89 F7                     MOV         DI,SI 
0301    01 C7                     ADD         DI,AX 
0303    88 0D                     MOV         byte ptr [DI],CL 
0305    C6 45 01 00               MOV         byte ptr 0x1[DI],0x00 
0309    88 E8                     MOV         AL,CH 
030B    24 0F                     AND         AL,0x0f 
030D    30 E4                     XOR         AH,AH 
030F    89 C7                     MOV         DI,AX 
0311    36 8A 85 00 00            MOV         AL,byte ptr SS:char const far void far FormAppendUrlEncodedString( char far *, char const far *, int unsigned::.0::hex[][DI] 
0316    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0319    89 F0                     MOV         AX,SI 
031B    89 DA                     MOV         DX,BX 
031D    9A 00 00 00 00            CALL        strlen_ 
0322    89 C1                     MOV         CX,AX 
0324    41                        INC         CX 
0325    3B 4E F8                  CMP         CX,word ptr -0x8[BP] 
0328    73 0E                     JAE         L$34 
032A    8E DB                     MOV         DS,BX 
032C    89 F7                     MOV         DI,SI 
032E    01 C7                     ADD         DI,AX 
0330    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0333    88 05                     MOV         byte ptr [DI],AL 
0335    E9 5F FF                  JMP         L$30 
0338                          L$34:
0338    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
033B    FF 07                     INC         word ptr [BX] 
033D                          L$35:
033D    89 EC                     MOV         SP,BP 
033F    5D                        POP         BP 
0340    5F                        POP         DI 
0341    5E                        POP         SI 
0342    CA 0A 00                  RETF        0x000a 

Routine Size: 659 bytes,    Routine Base: Form_TEXT + 00B2

0345                          void far FormNode::BuildAddressParameterList( Node far *, char far *, int far &, int unsigned ):
0345    56                        PUSH        SI 
0346    57                        PUSH        DI 
0347    55                        PUSH        BP 
0348    89 E5                     MOV         BP,SP 
034A    83 EC 08                  SUB         SP,0x0008 
034D    89 C6                     MOV         SI,AX 
034F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0352    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0355    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0358    8E DA                     MOV         DS,DX 
035A    8A 5C 02                  MOV         BL,byte ptr 0x2[SI] 
035D    80 E3 7F                  AND         BL,0x7f 
0360    80 F3 C0                  XOR         BL,0xc0 
0363    80 C3 40                  ADD         BL,0x40 
0366    80 FB 0A                  CMP         BL,0x0a 
0369    72 53                     JB          L$39 
036B    76 0D                     JBE         L$36 
036D    80 FB 14                  CMP         BL,0x14 
0370    74 4F                     JE          L$40 
0372    80 FB 10                  CMP         BL,0x10 
0375    74 4C                     JE          L$41 
0377    E9 E8 00                  JMP         L$54 
037A                          L$36:
037A    8B 7C 1A                  MOV         DI,word ptr 0x1a[SI] 
037D    8B 5C 1C                  MOV         BX,word ptr 0x1c[SI] 
0380    EB 2B                     JMP         L$38 
0382                          L$37:
0382    FF 76 0E                  PUSH        word ptr 0xe[BP] 
0385    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0388    FF 76 0A                  PUSH        word ptr 0xa[BP] 
038B    8E D8                     MOV         DS,AX 
038D    FF 75 06                  PUSH        word ptr 0x6[DI] 
0390    FF 75 04                  PUSH        word ptr 0x4[DI] 
0393    8B 1D                     MOV         BX,word ptr [DI] 
0395    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0398    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
039B    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
039E    0E                        PUSH        CS 
039F    E8 00 00                  CALL        void far FormNode::AppendParameter( char far *, char const far *, char const far *, int far &, int unsigned ) 
03A2    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
03A5    8B 4D 08                  MOV         CX,word ptr 0x8[DI] 
03A8    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
03AB    89 CF                     MOV         DI,CX 
03AD                          L$38:
03AD    89 5E FC                  MOV         word ptr -0x4[BP],BX 
03B0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
03B3    85 C0                     TEST        AX,AX 
03B5    75 CB                     JNE         L$37 
03B7    85 FF                     TEST        DI,DI 
03B9    75 C7                     JNE         L$37 
03BB    E9 A4 00                  JMP         L$54 
03BE                          L$39:
03BE    E9 99 00                  JMP         L$53 
03C1                          L$40:
03C1    EB 32                     JMP         L$45 
03C3                          L$41:
03C3    E9 6E 00                  JMP         L$51 
03C6                          L$42:
03C6    8B 4C 1A                  MOV         CX,word ptr 0x1a[SI] 
03C9    8B 5C 1C                  MOV         BX,word ptr 0x1c[SI] 
03CC    85 DB                     TEST        BX,BX 
03CE    75 04                     JNE         L$43 
03D0    85 C9                     TEST        CX,CX 
03D2    74 5E                     JE          L$50 
03D4                          L$43:
03D4    8B 4C 14                  MOV         CX,word ptr 0x14[SI] 
03D7    8B 5C 16                  MOV         BX,word ptr 0x16[SI] 
03DA    85 DB                     TEST        BX,BX 
03DC    75 04                     JNE         L$44 
03DE    85 C9                     TEST        CX,CX 
03E0    74 50                     JE          L$50 
03E2                          L$44:
03E2    FF 76 0E                  PUSH        word ptr 0xe[BP] 
03E5    FF 76 0C                  PUSH        word ptr 0xc[BP] 
03E8    FF 76 0A                  PUSH        word ptr 0xa[BP] 
03EB    53                        PUSH        BX 
03EC    51                        PUSH        CX 
03ED    8B 5C 1A                  MOV         BX,word ptr 0x1a[SI] 
03F0    8B 4C 1C                  MOV         CX,word ptr 0x1c[SI] 
03F3    EB 33                     JMP         L$49 
03F5                          L$45:
03F5    80 7C 1E 00               CMP         byte ptr 0x1e[SI],0x00 
03F9    74 67                     JE          L$54 
03FB    8B 4C 14                  MOV         CX,word ptr 0x14[SI] 
03FE    8B 5C 16                  MOV         BX,word ptr 0x16[SI] 
0401    85 DB                     TEST        BX,BX 
0403    75 04                     JNE         L$46 
0405    85 C9                     TEST        CX,CX 
0407    74 59                     JE          L$54 
0409                          L$46:
0409    8B 4C 18                  MOV         CX,word ptr 0x18[SI] 
040C    8B 5C 1A                  MOV         BX,word ptr 0x1a[SI] 
040F    85 DB                     TEST        BX,BX 
0411    75 04                     JNE         L$47 
0413    85 C9                     TEST        CX,CX 
0415    74 4B                     JE          L$54 
0417                          L$47:
0417    FF 76 0E                  PUSH        word ptr 0xe[BP] 
041A    FF 76 0C                  PUSH        word ptr 0xc[BP] 
041D    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0420    53                        PUSH        BX 
0421    51                        PUSH        CX 
0422                          L$48:
0422    8B 5C 14                  MOV         BX,word ptr 0x14[SI] 
0425    8B 4C 16                  MOV         CX,word ptr 0x16[SI] 
0428                          L$49:
0428    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
042B    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
042E    0E                        PUSH        CS 
042F    E8 00 00                  CALL        void far FormNode::AppendParameter( char far *, char const far *, char const far *, int far &, int unsigned ) 
0432                          L$50:
0432    EB 2E                     JMP         L$54 
0434                          L$51:
0434    8B 4C 1C                  MOV         CX,word ptr 0x1c[SI] 
0437    8B 5C 1E                  MOV         BX,word ptr 0x1e[SI] 
043A    85 DB                     TEST        BX,BX 
043C    75 04                     JNE         L$52 
043E    85 C9                     TEST        CX,CX 
0440    74 20                     JE          L$54 
0442                          L$52:
0442    FF 76 0E                  PUSH        word ptr 0xe[BP] 
0445    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0448    FF 76 0A                  PUSH        word ptr 0xa[BP] 
044B    89 CB                     MOV         BX,CX 
044D    8E 5C 1E                  MOV         DS,word ptr 0x1e[SI] 
0450    FF 77 16                  PUSH        word ptr 0x16[BX] 
0453    FF 77 14                  PUSH        word ptr 0x14[BX] 
0456    8E DA                     MOV         DS,DX 
0458    EB C8                     JMP         L$48 
045A                          L$53:
045A    80 FB 09                  CMP         BL,0x09 
045D    75 03                     JNE         L$54 
045F    E9 64 FF                  JMP         L$42 
0462                          L$54:
0462    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0465    8D 5C 11                  LEA         BX,0x11[SI] 
0468    EB 1E                     JMP         L$56 
046A                          L$55:
046A    FF 76 0E                  PUSH        word ptr 0xe[BP] 
046D    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0470    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0473    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0476    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
0479    89 F0                     MOV         AX,SI 
047B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
047E    0E                        PUSH        CS 
047F    E8 00 00                  CALL        void far FormNode::BuildAddressParameterList( Node far *, char far *, int far &, int unsigned ) 
0482    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0485    8D 5C 0E                  LEA         BX,0xe[SI] 
0488                          L$56:
0488    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
048B    30 ED                     XOR         CH,CH 
048D    8B 1F                     MOV         BX,word ptr [BX] 
048F    89 CE                     MOV         SI,CX 
0491    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0494    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0498    75 D0                     JNE         L$55 
049A    85 F6                     TEST        SI,SI 
049C    75 CC                     JNE         L$55 
049E    89 EC                     MOV         SP,BP 
04A0    5D                        POP         BP 
04A1    5F                        POP         DI 
04A2    5E                        POP         SI 
04A3    CA 06 00                  RETF        0x0006 

Routine Size: 353 bytes,    Routine Base: Form_TEXT + 0345

04A6                          void far FormNode::SubmitForm( Node far * ):
04A6    53                        PUSH        BX 
04A7    51                        PUSH        CX 
04A8    56                        PUSH        SI 
04A9    57                        PUSH        DI 
04AA    55                        PUSH        BP 
04AB    89 E5                     MOV         BP,SP 
04AD    81 EC EA 02               SUB         SP,0x02ea 
04B1    50                        PUSH        AX 
04B2    52                        PUSH        DX 
04B3    81 ED 80 00               SUB         BP,0x0080 
04B7    89 46 66                  MOV         word ptr 0x66[BP],AX 
04BA    89 56 76                  MOV         word ptr 0x76[BP],DX 
04BD    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
04C1    36 8B 3E 02 00            MOV         DI,word ptr SS:App far * far App::app+0x2 
04C6    89 46 EE                  MOV         word ptr -0x12[BP],AX 
04C9    89 7E FA                  MOV         word ptr -0x6[BP],DI 
04CC    89 C6                     MOV         SI,AX 
04CE    81 C6 26 1D               ADD         SI,0x1d26 
04D2    89 F3                     MOV         BX,SI 
04D4    89 F9                     MOV         CX,DI 
04D6    8C D2                     MOV         DX,SS 
04D8    8D 86 96 FD               LEA         AX,-0x26a[BP] 
04DC    9A 00 00 00 00            CALL        strcpy_ 
04E1    8E 9E 92 FD               MOV         DS,word ptr -0x26e[BP] 
04E5    8B 9E 94 FD               MOV         BX,word ptr -0x26c[BP] 
04E9    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
04EC    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
04EF    85 C0                     TEST        AX,AX 
04F1    75 04                     JNE         L$57 
04F3    85 D2                     TEST        DX,DX 
04F5    74 26                     JE          L$58 
04F7                          L$57:
04F7    89 D0                     MOV         AX,DX 
04F9    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
04FC    BB 00 00                  MOV         BX,offset L$457 
04FF    B9 00 00                  MOV         CX,Form_DATA2 
0502    9A 00 00 00 00            CALL        strcmp_ 
0507    85 C0                     TEST        AX,AX 
0509    75 15                     JNE         L$59 
050B    8E 9E 92 FD               MOV         DS,word ptr -0x26e[BP] 
050F    8B 9E 94 FD               MOV         BX,word ptr -0x26c[BP] 
0513    83 C3 11                  ADD         BX,0x0011 
0516    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0519    8B 1F                     MOV         BX,word ptr [BX] 
051B    EB 12                     JMP         L$61 
051D                          L$58:
051D    E9 A9 02                  JMP         L$94 
0520                          L$59:
0520    EB 68                     JMP         L$64 
0522                          L$60:
0522    8E 5E 18                  MOV         DS,word ptr 0x18[BP] 
0525    83 C6 0E                  ADD         SI,0x000e 
0528    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
052B    30 E4                     XOR         AH,AH 
052D    8B 1C                     MOV         BX,word ptr [SI] 
052F                          L$61:
052F    89 C6                     MOV         SI,AX 
0531    89 5E 18                  MOV         word ptr 0x18[BP],BX 
0534    8B 46 18                  MOV         AX,word ptr 0x18[BP] 
0537    85 C0                     TEST        AX,AX 
0539    75 04                     JNE         L$62 
053B    85 F6                     TEST        SI,SI 
053D    74 48                     JE          L$63 
053F                          L$62:
053F    8E D8                     MOV         DS,AX 
0541    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0544    24 7F                     AND         AL,0x7f 
0546    34 C0                     XOR         AL,0xc0 
0548    04 40                     ADD         AL,0x40 
054A    3C 09                     CMP         AL,0x09 
054C    75 D4                     JNE         L$60 
054E    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
0551    8B 54 1C                  MOV         DX,word ptr 0x1c[SI] 
0554    BB 0C 00                  MOV         BX,offset L$458 
0557    B9 00 00                  MOV         CX,Form_DATA2 
055A    9A 00 00 00 00            CALL        strcmp_ 
055F    85 C0                     TEST        AX,AX 
0561    75 BF                     JNE         L$60 
0563    8E 5E 18                  MOV         DS,word ptr 0x18[BP] 
0566    8B 44 14                  MOV         AX,word ptr 0x14[SI] 
0569    8B 4C 16                  MOV         CX,word ptr 0x16[SI] 
056C    36 8B 3E 00 00            MOV         DI,word ptr SS:App far * far App::app 
0571    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
0576    89 5E 34                  MOV         word ptr 0x34[BP],BX 
0579    89 C3                     MOV         BX,AX 
057B    89 F8                     MOV         AX,DI 
057D    8B 56 34                  MOV         DX,word ptr 0x34[BP] 
0580    9A 00 00 00 00            CALL        void far App::BeginFileDownload( char const far * ) 
0585    EB 9B                     JMP         L$60 
0587                          L$63:
0587    E9 7D 14                  JMP         L$356 
058A                          L$64:
058A    8E 9E 92 FD               MOV         DS,word ptr -0x26e[BP] 
058E    8B 9E 94 FD               MOV         BX,word ptr -0x26c[BP] 
0592    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0595    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0598    BB 11 00                  MOV         BX,offset L$459 
059B    B9 00 00                  MOV         CX,Form_DATA2 
059E    9A 00 00 00 00            CALL        strcmp_ 
05A3    85 C0                     TEST        AX,AX 
05A5    75 10                     JNE         L$65 
05A7    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
05AB    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
05B0    9A 00 00 00 00            CALL        void far App::CancelFileDownload() 
05B5    EB D0                     JMP         L$63 
05B7                          L$65:
05B7    89 76 1E                  MOV         word ptr 0x1e[BP],SI 
05BA    8E 9E 92 FD               MOV         DS,word ptr -0x26e[BP] 
05BE    8B B6 94 FD               MOV         SI,word ptr -0x26c[BP] 
05C2    8B 74 14                  MOV         SI,word ptr 0x14[SI] 
05C5    8B 9E 94 FD               MOV         BX,word ptr -0x26c[BP] 
05C9    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
05CC    89 46 38                  MOV         word ptr 0x38[BP],AX 
05CF    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
05D5    75 0C                     JNE         L$66 
05D7    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
05DD    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
05E3                          L$66:
05E3    BB 1B 00                  MOV         BX,offset L$460 
05E6    B9 00 00                  MOV         CX,Form_DATA2 
05E9    89 F0                     MOV         AX,SI 
05EB    8B 56 38                  MOV         DX,word ptr 0x38[BP] 
05EE    9A 00 00 00 00            CALL        strstr_ 
05F3    89 C1                     MOV         CX,AX 
05F5    85 D2                     TEST        DX,DX 
05F7    75 04                     JNE         L$67 
05F9    85 C0                     TEST        AX,AX 
05FB    74 65                     JE          L$74 
05FD                          L$67:
05FD    BB 3F 00                  MOV         BX,0x003f 
0600    89 F0                     MOV         AX,SI 
0602    8B 56 38                  MOV         DX,word ptr 0x38[BP] 
0605    9A 00 00 00 00            CALL        strchr_ 
060A    85 D2                     TEST        DX,DX 
060C    75 04                     JNE         L$68 
060E    85 C0                     TEST        AX,AX 
0610    74 04                     JE          L$69 
0612                          L$68:
0612    39 C1                     CMP         CX,AX 
0614    73 4C                     JAE         L$74 
0616                          L$69:
0616    89 F3                     MOV         BX,SI 
0618    8B 4E 38                  MOV         CX,word ptr 0x38[BP] 
061B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
061E    8C D2                     MOV         DX,SS 
0620    9A 00 00 00 00            CALL        strcpy_ 
0625    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0628    16                        PUSH        SS 
0629    1F                        POP         DS 
062A    EB 01                     JMP         L$71 
062C                          L$70:
062C    43                        INC         BX 
062D                          L$71:
062D    8A 07                     MOV         AL,byte ptr [BX] 
062F    84 C0                     TEST        AL,AL 
0631    74 09                     JE          L$72 
0633    3C 5C                     CMP         AL,0x5c 
0635    75 F5                     JNE         L$70 
0637    C6 07 2F                  MOV         byte ptr [BX],0x2f 
063A    EB F0                     JMP         L$70 
063C                          L$72:
063C    BB 1F 00                  MOV         BX,offset L$461 
063F    B9 00 00                  MOV         CX,Form_DATA2 
0642    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0645    8C D2                     MOV         DX,SS 
0647    9A 00 00 00 00            CALL        strstr_ 
064C    89 C7                     MOV         DI,AX 
064E    85 D2                     TEST        DX,DX 
0650    75 04                     JNE         L$73 
0652    85 C0                     TEST        AX,AX 
0654    74 0F                     JE          L$75 
0656                          L$73:
0656    8D 5D 02                  LEA         BX,0x2[DI] 
0659    89 D1                     MOV         CX,DX 
065B    9A 00 00 00 00            CALL        strcpy_ 
0660    EB DA                     JMP         L$72 
0662                          L$74:
0662    E9 01 02                  JMP         L$99 
0665                          L$75:
0665    BB 23 00                  MOV         BX,offset L$462 
0668    B9 00 00                  MOV         CX,Form_DATA2 
066B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
066E    8C D2                     MOV         DX,SS 
0670    9A 00 00 00 00            CALL        strstr_ 
0675    89 46 08                  MOV         word ptr 0x8[BP],AX 
0678    89 D7                     MOV         DI,DX 
067A    BB 28 00                  MOV         BX,offset L$463 
067D    B9 00 00                  MOV         CX,Form_DATA2 
0680    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0683    8C D2                     MOV         DX,SS 
0685    9A 00 00 00 00            CALL        strstr_ 
068A    89 C6                     MOV         SI,AX 
068C    89 46 60                  MOV         word ptr 0x60[BP],AX 
068F    85 D2                     TEST        DX,DX 
0691    75 04                     JNE         L$76 
0693    85 C0                     TEST        AX,AX 
0695    74 06                     JE          L$77 
0697                          L$76:
0697    83 C6 03                  ADD         SI,0x0003 
069A    89 76 60                  MOV         word ptr 0x60[BP],SI 
069D                          L$77:
069D    85 FF                     TEST        DI,DI 
069F    75 06                     JNE         L$78 
06A1    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
06A5    74 24                     JE          L$80 
06A7                          L$78:
06A7    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
06AA    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06AD    76 1C                     JBE         L$80 
06AF    89 7E FE                  MOV         word ptr -0x2[BP],DI 
06B2    89 C6                     MOV         SI,AX 
06B4    4E                        DEC         SI 
06B5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06B8                          L$79:
06B8    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06BC    76 0F                     JBE         L$81 
06BE    80 3C 2F                  CMP         byte ptr [SI],0x2f 
06C1    74 0A                     JE          L$81 
06C3    3B 76 60                  CMP         SI,word ptr 0x60[BP] 
06C6    76 05                     JBE         L$81 
06C8    4E                        DEC         SI 
06C9    EB ED                     JMP         L$79 
06CB                          L$80:
06CB    EB 6A                     JMP         L$85 
06CD                          L$81:
06CD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06D0    80 3C 2F                  CMP         byte ptr [SI],0x2f 
06D3    75 06                     JNE         L$82 
06D5    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06D9    77 33                     JA          L$84 
06DB                          L$82:
06DB    85 FF                     TEST        DI,DI 
06DD    75 06                     JNE         L$83 
06DF    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
06E3    74 52                     JE          L$85 
06E5                          L$83:
06E5    8B 5E 08                  MOV         BX,word ptr 0x8[BP] 
06E8    83 C3 03                  ADD         BX,0x0003 
06EB    89 F9                     MOV         CX,DI 
06ED    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
06F0    89 FA                     MOV         DX,DI 
06F2    9A 00 00 00 00            CALL        strcpy_ 
06F7    BB 31 00                  MOV         BX,offset L$465 
06FA    B9 00 00                  MOV         CX,Form_DATA2 
06FD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0700    8C D2                     MOV         DX,SS 
0702    9A 00 00 00 00            CALL        strstr_ 
0707    89 46 08                  MOV         word ptr 0x8[BP],AX 
070A    89 D7                     MOV         DI,DX 
070C    EB CD                     JMP         L$82 
070E                          L$84:
070E    8B 5E 08                  MOV         BX,word ptr 0x8[BP] 
0711    83 C3 03                  ADD         BX,0x0003 
0714    89 F9                     MOV         CX,DI 
0716    89 F0                     MOV         AX,SI 
0718    8C DA                     MOV         DX,DS 
071A    9A 00 00 00 00            CALL        strcpy_ 
071F    BB 2C 00                  MOV         BX,offset L$464 
0722    B9 00 00                  MOV         CX,Form_DATA2 
0725    89 F0                     MOV         AX,SI 
0727    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
072A    9A 00 00 00 00            CALL        strstr_ 
072F    89 46 08                  MOV         word ptr 0x8[BP],AX 
0732    89 D7                     MOV         DI,DX 
0734    E9 66 FF                  JMP         L$77 
0737                          L$85:
0737    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
073A    8C 56 3E                  MOV         word ptr 0x3e[BP],SS 
073D    16                        PUSH        SS 
073E    07                        POP         ES 
073F    EB 2C                     JMP         L$91 
0741                          L$86:
0741    46                        INC         SI 
0742    83 FE 04                  CMP         SI,0x0004 
0745    7D 4E                     JGE         L$92 
0747                          L$87:
0747    89 CF                     MOV         DI,CX 
0749    01 F7                     ADD         DI,SI 
074B    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
074E    84 C0                     TEST        AL,AL 
0750    74 1A                     JE          L$90 
0752    3C 41                     CMP         AL,0x41 
0754    72 0D                     JB          L$88 
0756    3C 5A                     CMP         AL,0x5a 
0758    77 09                     JA          L$88 
075A    30 E4                     XOR         AH,AH 
075C    89 C2                     MOV         DX,AX 
075E    83 C2 20                  ADD         DX,0x0020 
0761    EB 04                     JMP         L$89 
0763                          L$88:
0763    30 E4                     XOR         AH,AH 
0765    89 C2                     MOV         DX,AX 
0767                          L$89:
0767    3A 52 AE                  CMP         DL,byte ptr -0x52[BP+SI] 
076A    74 D5                     JE          L$86 
076C                          L$90:
076C    43                        INC         BX 
076D                          L$91:
076D    8E 5E 3E                  MOV         DS,word ptr 0x3e[BP] 
0770    80 3F 00                  CMP         byte ptr [BX],0x00 
0773    74 40                     JE          L$93 
0775    89 D9                     MOV         CX,BX 
0777    8C D8                     MOV         AX,DS 
0779    8C 5E 68                  MOV         word ptr 0x68[BP],DS 
077C    8D 7E AE                  LEA         DI,-0x52[BP] 
077F    16                        PUSH        SS 
0780    1F                        POP         DS 
0781    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0784    A5                        MOVSW       
0785    A5                        MOVSW       
0786    A4                        MOVSB       
0787    8E D8                     MOV         DS,AX 
0789    80 3F 26                  CMP         byte ptr [BX],0x26 
078C    75 DE                     JNE         L$90 
078E    31 F6                     XOR         SI,SI 
0790    8E 5E 68                  MOV         DS,word ptr 0x68[BP] 
0793    EB B2                     JMP         L$87 
0795                          L$92:
0795    8D 77 05                  LEA         SI,0x5[BX] 
0798    89 F0                     MOV         AX,SI 
079A    8B 56 3E                  MOV         DX,word ptr 0x3e[BP] 
079D    9A 00 00 00 00            CALL        strlen_ 
07A2    40                        INC         AX 
07A3    50                        PUSH        AX 
07A4    8D 47 01                  LEA         AX,0x1[BX] 
07A7    89 F3                     MOV         BX,SI 
07A9    8B 4E 3E                  MOV         CX,word ptr 0x3e[BP] 
07AC    89 CA                     MOV         DX,CX 
07AE    9A 00 00 00 00            CALL        memmove_ 
07B3    EB 82                     JMP         L$85 
07B5                          L$93:
07B5    BA 00 00                  MOV         DX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07B8    8C D0                     MOV         AX,SS 
07BA    89 D3                     MOV         BX,DX 
07BC    89 C1                     MOV         CX,AX 
07BE    8C D2                     MOV         DX,SS 
07C0    8D 86 96 FD               LEA         AX,-0x26a[BP] 
07C4    9A 00 00 00 00            CALL        strcpy_ 
07C9                          L$94:
07C9    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
07CE    BB 4F 00                  MOV         BX,offset L$471 
07D1    B9 00 00                  MOV         CX,Form_DATA2 
07D4    8C D2                     MOV         DX,SS 
07D6    8D 86 96 FD               LEA         AX,-0x26a[BP] 
07DA    9A 00 00 00 00            CALL        strstr_ 
07DF    89 C3                     MOV         BX,AX 
07E1    85 D2                     TEST        DX,DX 
07E3    75 04                     JNE         L$95 
07E5    85 C0                     TEST        AX,AX 
07E7    74 05                     JE          L$96 
07E9                          L$95:
07E9    8E DA                     MOV         DS,DX 
07EB    C6 07 00                  MOV         byte ptr [BX],0x00 
07EE                          L$96:
07EE    8C D2                     MOV         DX,SS 
07F0    8D 86 96 FD               LEA         AX,-0x26a[BP] 
07F4    9A 00 00 00 00            CALL        strlen_ 
07F9    8C D7                     MOV         DI,SS 
07FB    8D B6 96 FD               LEA         SI,-0x26a[BP] 
07FF    01 C6                     ADD         SI,AX 
0801    B8 00 02                  MOV         AX,0x0200 
0804    50                        PUSH        AX 
0805    8D 56 FC                  LEA         DX,-0x4[BP] 
0808    16                        PUSH        SS 
0809    52                        PUSH        DX 
080A    8C D1                     MOV         CX,SS 
080C    8D 9E 96 FD               LEA         BX,-0x26a[BP] 
0810    8B 86 94 FD               MOV         AX,word ptr -0x26c[BP] 
0814    8B 96 92 FD               MOV         DX,word ptr -0x26e[BP] 
0818    0E                        PUSH        CS 
0819    E8 00 00                  CALL        void far FormNode::BuildAddressParameterList( Node far *, char far *, int far &, int unsigned ) 
081C    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
081F    8B 5E 66                  MOV         BX,word ptr 0x66[BP] 
0822    80 7F 18 01               CMP         byte ptr 0x18[BX],0x01 
0826    75 3B                     JNE         L$98 
0828    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far FormNode::void far SubmitForm( Node far * )::.h::__onceonly[],0x01 
082E    75 24                     JNE         L$97 
0830    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far FormNode::void far SubmitForm( Node far * )::.h::__onceonly[],0x01 
0836    31 C0                     XOR         AX,AX 
0838    36 A3 00 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions,AX 
083C    36 A3 02 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0x2,AX 
0840    36 A3 04 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0x4,AX 
0844    36 A3 06 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0x6,AX 
0848    36 A3 08 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0x8,AX 
084C    36 A3 0A 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0xa,AX 
0850    36 A2 0C 00               MOV         byte ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0xc,AL 
0854                          L$97:
0854    8E DF                     MOV         DS,DI 
0856    80 3C 3F                  CMP         byte ptr [SI],0x3f 
0859    75 5A                     JNE         L$102 
085B    89 F8                     MOV         AX,DI 
085D    8D 54 01                  LEA         DX,0x1[SI] 
0860    E9 A5 06                  JMP         L$199 
0863                          L$98:
0863    E9 8A 0F                  JMP         L$326 
0866                          L$99:
0866    BB 36 00                  MOV         BX,offset L$466 
0869    B9 00 00                  MOV         CX,Form_DATA2 
086C    89 F0                     MOV         AX,SI 
086E    8B 56 38                  MOV         DX,word ptr 0x38[BP] 
0871    9A 00 00 00 00            CALL        strstr_ 
0876    3B 56 38                  CMP         DX,word ptr 0x38[BP] 
0879    75 63                     JNE         L$105 
087B    39 F0                     CMP         AX,SI 
087D    75 5F                     JNE         L$105 
087F    BB 39 00                  MOV         BX,offset L$467 
0882    B9 00 00                  MOV         CX,Form_DATA2 
0885    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0888    8C D2                     MOV         DX,SS 
088A    9A 00 00 00 00            CALL        strcpy_ 
088F    89 F3                     MOV         BX,SI 
0891    8B 4E 38                  MOV         CX,word ptr 0x38[BP] 
0894    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
0897    8C D2                     MOV         DX,SS 
0899    9A 00 00 00 00            CALL        strcpy_ 
089E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08A1    16                        PUSH        SS 
08A2    1F                        POP         DS 
08A3    EB 01                     JMP         L$101 
08A5                          L$100:
08A5    43                        INC         BX 
08A6                          L$101:
08A6    8A 07                     MOV         AL,byte ptr [BX] 
08A8    84 C0                     TEST        AL,AL 
08AA    74 0C                     JE          L$103 
08AC    3C 5C                     CMP         AL,0x5c 
08AE    75 F5                     JNE         L$100 
08B0    C6 07 2F                  MOV         byte ptr [BX],0x2f 
08B3    EB F0                     JMP         L$100 
08B5                          L$102:
08B5    E9 4A 06                  JMP         L$198 
08B8                          L$103:
08B8    BB 1F 00                  MOV         BX,offset L$461 
08BB    B9 00 00                  MOV         CX,Form_DATA2 
08BE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08C1    8C D2                     MOV         DX,SS 
08C3    9A 00 00 00 00            CALL        strstr_ 
08C8    89 C7                     MOV         DI,AX 
08CA    85 D2                     TEST        DX,DX 
08CC    75 04                     JNE         L$104 
08CE    85 C0                     TEST        AX,AX 
08D0    74 0F                     JE          L$106 
08D2                          L$104:
08D2    8D 5D 02                  LEA         BX,0x2[DI] 
08D5    89 D1                     MOV         CX,DX 
08D7    9A 00 00 00 00            CALL        strcpy_ 
08DC    EB DA                     JMP         L$103 
08DE                          L$105:
08DE    E9 56 01                  JMP         L$125 
08E1                          L$106:
08E1    BB 23 00                  MOV         BX,offset L$462 
08E4    B9 00 00                  MOV         CX,Form_DATA2 
08E7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08EA    8C D2                     MOV         DX,SS 
08EC    9A 00 00 00 00            CALL        strstr_ 
08F1    89 46 14                  MOV         word ptr 0x14[BP],AX 
08F4    89 D7                     MOV         DI,DX 
08F6    BB 28 00                  MOV         BX,offset L$463 
08F9    B9 00 00                  MOV         CX,Form_DATA2 
08FC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08FF    8C D2                     MOV         DX,SS 
0901    9A 00 00 00 00            CALL        strstr_ 
0906    89 C6                     MOV         SI,AX 
0908    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
090B    85 D2                     TEST        DX,DX 
090D    75 04                     JNE         L$107 
090F    85 C0                     TEST        AX,AX 
0911    74 06                     JE          L$108 
0913                          L$107:
0913    83 C6 03                  ADD         SI,0x0003 
0916    89 76 6A                  MOV         word ptr 0x6a[BP],SI 
0919                          L$108:
0919    85 FF                     TEST        DI,DI 
091B    75 06                     JNE         L$109 
091D    83 7E 14 00               CMP         word ptr 0x14[BP],0x0000 
0921    74 24                     JE          L$111 
0923                          L$109:
0923    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
0926    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0929    76 1C                     JBE         L$111 
092B    89 7E 40                  MOV         word ptr 0x40[BP],DI 
092E    89 C6                     MOV         SI,AX 
0930    4E                        DEC         SI 
0931    8E 5E 40                  MOV         DS,word ptr 0x40[BP] 
0934                          L$110:
0934    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0938    76 0F                     JBE         L$112 
093A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
093D    74 0A                     JE          L$112 
093F    3B 76 6A                  CMP         SI,word ptr 0x6a[BP] 
0942    76 05                     JBE         L$112 
0944    4E                        DEC         SI 
0945    EB ED                     JMP         L$110 
0947                          L$111:
0947    EB 6A                     JMP         L$116 
0949                          L$112:
0949    8E 5E 40                  MOV         DS,word ptr 0x40[BP] 
094C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
094F    75 06                     JNE         L$113 
0951    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0955    77 33                     JA          L$115 
0957                          L$113:
0957    85 FF                     TEST        DI,DI 
0959    75 06                     JNE         L$114 
095B    83 7E 14 00               CMP         word ptr 0x14[BP],0x0000 
095F    74 52                     JE          L$116 
0961                          L$114:
0961    8B 5E 14                  MOV         BX,word ptr 0x14[BP] 
0964    83 C3 03                  ADD         BX,0x0003 
0967    89 F9                     MOV         CX,DI 
0969    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
096C    89 FA                     MOV         DX,DI 
096E    9A 00 00 00 00            CALL        strcpy_ 
0973    BB 31 00                  MOV         BX,offset L$465 
0976    B9 00 00                  MOV         CX,Form_DATA2 
0979    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
097C    8C D2                     MOV         DX,SS 
097E    9A 00 00 00 00            CALL        strstr_ 
0983    89 46 14                  MOV         word ptr 0x14[BP],AX 
0986    89 D7                     MOV         DI,DX 
0988    EB CD                     JMP         L$113 
098A                          L$115:
098A    8B 5E 14                  MOV         BX,word ptr 0x14[BP] 
098D    83 C3 03                  ADD         BX,0x0003 
0990    89 F9                     MOV         CX,DI 
0992    89 F0                     MOV         AX,SI 
0994    8C DA                     MOV         DX,DS 
0996    9A 00 00 00 00            CALL        strcpy_ 
099B    BB 2C 00                  MOV         BX,offset L$464 
099E    B9 00 00                  MOV         CX,Form_DATA2 
09A1    89 F0                     MOV         AX,SI 
09A3    8B 56 40                  MOV         DX,word ptr 0x40[BP] 
09A6    9A 00 00 00 00            CALL        strstr_ 
09AB    89 46 14                  MOV         word ptr 0x14[BP],AX 
09AE    89 D7                     MOV         DI,DX 
09B0    E9 66 FF                  JMP         L$108 
09B3                          L$116:
09B3    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
09B6    8C 56 2C                  MOV         word ptr 0x2c[BP],SS 
09B9    16                        PUSH        SS 
09BA    07                        POP         ES 
09BB    EB 2E                     JMP         L$122 
09BD                          L$117:
09BD    46                        INC         SI 
09BE    83 FE 04                  CMP         SI,0x0004 
09C1    7D 53                     JGE         L$124 
09C3                          L$118:
09C3    89 CF                     MOV         DI,CX 
09C5    01 F7                     ADD         DI,SI 
09C7    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
09CA    84 C0                     TEST        AL,AL 
09CC    74 1C                     JE          L$121 
09CE    88 C2                     MOV         DL,AL 
09D0    3C 41                     CMP         AL,0x41 
09D2    72 0D                     JB          L$119 
09D4    3C 5A                     CMP         AL,0x5a 
09D6    77 09                     JA          L$119 
09D8    30 F6                     XOR         DH,DH 
09DA    89 D0                     MOV         AX,DX 
09DC    05 20 00                  ADD         AX,0x0020 
09DF    EB 04                     JMP         L$120 
09E1                          L$119:
09E1    30 F6                     XOR         DH,DH 
09E3    89 D0                     MOV         AX,DX 
09E5                          L$120:
09E5    3A 42 C6                  CMP         AL,byte ptr -0x3a[BP+SI] 
09E8    74 D3                     JE          L$117 
09EA                          L$121:
09EA    43                        INC         BX 
09EB                          L$122:
09EB    8E 5E 2C                  MOV         DS,word ptr 0x2c[BP] 
09EE    80 3F 00                  CMP         byte ptr [BX],0x00 
09F1    75 03                     JNE         L$123 
09F3    E9 BF FD                  JMP         L$93 
09F6                          L$123:
09F6    89 D9                     MOV         CX,BX 
09F8    8C D8                     MOV         AX,DS 
09FA    8C 5E 7E                  MOV         word ptr 0x7e[BP],DS 
09FD    8D 7E C6                  LEA         DI,-0x3a[BP] 
0A00    16                        PUSH        SS 
0A01    1F                        POP         DS 
0A02    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0A05    A5                        MOVSW       
0A06    A5                        MOVSW       
0A07    A4                        MOVSB       
0A08    8E D8                     MOV         DS,AX 
0A0A    80 3F 26                  CMP         byte ptr [BX],0x26 
0A0D    75 DB                     JNE         L$121 
0A0F    31 F6                     XOR         SI,SI 
0A11    8E 5E 7E                  MOV         DS,word ptr 0x7e[BP] 
0A14    EB AD                     JMP         L$118 
0A16                          L$124:
0A16    8D 77 05                  LEA         SI,0x5[BX] 
0A19    89 F0                     MOV         AX,SI 
0A1B    8B 56 2C                  MOV         DX,word ptr 0x2c[BP] 
0A1E    9A 00 00 00 00            CALL        strlen_ 
0A23    40                        INC         AX 
0A24    50                        PUSH        AX 
0A25    8D 47 01                  LEA         AX,0x1[BX] 
0A28    89 F3                     MOV         BX,SI 
0A2A    8B 4E 2C                  MOV         CX,word ptr 0x2c[BP] 
0A2D    89 CA                     MOV         DX,CX 
0A2F    9A 00 00 00 00            CALL        memmove_ 
0A34    E9 7C FF                  JMP         L$116 
0A37                          L$125:
0A37    8E 5E 38                  MOV         DS,word ptr 0x38[BP] 
0A3A    80 3C 23                  CMP         byte ptr [SI],0x23 
0A3D    75 5B                     JNE         L$130 
0A3F    8B 5E 1E                  MOV         BX,word ptr 0x1e[BP] 
0A42    89 F9                     MOV         CX,DI 
0A44    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A47    8C D2                     MOV         DX,SS 
0A49    9A 00 00 00 00            CALL        strcpy_ 
0A4E    BB 23 00                  MOV         BX,0x0023 
0A51    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A54    8C D2                     MOV         DX,SS 
0A56    9A 00 00 00 00            CALL        strchr_ 
0A5B    89 C3                     MOV         BX,AX 
0A5D    85 D2                     TEST        DX,DX 
0A5F    75 04                     JNE         L$126 
0A61    85 C0                     TEST        AX,AX 
0A63    74 05                     JE          L$127 
0A65                          L$126:
0A65    8E DA                     MOV         DS,DX 
0A67    C6 07 00                  MOV         byte ptr [BX],0x00 
0A6A                          L$127:
0A6A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A6D    8C D2                     MOV         DX,SS 
0A6F    9A 00 00 00 00            CALL        strlen_ 
0A74    8C D2                     MOV         DX,SS 
0A76    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A79    89 F3                     MOV         BX,SI 
0A7B    8B 4E 38                  MOV         CX,word ptr 0x38[BP] 
0A7E    9A 00 00 00 00            CALL        strcpy_ 
0A83    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A86    16                        PUSH        SS 
0A87    1F                        POP         DS 
0A88    EB 01                     JMP         L$129 
0A8A                          L$128:
0A8A    43                        INC         BX 
0A8B                          L$129:
0A8B    8A 07                     MOV         AL,byte ptr [BX] 
0A8D    84 C0                     TEST        AL,AL 
0A8F    74 0C                     JE          L$131 
0A91    3C 5C                     CMP         AL,0x5c 
0A93    75 F5                     JNE         L$128 
0A95    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0A98    EB F0                     JMP         L$128 
0A9A                          L$130:
0A9A    E9 7A 01                  JMP         L$152 
0A9D                          L$131:
0A9D    BB 1F 00                  MOV         BX,offset L$461 
0AA0    B9 00 00                  MOV         CX,Form_DATA2 
0AA3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AA6    8C D2                     MOV         DX,SS 
0AA8    9A 00 00 00 00            CALL        strstr_ 
0AAD    89 C7                     MOV         DI,AX 
0AAF    85 D2                     TEST        DX,DX 
0AB1    75 04                     JNE         L$132 
0AB3    85 C0                     TEST        AX,AX 
0AB5    74 0C                     JE          L$133 
0AB7                          L$132:
0AB7    8D 5D 02                  LEA         BX,0x2[DI] 
0ABA    89 D1                     MOV         CX,DX 
0ABC    9A 00 00 00 00            CALL        strcpy_ 
0AC1    EB DA                     JMP         L$131 
0AC3                          L$133:
0AC3    BB 23 00                  MOV         BX,offset L$462 
0AC6    B9 00 00                  MOV         CX,Form_DATA2 
0AC9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0ACC    8C D2                     MOV         DX,SS 
0ACE    9A 00 00 00 00            CALL        strstr_ 
0AD3    89 46 E0                  MOV         word ptr -0x20[BP],AX 
0AD6    89 D7                     MOV         DI,DX 
0AD8    BB 28 00                  MOV         BX,offset L$463 
0ADB    B9 00 00                  MOV         CX,Form_DATA2 
0ADE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AE1    8C D2                     MOV         DX,SS 
0AE3    9A 00 00 00 00            CALL        strstr_ 
0AE8    89 C3                     MOV         BX,AX 
0AEA    89 46 74                  MOV         word ptr 0x74[BP],AX 
0AED    85 D2                     TEST        DX,DX 
0AEF    75 04                     JNE         L$134 
0AF1    85 C0                     TEST        AX,AX 
0AF3    74 06                     JE          L$135 
0AF5                          L$134:
0AF5    83 C3 03                  ADD         BX,0x0003 
0AF8    89 5E 74                  MOV         word ptr 0x74[BP],BX 
0AFB                          L$135:
0AFB    85 FF                     TEST        DI,DI 
0AFD    75 06                     JNE         L$136 
0AFF    83 7E E0 00               CMP         word ptr -0x20[BP],0x0000 
0B03    74 24                     JE          L$138 
0B05                          L$136:
0B05    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
0B08    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B0B    76 1C                     JBE         L$138 
0B0D    89 7E EC                  MOV         word ptr -0x14[BP],DI 
0B10    89 C6                     MOV         SI,AX 
0B12    4E                        DEC         SI 
0B13    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0B16                          L$137:
0B16    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B1A    76 0F                     JBE         L$139 
0B1C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0B1F    74 0A                     JE          L$139 
0B21    3B 76 74                  CMP         SI,word ptr 0x74[BP] 
0B24    76 05                     JBE         L$139 
0B26    4E                        DEC         SI 
0B27    EB ED                     JMP         L$137 
0B29                          L$138:
0B29    EB 6A                     JMP         L$143 
0B2B                          L$139:
0B2B    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0B2E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0B31    75 06                     JNE         L$140 
0B33    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B37    77 33                     JA          L$142 
0B39                          L$140:
0B39    85 FF                     TEST        DI,DI 
0B3B    75 06                     JNE         L$141 
0B3D    83 7E E0 00               CMP         word ptr -0x20[BP],0x0000 
0B41    74 52                     JE          L$143 
0B43                          L$141:
0B43    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
0B46    83 C3 03                  ADD         BX,0x0003 
0B49    89 F9                     MOV         CX,DI 
0B4B    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
0B4E    89 FA                     MOV         DX,DI 
0B50    9A 00 00 00 00            CALL        strcpy_ 
0B55    BB 31 00                  MOV         BX,offset L$465 
0B58    B9 00 00                  MOV         CX,Form_DATA2 
0B5B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B5E    8C D2                     MOV         DX,SS 
0B60    9A 00 00 00 00            CALL        strstr_ 
0B65    89 46 E0                  MOV         word ptr -0x20[BP],AX 
0B68    89 D7                     MOV         DI,DX 
0B6A    EB CD                     JMP         L$140 
0B6C                          L$142:
0B6C    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
0B6F    83 C3 03                  ADD         BX,0x0003 
0B72    89 F9                     MOV         CX,DI 
0B74    89 F0                     MOV         AX,SI 
0B76    8C DA                     MOV         DX,DS 
0B78    9A 00 00 00 00            CALL        strcpy_ 
0B7D    BB 2C 00                  MOV         BX,offset L$464 
0B80    B9 00 00                  MOV         CX,Form_DATA2 
0B83    89 F0                     MOV         AX,SI 
0B85    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0B88    9A 00 00 00 00            CALL        strstr_ 
0B8D    89 46 E0                  MOV         word ptr -0x20[BP],AX 
0B90    89 D7                     MOV         DI,DX 
0B92    E9 66 FF                  JMP         L$135 
0B95                          L$143:
0B95    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B98    8C 56 42                  MOV         word ptr 0x42[BP],SS 
0B9B    16                        PUSH        SS 
0B9C    07                        POP         ES 
0B9D    EB 2C                     JMP         L$149 
0B9F                          L$144:
0B9F    46                        INC         SI 
0BA0    83 FE 04                  CMP         SI,0x0004 
0BA3    7D 51                     JGE         L$151 
0BA5                          L$145:
0BA5    89 CF                     MOV         DI,CX 
0BA7    01 F7                     ADD         DI,SI 
0BA9    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0BAC    84 C0                     TEST        AL,AL 
0BAE    74 1A                     JE          L$148 
0BB0    3C 41                     CMP         AL,0x41 
0BB2    72 0D                     JB          L$146 
0BB4    3C 5A                     CMP         AL,0x5a 
0BB6    77 09                     JA          L$146 
0BB8    30 E4                     XOR         AH,AH 
0BBA    89 C2                     MOV         DX,AX 
0BBC    83 C2 20                  ADD         DX,0x0020 
0BBF    EB 04                     JMP         L$147 
0BC1                          L$146:
0BC1    30 E4                     XOR         AH,AH 
0BC3    89 C2                     MOV         DX,AX 
0BC5                          L$147:
0BC5    3A 52 A2                  CMP         DL,byte ptr -0x5e[BP+SI] 
0BC8    74 D5                     JE          L$144 
0BCA                          L$148:
0BCA    43                        INC         BX 
0BCB                          L$149:
0BCB    8E 5E 42                  MOV         DS,word ptr 0x42[BP] 
0BCE    80 3F 00                  CMP         byte ptr [BX],0x00 
0BD1    75 03                     JNE         L$150 
0BD3    E9 DF FB                  JMP         L$93 
0BD6                          L$150:
0BD6    89 D9                     MOV         CX,BX 
0BD8    8C D8                     MOV         AX,DS 
0BDA    8C 5E 6E                  MOV         word ptr 0x6e[BP],DS 
0BDD    8D 7E A2                  LEA         DI,-0x5e[BP] 
0BE0    16                        PUSH        SS 
0BE1    1F                        POP         DS 
0BE2    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0BE5    A5                        MOVSW       
0BE6    A5                        MOVSW       
0BE7    A4                        MOVSB       
0BE8    8E D8                     MOV         DS,AX 
0BEA    80 3F 26                  CMP         byte ptr [BX],0x26 
0BED    75 DB                     JNE         L$148 
0BEF    31 F6                     XOR         SI,SI 
0BF1    8E 5E 6E                  MOV         DS,word ptr 0x6e[BP] 
0BF4    EB AF                     JMP         L$145 
0BF6                          L$151:
0BF6    8D 77 05                  LEA         SI,0x5[BX] 
0BF9    89 F0                     MOV         AX,SI 
0BFB    8B 56 42                  MOV         DX,word ptr 0x42[BP] 
0BFE    9A 00 00 00 00            CALL        strlen_ 
0C03    40                        INC         AX 
0C04    50                        PUSH        AX 
0C05    8D 47 01                  LEA         AX,0x1[BX] 
0C08    89 F3                     MOV         BX,SI 
0C0A    8B 4E 42                  MOV         CX,word ptr 0x42[BP] 
0C0D    89 CA                     MOV         DX,CX 
0C0F    9A 00 00 00 00            CALL        memmove_ 
0C14    E9 7E FF                  JMP         L$143 
0C17                          L$152:
0C17    BB 3F 00                  MOV         BX,0x003f 
0C1A    8B 46 1E                  MOV         AX,word ptr 0x1e[BP] 
0C1D    89 FA                     MOV         DX,DI 
0C1F    9A 00 00 00 00            CALL        strchr_ 
0C24    89 C1                     MOV         CX,AX 
0C26    85 D2                     TEST        DX,DX 
0C28    75 04                     JNE         L$153 
0C2A    85 C0                     TEST        AX,AX 
0C2C    74 3C                     JE          L$157 
0C2E                          L$153:
0C2E    BB 2F 00                  MOV         BX,0x002f 
0C31    8B 46 1E                  MOV         AX,word ptr 0x1e[BP] 
0C34    89 FA                     MOV         DX,DI 
0C36    9A 00 00 00 00            CALL        strchr_ 
0C3B                          L$154:
0C3B    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0C3E    89 56 3A                  MOV         word ptr 0x3a[BP],DX 
0C41    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
0C45    75 06                     JNE         L$155 
0C47    83 7E EA 00               CMP         word ptr -0x16[BP],0x0000 
0C4B    74 3D                     JE          L$159 
0C4D                          L$155:
0C4D    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0C50    40                        INC         AX 
0C51    BB 2F 00                  MOV         BX,0x002f 
0C54    8B 56 3A                  MOV         DX,word ptr 0x3a[BP] 
0C57    9A 00 00 00 00            CALL        strchr_ 
0C5C    85 D2                     TEST        DX,DX 
0C5E    75 04                     JNE         L$156 
0C60    85 C0                     TEST        AX,AX 
0C62    74 5C                     JE          L$162 
0C64                          L$156:
0C64    39 C8                     CMP         AX,CX 
0C66    73 58                     JAE         L$162 
0C68    EB D1                     JMP         L$154 
0C6A                          L$157:
0C6A    BB 3F 00                  MOV         BX,offset L$468 
0C6D    B9 00 00                  MOV         CX,Form_DATA2 
0C70    8B 46 1E                  MOV         AX,word ptr 0x1e[BP] 
0C73    89 FA                     MOV         DX,DI 
0C75    9A 00 00 00 00            CALL        strstr_ 
0C7A    85 D2                     TEST        DX,DX 
0C7C    75 04                     JNE         L$158 
0C7E    85 C0                     TEST        AX,AX 
0C80    74 0A                     JE          L$160 
0C82                          L$158:
0C82    05 03 00                  ADD         AX,0x0003 
0C85    BB 2F 00                  MOV         BX,0x002f 
0C88    EB 0A                     JMP         L$161 
0C8A                          L$159:
0C8A    EB 34                     JMP         L$162 
0C8C                          L$160:
0C8C    BB 2F 00                  MOV         BX,0x002f 
0C8F    8B 46 1E                  MOV         AX,word ptr 0x1e[BP] 
0C92    89 FA                     MOV         DX,DI 
0C94                          L$161:
0C94    9A 00 00 00 00            CALL        strrchr_ 
0C99    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0C9C    89 56 3A                  MOV         word ptr 0x3a[BP],DX 
0C9F    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
0CA3    75 1B                     JNE         L$162 
0CA5    83 7E EA 00               CMP         word ptr -0x16[BP],0x0000 
0CA9    75 15                     JNE         L$162 
0CAB    8B 46 1E                  MOV         AX,word ptr 0x1e[BP] 
0CAE    89 FA                     MOV         DX,DI 
0CB0    9A 00 00 00 00            CALL        strlen_ 
0CB5    89 7E 3A                  MOV         word ptr 0x3a[BP],DI 
0CB8    8B 56 1E                  MOV         DX,word ptr 0x1e[BP] 
0CBB    01 C2                     ADD         DX,AX 
0CBD    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0CC0                          L$162:
0CC0    8E 5E 38                  MOV         DS,word ptr 0x38[BP] 
0CC3    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CC6    75 3C                     JNE         L$167 
0CC8    8E 5E 38                  MOV         DS,word ptr 0x38[BP] 
0CCB                          L$163:
0CCB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CCE    75 03                     JNE         L$164 
0CD0    46                        INC         SI 
0CD1    EB F8                     JMP         L$163 
0CD3                          L$164:
0CD3    BB 43 00                  MOV         BX,offset L$469 
0CD6    B9 00 00                  MOV         CX,Form_DATA2 
0CD9    8B 46 1E                  MOV         AX,word ptr 0x1e[BP] 
0CDC    89 FA                     MOV         DX,DI 
0CDE    9A 00 00 00 00            CALL        strstr_ 
0CE3    85 D2                     TEST        DX,DX 
0CE5    75 04                     JNE         L$165 
0CE7    85 C0                     TEST        AX,AX 
0CE9    74 19                     JE          L$167 
0CEB                          L$165:
0CEB    05 03 00                  ADD         AX,0x0003 
0CEE    BB 2F 00                  MOV         BX,0x002f 
0CF1    9A 00 00 00 00            CALL        strchr_ 
0CF6    85 D2                     TEST        DX,DX 
0CF8    75 04                     JNE         L$166 
0CFA    85 C0                     TEST        AX,AX 
0CFC    74 06                     JE          L$167 
0CFE                          L$166:
0CFE    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0D01    89 56 3A                  MOV         word ptr 0x3a[BP],DX 
0D04                          L$167:
0D04    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
0D08    75 06                     JNE         L$168 
0D0A    83 7E EA 00               CMP         word ptr -0x16[BP],0x0000 
0D0E    74 42                     JE          L$173 
0D10                          L$168:
0D10    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D13    16                        PUSH        SS 
0D14    1F                        POP         DS 
0D15    8B 56 1E                  MOV         DX,word ptr 0x1e[BP] 
0D18    89 F9                     MOV         CX,DI 
0D1A    8E C1                     MOV         ES,CX 
0D1C    EB 0B                     JMP         L$170 
0D1E                          L$169:
0D1E    89 D7                     MOV         DI,DX 
0D20    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
0D23    88 07                     MOV         byte ptr [BX],AL 
0D25    8B 5E 56                  MOV         BX,word ptr 0x56[BP] 
0D28    42                        INC         DX 
0D29                          L$170:
0D29    8D 47 01                  LEA         AX,0x1[BX] 
0D2C    89 46 56                  MOV         word ptr 0x56[BP],AX 
0D2F    3B 4E 3A                  CMP         CX,word ptr 0x3a[BP] 
0D32    75 EA                     JNE         L$169 
0D34    3B 56 EA                  CMP         DX,word ptr -0x16[BP] 
0D37    75 E5                     JNE         L$169 
0D39    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D3C    8E 46 38                  MOV         ES,word ptr 0x38[BP] 
0D3F    89 C3                     MOV         BX,AX 
0D41    EB 04                     JMP         L$172 
0D43                          L$171:
0D43    88 07                     MOV         byte ptr [BX],AL 
0D45    43                        INC         BX 
0D46    46                        INC         SI 
0D47                          L$172:
0D47    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0D4A    84 C0                     TEST        AL,AL 
0D4C    75 F5                     JNE         L$171 
0D4E    88 07                     MOV         byte ptr [BX],AL 
0D50    EB 1F                     JMP         L$174 
0D52                          L$173:
0D52    BB 47 00                  MOV         BX,offset L$470 
0D55    B9 00 00                  MOV         CX,Form_DATA2 
0D58    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D5B    8C D2                     MOV         DX,SS 
0D5D    9A 00 00 00 00            CALL        strcpy_ 
0D62    89 F3                     MOV         BX,SI 
0D64    8B 4E 38                  MOV         CX,word ptr 0x38[BP] 
0D67    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
0D6A    8C D2                     MOV         DX,SS 
0D6C    9A 00 00 00 00            CALL        strcpy_ 
0D71                          L$174:
0D71    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D74    16                        PUSH        SS 
0D75    1F                        POP         DS 
0D76    EB 01                     JMP         L$176 
0D78                          L$175:
0D78    43                        INC         BX 
0D79                          L$176:
0D79    8A 07                     MOV         AL,byte ptr [BX] 
0D7B    84 C0                     TEST        AL,AL 
0D7D    74 09                     JE          L$177 
0D7F    3C 5C                     CMP         AL,0x5c 
0D81    75 F5                     JNE         L$175 
0D83    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D86    EB F0                     JMP         L$175 
0D88                          L$177:
0D88    BB 1F 00                  MOV         BX,offset L$461 
0D8B    B9 00 00                  MOV         CX,Form_DATA2 
0D8E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D91    8C D2                     MOV         DX,SS 
0D93    9A 00 00 00 00            CALL        strstr_ 
0D98    89 C7                     MOV         DI,AX 
0D9A    85 D2                     TEST        DX,DX 
0D9C    75 04                     JNE         L$178 
0D9E    85 C0                     TEST        AX,AX 
0DA0    74 0C                     JE          L$179 
0DA2                          L$178:
0DA2    8D 5D 02                  LEA         BX,0x2[DI] 
0DA5    89 D1                     MOV         CX,DX 
0DA7    9A 00 00 00 00            CALL        strcpy_ 
0DAC    EB DA                     JMP         L$177 
0DAE                          L$179:
0DAE    BB 23 00                  MOV         BX,offset L$462 
0DB1    B9 00 00                  MOV         CX,Form_DATA2 
0DB4    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DB7    8C D2                     MOV         DX,SS 
0DB9    9A 00 00 00 00            CALL        strstr_ 
0DBE    89 46 44                  MOV         word ptr 0x44[BP],AX 
0DC1    89 D7                     MOV         DI,DX 
0DC3    BB 28 00                  MOV         BX,offset L$463 
0DC6    B9 00 00                  MOV         CX,Form_DATA2 
0DC9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DCC    8C D2                     MOV         DX,SS 
0DCE    9A 00 00 00 00            CALL        strstr_ 
0DD3    89 C3                     MOV         BX,AX 
0DD5    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
0DD8    85 D2                     TEST        DX,DX 
0DDA    75 04                     JNE         L$180 
0DDC    85 C0                     TEST        AX,AX 
0DDE    74 06                     JE          L$181 
0DE0                          L$180:
0DE0    83 C3 03                  ADD         BX,0x0003 
0DE3    89 5E 5A                  MOV         word ptr 0x5a[BP],BX 
0DE6                          L$181:
0DE6    85 FF                     TEST        DI,DI 
0DE8    75 06                     JNE         L$182 
0DEA    83 7E 44 00               CMP         word ptr 0x44[BP],0x0000 
0DEE    74 24                     JE          L$184 
0DF0                          L$182:
0DF0    8B 46 44                  MOV         AX,word ptr 0x44[BP] 
0DF3    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DF6    76 1C                     JBE         L$184 
0DF8    89 7E E4                  MOV         word ptr -0x1c[BP],DI 
0DFB    89 C6                     MOV         SI,AX 
0DFD    4E                        DEC         SI 
0DFE    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0E01                          L$183:
0E01    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E05    76 0F                     JBE         L$185 
0E07    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0E0A    74 0A                     JE          L$185 
0E0C    3B 76 5A                  CMP         SI,word ptr 0x5a[BP] 
0E0F    76 05                     JBE         L$185 
0E11    4E                        DEC         SI 
0E12    EB ED                     JMP         L$183 
0E14                          L$184:
0E14    EB 6A                     JMP         L$189 
0E16                          L$185:
0E16    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0E19    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0E1C    75 06                     JNE         L$186 
0E1E    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E22    77 33                     JA          L$188 
0E24                          L$186:
0E24    85 FF                     TEST        DI,DI 
0E26    75 06                     JNE         L$187 
0E28    83 7E 44 00               CMP         word ptr 0x44[BP],0x0000 
0E2C    74 52                     JE          L$189 
0E2E                          L$187:
0E2E    8B 5E 44                  MOV         BX,word ptr 0x44[BP] 
0E31    83 C3 03                  ADD         BX,0x0003 
0E34    89 F9                     MOV         CX,DI 
0E36    8B 46 44                  MOV         AX,word ptr 0x44[BP] 
0E39    89 FA                     MOV         DX,DI 
0E3B    9A 00 00 00 00            CALL        strcpy_ 
0E40    BB 31 00                  MOV         BX,offset L$465 
0E43    B9 00 00                  MOV         CX,Form_DATA2 
0E46    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E49    8C D2                     MOV         DX,SS 
0E4B    9A 00 00 00 00            CALL        strstr_ 
0E50    89 46 44                  MOV         word ptr 0x44[BP],AX 
0E53    89 D7                     MOV         DI,DX 
0E55    EB CD                     JMP         L$186 
0E57                          L$188:
0E57    8B 5E 44                  MOV         BX,word ptr 0x44[BP] 
0E5A    83 C3 03                  ADD         BX,0x0003 
0E5D    89 F9                     MOV         CX,DI 
0E5F    89 F0                     MOV         AX,SI 
0E61    8C DA                     MOV         DX,DS 
0E63    9A 00 00 00 00            CALL        strcpy_ 
0E68    BB 2C 00                  MOV         BX,offset L$464 
0E6B    B9 00 00                  MOV         CX,Form_DATA2 
0E6E    89 F0                     MOV         AX,SI 
0E70    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0E73    9A 00 00 00 00            CALL        strstr_ 
0E78    89 46 44                  MOV         word ptr 0x44[BP],AX 
0E7B    89 D7                     MOV         DI,DX 
0E7D    E9 66 FF                  JMP         L$181 
0E80                          L$189:
0E80    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E83    8C 56 16                  MOV         word ptr 0x16[BP],SS 
0E86    16                        PUSH        SS 
0E87    07                        POP         ES 
0E88    EB 2C                     JMP         L$195 
0E8A                          L$190:
0E8A    46                        INC         SI 
0E8B    83 FE 04                  CMP         SI,0x0004 
0E8E    7D 51                     JGE         L$197 
0E90                          L$191:
0E90    89 CF                     MOV         DI,CX 
0E92    01 F7                     ADD         DI,SI 
0E94    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0E97    84 C0                     TEST        AL,AL 
0E99    74 1A                     JE          L$194 
0E9B    3C 41                     CMP         AL,0x41 
0E9D    72 0D                     JB          L$192 
0E9F    3C 5A                     CMP         AL,0x5a 
0EA1    77 09                     JA          L$192 
0EA3    30 E4                     XOR         AH,AH 
0EA5    89 C2                     MOV         DX,AX 
0EA7    83 C2 20                  ADD         DX,0x0020 
0EAA    EB 04                     JMP         L$193 
0EAC                          L$192:
0EAC    30 E4                     XOR         AH,AH 
0EAE    89 C2                     MOV         DX,AX 
0EB0                          L$193:
0EB0    3A 52 BA                  CMP         DL,byte ptr -0x46[BP+SI] 
0EB3    74 D5                     JE          L$190 
0EB5                          L$194:
0EB5    43                        INC         BX 
0EB6                          L$195:
0EB6    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
0EB9    80 3F 00                  CMP         byte ptr [BX],0x00 
0EBC    75 03                     JNE         L$196 
0EBE    E9 F4 F8                  JMP         L$93 
0EC1                          L$196:
0EC1    89 D9                     MOV         CX,BX 
0EC3    8C D8                     MOV         AX,DS 
0EC5    8C 5E 62                  MOV         word ptr 0x62[BP],DS 
0EC8    8D 7E BA                  LEA         DI,-0x46[BP] 
0ECB    16                        PUSH        SS 
0ECC    1F                        POP         DS 
0ECD    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0ED0    A5                        MOVSW       
0ED1    A5                        MOVSW       
0ED2    A4                        MOVSB       
0ED3    8E D8                     MOV         DS,AX 
0ED5    80 3F 26                  CMP         byte ptr [BX],0x26 
0ED8    75 DB                     JNE         L$194 
0EDA    31 F6                     XOR         SI,SI 
0EDC    8E 5E 62                  MOV         DS,word ptr 0x62[BP] 
0EDF    EB AF                     JMP         L$191 
0EE1                          L$197:
0EE1    8D 77 05                  LEA         SI,0x5[BX] 
0EE4    89 F0                     MOV         AX,SI 
0EE6    8B 56 16                  MOV         DX,word ptr 0x16[BP] 
0EE9    9A 00 00 00 00            CALL        strlen_ 
0EEE    40                        INC         AX 
0EEF    50                        PUSH        AX 
0EF0    8D 47 01                  LEA         AX,0x1[BX] 
0EF3    89 F3                     MOV         BX,SI 
0EF5    8B 4E 16                  MOV         CX,word ptr 0x16[BP] 
0EF8    89 CA                     MOV         DX,CX 
0EFA    9A 00 00 00 00            CALL        memmove_ 
0EFF    E9 7E FF                  JMP         L$189 
0F02                          L$198:
0F02    BA 51 00                  MOV         DX,offset L$472 
0F05    B8 00 00                  MOV         AX,Form_DATA2 
0F08                          L$199:
0F08    89 D3                     MOV         BX,DX 
0F0A    89 C1                     MOV         CX,AX 
0F0C    B8 00 00                  MOV         AX,offset char far FormNode::void far SubmitForm( Node far * )::.h::postContentData[] 
0F0F    8C D2                     MOV         DX,SS 
0F11    9A 00 00 00 00            CALL        strcpy_ 
0F16    36 C7 06 04 00 00 00      MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0x4,offset char far FormNode::void far SubmitForm( Node far * )::.h::postContentData[] 
0F1D    36 8C 16 06 00            MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0x6,SS 
0F22    30 C0                     XOR         AL,AL 
0F24    36 A2 0C 00               MOV         byte ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0xc,AL 
0F28    30 E4                     XOR         AH,AH 
0F2A    36 A3 08 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0x8,AX 
0F2E    36 A3 0A 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0xa,AX 
0F32    36 C7 06 00 00 52 00      MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions,offset L$473 
0F39    36 C7 06 02 00 00 00      MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions+0x2,Form_DATA2 
0F40    8E DF                     MOV         DS,DI 
0F42    88 04                     MOV         byte ptr [SI],AL 
0F44    16                        PUSH        SS 
0F45    B8 00 00                  MOV         AX,offset HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions 
0F48    50                        PUSH        AX 
0F49    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
0F4C    05 42 00                  ADD         AX,0x0042 
0F4F    89 46 06                  MOV         word ptr 0x6[BP],AX 
0F52    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0F55    89 46 46                  MOV         word ptr 0x46[BP],AX 
0F58    8D B6 96 FD               LEA         SI,-0x26a[BP] 
0F5C    8C 56 1A                  MOV         word ptr 0x1a[BP],SS 
0F5F    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0F65    75 0C                     JNE         L$200 
0F67    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0F6D    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
0F73                          L$200:
0F73    BB 1B 00                  MOV         BX,offset L$460 
0F76    B9 00 00                  MOV         CX,Form_DATA2 
0F79    89 F0                     MOV         AX,SI 
0F7B    8B 56 1A                  MOV         DX,word ptr 0x1a[BP] 
0F7E    9A 00 00 00 00            CALL        strstr_ 
0F83    89 C1                     MOV         CX,AX 
0F85    85 D2                     TEST        DX,DX 
0F87    75 04                     JNE         L$201 
0F89    85 C0                     TEST        AX,AX 
0F8B    74 65                     JE          L$208 
0F8D                          L$201:
0F8D    BB 3F 00                  MOV         BX,0x003f 
0F90    89 F0                     MOV         AX,SI 
0F92    8B 56 1A                  MOV         DX,word ptr 0x1a[BP] 
0F95    9A 00 00 00 00            CALL        strchr_ 
0F9A    85 D2                     TEST        DX,DX 
0F9C    75 04                     JNE         L$202 
0F9E    85 C0                     TEST        AX,AX 
0FA0    74 04                     JE          L$203 
0FA2                          L$202:
0FA2    39 C1                     CMP         CX,AX 
0FA4    73 4C                     JAE         L$208 
0FA6                          L$203:
0FA6    89 F3                     MOV         BX,SI 
0FA8    8B 4E 1A                  MOV         CX,word ptr 0x1a[BP] 
0FAB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FAE    8C D2                     MOV         DX,SS 
0FB0    9A 00 00 00 00            CALL        strcpy_ 
0FB5    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FB8    16                        PUSH        SS 
0FB9    1F                        POP         DS 
0FBA    EB 01                     JMP         L$205 
0FBC                          L$204:
0FBC    43                        INC         BX 
0FBD                          L$205:
0FBD    8A 07                     MOV         AL,byte ptr [BX] 
0FBF    84 C0                     TEST        AL,AL 
0FC1    74 09                     JE          L$206 
0FC3    3C 5C                     CMP         AL,0x5c 
0FC5    75 F5                     JNE         L$204 
0FC7    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0FCA    EB F0                     JMP         L$204 
0FCC                          L$206:
0FCC    BB 1F 00                  MOV         BX,offset L$461 
0FCF    B9 00 00                  MOV         CX,Form_DATA2 
0FD2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FD5    8C D2                     MOV         DX,SS 
0FD7    9A 00 00 00 00            CALL        strstr_ 
0FDC    89 C7                     MOV         DI,AX 
0FDE    85 D2                     TEST        DX,DX 
0FE0    75 04                     JNE         L$207 
0FE2    85 C0                     TEST        AX,AX 
0FE4    74 0F                     JE          L$209 
0FE6                          L$207:
0FE6    8D 5D 02                  LEA         BX,0x2[DI] 
0FE9    89 D1                     MOV         CX,DX 
0FEB    9A 00 00 00 00            CALL        strcpy_ 
0FF0    EB DA                     JMP         L$206 
0FF2                          L$208:
0FF2    E9 5D 01                  JMP         L$228 
0FF5                          L$209:
0FF5    BB 23 00                  MOV         BX,offset L$462 
0FF8    B9 00 00                  MOV         CX,Form_DATA2 
0FFB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FFE    8C D2                     MOV         DX,SS 
1000    9A 00 00 00 00            CALL        strstr_ 
1005    89 46 36                  MOV         word ptr 0x36[BP],AX 
1008    89 D7                     MOV         DI,DX 
100A    BB 28 00                  MOV         BX,offset L$463 
100D    B9 00 00                  MOV         CX,Form_DATA2 
1010    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1013    8C D2                     MOV         DX,SS 
1015    9A 00 00 00 00            CALL        strstr_ 
101A    89 C6                     MOV         SI,AX 
101C    89 46 54                  MOV         word ptr 0x54[BP],AX 
101F    85 D2                     TEST        DX,DX 
1021    75 04                     JNE         L$210 
1023    85 C0                     TEST        AX,AX 
1025    74 06                     JE          L$211 
1027                          L$210:
1027    83 C6 03                  ADD         SI,0x0003 
102A    89 76 54                  MOV         word ptr 0x54[BP],SI 
102D                          L$211:
102D    85 FF                     TEST        DI,DI 
102F    75 06                     JNE         L$212 
1031    83 7E 36 00               CMP         word ptr 0x36[BP],0x0000 
1035    74 24                     JE          L$214 
1037                          L$212:
1037    8B 46 36                  MOV         AX,word ptr 0x36[BP] 
103A    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
103D    76 1C                     JBE         L$214 
103F    89 7E 20                  MOV         word ptr 0x20[BP],DI 
1042    89 C6                     MOV         SI,AX 
1044    4E                        DEC         SI 
1045    8E 5E 20                  MOV         DS,word ptr 0x20[BP] 
1048                          L$213:
1048    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
104C    76 0F                     JBE         L$215 
104E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1051    74 0A                     JE          L$215 
1053    3B 76 54                  CMP         SI,word ptr 0x54[BP] 
1056    76 05                     JBE         L$215 
1058    4E                        DEC         SI 
1059    EB ED                     JMP         L$213 
105B                          L$214:
105B    EB 6A                     JMP         L$219 
105D                          L$215:
105D    8E 5E 20                  MOV         DS,word ptr 0x20[BP] 
1060    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1063    75 06                     JNE         L$216 
1065    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1069    77 33                     JA          L$218 
106B                          L$216:
106B    85 FF                     TEST        DI,DI 
106D    75 06                     JNE         L$217 
106F    83 7E 36 00               CMP         word ptr 0x36[BP],0x0000 
1073    74 52                     JE          L$219 
1075                          L$217:
1075    8B 5E 36                  MOV         BX,word ptr 0x36[BP] 
1078    83 C3 03                  ADD         BX,0x0003 
107B    89 F9                     MOV         CX,DI 
107D    8B 46 36                  MOV         AX,word ptr 0x36[BP] 
1080    89 FA                     MOV         DX,DI 
1082    9A 00 00 00 00            CALL        strcpy_ 
1087    BB 31 00                  MOV         BX,offset L$465 
108A    B9 00 00                  MOV         CX,Form_DATA2 
108D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1090    8C D2                     MOV         DX,SS 
1092    9A 00 00 00 00            CALL        strstr_ 
1097    89 46 36                  MOV         word ptr 0x36[BP],AX 
109A    89 D7                     MOV         DI,DX 
109C    EB CD                     JMP         L$216 
109E                          L$218:
109E    8B 5E 36                  MOV         BX,word ptr 0x36[BP] 
10A1    83 C3 03                  ADD         BX,0x0003 
10A4    89 F9                     MOV         CX,DI 
10A6    89 F0                     MOV         AX,SI 
10A8    8C DA                     MOV         DX,DS 
10AA    9A 00 00 00 00            CALL        strcpy_ 
10AF    BB 2C 00                  MOV         BX,offset L$464 
10B2    B9 00 00                  MOV         CX,Form_DATA2 
10B5    89 F0                     MOV         AX,SI 
10B7    8B 56 20                  MOV         DX,word ptr 0x20[BP] 
10BA    9A 00 00 00 00            CALL        strstr_ 
10BF    89 46 36                  MOV         word ptr 0x36[BP],AX 
10C2    89 D7                     MOV         DI,DX 
10C4    E9 66 FF                  JMP         L$211 
10C7                          L$219:
10C7    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10CA    8C 56 22                  MOV         word ptr 0x22[BP],SS 
10CD    16                        PUSH        SS 
10CE    07                        POP         ES 
10CF    EB 2C                     JMP         L$225 
10D1                          L$220:
10D1    46                        INC         SI 
10D2    83 FE 04                  CMP         SI,0x0004 
10D5    7D 4E                     JGE         L$226 
10D7                          L$221:
10D7    89 CF                     MOV         DI,CX 
10D9    01 F7                     ADD         DI,SI 
10DB    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
10DE    84 C0                     TEST        AL,AL 
10E0    74 1A                     JE          L$224 
10E2    3C 41                     CMP         AL,0x41 
10E4    72 0D                     JB          L$222 
10E6    3C 5A                     CMP         AL,0x5a 
10E8    77 09                     JA          L$222 
10EA    30 E4                     XOR         AH,AH 
10EC    89 C2                     MOV         DX,AX 
10EE    83 C2 20                  ADD         DX,0x0020 
10F1    EB 04                     JMP         L$223 
10F3                          L$222:
10F3    30 E4                     XOR         AH,AH 
10F5    89 C2                     MOV         DX,AX 
10F7                          L$223:
10F7    3A 52 D8                  CMP         DL,byte ptr -0x28[BP+SI] 
10FA    74 D5                     JE          L$220 
10FC                          L$224:
10FC    43                        INC         BX 
10FD                          L$225:
10FD    8E 5E 22                  MOV         DS,word ptr 0x22[BP] 
1100    80 3F 00                  CMP         byte ptr [BX],0x00 
1103    74 40                     JE          L$227 
1105    89 D9                     MOV         CX,BX 
1107    8C D8                     MOV         AX,DS 
1109    8C 5E 4E                  MOV         word ptr 0x4e[BP],DS 
110C    8D 7E D8                  LEA         DI,-0x28[BP] 
110F    16                        PUSH        SS 
1110    1F                        POP         DS 
1111    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1114    A5                        MOVSW       
1115    A5                        MOVSW       
1116    A4                        MOVSB       
1117    8E D8                     MOV         DS,AX 
1119    80 3F 26                  CMP         byte ptr [BX],0x26 
111C    75 DE                     JNE         L$224 
111E    31 F6                     XOR         SI,SI 
1120    8E 5E 4E                  MOV         DS,word ptr 0x4e[BP] 
1123    EB B2                     JMP         L$221 
1125                          L$226:
1125    8D 77 05                  LEA         SI,0x5[BX] 
1128    89 F0                     MOV         AX,SI 
112A    8B 56 22                  MOV         DX,word ptr 0x22[BP] 
112D    9A 00 00 00 00            CALL        strlen_ 
1132    40                        INC         AX 
1133    50                        PUSH        AX 
1134    8D 47 01                  LEA         AX,0x1[BX] 
1137    89 F3                     MOV         BX,SI 
1139    8B 4E 22                  MOV         CX,word ptr 0x22[BP] 
113C    89 CA                     MOV         DX,CX 
113E    9A 00 00 00 00            CALL        memmove_ 
1143    EB 82                     JMP         L$219 
1145                          L$227:
1145    BA 00 00                  MOV         DX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1148    8C D0                     MOV         AX,SS 
114A    50                        PUSH        AX 
114B    52                        PUSH        DX 
114C    BB 01 00                  MOV         BX,0x0001 
114F    E9 AA 08                  JMP         L$355 
1152                          L$228:
1152    BB 36 00                  MOV         BX,offset L$466 
1155    B9 00 00                  MOV         CX,Form_DATA2 
1158    89 F0                     MOV         AX,SI 
115A    8B 56 1A                  MOV         DX,word ptr 0x1a[BP] 
115D    9A 00 00 00 00            CALL        strstr_ 
1162    3B 56 1A                  CMP         DX,word ptr 0x1a[BP] 
1165    75 60                     JNE         L$233 
1167    39 F0                     CMP         AX,SI 
1169    75 5C                     JNE         L$233 
116B    BB 39 00                  MOV         BX,offset L$467 
116E    B9 00 00                  MOV         CX,Form_DATA2 
1171    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1174    8C D2                     MOV         DX,SS 
1176    9A 00 00 00 00            CALL        strcpy_ 
117B    89 F3                     MOV         BX,SI 
117D    8B 4E 1A                  MOV         CX,word ptr 0x1a[BP] 
1180    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
1183    8C D2                     MOV         DX,SS 
1185    9A 00 00 00 00            CALL        strcpy_ 
118A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
118D    16                        PUSH        SS 
118E    1F                        POP         DS 
118F    EB 01                     JMP         L$230 
1191                          L$229:
1191    43                        INC         BX 
1192                          L$230:
1192    8A 07                     MOV         AL,byte ptr [BX] 
1194    84 C0                     TEST        AL,AL 
1196    74 09                     JE          L$231 
1198    3C 5C                     CMP         AL,0x5c 
119A    75 F5                     JNE         L$229 
119C    C6 07 2F                  MOV         byte ptr [BX],0x2f 
119F    EB F0                     JMP         L$229 
11A1                          L$231:
11A1    BB 1F 00                  MOV         BX,offset L$461 
11A4    B9 00 00                  MOV         CX,Form_DATA2 
11A7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
11AA    8C D2                     MOV         DX,SS 
11AC    9A 00 00 00 00            CALL        strstr_ 
11B1    89 C7                     MOV         DI,AX 
11B3    85 D2                     TEST        DX,DX 
11B5    75 04                     JNE         L$232 
11B7    85 C0                     TEST        AX,AX 
11B9    74 0F                     JE          L$234 
11BB                          L$232:
11BB    8D 5D 02                  LEA         BX,0x2[DI] 
11BE    89 D1                     MOV         CX,DX 
11C0    9A 00 00 00 00            CALL        strcpy_ 
11C5    EB DA                     JMP         L$231 
11C7                          L$233:
11C7    E9 54 01                  JMP         L$253 
11CA                          L$234:
11CA    BB 23 00                  MOV         BX,offset L$462 
11CD    B9 00 00                  MOV         CX,Form_DATA2 
11D0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
11D3    8C D2                     MOV         DX,SS 
11D5    9A 00 00 00 00            CALL        strstr_ 
11DA    89 46 24                  MOV         word ptr 0x24[BP],AX 
11DD    89 D7                     MOV         DI,DX 
11DF    BB 28 00                  MOV         BX,offset L$463 
11E2    B9 00 00                  MOV         CX,Form_DATA2 
11E5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
11E8    8C D2                     MOV         DX,SS 
11EA    9A 00 00 00 00            CALL        strstr_ 
11EF    89 C6                     MOV         SI,AX 
11F1    89 46 5C                  MOV         word ptr 0x5c[BP],AX 
11F4    85 D2                     TEST        DX,DX 
11F6    75 04                     JNE         L$235 
11F8    85 C0                     TEST        AX,AX 
11FA    74 06                     JE          L$236 
11FC                          L$235:
11FC    83 C6 03                  ADD         SI,0x0003 
11FF    89 76 5C                  MOV         word ptr 0x5c[BP],SI 
1202                          L$236:
1202    85 FF                     TEST        DI,DI 
1204    75 06                     JNE         L$237 
1206    83 7E 24 00               CMP         word ptr 0x24[BP],0x0000 
120A    74 24                     JE          L$239 
120C                          L$237:
120C    8B 46 24                  MOV         AX,word ptr 0x24[BP] 
120F    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1212    76 1C                     JBE         L$239 
1214    89 7E 28                  MOV         word ptr 0x28[BP],DI 
1217    89 C6                     MOV         SI,AX 
1219    4E                        DEC         SI 
121A    8E 5E 28                  MOV         DS,word ptr 0x28[BP] 
121D                          L$238:
121D    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1221    76 0F                     JBE         L$240 
1223    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1226    74 0A                     JE          L$240 
1228    3B 76 5C                  CMP         SI,word ptr 0x5c[BP] 
122B    76 05                     JBE         L$240 
122D    4E                        DEC         SI 
122E    EB ED                     JMP         L$238 
1230                          L$239:
1230    EB 6A                     JMP         L$244 
1232                          L$240:
1232    8E 5E 28                  MOV         DS,word ptr 0x28[BP] 
1235    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1238    75 06                     JNE         L$241 
123A    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
123E    77 33                     JA          L$243 
1240                          L$241:
1240    85 FF                     TEST        DI,DI 
1242    75 06                     JNE         L$242 
1244    83 7E 24 00               CMP         word ptr 0x24[BP],0x0000 
1248    74 52                     JE          L$244 
124A                          L$242:
124A    8B 5E 24                  MOV         BX,word ptr 0x24[BP] 
124D    83 C3 03                  ADD         BX,0x0003 
1250    89 F9                     MOV         CX,DI 
1252    8B 46 24                  MOV         AX,word ptr 0x24[BP] 
1255    89 FA                     MOV         DX,DI 
1257    9A 00 00 00 00            CALL        strcpy_ 
125C    BB 31 00                  MOV         BX,offset L$465 
125F    B9 00 00                  MOV         CX,Form_DATA2 
1262    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1265    8C D2                     MOV         DX,SS 
1267    9A 00 00 00 00            CALL        strstr_ 
126C    89 46 24                  MOV         word ptr 0x24[BP],AX 
126F    89 D7                     MOV         DI,DX 
1271    EB CD                     JMP         L$241 
1273                          L$243:
1273    8B 5E 24                  MOV         BX,word ptr 0x24[BP] 
1276    83 C3 03                  ADD         BX,0x0003 
1279    89 F9                     MOV         CX,DI 
127B    89 F0                     MOV         AX,SI 
127D    8C DA                     MOV         DX,DS 
127F    9A 00 00 00 00            CALL        strcpy_ 
1284    BB 2C 00                  MOV         BX,offset L$464 
1287    B9 00 00                  MOV         CX,Form_DATA2 
128A    89 F0                     MOV         AX,SI 
128C    8B 56 28                  MOV         DX,word ptr 0x28[BP] 
128F    9A 00 00 00 00            CALL        strstr_ 
1294    89 46 24                  MOV         word ptr 0x24[BP],AX 
1297    89 D7                     MOV         DI,DX 
1299    E9 66 FF                  JMP         L$236 
129C                          L$244:
129C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
129F    8C 56 F6                  MOV         word ptr -0xa[BP],SS 
12A2    16                        PUSH        SS 
12A3    07                        POP         ES 
12A4    EB 2C                     JMP         L$250 
12A6                          L$245:
12A6    46                        INC         SI 
12A7    83 FE 04                  CMP         SI,0x0004 
12AA    7D 51                     JGE         L$252 
12AC                          L$246:
12AC    89 CF                     MOV         DI,CX 
12AE    01 F7                     ADD         DI,SI 
12B0    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
12B3    84 C0                     TEST        AL,AL 
12B5    74 1A                     JE          L$249 
12B7    3C 41                     CMP         AL,0x41 
12B9    72 0D                     JB          L$247 
12BB    3C 5A                     CMP         AL,0x5a 
12BD    77 09                     JA          L$247 
12BF    30 E4                     XOR         AH,AH 
12C1    89 C2                     MOV         DX,AX 
12C3    83 C2 20                  ADD         DX,0x0020 
12C6    EB 04                     JMP         L$248 
12C8                          L$247:
12C8    30 E4                     XOR         AH,AH 
12CA    89 C2                     MOV         DX,AX 
12CC                          L$248:
12CC    3A 52 A8                  CMP         DL,byte ptr -0x58[BP+SI] 
12CF    74 D5                     JE          L$245 
12D1                          L$249:
12D1    43                        INC         BX 
12D2                          L$250:
12D2    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
12D5    80 3F 00                  CMP         byte ptr [BX],0x00 
12D8    75 03                     JNE         L$251 
12DA    E9 68 FE                  JMP         L$227 
12DD                          L$251:
12DD    89 D9                     MOV         CX,BX 
12DF    8C D8                     MOV         AX,DS 
12E1    8C 5E 7A                  MOV         word ptr 0x7a[BP],DS 
12E4    8D 7E A8                  LEA         DI,-0x58[BP] 
12E7    16                        PUSH        SS 
12E8    1F                        POP         DS 
12E9    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
12EC    A5                        MOVSW       
12ED    A5                        MOVSW       
12EE    A4                        MOVSB       
12EF    8E D8                     MOV         DS,AX 
12F1    80 3F 26                  CMP         byte ptr [BX],0x26 
12F4    75 DB                     JNE         L$249 
12F6    31 F6                     XOR         SI,SI 
12F8    8E 5E 7A                  MOV         DS,word ptr 0x7a[BP] 
12FB    EB AF                     JMP         L$246 
12FD                          L$252:
12FD    8D 77 05                  LEA         SI,0x5[BX] 
1300    89 F0                     MOV         AX,SI 
1302    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1305    9A 00 00 00 00            CALL        strlen_ 
130A    40                        INC         AX 
130B    50                        PUSH        AX 
130C    8D 47 01                  LEA         AX,0x1[BX] 
130F    89 F3                     MOV         BX,SI 
1311    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
1314    89 CA                     MOV         DX,CX 
1316    9A 00 00 00 00            CALL        memmove_ 
131B    E9 7E FF                  JMP         L$244 
131E                          L$253:
131E    8E 5E 1A                  MOV         DS,word ptr 0x1a[BP] 
1321    80 3C 23                  CMP         byte ptr [SI],0x23 
1324    75 5C                     JNE         L$258 
1326    8B 5E 06                  MOV         BX,word ptr 0x6[BP] 
1329    8B 4E 46                  MOV         CX,word ptr 0x46[BP] 
132C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
132F    8C D2                     MOV         DX,SS 
1331    9A 00 00 00 00            CALL        strcpy_ 
1336    BB 23 00                  MOV         BX,0x0023 
1339    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
133C    8C D2                     MOV         DX,SS 
133E    9A 00 00 00 00            CALL        strchr_ 
1343    89 C3                     MOV         BX,AX 
1345    85 D2                     TEST        DX,DX 
1347    75 04                     JNE         L$254 
1349    85 C0                     TEST        AX,AX 
134B    74 05                     JE          L$255 
134D                          L$254:
134D    8E DA                     MOV         DS,DX 
134F    C6 07 00                  MOV         byte ptr [BX],0x00 
1352                          L$255:
1352    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1355    8C D2                     MOV         DX,SS 
1357    9A 00 00 00 00            CALL        strlen_ 
135C    8C D2                     MOV         DX,SS 
135E    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1361    89 F3                     MOV         BX,SI 
1363    8B 4E 1A                  MOV         CX,word ptr 0x1a[BP] 
1366    9A 00 00 00 00            CALL        strcpy_ 
136B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
136E    16                        PUSH        SS 
136F    1F                        POP         DS 
1370    EB 01                     JMP         L$257 
1372                          L$256:
1372    43                        INC         BX 
1373                          L$257:
1373    8A 07                     MOV         AL,byte ptr [BX] 
1375    84 C0                     TEST        AL,AL 
1377    74 0C                     JE          L$259 
1379    3C 5C                     CMP         AL,0x5c 
137B    75 F5                     JNE         L$256 
137D    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1380    EB F0                     JMP         L$256 
1382                          L$258:
1382    E9 7A 01                  JMP         L$280 
1385                          L$259:
1385    BB 1F 00                  MOV         BX,offset L$461 
1388    B9 00 00                  MOV         CX,Form_DATA2 
138B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
138E    8C D2                     MOV         DX,SS 
1390    9A 00 00 00 00            CALL        strstr_ 
1395    89 C7                     MOV         DI,AX 
1397    85 D2                     TEST        DX,DX 
1399    75 04                     JNE         L$260 
139B    85 C0                     TEST        AX,AX 
139D    74 0C                     JE          L$261 
139F                          L$260:
139F    8D 5D 02                  LEA         BX,0x2[DI] 
13A2    89 D1                     MOV         CX,DX 
13A4    9A 00 00 00 00            CALL        strcpy_ 
13A9    EB DA                     JMP         L$259 
13AB                          L$261:
13AB    BB 23 00                  MOV         BX,offset L$462 
13AE    B9 00 00                  MOV         CX,Form_DATA2 
13B1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
13B4    8C D2                     MOV         DX,SS 
13B6    9A 00 00 00 00            CALL        strstr_ 
13BB    89 46 02                  MOV         word ptr 0x2[BP],AX 
13BE    89 D7                     MOV         DI,DX 
13C0    BB 28 00                  MOV         BX,offset L$463 
13C3    B9 00 00                  MOV         CX,Form_DATA2 
13C6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
13C9    8C D2                     MOV         DX,SS 
13CB    9A 00 00 00 00            CALL        strstr_ 
13D0    89 C3                     MOV         BX,AX 
13D2    89 46 5E                  MOV         word ptr 0x5e[BP],AX 
13D5    85 D2                     TEST        DX,DX 
13D7    75 04                     JNE         L$262 
13D9    85 C0                     TEST        AX,AX 
13DB    74 06                     JE          L$263 
13DD                          L$262:
13DD    83 C3 03                  ADD         BX,0x0003 
13E0    89 5E 5E                  MOV         word ptr 0x5e[BP],BX 
13E3                          L$263:
13E3    85 FF                     TEST        DI,DI 
13E5    75 06                     JNE         L$264 
13E7    83 7E 02 00               CMP         word ptr 0x2[BP],0x0000 
13EB    74 24                     JE          L$266 
13ED                          L$264:
13ED    8B 46 02                  MOV         AX,word ptr 0x2[BP] 
13F0    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
13F3    76 1C                     JBE         L$266 
13F5    89 7E E6                  MOV         word ptr -0x1a[BP],DI 
13F8    89 C6                     MOV         SI,AX 
13FA    4E                        DEC         SI 
13FB    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
13FE                          L$265:
13FE    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1402    76 0F                     JBE         L$267 
1404    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1407    74 0A                     JE          L$267 
1409    3B 76 5E                  CMP         SI,word ptr 0x5e[BP] 
140C    76 05                     JBE         L$267 
140E    4E                        DEC         SI 
140F    EB ED                     JMP         L$265 
1411                          L$266:
1411    EB 6A                     JMP         L$271 
1413                          L$267:
1413    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1416    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1419    75 06                     JNE         L$268 
141B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
141F    77 33                     JA          L$270 
1421                          L$268:
1421    85 FF                     TEST        DI,DI 
1423    75 06                     JNE         L$269 
1425    83 7E 02 00               CMP         word ptr 0x2[BP],0x0000 
1429    74 52                     JE          L$271 
142B                          L$269:
142B    8B 5E 02                  MOV         BX,word ptr 0x2[BP] 
142E    83 C3 03                  ADD         BX,0x0003 
1431    89 F9                     MOV         CX,DI 
1433    8B 46 02                  MOV         AX,word ptr 0x2[BP] 
1436    89 FA                     MOV         DX,DI 
1438    9A 00 00 00 00            CALL        strcpy_ 
143D    BB 31 00                  MOV         BX,offset L$465 
1440    B9 00 00                  MOV         CX,Form_DATA2 
1443    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1446    8C D2                     MOV         DX,SS 
1448    9A 00 00 00 00            CALL        strstr_ 
144D    89 46 02                  MOV         word ptr 0x2[BP],AX 
1450    89 D7                     MOV         DI,DX 
1452    EB CD                     JMP         L$268 
1454                          L$270:
1454    8B 5E 02                  MOV         BX,word ptr 0x2[BP] 
1457    83 C3 03                  ADD         BX,0x0003 
145A    89 F9                     MOV         CX,DI 
145C    89 F0                     MOV         AX,SI 
145E    8C DA                     MOV         DX,DS 
1460    9A 00 00 00 00            CALL        strcpy_ 
1465    BB 2C 00                  MOV         BX,offset L$464 
1468    B9 00 00                  MOV         CX,Form_DATA2 
146B    89 F0                     MOV         AX,SI 
146D    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1470    9A 00 00 00 00            CALL        strstr_ 
1475    89 46 02                  MOV         word ptr 0x2[BP],AX 
1478    89 D7                     MOV         DI,DX 
147A    E9 66 FF                  JMP         L$263 
147D                          L$271:
147D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1480    8C 56 2E                  MOV         word ptr 0x2e[BP],SS 
1483    16                        PUSH        SS 
1484    07                        POP         ES 
1485    EB 2C                     JMP         L$277 
1487                          L$272:
1487    46                        INC         SI 
1488    83 FE 04                  CMP         SI,0x0004 
148B    7D 51                     JGE         L$279 
148D                          L$273:
148D    89 CF                     MOV         DI,CX 
148F    01 F7                     ADD         DI,SI 
1491    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1494    84 C0                     TEST        AL,AL 
1496    74 1A                     JE          L$276 
1498    3C 41                     CMP         AL,0x41 
149A    72 0D                     JB          L$274 
149C    3C 5A                     CMP         AL,0x5a 
149E    77 09                     JA          L$274 
14A0    30 E4                     XOR         AH,AH 
14A2    89 C2                     MOV         DX,AX 
14A4    83 C2 20                  ADD         DX,0x0020 
14A7    EB 04                     JMP         L$275 
14A9                          L$274:
14A9    30 E4                     XOR         AH,AH 
14AB    89 C2                     MOV         DX,AX 
14AD                          L$275:
14AD    3A 52 CC                  CMP         DL,byte ptr -0x34[BP+SI] 
14B0    74 D5                     JE          L$272 
14B2                          L$276:
14B2    43                        INC         BX 
14B3                          L$277:
14B3    8E 5E 2E                  MOV         DS,word ptr 0x2e[BP] 
14B6    80 3F 00                  CMP         byte ptr [BX],0x00 
14B9    75 03                     JNE         L$278 
14BB    E9 87 FC                  JMP         L$227 
14BE                          L$278:
14BE    89 D9                     MOV         CX,BX 
14C0    8C D8                     MOV         AX,DS 
14C2    8C 5E 78                  MOV         word ptr 0x78[BP],DS 
14C5    8D 7E CC                  LEA         DI,-0x34[BP] 
14C8    16                        PUSH        SS 
14C9    1F                        POP         DS 
14CA    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
14CD    A5                        MOVSW       
14CE    A5                        MOVSW       
14CF    A4                        MOVSB       
14D0    8E D8                     MOV         DS,AX 
14D2    80 3F 26                  CMP         byte ptr [BX],0x26 
14D5    75 DB                     JNE         L$276 
14D7    31 F6                     XOR         SI,SI 
14D9    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
14DC    EB AF                     JMP         L$273 
14DE                          L$279:
14DE    8D 77 05                  LEA         SI,0x5[BX] 
14E1    89 F0                     MOV         AX,SI 
14E3    8B 56 2E                  MOV         DX,word ptr 0x2e[BP] 
14E6    9A 00 00 00 00            CALL        strlen_ 
14EB    40                        INC         AX 
14EC    50                        PUSH        AX 
14ED    8D 47 01                  LEA         AX,0x1[BX] 
14F0    89 F3                     MOV         BX,SI 
14F2    8B 4E 2E                  MOV         CX,word ptr 0x2e[BP] 
14F5    89 CA                     MOV         DX,CX 
14F7    9A 00 00 00 00            CALL        memmove_ 
14FC    E9 7E FF                  JMP         L$271 
14FF                          L$280:
14FF    BB 3F 00                  MOV         BX,0x003f 
1502    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
1505    8B 56 46                  MOV         DX,word ptr 0x46[BP] 
1508    9A 00 00 00 00            CALL        strchr_ 
150D    89 C1                     MOV         CX,AX 
150F    85 D2                     TEST        DX,DX 
1511    75 04                     JNE         L$281 
1513    85 C0                     TEST        AX,AX 
1515    74 3D                     JE          L$285 
1517                          L$281:
1517    BB 2F 00                  MOV         BX,0x002f 
151A    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
151D    8B 56 46                  MOV         DX,word ptr 0x46[BP] 
1520    9A 00 00 00 00            CALL        strchr_ 
1525                          L$282:
1525    89 46 48                  MOV         word ptr 0x48[BP],AX 
1528    89 56 1C                  MOV         word ptr 0x1c[BP],DX 
152B    83 7E 1C 00               CMP         word ptr 0x1c[BP],0x0000 
152F    75 06                     JNE         L$283 
1531    83 7E 48 00               CMP         word ptr 0x48[BP],0x0000 
1535    74 3E                     JE          L$287 
1537                          L$283:
1537    8B 46 48                  MOV         AX,word ptr 0x48[BP] 
153A    40                        INC         AX 
153B    BB 2F 00                  MOV         BX,0x002f 
153E    8B 56 1C                  MOV         DX,word ptr 0x1c[BP] 
1541    9A 00 00 00 00            CALL        strchr_ 
1546    85 D2                     TEST        DX,DX 
1548    75 04                     JNE         L$284 
154A    85 C0                     TEST        AX,AX 
154C    74 62                     JE          L$290 
154E                          L$284:
154E    39 C8                     CMP         AX,CX 
1550    73 5E                     JAE         L$290 
1552    EB D1                     JMP         L$282 
1554                          L$285:
1554    BB 3F 00                  MOV         BX,offset L$468 
1557    B9 00 00                  MOV         CX,Form_DATA2 
155A    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
155D    8B 56 46                  MOV         DX,word ptr 0x46[BP] 
1560    9A 00 00 00 00            CALL        strstr_ 
1565    85 D2                     TEST        DX,DX 
1567    75 04                     JNE         L$286 
1569    85 C0                     TEST        AX,AX 
156B    74 0A                     JE          L$288 
156D                          L$286:
156D    05 03 00                  ADD         AX,0x0003 
1570    BB 2F 00                  MOV         BX,0x002f 
1573    EB 0B                     JMP         L$289 
1575                          L$287:
1575    EB 39                     JMP         L$290 
1577                          L$288:
1577    BB 2F 00                  MOV         BX,0x002f 
157A    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
157D    8B 56 46                  MOV         DX,word ptr 0x46[BP] 
1580                          L$289:
1580    9A 00 00 00 00            CALL        strrchr_ 
1585    89 46 48                  MOV         word ptr 0x48[BP],AX 
1588    89 56 1C                  MOV         word ptr 0x1c[BP],DX 
158B    83 7E 1C 00               CMP         word ptr 0x1c[BP],0x0000 
158F    75 1F                     JNE         L$290 
1591    83 7E 48 00               CMP         word ptr 0x48[BP],0x0000 
1595    75 19                     JNE         L$290 
1597    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
159A    8B 56 46                  MOV         DX,word ptr 0x46[BP] 
159D    9A 00 00 00 00            CALL        strlen_ 
15A2    8B 56 46                  MOV         DX,word ptr 0x46[BP] 
15A5    89 56 1C                  MOV         word ptr 0x1c[BP],DX 
15A8    8B 56 06                  MOV         DX,word ptr 0x6[BP] 
15AB    01 C2                     ADD         DX,AX 
15AD    89 56 48                  MOV         word ptr 0x48[BP],DX 
15B0                          L$290:
15B0    8E 5E 1A                  MOV         DS,word ptr 0x1a[BP] 
15B3    80 3C 2F                  CMP         byte ptr [SI],0x2f 
15B6    75 3D                     JNE         L$295 
15B8    8E 5E 1A                  MOV         DS,word ptr 0x1a[BP] 
15BB                          L$291:
15BB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
15BE    75 03                     JNE         L$292 
15C0    46                        INC         SI 
15C1    EB F8                     JMP         L$291 
15C3                          L$292:
15C3    BB 43 00                  MOV         BX,offset L$469 
15C6    B9 00 00                  MOV         CX,Form_DATA2 
15C9    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
15CC    8B 56 46                  MOV         DX,word ptr 0x46[BP] 
15CF    9A 00 00 00 00            CALL        strstr_ 
15D4    85 D2                     TEST        DX,DX 
15D6    75 04                     JNE         L$293 
15D8    85 C0                     TEST        AX,AX 
15DA    74 19                     JE          L$295 
15DC                          L$293:
15DC    05 03 00                  ADD         AX,0x0003 
15DF    BB 2F 00                  MOV         BX,0x002f 
15E2    9A 00 00 00 00            CALL        strchr_ 
15E7    85 D2                     TEST        DX,DX 
15E9    75 04                     JNE         L$294 
15EB    85 C0                     TEST        AX,AX 
15ED    74 06                     JE          L$295 
15EF                          L$294:
15EF    89 46 48                  MOV         word ptr 0x48[BP],AX 
15F2    89 56 1C                  MOV         word ptr 0x1c[BP],DX 
15F5                          L$295:
15F5    83 7E 1C 00               CMP         word ptr 0x1c[BP],0x0000 
15F9    75 06                     JNE         L$296 
15FB    83 7E 48 00               CMP         word ptr 0x48[BP],0x0000 
15FF    74 3D                     JE          L$301 
1601                          L$296:
1601    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1604    16                        PUSH        SS 
1605    1F                        POP         DS 
1606    8B 7E 06                  MOV         DI,word ptr 0x6[BP] 
1609    8B 56 46                  MOV         DX,word ptr 0x46[BP] 
160C    8E C2                     MOV         ES,DX 
160E    EB 08                     JMP         L$298 
1610                          L$297:
1610    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1613    88 07                     MOV         byte ptr [BX],AL 
1615    89 CB                     MOV         BX,CX 
1617    47                        INC         DI 
1618                          L$298:
1618    8D 4F 01                  LEA         CX,0x1[BX] 
161B    3B 56 1C                  CMP         DX,word ptr 0x1c[BP] 
161E    75 F0                     JNE         L$297 
1620    3B 7E 48                  CMP         DI,word ptr 0x48[BP] 
1623    75 EB                     JNE         L$297 
1625    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1628    8E 46 1A                  MOV         ES,word ptr 0x1a[BP] 
162B    89 CB                     MOV         BX,CX 
162D    EB 04                     JMP         L$300 
162F                          L$299:
162F    88 07                     MOV         byte ptr [BX],AL 
1631    43                        INC         BX 
1632    46                        INC         SI 
1633                          L$300:
1633    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1636    84 C0                     TEST        AL,AL 
1638    75 F5                     JNE         L$299 
163A    88 07                     MOV         byte ptr [BX],AL 
163C    EB 1F                     JMP         L$302 
163E                          L$301:
163E    BB 47 00                  MOV         BX,offset L$470 
1641    B9 00 00                  MOV         CX,Form_DATA2 
1644    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1647    8C D2                     MOV         DX,SS 
1649    9A 00 00 00 00            CALL        strcpy_ 
164E    89 F3                     MOV         BX,SI 
1650    8B 4E 1A                  MOV         CX,word ptr 0x1a[BP] 
1653    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
1656    8C D2                     MOV         DX,SS 
1658    9A 00 00 00 00            CALL        strcpy_ 
165D                          L$302:
165D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1660    16                        PUSH        SS 
1661    1F                        POP         DS 
1662    EB 01                     JMP         L$304 
1664                          L$303:
1664    43                        INC         BX 
1665                          L$304:
1665    8A 07                     MOV         AL,byte ptr [BX] 
1667    84 C0                     TEST        AL,AL 
1669    74 09                     JE          L$305 
166B    3C 5C                     CMP         AL,0x5c 
166D    75 F5                     JNE         L$303 
166F    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1672    EB F0                     JMP         L$303 
1674                          L$305:
1674    BB 1F 00                  MOV         BX,offset L$461 
1677    B9 00 00                  MOV         CX,Form_DATA2 
167A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
167D    8C D2                     MOV         DX,SS 
167F    9A 00 00 00 00            CALL        strstr_ 
1684    89 C7                     MOV         DI,AX 
1686    85 D2                     TEST        DX,DX 
1688    75 04                     JNE         L$306 
168A    85 C0                     TEST        AX,AX 
168C    74 0C                     JE          L$307 
168E                          L$306:
168E    8D 5D 02                  LEA         BX,0x2[DI] 
1691    89 D1                     MOV         CX,DX 
1693    9A 00 00 00 00            CALL        strcpy_ 
1698    EB DA                     JMP         L$305 
169A                          L$307:
169A    BB 23 00                  MOV         BX,offset L$462 
169D    B9 00 00                  MOV         CX,Form_DATA2 
16A0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
16A3    8C D2                     MOV         DX,SS 
16A5    9A 00 00 00 00            CALL        strstr_ 
16AA    89 46 30                  MOV         word ptr 0x30[BP],AX 
16AD    89 D7                     MOV         DI,DX 
16AF    BB 28 00                  MOV         BX,offset L$463 
16B2    B9 00 00                  MOV         CX,Form_DATA2 
16B5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
16B8    8C D2                     MOV         DX,SS 
16BA    9A 00 00 00 00            CALL        strstr_ 
16BF    89 C3                     MOV         BX,AX 
16C1    89 46 72                  MOV         word ptr 0x72[BP],AX 
16C4    85 D2                     TEST        DX,DX 
16C6    75 04                     JNE         L$308 
16C8    85 C0                     TEST        AX,AX 
16CA    74 06                     JE          L$309 
16CC                          L$308:
16CC    83 C3 03                  ADD         BX,0x0003 
16CF    89 5E 72                  MOV         word ptr 0x72[BP],BX 
16D2                          L$309:
16D2    85 FF                     TEST        DI,DI 
16D4    75 06                     JNE         L$310 
16D6    83 7E 30 00               CMP         word ptr 0x30[BP],0x0000 
16DA    74 24                     JE          L$312 
16DC                          L$310:
16DC    8B 46 30                  MOV         AX,word ptr 0x30[BP] 
16DF    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
16E2    76 1C                     JBE         L$312 
16E4    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
16E7    89 C6                     MOV         SI,AX 
16E9    4E                        DEC         SI 
16EA    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
16ED                          L$311:
16ED    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
16F1    76 0F                     JBE         L$313 
16F3    80 3C 2F                  CMP         byte ptr [SI],0x2f 
16F6    74 0A                     JE          L$313 
16F8    3B 76 72                  CMP         SI,word ptr 0x72[BP] 
16FB    76 05                     JBE         L$313 
16FD    4E                        DEC         SI 
16FE    EB ED                     JMP         L$311 
1700                          L$312:
1700    EB 6A                     JMP         L$317 
1702                          L$313:
1702    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1705    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1708    75 06                     JNE         L$314 
170A    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
170E    77 33                     JA          L$316 
1710                          L$314:
1710    85 FF                     TEST        DI,DI 
1712    75 06                     JNE         L$315 
1714    83 7E 30 00               CMP         word ptr 0x30[BP],0x0000 
1718    74 52                     JE          L$317 
171A                          L$315:
171A    8B 5E 30                  MOV         BX,word ptr 0x30[BP] 
171D    83 C3 03                  ADD         BX,0x0003 
1720    89 F9                     MOV         CX,DI 
1722    8B 46 30                  MOV         AX,word ptr 0x30[BP] 
1725    89 FA                     MOV         DX,DI 
1727    9A 00 00 00 00            CALL        strcpy_ 
172C    BB 31 00                  MOV         BX,offset L$465 
172F    B9 00 00                  MOV         CX,Form_DATA2 
1732    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1735    8C D2                     MOV         DX,SS 
1737    9A 00 00 00 00            CALL        strstr_ 
173C    89 46 30                  MOV         word ptr 0x30[BP],AX 
173F    89 D7                     MOV         DI,DX 
1741    EB CD                     JMP         L$314 
1743                          L$316:
1743    8B 5E 30                  MOV         BX,word ptr 0x30[BP] 
1746    83 C3 03                  ADD         BX,0x0003 
1749    89 F9                     MOV         CX,DI 
174B    89 F0                     MOV         AX,SI 
174D    8C DA                     MOV         DX,DS 
174F    9A 00 00 00 00            CALL        strcpy_ 
1754    BB 2C 00                  MOV         BX,offset L$464 
1757    B9 00 00                  MOV         CX,Form_DATA2 
175A    89 F0                     MOV         AX,SI 
175C    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
175F    9A 00 00 00 00            CALL        strstr_ 
1764    89 46 30                  MOV         word ptr 0x30[BP],AX 
1767    89 D7                     MOV         DI,DX 
1769    E9 66 FF                  JMP         L$309 
176C                          L$317:
176C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
176F    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
1772    16                        PUSH        SS 
1773    07                        POP         ES 
1774    EB 2E                     JMP         L$323 
1776                          L$318:
1776    46                        INC         SI 
1777    83 FE 04                  CMP         SI,0x0004 
177A    7D 53                     JGE         L$325 
177C                          L$319:
177C    89 CF                     MOV         DI,CX 
177E    01 F7                     ADD         DI,SI 
1780    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1783    84 C0                     TEST        AL,AL 
1785    74 1C                     JE          L$322 
1787    88 C2                     MOV         DL,AL 
1789    3C 41                     CMP         AL,0x41 
178B    72 0D                     JB          L$320 
178D    3C 5A                     CMP         AL,0x5a 
178F    77 09                     JA          L$320 
1791    30 F6                     XOR         DH,DH 
1793    89 D0                     MOV         AX,DX 
1795    05 20 00                  ADD         AX,0x0020 
1798    EB 04                     JMP         L$321 
179A                          L$320:
179A    30 F6                     XOR         DH,DH 
179C    89 D0                     MOV         AX,DX 
179E                          L$321:
179E    3A 42 96                  CMP         AL,byte ptr -0x6a[BP+SI] 
17A1    74 D3                     JE          L$318 
17A3                          L$322:
17A3    43                        INC         BX 
17A4                          L$323:
17A4    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
17A7    80 3F 00                  CMP         byte ptr [BX],0x00 
17AA    75 03                     JNE         L$324 
17AC    E9 96 F9                  JMP         L$227 
17AF                          L$324:
17AF    89 D9                     MOV         CX,BX 
17B1    8C D8                     MOV         AX,DS 
17B3    8C 5E 7C                  MOV         word ptr 0x7c[BP],DS 
17B6    8D 7E 96                  LEA         DI,-0x6a[BP] 
17B9    16                        PUSH        SS 
17BA    1F                        POP         DS 
17BB    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
17BE    A5                        MOVSW       
17BF    A5                        MOVSW       
17C0    A4                        MOVSB       
17C1    8E D8                     MOV         DS,AX 
17C3    80 3F 26                  CMP         byte ptr [BX],0x26 
17C6    75 DB                     JNE         L$322 
17C8    31 F6                     XOR         SI,SI 
17CA    8E 5E 7C                  MOV         DS,word ptr 0x7c[BP] 
17CD    EB AD                     JMP         L$319 
17CF                          L$325:
17CF    8D 77 05                  LEA         SI,0x5[BX] 
17D2    89 F0                     MOV         AX,SI 
17D4    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
17D7    9A 00 00 00 00            CALL        strlen_ 
17DC    40                        INC         AX 
17DD    50                        PUSH        AX 
17DE    8D 47 01                  LEA         AX,0x1[BX] 
17E1    89 F3                     MOV         BX,SI 
17E3    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
17E6    89 CA                     MOV         DX,CX 
17E8    9A 00 00 00 00            CALL        memmove_ 
17ED    E9 7C FF                  JMP         L$317 
17F0                          L$326:
17F0    31 C0                     XOR         AX,AX 
17F2    50                        PUSH        AX 
17F3    50                        PUSH        AX 
17F4    8B 7E EE                  MOV         DI,word ptr -0x12[BP] 
17F7    83 C7 42                  ADD         DI,0x0042 
17FA    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
17FD    89 46 0E                  MOV         word ptr 0xe[BP],AX 
1800    8D B6 96 FD               LEA         SI,-0x26a[BP] 
1804    8C 56 00                  MOV         word ptr [BP],SS 
1807    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
180D    75 0C                     JNE         L$327 
180F    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
1815    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
181B                          L$327:
181B    BB 1B 00                  MOV         BX,offset L$460 
181E    B9 00 00                  MOV         CX,Form_DATA2 
1821    89 F0                     MOV         AX,SI 
1823    8B 56 00                  MOV         DX,word ptr [BP] 
1826    9A 00 00 00 00            CALL        strstr_ 
182B    89 C1                     MOV         CX,AX 
182D    85 D2                     TEST        DX,DX 
182F    75 04                     JNE         L$328 
1831    85 C0                     TEST        AX,AX 
1833    74 65                     JE          L$335 
1835                          L$328:
1835    BB 3F 00                  MOV         BX,0x003f 
1838    89 F0                     MOV         AX,SI 
183A    8B 56 00                  MOV         DX,word ptr [BP] 
183D    9A 00 00 00 00            CALL        strchr_ 
1842    85 D2                     TEST        DX,DX 
1844    75 04                     JNE         L$329 
1846    85 C0                     TEST        AX,AX 
1848    74 04                     JE          L$330 
184A                          L$329:
184A    39 C1                     CMP         CX,AX 
184C    73 4C                     JAE         L$335 
184E                          L$330:
184E    89 F3                     MOV         BX,SI 
1850    8B 4E 00                  MOV         CX,word ptr [BP] 
1853    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1856    8C D2                     MOV         DX,SS 
1858    9A 00 00 00 00            CALL        strcpy_ 
185D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1860    16                        PUSH        SS 
1861    1F                        POP         DS 
1862    EB 01                     JMP         L$332 
1864                          L$331:
1864    43                        INC         BX 
1865                          L$332:
1865    8A 07                     MOV         AL,byte ptr [BX] 
1867    84 C0                     TEST        AL,AL 
1869    74 09                     JE          L$333 
186B    3C 5C                     CMP         AL,0x5c 
186D    75 F5                     JNE         L$331 
186F    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1872    EB F0                     JMP         L$331 
1874                          L$333:
1874    BB 1F 00                  MOV         BX,offset L$461 
1877    B9 00 00                  MOV         CX,Form_DATA2 
187A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
187D    8C D2                     MOV         DX,SS 
187F    9A 00 00 00 00            CALL        strstr_ 
1884    89 C6                     MOV         SI,AX 
1886    85 D2                     TEST        DX,DX 
1888    75 04                     JNE         L$334 
188A    85 C0                     TEST        AX,AX 
188C    74 0F                     JE          L$336 
188E                          L$334:
188E    8D 5C 02                  LEA         BX,0x2[SI] 
1891    89 D1                     MOV         CX,DX 
1893    9A 00 00 00 00            CALL        strcpy_ 
1898    EB DA                     JMP         L$333 
189A                          L$335:
189A    E9 74 01                  JMP         L$357 
189D                          L$336:
189D    BB 23 00                  MOV         BX,offset L$462 
18A0    B9 00 00                  MOV         CX,Form_DATA2 
18A3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18A6    8C D2                     MOV         DX,SS 
18A8    9A 00 00 00 00            CALL        strstr_ 
18AD    89 46 32                  MOV         word ptr 0x32[BP],AX 
18B0    89 56 DE                  MOV         word ptr -0x22[BP],DX 
18B3    BB 28 00                  MOV         BX,offset L$463 
18B6    B9 00 00                  MOV         CX,Form_DATA2 
18B9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18BC    8C D2                     MOV         DX,SS 
18BE    9A 00 00 00 00            CALL        strstr_ 
18C3    89 C3                     MOV         BX,AX 
18C5    89 46 6C                  MOV         word ptr 0x6c[BP],AX 
18C8    85 D2                     TEST        DX,DX 
18CA    75 04                     JNE         L$337 
18CC    85 C0                     TEST        AX,AX 
18CE    74 06                     JE          L$338 
18D0                          L$337:
18D0    83 C3 03                  ADD         BX,0x0003 
18D3    89 5E 6C                  MOV         word ptr 0x6c[BP],BX 
18D6                          L$338:
18D6    83 7E DE 00               CMP         word ptr -0x22[BP],0x0000 
18DA    75 06                     JNE         L$339 
18DC    83 7E 32 00               CMP         word ptr 0x32[BP],0x0000 
18E0    74 23                     JE          L$341 
18E2                          L$339:
18E2    8B 46 32                  MOV         AX,word ptr 0x32[BP] 
18E5    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18E8    76 1B                     JBE         L$341 
18EA    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
18ED    89 C6                     MOV         SI,AX 
18EF    4E                        DEC         SI 
18F0    8E DF                     MOV         DS,DI 
18F2                          L$340:
18F2    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18F6    76 0F                     JBE         L$342 
18F8    80 3C 2F                  CMP         byte ptr [SI],0x2f 
18FB    74 0A                     JE          L$342 
18FD    3B 76 6C                  CMP         SI,word ptr 0x6c[BP] 
1900    76 05                     JBE         L$342 
1902    4E                        DEC         SI 
1903    EB ED                     JMP         L$340 
1905                          L$341:
1905    EB 6E                     JMP         L$346 
1907                          L$342:
1907    8E DF                     MOV         DS,DI 
1909    80 3C 2F                  CMP         byte ptr [SI],0x2f 
190C    75 06                     JNE         L$343 
190E    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1912    77 37                     JA          L$345 
1914                          L$343:
1914    83 7E DE 00               CMP         word ptr -0x22[BP],0x0000 
1918    75 06                     JNE         L$344 
191A    83 7E 32 00               CMP         word ptr 0x32[BP],0x0000 
191E    74 55                     JE          L$346 
1920                          L$344:
1920    8B 5E 32                  MOV         BX,word ptr 0x32[BP] 
1923    83 C3 03                  ADD         BX,0x0003 
1926    8B 4E DE                  MOV         CX,word ptr -0x22[BP] 
1929    8B 46 32                  MOV         AX,word ptr 0x32[BP] 
192C    89 CA                     MOV         DX,CX 
192E    9A 00 00 00 00            CALL        strcpy_ 
1933    BB 31 00                  MOV         BX,offset L$465 
1936    B9 00 00                  MOV         CX,Form_DATA2 
1939    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
193C    8C D2                     MOV         DX,SS 
193E    9A 00 00 00 00            CALL        strstr_ 
1943    89 46 32                  MOV         word ptr 0x32[BP],AX 
1946    89 56 DE                  MOV         word ptr -0x22[BP],DX 
1949    EB C9                     JMP         L$343 
194B                          L$345:
194B    8B 5E 32                  MOV         BX,word ptr 0x32[BP] 
194E    83 C3 03                  ADD         BX,0x0003 
1951    8B 4E DE                  MOV         CX,word ptr -0x22[BP] 
1954    89 F0                     MOV         AX,SI 
1956    89 FA                     MOV         DX,DI 
1958    9A 00 00 00 00            CALL        strcpy_ 
195D    BB 2C 00                  MOV         BX,offset L$464 
1960    B9 00 00                  MOV         CX,Form_DATA2 
1963    89 F0                     MOV         AX,SI 
1965    89 FA                     MOV         DX,DI 
1967    9A 00 00 00 00            CALL        strstr_ 
196C    89 46 32                  MOV         word ptr 0x32[BP],AX 
196F    89 56 DE                  MOV         word ptr -0x22[BP],DX 
1972    E9 61 FF                  JMP         L$338 
1975                          L$346:
1975    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1978    8C 56 F0                  MOV         word ptr -0x10[BP],SS 
197B    16                        PUSH        SS 
197C    07                        POP         ES 
197D    EB 2C                     JMP         L$352 
197F                          L$347:
197F    46                        INC         SI 
1980    83 FE 04                  CMP         SI,0x0004 
1983    7D 4E                     JGE         L$353 
1985                          L$348:
1985    89 CF                     MOV         DI,CX 
1987    01 F7                     ADD         DI,SI 
1989    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
198C    84 C0                     TEST        AL,AL 
198E    74 1A                     JE          L$351 
1990    3C 41                     CMP         AL,0x41 
1992    72 0D                     JB          L$349 
1994    3C 5A                     CMP         AL,0x5a 
1996    77 09                     JA          L$349 
1998    30 E4                     XOR         AH,AH 
199A    89 C2                     MOV         DX,AX 
199C    83 C2 20                  ADD         DX,0x0020 
199F    EB 04                     JMP         L$350 
19A1                          L$349:
19A1    30 E4                     XOR         AH,AH 
19A3    89 C2                     MOV         DX,AX 
19A5                          L$350:
19A5    3A 52 D2                  CMP         DL,byte ptr -0x2e[BP+SI] 
19A8    74 D5                     JE          L$347 
19AA                          L$351:
19AA    43                        INC         BX 
19AB                          L$352:
19AB    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
19AE    80 3F 00                  CMP         byte ptr [BX],0x00 
19B1    74 40                     JE          L$354 
19B3    89 D9                     MOV         CX,BX 
19B5    8C D8                     MOV         AX,DS 
19B7    8C 5E 64                  MOV         word ptr 0x64[BP],DS 
19BA    8D 7E D2                  LEA         DI,-0x2e[BP] 
19BD    16                        PUSH        SS 
19BE    1F                        POP         DS 
19BF    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
19C2    A5                        MOVSW       
19C3    A5                        MOVSW       
19C4    A4                        MOVSB       
19C5    8E D8                     MOV         DS,AX 
19C7    80 3F 26                  CMP         byte ptr [BX],0x26 
19CA    75 DE                     JNE         L$351 
19CC    31 F6                     XOR         SI,SI 
19CE    8E 5E 64                  MOV         DS,word ptr 0x64[BP] 
19D1    EB B2                     JMP         L$348 
19D3                          L$353:
19D3    8D 77 05                  LEA         SI,0x5[BX] 
19D6    89 F0                     MOV         AX,SI 
19D8    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
19DB    9A 00 00 00 00            CALL        strlen_ 
19E0    40                        INC         AX 
19E1    50                        PUSH        AX 
19E2    8D 47 01                  LEA         AX,0x1[BX] 
19E5    89 F3                     MOV         BX,SI 
19E7    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
19EA    89 CA                     MOV         DX,CX 
19EC    9A 00 00 00 00            CALL        memmove_ 
19F1    EB 82                     JMP         L$346 
19F3                          L$354:
19F3    BA 00 00                  MOV         DX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19F6    8C D0                     MOV         AX,SS 
19F8    50                        PUSH        AX 
19F9    52                        PUSH        DX 
19FA    31 DB                     XOR         BX,BX 
19FC                          L$355:
19FC    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
19FF    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1A02    9A 00 00 00 00            CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
1A07                          L$356:
1A07    8D A6 80 00               LEA         SP,0x80[BP] 
1A0B    5D                        POP         BP 
1A0C    5F                        POP         DI 
1A0D    5E                        POP         SI 
1A0E    59                        POP         CX 
1A0F    5B                        POP         BX 
1A10    CB                        RETF        
1A11                          L$357:
1A11    BB 36 00                  MOV         BX,offset L$466 
1A14    B9 00 00                  MOV         CX,Form_DATA2 
1A17    89 F0                     MOV         AX,SI 
1A19    8B 56 00                  MOV         DX,word ptr [BP] 
1A1C    9A 00 00 00 00            CALL        strstr_ 
1A21    3B 56 00                  CMP         DX,word ptr [BP] 
1A24    75 60                     JNE         L$362 
1A26    39 F0                     CMP         AX,SI 
1A28    75 5C                     JNE         L$362 
1A2A    BB 39 00                  MOV         BX,offset L$467 
1A2D    B9 00 00                  MOV         CX,Form_DATA2 
1A30    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A33    8C D2                     MOV         DX,SS 
1A35    9A 00 00 00 00            CALL        strcpy_ 
1A3A    89 F3                     MOV         BX,SI 
1A3C    8B 4E 00                  MOV         CX,word ptr [BP] 
1A3F    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
1A42    8C D2                     MOV         DX,SS 
1A44    9A 00 00 00 00            CALL        strcpy_ 
1A49    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A4C    16                        PUSH        SS 
1A4D    1F                        POP         DS 
1A4E    EB 01                     JMP         L$359 
1A50                          L$358:
1A50    43                        INC         BX 
1A51                          L$359:
1A51    8A 07                     MOV         AL,byte ptr [BX] 
1A53    84 C0                     TEST        AL,AL 
1A55    74 09                     JE          L$360 
1A57    3C 5C                     CMP         AL,0x5c 
1A59    75 F5                     JNE         L$358 
1A5B    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1A5E    EB F0                     JMP         L$358 
1A60                          L$360:
1A60    BB 1F 00                  MOV         BX,offset L$461 
1A63    B9 00 00                  MOV         CX,Form_DATA2 
1A66    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A69    8C D2                     MOV         DX,SS 
1A6B    9A 00 00 00 00            CALL        strstr_ 
1A70    89 C6                     MOV         SI,AX 
1A72    85 D2                     TEST        DX,DX 
1A74    75 04                     JNE         L$361 
1A76    85 C0                     TEST        AX,AX 
1A78    74 0F                     JE          L$363 
1A7A                          L$361:
1A7A    8D 5C 02                  LEA         BX,0x2[SI] 
1A7D    89 D1                     MOV         CX,DX 
1A7F    9A 00 00 00 00            CALL        strcpy_ 
1A84    EB DA                     JMP         L$360 
1A86                          L$362:
1A86    E9 5A 01                  JMP         L$382 
1A89                          L$363:
1A89    BB 23 00                  MOV         BX,offset L$462 
1A8C    B9 00 00                  MOV         CX,Form_DATA2 
1A8F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A92    8C D2                     MOV         DX,SS 
1A94    9A 00 00 00 00            CALL        strstr_ 
1A99    89 46 3C                  MOV         word ptr 0x3c[BP],AX 
1A9C    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1A9F    BB 28 00                  MOV         BX,offset L$463 
1AA2    B9 00 00                  MOV         CX,Form_DATA2 
1AA5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AA8    8C D2                     MOV         DX,SS 
1AAA    9A 00 00 00 00            CALL        strstr_ 
1AAF    89 C3                     MOV         BX,AX 
1AB1    89 46 50                  MOV         word ptr 0x50[BP],AX 
1AB4    85 D2                     TEST        DX,DX 
1AB6    75 04                     JNE         L$364 
1AB8    85 C0                     TEST        AX,AX 
1ABA    74 06                     JE          L$365 
1ABC                          L$364:
1ABC    83 C3 03                  ADD         BX,0x0003 
1ABF    89 5E 50                  MOV         word ptr 0x50[BP],BX 
1AC2                          L$365:
1AC2    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
1AC6    75 06                     JNE         L$366 
1AC8    83 7E 3C 00               CMP         word ptr 0x3c[BP],0x0000 
1ACC    74 23                     JE          L$368 
1ACE                          L$366:
1ACE    8B 46 3C                  MOV         AX,word ptr 0x3c[BP] 
1AD1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AD4    76 1B                     JBE         L$368 
1AD6    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
1AD9    89 C6                     MOV         SI,AX 
1ADB    4E                        DEC         SI 
1ADC    8E DF                     MOV         DS,DI 
1ADE                          L$367:
1ADE    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AE2    76 0F                     JBE         L$369 
1AE4    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1AE7    74 0A                     JE          L$369 
1AE9    3B 76 50                  CMP         SI,word ptr 0x50[BP] 
1AEC    76 05                     JBE         L$369 
1AEE    4E                        DEC         SI 
1AEF    EB ED                     JMP         L$367 
1AF1                          L$368:
1AF1    EB 6E                     JMP         L$373 
1AF3                          L$369:
1AF3    8E DF                     MOV         DS,DI 
1AF5    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1AF8    75 06                     JNE         L$370 
1AFA    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AFE    77 37                     JA          L$372 
1B00                          L$370:
1B00    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
1B04    75 06                     JNE         L$371 
1B06    83 7E 3C 00               CMP         word ptr 0x3c[BP],0x0000 
1B0A    74 55                     JE          L$373 
1B0C                          L$371:
1B0C    8B 5E 3C                  MOV         BX,word ptr 0x3c[BP] 
1B0F    83 C3 03                  ADD         BX,0x0003 
1B12    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1B15    8B 46 3C                  MOV         AX,word ptr 0x3c[BP] 
1B18    89 CA                     MOV         DX,CX 
1B1A    9A 00 00 00 00            CALL        strcpy_ 
1B1F    BB 31 00                  MOV         BX,offset L$465 
1B22    B9 00 00                  MOV         CX,Form_DATA2 
1B25    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B28    8C D2                     MOV         DX,SS 
1B2A    9A 00 00 00 00            CALL        strstr_ 
1B2F    89 46 3C                  MOV         word ptr 0x3c[BP],AX 
1B32    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1B35    EB C9                     JMP         L$370 
1B37                          L$372:
1B37    8B 5E 3C                  MOV         BX,word ptr 0x3c[BP] 
1B3A    83 C3 03                  ADD         BX,0x0003 
1B3D    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1B40    89 F0                     MOV         AX,SI 
1B42    89 FA                     MOV         DX,DI 
1B44    9A 00 00 00 00            CALL        strcpy_ 
1B49    BB 2C 00                  MOV         BX,offset L$464 
1B4C    B9 00 00                  MOV         CX,Form_DATA2 
1B4F    89 F0                     MOV         AX,SI 
1B51    89 FA                     MOV         DX,DI 
1B53    9A 00 00 00 00            CALL        strstr_ 
1B58    89 46 3C                  MOV         word ptr 0x3c[BP],AX 
1B5B    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1B5E    E9 61 FF                  JMP         L$365 
1B61                          L$373:
1B61    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B64    8C 56 26                  MOV         word ptr 0x26[BP],SS 
1B67    16                        PUSH        SS 
1B68    07                        POP         ES 
1B69    EB 2C                     JMP         L$379 
1B6B                          L$374:
1B6B    46                        INC         SI 
1B6C    83 FE 04                  CMP         SI,0x0004 
1B6F    7D 51                     JGE         L$381 
1B71                          L$375:
1B71    89 CF                     MOV         DI,CX 
1B73    01 F7                     ADD         DI,SI 
1B75    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1B78    84 C0                     TEST        AL,AL 
1B7A    74 1A                     JE          L$378 
1B7C    3C 41                     CMP         AL,0x41 
1B7E    72 0D                     JB          L$376 
1B80    3C 5A                     CMP         AL,0x5a 
1B82    77 09                     JA          L$376 
1B84    30 E4                     XOR         AH,AH 
1B86    89 C2                     MOV         DX,AX 
1B88    83 C2 20                  ADD         DX,0x0020 
1B8B    EB 04                     JMP         L$377 
1B8D                          L$376:
1B8D    30 E4                     XOR         AH,AH 
1B8F    89 C2                     MOV         DX,AX 
1B91                          L$377:
1B91    3A 52 C0                  CMP         DL,byte ptr -0x40[BP+SI] 
1B94    74 D5                     JE          L$374 
1B96                          L$378:
1B96    43                        INC         BX 
1B97                          L$379:
1B97    8E 5E 26                  MOV         DS,word ptr 0x26[BP] 
1B9A    80 3F 00                  CMP         byte ptr [BX],0x00 
1B9D    75 03                     JNE         L$380 
1B9F    E9 51 FE                  JMP         L$354 
1BA2                          L$380:
1BA2    89 D9                     MOV         CX,BX 
1BA4    8C D8                     MOV         AX,DS 
1BA6    8C 5E 4C                  MOV         word ptr 0x4c[BP],DS 
1BA9    8D 7E C0                  LEA         DI,-0x40[BP] 
1BAC    16                        PUSH        SS 
1BAD    1F                        POP         DS 
1BAE    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1BB1    A5                        MOVSW       
1BB2    A5                        MOVSW       
1BB3    A4                        MOVSB       
1BB4    8E D8                     MOV         DS,AX 
1BB6    80 3F 26                  CMP         byte ptr [BX],0x26 
1BB9    75 DB                     JNE         L$378 
1BBB    31 F6                     XOR         SI,SI 
1BBD    8E 5E 4C                  MOV         DS,word ptr 0x4c[BP] 
1BC0    EB AF                     JMP         L$375 
1BC2                          L$381:
1BC2    8D 77 05                  LEA         SI,0x5[BX] 
1BC5    89 F0                     MOV         AX,SI 
1BC7    8B 56 26                  MOV         DX,word ptr 0x26[BP] 
1BCA    9A 00 00 00 00            CALL        strlen_ 
1BCF    40                        INC         AX 
1BD0    50                        PUSH        AX 
1BD1    8D 47 01                  LEA         AX,0x1[BX] 
1BD4    89 F3                     MOV         BX,SI 
1BD6    8B 4E 26                  MOV         CX,word ptr 0x26[BP] 
1BD9    89 CA                     MOV         DX,CX 
1BDB    9A 00 00 00 00            CALL        memmove_ 
1BE0    E9 7E FF                  JMP         L$373 
1BE3                          L$382:
1BE3    8E 5E 00                  MOV         DS,word ptr [BP] 
1BE6    80 3C 23                  CMP         byte ptr [SI],0x23 
1BE9    75 5B                     JNE         L$387 
1BEB    89 FB                     MOV         BX,DI 
1BED    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
1BF0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1BF3    8C D2                     MOV         DX,SS 
1BF5    9A 00 00 00 00            CALL        strcpy_ 
1BFA    BB 23 00                  MOV         BX,0x0023 
1BFD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C00    8C D2                     MOV         DX,SS 
1C02    9A 00 00 00 00            CALL        strchr_ 
1C07    89 C3                     MOV         BX,AX 
1C09    85 D2                     TEST        DX,DX 
1C0B    75 04                     JNE         L$383 
1C0D    85 C0                     TEST        AX,AX 
1C0F    74 05                     JE          L$384 
1C11                          L$383:
1C11    8E DA                     MOV         DS,DX 
1C13    C6 07 00                  MOV         byte ptr [BX],0x00 
1C16                          L$384:
1C16    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C19    8C D2                     MOV         DX,SS 
1C1B    9A 00 00 00 00            CALL        strlen_ 
1C20    8C D2                     MOV         DX,SS 
1C22    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C25    89 F3                     MOV         BX,SI 
1C27    8B 4E 00                  MOV         CX,word ptr [BP] 
1C2A    9A 00 00 00 00            CALL        strcpy_ 
1C2F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C32    16                        PUSH        SS 
1C33    1F                        POP         DS 
1C34    EB 01                     JMP         L$386 
1C36                          L$385:
1C36    43                        INC         BX 
1C37                          L$386:
1C37    8A 07                     MOV         AL,byte ptr [BX] 
1C39    84 C0                     TEST        AL,AL 
1C3B    74 0C                     JE          L$388 
1C3D    3C 5C                     CMP         AL,0x5c 
1C3F    75 F5                     JNE         L$385 
1C41    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1C44    EB F0                     JMP         L$385 
1C46                          L$387:
1C46    E9 80 01                  JMP         L$409 
1C49                          L$388:
1C49    BB 1F 00                  MOV         BX,offset L$461 
1C4C    B9 00 00                  MOV         CX,Form_DATA2 
1C4F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C52    8C D2                     MOV         DX,SS 
1C54    9A 00 00 00 00            CALL        strstr_ 
1C59    89 C6                     MOV         SI,AX 
1C5B    85 D2                     TEST        DX,DX 
1C5D    75 04                     JNE         L$389 
1C5F    85 C0                     TEST        AX,AX 
1C61    74 0C                     JE          L$390 
1C63                          L$389:
1C63    8D 5C 02                  LEA         BX,0x2[SI] 
1C66    89 D1                     MOV         CX,DX 
1C68    9A 00 00 00 00            CALL        strcpy_ 
1C6D    EB DA                     JMP         L$388 
1C6F                          L$390:
1C6F    BB 23 00                  MOV         BX,offset L$462 
1C72    B9 00 00                  MOV         CX,Form_DATA2 
1C75    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C78    8C D2                     MOV         DX,SS 
1C7A    9A 00 00 00 00            CALL        strstr_ 
1C7F    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1C82    89 56 2A                  MOV         word ptr 0x2a[BP],DX 
1C85    BB 28 00                  MOV         BX,offset L$463 
1C88    B9 00 00                  MOV         CX,Form_DATA2 
1C8B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C8E    8C D2                     MOV         DX,SS 
1C90    9A 00 00 00 00            CALL        strstr_ 
1C95    89 C3                     MOV         BX,AX 
1C97    89 46 52                  MOV         word ptr 0x52[BP],AX 
1C9A    85 D2                     TEST        DX,DX 
1C9C    75 04                     JNE         L$391 
1C9E    85 C0                     TEST        AX,AX 
1CA0    74 06                     JE          L$392 
1CA2                          L$391:
1CA2    83 C3 03                  ADD         BX,0x0003 
1CA5    89 5E 52                  MOV         word ptr 0x52[BP],BX 
1CA8                          L$392:
1CA8    83 7E 2A 00               CMP         word ptr 0x2a[BP],0x0000 
1CAC    75 06                     JNE         L$393 
1CAE    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1CB2    74 23                     JE          L$395 
1CB4                          L$393:
1CB4    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1CB7    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CBA    76 1B                     JBE         L$395 
1CBC    8B 7E 2A                  MOV         DI,word ptr 0x2a[BP] 
1CBF    89 C6                     MOV         SI,AX 
1CC1    4E                        DEC         SI 
1CC2    8E DF                     MOV         DS,DI 
1CC4                          L$394:
1CC4    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CC8    76 0F                     JBE         L$396 
1CCA    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1CCD    74 0A                     JE          L$396 
1CCF    3B 76 52                  CMP         SI,word ptr 0x52[BP] 
1CD2    76 05                     JBE         L$396 
1CD4    4E                        DEC         SI 
1CD5    EB ED                     JMP         L$394 
1CD7                          L$395:
1CD7    EB 6E                     JMP         L$400 
1CD9                          L$396:
1CD9    8E DF                     MOV         DS,DI 
1CDB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1CDE    75 06                     JNE         L$397 
1CE0    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CE4    77 37                     JA          L$399 
1CE6                          L$397:
1CE6    83 7E 2A 00               CMP         word ptr 0x2a[BP],0x0000 
1CEA    75 06                     JNE         L$398 
1CEC    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1CF0    74 55                     JE          L$400 
1CF2                          L$398:
1CF2    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1CF5    83 C3 03                  ADD         BX,0x0003 
1CF8    8B 4E 2A                  MOV         CX,word ptr 0x2a[BP] 
1CFB    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1CFE    89 CA                     MOV         DX,CX 
1D00    9A 00 00 00 00            CALL        strcpy_ 
1D05    BB 31 00                  MOV         BX,offset L$465 
1D08    B9 00 00                  MOV         CX,Form_DATA2 
1D0B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D0E    8C D2                     MOV         DX,SS 
1D10    9A 00 00 00 00            CALL        strstr_ 
1D15    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1D18    89 56 2A                  MOV         word ptr 0x2a[BP],DX 
1D1B    EB C9                     JMP         L$397 
1D1D                          L$399:
1D1D    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1D20    83 C3 03                  ADD         BX,0x0003 
1D23    8B 4E 2A                  MOV         CX,word ptr 0x2a[BP] 
1D26    89 F0                     MOV         AX,SI 
1D28    89 FA                     MOV         DX,DI 
1D2A    9A 00 00 00 00            CALL        strcpy_ 
1D2F    BB 2C 00                  MOV         BX,offset L$464 
1D32    B9 00 00                  MOV         CX,Form_DATA2 
1D35    89 F0                     MOV         AX,SI 
1D37    89 FA                     MOV         DX,DI 
1D39    9A 00 00 00 00            CALL        strstr_ 
1D3E    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1D41    89 56 2A                  MOV         word ptr 0x2a[BP],DX 
1D44    E9 61 FF                  JMP         L$392 
1D47                          L$400:
1D47    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D4A    8C 56 10                  MOV         word ptr 0x10[BP],SS 
1D4D    16                        PUSH        SS 
1D4E    07                        POP         ES 
1D4F    EB 2C                     JMP         L$406 
1D51                          L$401:
1D51    46                        INC         SI 
1D52    83 FE 04                  CMP         SI,0x0004 
1D55    7D 51                     JGE         L$408 
1D57                          L$402:
1D57    89 CF                     MOV         DI,CX 
1D59    01 F7                     ADD         DI,SI 
1D5B    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1D5E    84 C0                     TEST        AL,AL 
1D60    74 1A                     JE          L$405 
1D62    3C 41                     CMP         AL,0x41 
1D64    72 0D                     JB          L$403 
1D66    3C 5A                     CMP         AL,0x5a 
1D68    77 09                     JA          L$403 
1D6A    30 E4                     XOR         AH,AH 
1D6C    89 C2                     MOV         DX,AX 
1D6E    83 C2 20                  ADD         DX,0x0020 
1D71    EB 04                     JMP         L$404 
1D73                          L$403:
1D73    30 E4                     XOR         AH,AH 
1D75    89 C2                     MOV         DX,AX 
1D77                          L$404:
1D77    3A 52 9C                  CMP         DL,byte ptr -0x64[BP+SI] 
1D7A    74 D5                     JE          L$401 
1D7C                          L$405:
1D7C    43                        INC         BX 
1D7D                          L$406:
1D7D    8E 5E 10                  MOV         DS,word ptr 0x10[BP] 
1D80    80 3F 00                  CMP         byte ptr [BX],0x00 
1D83    75 03                     JNE         L$407 
1D85    E9 6B FC                  JMP         L$354 
1D88                          L$407:
1D88    89 D9                     MOV         CX,BX 
1D8A    8C D8                     MOV         AX,DS 
1D8C    8C 5E 70                  MOV         word ptr 0x70[BP],DS 
1D8F    8D 7E 9C                  LEA         DI,-0x64[BP] 
1D92    16                        PUSH        SS 
1D93    1F                        POP         DS 
1D94    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1D97    A5                        MOVSW       
1D98    A5                        MOVSW       
1D99    A4                        MOVSB       
1D9A    8E D8                     MOV         DS,AX 
1D9C    80 3F 26                  CMP         byte ptr [BX],0x26 
1D9F    75 DB                     JNE         L$405 
1DA1    31 F6                     XOR         SI,SI 
1DA3    8E 5E 70                  MOV         DS,word ptr 0x70[BP] 
1DA6    EB AF                     JMP         L$402 
1DA8                          L$408:
1DA8    8D 77 05                  LEA         SI,0x5[BX] 
1DAB    89 F0                     MOV         AX,SI 
1DAD    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
1DB0    9A 00 00 00 00            CALL        strlen_ 
1DB5    40                        INC         AX 
1DB6    50                        PUSH        AX 
1DB7    8D 47 01                  LEA         AX,0x1[BX] 
1DBA    89 F3                     MOV         BX,SI 
1DBC    8B 4E 10                  MOV         CX,word ptr 0x10[BP] 
1DBF    89 CA                     MOV         DX,CX 
1DC1    9A 00 00 00 00            CALL        memmove_ 
1DC6    E9 7E FF                  JMP         L$400 
1DC9                          L$409:
1DC9    BB 3F 00                  MOV         BX,0x003f 
1DCC    89 F8                     MOV         AX,DI 
1DCE    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1DD1    9A 00 00 00 00            CALL        strchr_ 
1DD6    89 C1                     MOV         CX,AX 
1DD8    85 D2                     TEST        DX,DX 
1DDA    75 04                     JNE         L$410 
1DDC    85 C0                     TEST        AX,AX 
1DDE    74 3C                     JE          L$414 
1DE0                          L$410:
1DE0    BB 2F 00                  MOV         BX,0x002f 
1DE3    89 F8                     MOV         AX,DI 
1DE5    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1DE8    9A 00 00 00 00            CALL        strchr_ 
1DED                          L$411:
1DED    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1DF0    89 56 04                  MOV         word ptr 0x4[BP],DX 
1DF3    83 7E 04 00               CMP         word ptr 0x4[BP],0x0000 
1DF7    75 06                     JNE         L$412 
1DF9    83 7E E8 00               CMP         word ptr -0x18[BP],0x0000 
1DFD    74 3D                     JE          L$416 
1DFF                          L$412:
1DFF    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1E02    40                        INC         AX 
1E03    BB 2F 00                  MOV         BX,0x002f 
1E06    8B 56 04                  MOV         DX,word ptr 0x4[BP] 
1E09    9A 00 00 00 00            CALL        strchr_ 
1E0E    85 D2                     TEST        DX,DX 
1E10    75 04                     JNE         L$413 
1E12    85 C0                     TEST        AX,AX 
1E14    74 5E                     JE          L$419 
1E16                          L$413:
1E16    39 C8                     CMP         AX,CX 
1E18    73 5A                     JAE         L$419 
1E1A    EB D1                     JMP         L$411 
1E1C                          L$414:
1E1C    BB 3F 00                  MOV         BX,offset L$468 
1E1F    B9 00 00                  MOV         CX,Form_DATA2 
1E22    89 F8                     MOV         AX,DI 
1E24    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1E27    9A 00 00 00 00            CALL        strstr_ 
1E2C    85 D2                     TEST        DX,DX 
1E2E    75 04                     JNE         L$415 
1E30    85 C0                     TEST        AX,AX 
1E32    74 0A                     JE          L$417 
1E34                          L$415:
1E34    05 03 00                  ADD         AX,0x0003 
1E37    BB 2F 00                  MOV         BX,0x002f 
1E3A    EB 0A                     JMP         L$418 
1E3C                          L$416:
1E3C    EB 36                     JMP         L$419 
1E3E                          L$417:
1E3E    BB 2F 00                  MOV         BX,0x002f 
1E41    89 F8                     MOV         AX,DI 
1E43    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1E46                          L$418:
1E46    9A 00 00 00 00            CALL        strrchr_ 
1E4B    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1E4E    89 56 04                  MOV         word ptr 0x4[BP],DX 
1E51    83 7E 04 00               CMP         word ptr 0x4[BP],0x0000 
1E55    75 1D                     JNE         L$419 
1E57    83 7E E8 00               CMP         word ptr -0x18[BP],0x0000 
1E5B    75 17                     JNE         L$419 
1E5D    89 F8                     MOV         AX,DI 
1E5F    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1E62    9A 00 00 00 00            CALL        strlen_ 
1E67    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1E6A    89 56 04                  MOV         word ptr 0x4[BP],DX 
1E6D    89 FA                     MOV         DX,DI 
1E6F    01 C2                     ADD         DX,AX 
1E71    89 56 E8                  MOV         word ptr -0x18[BP],DX 
1E74                          L$419:
1E74    8E 5E 00                  MOV         DS,word ptr [BP] 
1E77    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1E7A    75 3C                     JNE         L$424 
1E7C    8E 5E 00                  MOV         DS,word ptr [BP] 
1E7F                          L$420:
1E7F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1E82    75 03                     JNE         L$421 
1E84    46                        INC         SI 
1E85    EB F8                     JMP         L$420 
1E87                          L$421:
1E87    BB 43 00                  MOV         BX,offset L$469 
1E8A    B9 00 00                  MOV         CX,Form_DATA2 
1E8D    89 F8                     MOV         AX,DI 
1E8F    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1E92    9A 00 00 00 00            CALL        strstr_ 
1E97    85 D2                     TEST        DX,DX 
1E99    75 04                     JNE         L$422 
1E9B    85 C0                     TEST        AX,AX 
1E9D    74 19                     JE          L$424 
1E9F                          L$422:
1E9F    05 03 00                  ADD         AX,0x0003 
1EA2    BB 2F 00                  MOV         BX,0x002f 
1EA5    9A 00 00 00 00            CALL        strchr_ 
1EAA    85 D2                     TEST        DX,DX 
1EAC    75 04                     JNE         L$423 
1EAE    85 C0                     TEST        AX,AX 
1EB0    74 06                     JE          L$424 
1EB2                          L$423:
1EB2    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1EB5    89 56 04                  MOV         word ptr 0x4[BP],DX 
1EB8                          L$424:
1EB8    83 7E 04 00               CMP         word ptr 0x4[BP],0x0000 
1EBC    75 06                     JNE         L$425 
1EBE    83 7E E8 00               CMP         word ptr -0x18[BP],0x0000 
1EC2    74 3A                     JE          L$430 
1EC4                          L$425:
1EC4    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1EC7    16                        PUSH        SS 
1EC8    1F                        POP         DS 
1EC9    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1ECC    8E C2                     MOV         ES,DX 
1ECE    EB 08                     JMP         L$427 
1ED0                          L$426:
1ED0    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1ED3    88 07                     MOV         byte ptr [BX],AL 
1ED5    89 CB                     MOV         BX,CX 
1ED7    47                        INC         DI 
1ED8                          L$427:
1ED8    8D 4F 01                  LEA         CX,0x1[BX] 
1EDB    3B 56 04                  CMP         DX,word ptr 0x4[BP] 
1EDE    75 F0                     JNE         L$426 
1EE0    3B 7E E8                  CMP         DI,word ptr -0x18[BP] 
1EE3    75 EB                     JNE         L$426 
1EE5    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1EE8    8E 46 00                  MOV         ES,word ptr [BP] 
1EEB    89 CB                     MOV         BX,CX 
1EED    EB 04                     JMP         L$429 
1EEF                          L$428:
1EEF    88 07                     MOV         byte ptr [BX],AL 
1EF1    43                        INC         BX 
1EF2    46                        INC         SI 
1EF3                          L$429:
1EF3    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1EF6    84 C0                     TEST        AL,AL 
1EF8    75 F5                     JNE         L$428 
1EFA    88 07                     MOV         byte ptr [BX],AL 
1EFC    EB 1F                     JMP         L$431 
1EFE                          L$430:
1EFE    BB 47 00                  MOV         BX,offset L$470 
1F01    B9 00 00                  MOV         CX,Form_DATA2 
1F04    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1F07    8C D2                     MOV         DX,SS 
1F09    9A 00 00 00 00            CALL        strcpy_ 
1F0E    89 F3                     MOV         BX,SI 
1F10    8B 4E 00                  MOV         CX,word ptr [BP] 
1F13    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
1F16    8C D2                     MOV         DX,SS 
1F18    9A 00 00 00 00            CALL        strcpy_ 
1F1D                          L$431:
1F1D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1F20    16                        PUSH        SS 
1F21    1F                        POP         DS 
1F22    EB 01                     JMP         L$433 
1F24                          L$432:
1F24    43                        INC         BX 
1F25                          L$433:
1F25    8A 07                     MOV         AL,byte ptr [BX] 
1F27    84 C0                     TEST        AL,AL 
1F29    74 09                     JE          L$434 
1F2B    3C 5C                     CMP         AL,0x5c 
1F2D    75 F5                     JNE         L$432 
1F2F    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1F32    EB F0                     JMP         L$432 
1F34                          L$434:
1F34    BB 1F 00                  MOV         BX,offset L$461 
1F37    B9 00 00                  MOV         CX,Form_DATA2 
1F3A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1F3D    8C D2                     MOV         DX,SS 
1F3F    9A 00 00 00 00            CALL        strstr_ 
1F44    89 C6                     MOV         SI,AX 
1F46    85 D2                     TEST        DX,DX 
1F48    75 04                     JNE         L$435 
1F4A    85 C0                     TEST        AX,AX 
1F4C    74 0C                     JE          L$436 
1F4E                          L$435:
1F4E    8D 5C 02                  LEA         BX,0x2[SI] 
1F51    89 D1                     MOV         CX,DX 
1F53    9A 00 00 00 00            CALL        strcpy_ 
1F58    EB DA                     JMP         L$434 
1F5A                          L$436:
1F5A    BB 23 00                  MOV         BX,offset L$462 
1F5D    B9 00 00                  MOV         CX,Form_DATA2 
1F60    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1F63    8C D2                     MOV         DX,SS 
1F65    9A 00 00 00 00            CALL        strstr_ 
1F6A    89 46 0A                  MOV         word ptr 0xa[BP],AX 
1F6D    89 56 0C                  MOV         word ptr 0xc[BP],DX 
1F70    BB 28 00                  MOV         BX,offset L$463 
1F73    B9 00 00                  MOV         CX,Form_DATA2 
1F76    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1F79    8C D2                     MOV         DX,SS 
1F7B    9A 00 00 00 00            CALL        strstr_ 
1F80    89 C3                     MOV         BX,AX 
1F82    89 46 58                  MOV         word ptr 0x58[BP],AX 
1F85    85 D2                     TEST        DX,DX 
1F87    75 04                     JNE         L$437 
1F89    85 C0                     TEST        AX,AX 
1F8B    74 06                     JE          L$438 
1F8D                          L$437:
1F8D    83 C3 03                  ADD         BX,0x0003 
1F90    89 5E 58                  MOV         word ptr 0x58[BP],BX 
1F93                          L$438:
1F93    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
1F97    75 06                     JNE         L$439 
1F99    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
1F9D    74 23                     JE          L$441 
1F9F                          L$439:
1F9F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1FA2    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1FA5    76 1B                     JBE         L$441 
1FA7    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
1FAA    89 C6                     MOV         SI,AX 
1FAC    4E                        DEC         SI 
1FAD    8E DF                     MOV         DS,DI 
1FAF                          L$440:
1FAF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1FB3    76 0F                     JBE         L$442 
1FB5    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1FB8    74 0A                     JE          L$442 
1FBA    3B 76 58                  CMP         SI,word ptr 0x58[BP] 
1FBD    76 05                     JBE         L$442 
1FBF    4E                        DEC         SI 
1FC0    EB ED                     JMP         L$440 
1FC2                          L$441:
1FC2    EB 6E                     JMP         L$446 
1FC4                          L$442:
1FC4    8E DF                     MOV         DS,DI 
1FC6    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1FC9    75 06                     JNE         L$443 
1FCB    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1FCF    77 37                     JA          L$445 
1FD1                          L$443:
1FD1    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
1FD5    75 06                     JNE         L$444 
1FD7    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
1FDB    74 55                     JE          L$446 
1FDD                          L$444:
1FDD    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1FE0    83 C3 03                  ADD         BX,0x0003 
1FE3    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1FE6    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1FE9    89 CA                     MOV         DX,CX 
1FEB    9A 00 00 00 00            CALL        strcpy_ 
1FF0    BB 31 00                  MOV         BX,offset L$465 
1FF3    B9 00 00                  MOV         CX,Form_DATA2 
1FF6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1FF9    8C D2                     MOV         DX,SS 
1FFB    9A 00 00 00 00            CALL        strstr_ 
2000    89 46 0A                  MOV         word ptr 0xa[BP],AX 
2003    89 56 0C                  MOV         word ptr 0xc[BP],DX 
2006    EB C9                     JMP         L$443 
2008                          L$445:
2008    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
200B    83 C3 03                  ADD         BX,0x0003 
200E    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2011    89 F0                     MOV         AX,SI 
2013    89 FA                     MOV         DX,DI 
2015    9A 00 00 00 00            CALL        strcpy_ 
201A    BB 2C 00                  MOV         BX,offset L$464 
201D    B9 00 00                  MOV         CX,Form_DATA2 
2020    89 F0                     MOV         AX,SI 
2022    89 FA                     MOV         DX,DI 
2024    9A 00 00 00 00            CALL        strstr_ 
2029    89 46 0A                  MOV         word ptr 0xa[BP],AX 
202C    89 56 0C                  MOV         word ptr 0xc[BP],DX 
202F    E9 61 FF                  JMP         L$438 
2032                          L$446:
2032    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2035    8C 56 12                  MOV         word ptr 0x12[BP],SS 
2038    16                        PUSH        SS 
2039    07                        POP         ES 
203A    EB 2C                     JMP         L$452 
203C                          L$447:
203C    46                        INC         SI 
203D    83 FE 04                  CMP         SI,0x0004 
2040    7D 51                     JGE         L$454 
2042                          L$448:
2042    89 CF                     MOV         DI,CX 
2044    01 F7                     ADD         DI,SI 
2046    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2049    84 C0                     TEST        AL,AL 
204B    74 1A                     JE          L$451 
204D    3C 41                     CMP         AL,0x41 
204F    72 0D                     JB          L$449 
2051    3C 5A                     CMP         AL,0x5a 
2053    77 09                     JA          L$449 
2055    30 E4                     XOR         AH,AH 
2057    89 C2                     MOV         DX,AX 
2059    83 C2 20                  ADD         DX,0x0020 
205C    EB 04                     JMP         L$450 
205E                          L$449:
205E    30 E4                     XOR         AH,AH 
2060    89 C2                     MOV         DX,AX 
2062                          L$450:
2062    3A 52 B4                  CMP         DL,byte ptr -0x4c[BP+SI] 
2065    74 D5                     JE          L$447 
2067                          L$451:
2067    43                        INC         BX 
2068                          L$452:
2068    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
206B    80 3F 00                  CMP         byte ptr [BX],0x00 
206E    75 03                     JNE         L$453 
2070    E9 80 F9                  JMP         L$354 
2073                          L$453:
2073    89 D9                     MOV         CX,BX 
2075    8C D8                     MOV         AX,DS 
2077    8C 5E 4A                  MOV         word ptr 0x4a[BP],DS 
207A    8D 7E B4                  LEA         DI,-0x4c[BP] 
207D    16                        PUSH        SS 
207E    1F                        POP         DS 
207F    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2082    A5                        MOVSW       
2083    A5                        MOVSW       
2084    A4                        MOVSB       
2085    8E D8                     MOV         DS,AX 
2087    80 3F 26                  CMP         byte ptr [BX],0x26 
208A    75 DB                     JNE         L$451 
208C    31 F6                     XOR         SI,SI 
208E    8E 5E 4A                  MOV         DS,word ptr 0x4a[BP] 
2091    EB AF                     JMP         L$448 
2093                          L$454:
2093    8D 77 05                  LEA         SI,0x5[BX] 
2096    89 F0                     MOV         AX,SI 
2098    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
209B    9A 00 00 00 00            CALL        strlen_ 
20A0    40                        INC         AX 
20A1    50                        PUSH        AX 
20A2    8D 47 01                  LEA         AX,0x1[BX] 
20A5    89 F3                     MOV         BX,SI 
20A7    8B 4E 12                  MOV         CX,word ptr 0x12[BP] 
20AA    89 CA                     MOV         DX,CX 
20AC    9A 00 00 00 00            CALL        memmove_ 
20B1    E9 7E FF                  JMP         L$446 

Routine Size: 7182 bytes,    Routine Base: Form_TEXT + 04A6

20B4                          void far FormNode::OnSubmitButtonPressed( Node far * ):
20B4    53                        PUSH        BX 
20B5    BB 0A 00                  MOV         BX,0x000a 
20B8    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
20BD    85 D2                     TEST        DX,DX 
20BF    75 04                     JNE         L$455 
20C1    85 C0                     TEST        AX,AX 
20C3    74 04                     JE          L$456 
20C5                          L$455:
20C5    0E                        PUSH        CS 
20C6    E8 00 00                  CALL        void far FormNode::SubmitForm( Node far * ) 
20C9                          L$456:
20C9    5B                        POP         BX 
20CA    CB                        RETF        

Routine Size: 23 bytes,    Routine Base: Form_TEXT + 20B4

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	04BF 04C4 056F 0574 05A9 05AE 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			0782 0A03 0BE3 0ECE 1112 12EA 14CB 17BC 19C0 1BAF 1D95 2080 
char const far void far FormAppendUrlEncodedString( char far *, char const far *, int unsigned::.0::hex[]
			01BA 01E4 02EA 0314 
char far FormNode::void far SubmitForm( Node far * )::.h::postContentData[]
			0F0D 0F1B 
char unsigned far FormNode::void far SubmitForm( Node far * )::.h::__onceonly[]
			082B 0833 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			05D2 05DA 0F62 0F6A 180A 1812 
FormNode::Data far * far Allocator::Alloc<FormNode::Data far >()
			0001 
FormNode::Data::HiddenInput far * far Allocator::Alloc<FormNode::Data::HiddenInput far >()
			003C 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			05E0 061C 0626 0643 066C 0681 06AB 06BA 06D7 06FE 0738 07B6 0886 0895 089F 08BF 08E8 08FD 0927 0936 0953 097A 09B4 0A45 0A52 0A6B 0A77 0A84 0AA4 0ACA 0ADF 0B09 0B18 0B35 0B5C 0B96 0D11 0D59 0D68 0D72 0D8F 0DB5 0DCA 0DF4 0E03 0E20 0E47 0E81 0F70 0FAC 0FB6 0FD3 0FFC 1011 103B 104A 1067 108E 10C8 1146 1172 1181 118B 11A8 11D1 11E6 1210 121F 123C 1263 129D 132D 133A 1353 135F 136C 138C 13B2 13C7 13F1 1400 141D 1444 147E 1602 1645 1654 165E 167B 16A1 16B6 16E0 16EF 170C 1733 176D 1818 1854 185E 187B 18A4 18BA 18E6 18F4 1910 193A 1976 19F4 1A31 1A40 1A4A 1A67 1A90 1AA6 1AD2 1AE0 1AFC 1B26 1B62 1BF1 1BFE 1C17 1C23 1C30 1C50 1C76 1C8C 1CB8 1CC6 1CE2 1D0C 1D48 1EC5 1F05 1F14 1F1E 1F3B 1F61 1F77 1FA3 1FB1 1FCD 1FF7 2033 
HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions
			083A 083E 0842 0846 084A 084E 0852 0F19 0F20 0F26 0F2C 0F30 0F35 0F3C 0F46 
LinearAllocator far MemoryManager::pageAllocator
			0037 
memmove_		07AF 0A30 0C10 0EFB 113F 1317 14F8 17E9 19ED 1BDC 1DC2 20AD 
Node far * far Node::FindParentOfType( Node::Type )
			20B9 
strchr_			0606 0A57 0C20 0C37 0C58 0CF2 0F96 133F 1509 1521 1542 15E3 183E 1C03 1DD2 1DE9 1E0A 1EA6 
strcmp_			0503 055B 059F 
strcpy_			04DD 0621 065C 06F3 071B 07C5 088B 089A 08D8 096F 0997 0A4A 0A7F 0ABD 0B51 0B79 0D5E 0D6D 0DA8 0E3C 0E64 0F12 0FB1 0FEC 1083 10AB 1177 1186 11C1 1258 1280 1332 1367 13A5 1439 1461 164A 1659 1694 1728 1750 1859 1894 192F 1959 1A36 1A45 1A80 1B1B 1B45 1BF6 1C2B 1C69 1D01 1D2B 1F0A 1F19 1F54 1FEC 2016 
strlen_			00E2 0153 017A 0197 01C1 01EB 0209 0283 02AA 02C7 02F1 031E 079E 07F5 0A1F 0A70 0BFF 0CB1 0EEA 112E 1306 1358 14E7 159E 17D8 19DC 1BCB 1C1C 1DB1 1E63 209C 
strrchr_		0C95 1581 1E47 
strstr_			05EF 0648 0671 0686 0703 072B 07DB 0872 08C4 08ED 0902 097F 09A7 0AA9 0ACF 0AE4 0B61 0B89 0C76 0CDF 0D94 0DBA 0DCF 0E4C 0E74 0F7F 0FD8 1001 1016 1093 10BB 115E 11AD 11D6 11EB 1268 1290 1391 13B7 13CC 1449 1471 1561 15D0 1680 16A6 16BB 1738 1760 1827 1880 18A9 18BF 193F 1968 1A1D 1A6C 1A95 1AAB 1B2B 1B54 1C55 1C7B 1C91 1D11 1D3A 1E28 1E93 1F40 1F66 1F7C 1FFC 2025 
void far App::BeginFileDownload( char const far * )
			0581 
void far App::CancelFileDownload()
			05B1 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			1A03 
void far FormNode::AppendParameter( char far *, char const far *, char const far *, int far &, int unsigned )
			03A0 0430 
void far FormNode::BuildAddressParameterList( Node far *, char far *, int far &, int unsigned )
			0480 081A 
void far FormNode::SubmitForm( Node far * )
			20C7 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 PARA USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000211 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:
0002                          HTTPOptions far FormNode::void far SubmitForm( Node far * )::.h::postOptions:
0010                          char far FormNode::void far SubmitForm( Node far * )::.h::postContentData[]:
0210                          char unsigned far FormNode::void far SubmitForm( Node far * )::.h::__onceonly[]:

BSS Size: 529 bytes

Segment: Form_DATA1 PARA USE16 00000000 bytes

Segment: Form_DATA2 BYTE USE16 00000074 bytes
0000                          L$457:
0000    64 6F 77 6E 6C 6F 61 64 3A 2F 2F 00             download://.
000C                          L$458:
000C    70 61 74 68 00                                  path.
0011                          L$459:
0011    63 61 6E 63 65 6C 3A 2F 2F 00                   cancel://.
001B                          L$460:
001B    3A 2F 2F 00                                     ://.
001F                          L$461:
001F    2F 2E 2F 00                                     /./.
0023                          L$462:
0023    2F 2E 2E 2F 00                                  /../.
0028                          L$463:
0028    3A 2F 2F 00                                     ://.
002C                          L$464:
002C    2F 2E 2E 2F 00                                  /../.
0031                          L$465:
0031    2F 2E 2E 2F 00                                  /../.
0036                          L$466:
0036    2F 2F 00                                        //.
0039                          L$467:
0039    68 74 74 70 3A 00                               http:.
003F                          L$468:
003F    3A 2F 2F 00                                     ://.
0043                          L$469:
0043    3A 2F 2F 00                                     ://.
0047                          L$470:
0047    68 74 74 70 3A 2F 2F 00                         http://.
004F                          L$471:
004F    3F 00                                           ?.
0051                          L$472:
0051    00                                              .
0052                          L$473:
0052    61 70 70 6C 69 63 61 74 69 6F 6E 2F 78 2D 77 77 application/x-ww
0062    77 2D 66 6F 72 6D 2D 75 72 6C 65 6E 63 6F 64 65 w-form-urlencode
0072    64 00                                           d.

File contains no line numbers.
Comdat: FormNode::Data far * far Allocator::Alloc<FormNode::Data far >() SEGMENT ANY 'Form_TEXT' 0000005B bytes
0000                          FormNode::Data far * far Allocator::Alloc<FormNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 1E 00                  MOV         BX,0x001e 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$474 
0014    85 C0                     TEST        AX,AX 
0016    74 3A                     JE          L$476 
0018                          L$474:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 1E 00                  MOV         AX,0x001e 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$475 
0028    85 C0                     TEST        AX,AX 
002A    74 2A                     JE          L$477 
002C                          L$475:
002C    BB 0A 00                  MOV         BX,0x000a 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    89 C3                     MOV         BX,AX 
0036    8E DA                     MOV         DS,DX 
0038    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
003D    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
0042    C6 47 18 00               MOV         byte ptr 0x18[BX],0x00 
0046    C7 47 1A 00 00            MOV         word ptr 0x1a[BX],0x0000 
004B    C7 47 1C 00 00            MOV         word ptr 0x1c[BX],0x0000 
0050    EB 04                     JMP         L$477 
0052                          L$476:
0052    31 C0                     XOR         AX,AX 
0054    31 D2                     XOR         DX,DX 
0056                          L$477:
0056    5F                        POP         DI 
0057    5E                        POP         SI 
0058    59                        POP         CX 
0059    5B                        POP         BX 
005A    CB                        RETF        

Routine Size: 91 bytes,    Routine Base: W?Alloc$::1f$Data$:FormNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

File contains no line numbers.
Comdat: FormNode::Data::HiddenInput far * far Allocator::Alloc<FormNode::Data::HiddenInput far >() SEGMENT ANY 'Form_TEXT' 0000002F bytes
0000                          FormNode::Data::HiddenInput far * far Allocator::Alloc<FormNode::Data::HiddenInput far >():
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
0012    75 04                     JNE         L$478 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$479 
0018                          L$478:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$480 
0026                          L$479:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$480:
002A    5F                        POP         DI 
002B    5E                        POP         SI 
002C    59                        POP         CX 
002D    5B                        POP         BX 
002E    CB                        RETF        

Routine Size: 47 bytes,    Routine Base: W?Alloc$::1f$HiddenInput$:Data$:FormNode$$:Allocator$f()pf$1:2:3$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void far * far operator new( int unsigned, void far * )
			0020 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Form_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$481 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$482 
0018                          L$481:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$483 
0026                          L$482:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$483:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Form_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$484 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$485 
0018                          L$484:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$486 
0026                          L$485:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$486:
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

Comdat: char const far void far FormAppendUrlEncodedString( char far *, char const far *, int unsigned::.0::hex[] SEGMENT ANY 'DGROUP:CONST2' 00000011 bytes
0000                          char const far void far FormAppendUrlEncodedString( char far *, char const far *, int unsigned::.0::hex[]:
0000    30 31 32 33 34 35 36 37 38 39 41 42 43 44 45 46 0123456789ABCDEF
0010    00                                              .

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000005 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00                                  amp;.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
FormNode::Data far * far FormNode::Construct( Allocator far & )
			Form_TEXT		00000000
void far FormNode::AddHiddenInput( Node far *, char far *, char far * )
			Form_TEXT		00000005
void far FormNode::AppendParameter( char far *, char const far *, char const far *, int far &, int unsigned )
			Form_TEXT		000000B2
void far FormNode::BuildAddressParameterList( Node far *, char far *, int far &, int unsigned )
			Form_TEXT		00000345
void far FormNode::OnSubmitButtonPressed( Node far * )
			Form_TEXT		000020B4
void far FormNode::SubmitForm( Node far * )
			Form_TEXT		000004A6
