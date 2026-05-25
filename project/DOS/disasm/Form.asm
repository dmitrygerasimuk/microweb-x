Module: F:\DOS\MICROWEB\dev\src\Nodes\Form.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Form_TEXT BYTE USE16 00002254 bytes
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

04A6                          void far FormNode::BuildLooseParameterList( Node far *, Node far *, char far *, int far &, int unsigned ):
04A6    56                        PUSH        SI 
04A7    57                        PUSH        DI 
04A8    55                        PUSH        BP 
04A9    89 E5                     MOV         BP,SP 
04AB    50                        PUSH        AX 
04AC    50                        PUSH        AX 
04AD    53                        PUSH        BX 
04AE    89 CF                     MOV         DI,CX 
04B0    85 D2                     TEST        DX,DX 
04B2    75 07                     JNE         L$58 
04B4    85 C0                     TEST        AX,AX 
04B6    75 03                     JNE         L$58 
04B8                          L$57:
04B8    E9 82 FE                  JMP         L$35 
04BB                          L$58:
04BB    85 C9                     TEST        CX,CX 
04BD    75 04                     JNE         L$59 
04BF    85 DB                     TEST        BX,BX 
04C1    74 F5                     JE          L$57 
04C3                          L$59:
04C3    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
04C7    E9 AD 00                  JMP         L$73 
04CA                          L$60:
04CA    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
04CE    74 5E                     JE          L$66 
04D0    8E D8                     MOV         DS,AX 
04D2    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
04D5    24 7F                     AND         AL,0x7f 
04D7    34 C0                     XOR         AL,0xc0 
04D9    04 40                     ADD         AL,0x40 
04DB    3C 0A                     CMP         AL,0x0a 
04DD    74 D9                     JE          L$57 
04DF    BB 0A 00                  MOV         BX,0x000a 
04E2    89 F0                     MOV         AX,SI 
04E4    8C DA                     MOV         DX,DS 
04E6    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
04EB    85 D2                     TEST        DX,DX 
04ED    75 04                     JNE         L$61 
04EF    85 C0                     TEST        AX,AX 
04F1    74 09                     JE          L$62 
04F3                          L$61:
04F3    39 FA                     CMP         DX,DI 
04F5    75 37                     JNE         L$66 
04F7    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
04FA    75 32                     JNE         L$66 
04FC                          L$62:
04FC    E9 C3 00                  JMP         L$79 
04FF                          L$63:
04FF    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
0502    8B 54 1C                  MOV         DX,word ptr 0x1c[SI] 
0505    85 D2                     TEST        DX,DX 
0507    75 04                     JNE         L$64 
0509    85 C0                     TEST        AX,AX 
050B    74 60                     JE          L$72 
050D                          L$64:
050D    8B 44 14                  MOV         AX,word ptr 0x14[SI] 
0510    8B 54 16                  MOV         DX,word ptr 0x16[SI] 
0513    85 D2                     TEST        DX,DX 
0515    75 04                     JNE         L$65 
0517    85 C0                     TEST        AX,AX 
0519    74 52                     JE          L$72 
051B                          L$65:
051B    FF 76 12                  PUSH        word ptr 0x12[BP] 
051E    FF 76 10                  PUSH        word ptr 0x10[BP] 
0521    FF 76 0E                  PUSH        word ptr 0xe[BP] 
0524    52                        PUSH        DX 
0525    50                        PUSH        AX 
0526    8B 5C 1A                  MOV         BX,word ptr 0x1a[SI] 
0529    8B 4C 1C                  MOV         CX,word ptr 0x1c[SI] 
052C    EB 35                     JMP         L$71 
052E                          L$66:
052E    EB 3D                     JMP         L$72 
0530                          L$67:
0530    80 7C 1E 00               CMP         byte ptr 0x1e[SI],0x00 
0534    74 37                     JE          L$72 
0536    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
0539    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
053C    85 C0                     TEST        AX,AX 
053E    75 04                     JNE         L$68 
0540    85 D2                     TEST        DX,DX 
0542    74 29                     JE          L$72 
0544                          L$68:
0544    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
0547    8B 54 1A                  MOV         DX,word ptr 0x1a[SI] 
054A    85 D2                     TEST        DX,DX 
054C    75 04                     JNE         L$69 
054E    85 C0                     TEST        AX,AX 
0550    74 1B                     JE          L$72 
0552                          L$69:
0552    FF 76 12                  PUSH        word ptr 0x12[BP] 
0555    FF 76 10                  PUSH        word ptr 0x10[BP] 
0558    FF 76 0E                  PUSH        word ptr 0xe[BP] 
055B    52                        PUSH        DX 
055C    50                        PUSH        AX 
055D                          L$70:
055D    8B 5C 14                  MOV         BX,word ptr 0x14[SI] 
0560    8B 4C 16                  MOV         CX,word ptr 0x16[SI] 
0563                          L$71:
0563    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0566    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0569    0E                        PUSH        CS 
056A    E8 00 00                  CALL        void far FormNode::AppendParameter( char far *, char const far *, char const far *, int far &, int unsigned ) 
056D                          L$72:
056D    89 F0                     MOV         AX,SI 
056F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0572    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0577                          L$73:
0577    89 C6                     MOV         SI,AX 
0579    89 56 FC                  MOV         word ptr -0x4[BP],DX 
057C    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
057F    85 C0                     TEST        AX,AX 
0581    75 07                     JNE         L$74 
0583    85 F6                     TEST        SI,SI 
0585    75 03                     JNE         L$74 
0587    E9 B3 FD                  JMP         L$35 
058A                          L$74:
058A    39 C7                     CMP         DI,AX 
058C    74 03                     JE          L$76 
058E                          L$75:
058E    E9 39 FF                  JMP         L$60 
0591                          L$76:
0591    3B 76 FA                  CMP         SI,word ptr -0x6[BP] 
0594    75 F8                     JNE         L$75 
0596    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
059A    EB D1                     JMP         L$72 
059C                          L$77:
059C    8B 54 1C                  MOV         DX,word ptr 0x1c[SI] 
059F    8B 44 1E                  MOV         AX,word ptr 0x1e[SI] 
05A2    85 C0                     TEST        AX,AX 
05A4    75 04                     JNE         L$78 
05A6    85 D2                     TEST        DX,DX 
05A8    74 C3                     JE          L$72 
05AA                          L$78:
05AA    FF 76 12                  PUSH        word ptr 0x12[BP] 
05AD    FF 76 10                  PUSH        word ptr 0x10[BP] 
05B0    FF 76 0E                  PUSH        word ptr 0xe[BP] 
05B3    89 D3                     MOV         BX,DX 
05B5    8E D8                     MOV         DS,AX 
05B7    FF 77 16                  PUSH        word ptr 0x16[BX] 
05BA    FF 77 14                  PUSH        word ptr 0x14[BX] 
05BD    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
05C0    EB 9B                     JMP         L$70 
05C2                          L$79:
05C2    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
05C5    8A 5C 02                  MOV         BL,byte ptr 0x2[SI] 
05C8    80 E3 7F                  AND         BL,0x7f 
05CB    80 F3 C0                  XOR         BL,0xc0 
05CE    80 C3 40                  ADD         BL,0x40 
05D1    80 FB 14                  CMP         BL,0x14 
05D4    75 03                     JNE         L$80 
05D6    E9 57 FF                  JMP         L$67 
05D9                          L$80:
05D9    80 FB 10                  CMP         BL,0x10 
05DC    74 BE                     JE          L$77 
05DE    80 FB 09                  CMP         BL,0x09 
05E1    75 8A                     JNE         L$72 
05E3    E9 19 FF                  JMP         L$63 

Routine Size: 320 bytes,    Routine Base: Form_TEXT + 04A6

05E6                          void far FormNode::SubmitForm( Node far * ):
05E6    53                        PUSH        BX 
05E7    51                        PUSH        CX 
05E8    56                        PUSH        SI 
05E9    57                        PUSH        DI 
05EA    55                        PUSH        BP 
05EB    89 E5                     MOV         BP,SP 
05ED    81 EC F0 02               SUB         SP,0x02f0 
05F1    50                        PUSH        AX 
05F2    52                        PUSH        DX 
05F3    81 ED 80 00               SUB         BP,0x0080 
05F7    89 46 50                  MOV         word ptr 0x50[BP],AX 
05FA    89 56 54                  MOV         word ptr 0x54[BP],DX 
05FD    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0601    36 8B 3E 02 00            MOV         DI,word ptr SS:App far * far App::app+0x2 
0606    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0609    89 7E D8                  MOV         word ptr -0x28[BP],DI 
060C    05 26 1D                  ADD         AX,0x1d26 
060F    89 46 7A                  MOV         word ptr 0x7a[BP],AX 
0612    89 C3                     MOV         BX,AX 
0614    89 F9                     MOV         CX,DI 
0616    8C D2                     MOV         DX,SS 
0618    8D 86 90 FD               LEA         AX,-0x270[BP] 
061C    9A 00 00 00 00            CALL        strcpy_ 
0621    8E 9E 8C FD               MOV         DS,word ptr -0x274[BP] 
0625    8B 9E 8E FD               MOV         BX,word ptr -0x272[BP] 
0629    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
062C    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
062F    85 D2                     TEST        DX,DX 
0631    75 04                     JNE         L$81 
0633    85 C0                     TEST        AX,AX 
0635    74 2A                     JE          L$82 
0637                          L$81:
0637    89 C6                     MOV         SI,AX 
0639    8E DA                     MOV         DS,DX 
063B    80 3C 00                  CMP         byte ptr [SI],0x00 
063E    74 21                     JE          L$82 
0640    BB 00 00                  MOV         BX,offset L$482 
0643    B9 00 00                  MOV         CX,Form_DATA2 
0646    9A 00 00 00 00            CALL        strcmp_ 
064B    85 C0                     TEST        AX,AX 
064D    75 15                     JNE         L$83 
064F    8E 9E 8C FD               MOV         DS,word ptr -0x274[BP] 
0653    8B 9E 8E FD               MOV         BX,word ptr -0x272[BP] 
0657    83 C3 11                  ADD         BX,0x0011 
065A    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
065D    8B 1F                     MOV         BX,word ptr [BX] 
065F    EB 12                     JMP         L$85 
0661                          L$82:
0661    E9 AC 02                  JMP         L$118 
0664                          L$83:
0664    EB 68                     JMP         L$88 
0666                          L$84:
0666    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
0669    83 C6 0E                  ADD         SI,0x000e 
066C    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
066F    30 E4                     XOR         AH,AH 
0671    8B 1C                     MOV         BX,word ptr [SI] 
0673                          L$85:
0673    89 C6                     MOV         SI,AX 
0675    89 5E E2                  MOV         word ptr -0x1e[BP],BX 
0678    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
067B    85 C0                     TEST        AX,AX 
067D    75 04                     JNE         L$86 
067F    85 F6                     TEST        SI,SI 
0681    74 48                     JE          L$87 
0683                          L$86:
0683    8E D8                     MOV         DS,AX 
0685    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0688    24 7F                     AND         AL,0x7f 
068A    34 C0                     XOR         AL,0xc0 
068C    04 40                     ADD         AL,0x40 
068E    3C 09                     CMP         AL,0x09 
0690    75 D4                     JNE         L$84 
0692    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
0695    8B 54 1C                  MOV         DX,word ptr 0x1c[SI] 
0698    BB 0C 00                  MOV         BX,offset L$483 
069B    B9 00 00                  MOV         CX,Form_DATA2 
069E    9A 00 00 00 00            CALL        strcmp_ 
06A3    85 C0                     TEST        AX,AX 
06A5    75 BF                     JNE         L$84 
06A7    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
06AA    8B 44 14                  MOV         AX,word ptr 0x14[SI] 
06AD    8B 4C 16                  MOV         CX,word ptr 0x16[SI] 
06B0    36 8B 3E 00 00            MOV         DI,word ptr SS:App far * far App::app 
06B5    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
06BA    89 5E 32                  MOV         word ptr 0x32[BP],BX 
06BD    89 C3                     MOV         BX,AX 
06BF    89 F8                     MOV         AX,DI 
06C1    8B 56 32                  MOV         DX,word ptr 0x32[BP] 
06C4    9A 00 00 00 00            CALL        void far App::BeginFileDownload( char const far * ) 
06C9    EB 9B                     JMP         L$84 
06CB                          L$87:
06CB    E9 C2 14                  JMP         L$381 
06CE                          L$88:
06CE    8E 9E 8C FD               MOV         DS,word ptr -0x274[BP] 
06D2    8B 9E 8E FD               MOV         BX,word ptr -0x272[BP] 
06D6    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
06D9    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
06DC    BB 11 00                  MOV         BX,offset L$484 
06DF    B9 00 00                  MOV         CX,Form_DATA2 
06E2    9A 00 00 00 00            CALL        strcmp_ 
06E7    85 C0                     TEST        AX,AX 
06E9    75 10                     JNE         L$89 
06EB    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
06EF    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
06F4    9A 00 00 00 00            CALL        void far App::CancelFileDownload() 
06F9    EB D0                     JMP         L$87 
06FB                          L$89:
06FB    8B 46 7A                  MOV         AX,word ptr 0x7a[BP] 
06FE    89 46 34                  MOV         word ptr 0x34[BP],AX 
0701    8E 9E 8C FD               MOV         DS,word ptr -0x274[BP] 
0705    8B B6 8E FD               MOV         SI,word ptr -0x272[BP] 
0709    8B 74 14                  MOV         SI,word ptr 0x14[SI] 
070C    8B 9E 8E FD               MOV         BX,word ptr -0x272[BP] 
0710    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0713    89 46 1C                  MOV         word ptr 0x1c[BP],AX 
0716    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
071C    75 0C                     JNE         L$90 
071E    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0724    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
072A                          L$90:
072A    BB 1B 00                  MOV         BX,offset L$485 
072D    B9 00 00                  MOV         CX,Form_DATA2 
0730    89 F0                     MOV         AX,SI 
0732    8B 56 1C                  MOV         DX,word ptr 0x1c[BP] 
0735    9A 00 00 00 00            CALL        strstr_ 
073A    89 C1                     MOV         CX,AX 
073C    85 D2                     TEST        DX,DX 
073E    75 04                     JNE         L$91 
0740    85 C0                     TEST        AX,AX 
0742    74 65                     JE          L$98 
0744                          L$91:
0744    BB 3F 00                  MOV         BX,0x003f 
0747    89 F0                     MOV         AX,SI 
0749    8B 56 1C                  MOV         DX,word ptr 0x1c[BP] 
074C    9A 00 00 00 00            CALL        strchr_ 
0751    85 D2                     TEST        DX,DX 
0753    75 04                     JNE         L$92 
0755    85 C0                     TEST        AX,AX 
0757    74 04                     JE          L$93 
0759                          L$92:
0759    39 C1                     CMP         CX,AX 
075B    73 4C                     JAE         L$98 
075D                          L$93:
075D    89 F3                     MOV         BX,SI 
075F    8B 4E 1C                  MOV         CX,word ptr 0x1c[BP] 
0762    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0765    8C D2                     MOV         DX,SS 
0767    9A 00 00 00 00            CALL        strcpy_ 
076C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
076F    16                        PUSH        SS 
0770    1F                        POP         DS 
0771    EB 01                     JMP         L$95 
0773                          L$94:
0773    43                        INC         BX 
0774                          L$95:
0774    8A 07                     MOV         AL,byte ptr [BX] 
0776    84 C0                     TEST        AL,AL 
0778    74 09                     JE          L$96 
077A    3C 5C                     CMP         AL,0x5c 
077C    75 F5                     JNE         L$94 
077E    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0781    EB F0                     JMP         L$94 
0783                          L$96:
0783    BB 1F 00                  MOV         BX,offset L$486 
0786    B9 00 00                  MOV         CX,Form_DATA2 
0789    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
078C    8C D2                     MOV         DX,SS 
078E    9A 00 00 00 00            CALL        strstr_ 
0793    89 C7                     MOV         DI,AX 
0795    85 D2                     TEST        DX,DX 
0797    75 04                     JNE         L$97 
0799    85 C0                     TEST        AX,AX 
079B    74 0F                     JE          L$99 
079D                          L$97:
079D    8D 5D 02                  LEA         BX,0x2[DI] 
07A0    89 D1                     MOV         CX,DX 
07A2    9A 00 00 00 00            CALL        strcpy_ 
07A7    EB DA                     JMP         L$96 
07A9                          L$98:
07A9    E9 42 02                  JMP         L$125 
07AC                          L$99:
07AC    BB 23 00                  MOV         BX,offset L$487 
07AF    B9 00 00                  MOV         CX,Form_DATA2 
07B2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07B5    8C D2                     MOV         DX,SS 
07B7    9A 00 00 00 00            CALL        strstr_ 
07BC    89 46 38                  MOV         word ptr 0x38[BP],AX 
07BF    89 D7                     MOV         DI,DX 
07C1    BB 28 00                  MOV         BX,offset L$488 
07C4    B9 00 00                  MOV         CX,Form_DATA2 
07C7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07CA    8C D2                     MOV         DX,SS 
07CC    9A 00 00 00 00            CALL        strstr_ 
07D1    89 C6                     MOV         SI,AX 
07D3    89 46 58                  MOV         word ptr 0x58[BP],AX 
07D6    85 D2                     TEST        DX,DX 
07D8    75 04                     JNE         L$100 
07DA    85 C0                     TEST        AX,AX 
07DC    74 06                     JE          L$101 
07DE                          L$100:
07DE    83 C6 03                  ADD         SI,0x0003 
07E1    89 76 58                  MOV         word ptr 0x58[BP],SI 
07E4                          L$101:
07E4    85 FF                     TEST        DI,DI 
07E6    75 06                     JNE         L$102 
07E8    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
07EC    74 24                     JE          L$104 
07EE                          L$102:
07EE    8B 46 38                  MOV         AX,word ptr 0x38[BP] 
07F1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07F4    76 1C                     JBE         L$104 
07F6    89 7E F0                  MOV         word ptr -0x10[BP],DI 
07F9    89 C6                     MOV         SI,AX 
07FB    4E                        DEC         SI 
07FC    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
07FF                          L$103:
07FF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0803    76 0F                     JBE         L$105 
0805    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0808    74 0A                     JE          L$105 
080A    3B 76 58                  CMP         SI,word ptr 0x58[BP] 
080D    76 05                     JBE         L$105 
080F    4E                        DEC         SI 
0810    EB ED                     JMP         L$103 
0812                          L$104:
0812    EB 6A                     JMP         L$109 
0814                          L$105:
0814    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0817    80 3C 2F                  CMP         byte ptr [SI],0x2f 
081A    75 06                     JNE         L$106 
081C    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0820    77 33                     JA          L$108 
0822                          L$106:
0822    85 FF                     TEST        DI,DI 
0824    75 06                     JNE         L$107 
0826    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
082A    74 52                     JE          L$109 
082C                          L$107:
082C    8B 5E 38                  MOV         BX,word ptr 0x38[BP] 
082F    83 C3 03                  ADD         BX,0x0003 
0832    89 F9                     MOV         CX,DI 
0834    8B 46 38                  MOV         AX,word ptr 0x38[BP] 
0837    89 FA                     MOV         DX,DI 
0839    9A 00 00 00 00            CALL        strcpy_ 
083E    BB 31 00                  MOV         BX,offset L$490 
0841    B9 00 00                  MOV         CX,Form_DATA2 
0844    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0847    8C D2                     MOV         DX,SS 
0849    9A 00 00 00 00            CALL        strstr_ 
084E    89 46 38                  MOV         word ptr 0x38[BP],AX 
0851    89 D7                     MOV         DI,DX 
0853    EB CD                     JMP         L$106 
0855                          L$108:
0855    8B 5E 38                  MOV         BX,word ptr 0x38[BP] 
0858    83 C3 03                  ADD         BX,0x0003 
085B    89 F9                     MOV         CX,DI 
085D    89 F0                     MOV         AX,SI 
085F    8C DA                     MOV         DX,DS 
0861    9A 00 00 00 00            CALL        strcpy_ 
0866    BB 2C 00                  MOV         BX,offset L$489 
0869    B9 00 00                  MOV         CX,Form_DATA2 
086C    89 F0                     MOV         AX,SI 
086E    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0871    9A 00 00 00 00            CALL        strstr_ 
0876    89 46 38                  MOV         word ptr 0x38[BP],AX 
0879    89 D7                     MOV         DI,DX 
087B    E9 66 FF                  JMP         L$101 
087E                          L$109:
087E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0881    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
0884    16                        PUSH        SS 
0885    07                        POP         ES 
0886    EB 2C                     JMP         L$115 
0888                          L$110:
0888    46                        INC         SI 
0889    83 FE 04                  CMP         SI,0x0004 
088C    7D 4E                     JGE         L$116 
088E                          L$111:
088E    89 CF                     MOV         DI,CX 
0890    01 F7                     ADD         DI,SI 
0892    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0895    84 C0                     TEST        AL,AL 
0897    74 1A                     JE          L$114 
0899    3C 41                     CMP         AL,0x41 
089B    72 0D                     JB          L$112 
089D    3C 5A                     CMP         AL,0x5a 
089F    77 09                     JA          L$112 
08A1    30 E4                     XOR         AH,AH 
08A3    89 C2                     MOV         DX,AX 
08A5    83 C2 20                  ADD         DX,0x0020 
08A8    EB 04                     JMP         L$113 
08AA                          L$112:
08AA    30 E4                     XOR         AH,AH 
08AC    89 C2                     MOV         DX,AX 
08AE                          L$113:
08AE    3A 52 B4                  CMP         DL,byte ptr -0x4c[BP+SI] 
08B1    74 D5                     JE          L$110 
08B3                          L$114:
08B3    43                        INC         BX 
08B4                          L$115:
08B4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08B7    80 3F 00                  CMP         byte ptr [BX],0x00 
08BA    74 40                     JE          L$117 
08BC    89 D9                     MOV         CX,BX 
08BE    8C D8                     MOV         AX,DS 
08C0    8C 5E 5C                  MOV         word ptr 0x5c[BP],DS 
08C3    8D 7E B4                  LEA         DI,-0x4c[BP] 
08C6    16                        PUSH        SS 
08C7    1F                        POP         DS 
08C8    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
08CB    A5                        MOVSW       
08CC    A5                        MOVSW       
08CD    A4                        MOVSB       
08CE    8E D8                     MOV         DS,AX 
08D0    80 3F 26                  CMP         byte ptr [BX],0x26 
08D3    75 DE                     JNE         L$114 
08D5    31 F6                     XOR         SI,SI 
08D7    8E 5E 5C                  MOV         DS,word ptr 0x5c[BP] 
08DA    EB B2                     JMP         L$111 
08DC                          L$116:
08DC    8D 77 05                  LEA         SI,0x5[BX] 
08DF    89 F0                     MOV         AX,SI 
08E1    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
08E4    9A 00 00 00 00            CALL        strlen_ 
08E9    40                        INC         AX 
08EA    50                        PUSH        AX 
08EB    8D 47 01                  LEA         AX,0x1[BX] 
08EE    89 F3                     MOV         BX,SI 
08F0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
08F3    89 CA                     MOV         DX,CX 
08F5    9A 00 00 00 00            CALL        memmove_ 
08FA    EB 82                     JMP         L$109 
08FC                          L$117:
08FC    BA 00 00                  MOV         DX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08FF    8C D0                     MOV         AX,SS 
0901    89 D3                     MOV         BX,DX 
0903    89 C1                     MOV         CX,AX 
0905    8C D2                     MOV         DX,SS 
0907    8D 86 90 FD               LEA         AX,-0x270[BP] 
090B    9A 00 00 00 00            CALL        strcpy_ 
0910                          L$118:
0910    C7 46 2C 00 00            MOV         word ptr 0x2c[BP],0x0000 
0915    BB 4F 00                  MOV         BX,offset L$496 
0918    B9 00 00                  MOV         CX,Form_DATA2 
091B    8C D2                     MOV         DX,SS 
091D    8D 86 90 FD               LEA         AX,-0x270[BP] 
0921    9A 00 00 00 00            CALL        strstr_ 
0926    89 C3                     MOV         BX,AX 
0928    85 D2                     TEST        DX,DX 
092A    75 04                     JNE         L$119 
092C    85 C0                     TEST        AX,AX 
092E    74 05                     JE          L$120 
0930                          L$119:
0930    8E DA                     MOV         DS,DX 
0932    C6 07 00                  MOV         byte ptr [BX],0x00 
0935                          L$120:
0935    8C D2                     MOV         DX,SS 
0937    8D 86 90 FD               LEA         AX,-0x270[BP] 
093B    9A 00 00 00 00            CALL        strlen_ 
0940    8D B6 90 FD               LEA         SI,-0x270[BP] 
0944    8C 56 12                  MOV         word ptr 0x12[BP],SS 
0947    01 C6                     ADD         SI,AX 
0949    B8 00 02                  MOV         AX,0x0200 
094C    50                        PUSH        AX 
094D    8D 56 2C                  LEA         DX,0x2c[BP] 
0950    16                        PUSH        SS 
0951    52                        PUSH        DX 
0952    8C D1                     MOV         CX,SS 
0954    8D 9E 90 FD               LEA         BX,-0x270[BP] 
0958    8B 86 8E FD               MOV         AX,word ptr -0x272[BP] 
095C    8B 96 8C FD               MOV         DX,word ptr -0x274[BP] 
0960    0E                        PUSH        CS 
0961    E8 00 00                  CALL        void far FormNode::BuildAddressParameterList( Node far *, char far *, int far &, int unsigned ) 
0964    83 7E 2C 00               CMP         word ptr 0x2c[BP],0x0000 
0968    75 39                     JNE         L$122 
096A    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
096D    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
0970    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
0974    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
0977    8B BF 5C 02               MOV         DI,word ptr 0x25c[BX] 
097B    85 FF                     TEST        DI,DI 
097D    75 04                     JNE         L$121 
097F    85 C0                     TEST        AX,AX 
0981    74 20                     JE          L$122 
0983                          L$121:
0983    B8 00 02                  MOV         AX,0x0200 
0986    50                        PUSH        AX 
0987    8D 56 2C                  LEA         DX,0x2c[BP] 
098A    16                        PUSH        SS 
098B    52                        PUSH        DX 
098C    8D 96 90 FD               LEA         DX,-0x270[BP] 
0990    16                        PUSH        SS 
0991    52                        PUSH        DX 
0992    8B 9E 8E FD               MOV         BX,word ptr -0x272[BP] 
0996    8B 8E 8C FD               MOV         CX,word ptr -0x274[BP] 
099A    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
099D    89 FA                     MOV         DX,DI 
099F    0E                        PUSH        CS 
09A0    E8 00 00                  CALL        void far FormNode::BuildLooseParameterList( Node far *, Node far *, char far *, int far &, int unsigned ) 
09A3                          L$122:
09A3    8E 5E 54                  MOV         DS,word ptr 0x54[BP] 
09A6    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
09A9    80 7F 18 01               CMP         byte ptr 0x18[BX],0x01 
09AD    75 3C                     JNE         L$124 
09AF    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far FormNode::void far SubmitForm( Node far * )::.j::__onceonly[],0x01 
09B5    75 24                     JNE         L$123 
09B7    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far FormNode::void far SubmitForm( Node far * )::.j::__onceonly[],0x01 
09BD    31 C0                     XOR         AX,AX 
09BF    36 A3 00 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions,AX 
09C3    36 A3 02 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0x2,AX 
09C7    36 A3 04 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0x4,AX 
09CB    36 A3 06 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0x6,AX 
09CF    36 A3 08 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0x8,AX 
09D3    36 A3 0A 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0xa,AX 
09D7    36 A2 0C 00               MOV         byte ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0xc,AL 
09DB                          L$123:
09DB    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
09DE    80 3C 3F                  CMP         byte ptr [SI],0x3f 
09E1    75 5A                     JNE         L$128 
09E3    8C DA                     MOV         DX,DS 
09E5    8D 44 01                  LEA         AX,0x1[SI] 
09E8    E9 A5 06                  JMP         L$224 
09EB                          L$124:
09EB    E9 8B 0F                  JMP         L$351 
09EE                          L$125:
09EE    BB 36 00                  MOV         BX,offset L$491 
09F1    B9 00 00                  MOV         CX,Form_DATA2 
09F4    89 F0                     MOV         AX,SI 
09F6    8B 56 1C                  MOV         DX,word ptr 0x1c[BP] 
09F9    9A 00 00 00 00            CALL        strstr_ 
09FE    3B 56 1C                  CMP         DX,word ptr 0x1c[BP] 
0A01    75 63                     JNE         L$131 
0A03    39 F0                     CMP         AX,SI 
0A05    75 5F                     JNE         L$131 
0A07    BB 39 00                  MOV         BX,offset L$492 
0A0A    B9 00 00                  MOV         CX,Form_DATA2 
0A0D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A10    8C D2                     MOV         DX,SS 
0A12    9A 00 00 00 00            CALL        strcpy_ 
0A17    89 F3                     MOV         BX,SI 
0A19    8B 4E 1C                  MOV         CX,word ptr 0x1c[BP] 
0A1C    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
0A1F    8C D2                     MOV         DX,SS 
0A21    9A 00 00 00 00            CALL        strcpy_ 
0A26    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A29    16                        PUSH        SS 
0A2A    1F                        POP         DS 
0A2B    EB 01                     JMP         L$127 
0A2D                          L$126:
0A2D    43                        INC         BX 
0A2E                          L$127:
0A2E    8A 07                     MOV         AL,byte ptr [BX] 
0A30    84 C0                     TEST        AL,AL 
0A32    74 0C                     JE          L$129 
0A34    3C 5C                     CMP         AL,0x5c 
0A36    75 F5                     JNE         L$126 
0A38    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0A3B    EB F0                     JMP         L$126 
0A3D                          L$128:
0A3D    E9 4A 06                  JMP         L$223 
0A40                          L$129:
0A40    BB 1F 00                  MOV         BX,offset L$486 
0A43    B9 00 00                  MOV         CX,Form_DATA2 
0A46    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A49    8C D2                     MOV         DX,SS 
0A4B    9A 00 00 00 00            CALL        strstr_ 
0A50    89 C7                     MOV         DI,AX 
0A52    85 D2                     TEST        DX,DX 
0A54    75 04                     JNE         L$130 
0A56    85 C0                     TEST        AX,AX 
0A58    74 0F                     JE          L$132 
0A5A                          L$130:
0A5A    8D 5D 02                  LEA         BX,0x2[DI] 
0A5D    89 D1                     MOV         CX,DX 
0A5F    9A 00 00 00 00            CALL        strcpy_ 
0A64    EB DA                     JMP         L$129 
0A66                          L$131:
0A66    E9 54 01                  JMP         L$151 
0A69                          L$132:
0A69    BB 23 00                  MOV         BX,offset L$487 
0A6C    B9 00 00                  MOV         CX,Form_DATA2 
0A6F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A72    8C D2                     MOV         DX,SS 
0A74    9A 00 00 00 00            CALL        strstr_ 
0A79    89 46 DE                  MOV         word ptr -0x22[BP],AX 
0A7C    89 D7                     MOV         DI,DX 
0A7E    BB 28 00                  MOV         BX,offset L$488 
0A81    B9 00 00                  MOV         CX,Form_DATA2 
0A84    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A87    8C D2                     MOV         DX,SS 
0A89    9A 00 00 00 00            CALL        strstr_ 
0A8E    89 C3                     MOV         BX,AX 
0A90    89 46 7C                  MOV         word ptr 0x7c[BP],AX 
0A93    85 D2                     TEST        DX,DX 
0A95    75 04                     JNE         L$133 
0A97    85 C0                     TEST        AX,AX 
0A99    74 06                     JE          L$134 
0A9B                          L$133:
0A9B    83 C3 03                  ADD         BX,0x0003 
0A9E    89 5E 7C                  MOV         word ptr 0x7c[BP],BX 
0AA1                          L$134:
0AA1    85 FF                     TEST        DI,DI 
0AA3    75 06                     JNE         L$135 
0AA5    83 7E DE 00               CMP         word ptr -0x22[BP],0x0000 
0AA9    74 24                     JE          L$137 
0AAB                          L$135:
0AAB    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
0AAE    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AB1    76 1C                     JBE         L$137 
0AB3    89 7E EA                  MOV         word ptr -0x16[BP],DI 
0AB6    89 C6                     MOV         SI,AX 
0AB8    4E                        DEC         SI 
0AB9    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0ABC                          L$136:
0ABC    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AC0    76 0F                     JBE         L$138 
0AC2    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0AC5    74 0A                     JE          L$138 
0AC7    3B 76 7C                  CMP         SI,word ptr 0x7c[BP] 
0ACA    76 05                     JBE         L$138 
0ACC    4E                        DEC         SI 
0ACD    EB ED                     JMP         L$136 
0ACF                          L$137:
0ACF    EB 6A                     JMP         L$142 
0AD1                          L$138:
0AD1    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0AD4    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0AD7    75 06                     JNE         L$139 
0AD9    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0ADD    77 33                     JA          L$141 
0ADF                          L$139:
0ADF    85 FF                     TEST        DI,DI 
0AE1    75 06                     JNE         L$140 
0AE3    83 7E DE 00               CMP         word ptr -0x22[BP],0x0000 
0AE7    74 52                     JE          L$142 
0AE9                          L$140:
0AE9    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0AEC    83 C3 03                  ADD         BX,0x0003 
0AEF    89 F9                     MOV         CX,DI 
0AF1    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
0AF4    89 FA                     MOV         DX,DI 
0AF6    9A 00 00 00 00            CALL        strcpy_ 
0AFB    BB 31 00                  MOV         BX,offset L$490 
0AFE    B9 00 00                  MOV         CX,Form_DATA2 
0B01    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B04    8C D2                     MOV         DX,SS 
0B06    9A 00 00 00 00            CALL        strstr_ 
0B0B    89 46 DE                  MOV         word ptr -0x22[BP],AX 
0B0E    89 D7                     MOV         DI,DX 
0B10    EB CD                     JMP         L$139 
0B12                          L$141:
0B12    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0B15    83 C3 03                  ADD         BX,0x0003 
0B18    89 F9                     MOV         CX,DI 
0B1A    89 F0                     MOV         AX,SI 
0B1C    8C DA                     MOV         DX,DS 
0B1E    9A 00 00 00 00            CALL        strcpy_ 
0B23    BB 2C 00                  MOV         BX,offset L$489 
0B26    B9 00 00                  MOV         CX,Form_DATA2 
0B29    89 F0                     MOV         AX,SI 
0B2B    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0B2E    9A 00 00 00 00            CALL        strstr_ 
0B33    89 46 DE                  MOV         word ptr -0x22[BP],AX 
0B36    89 D7                     MOV         DI,DX 
0B38    E9 66 FF                  JMP         L$134 
0B3B                          L$142:
0B3B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B3E    8C 56 F2                  MOV         word ptr -0xe[BP],SS 
0B41    16                        PUSH        SS 
0B42    07                        POP         ES 
0B43    EB 2C                     JMP         L$148 
0B45                          L$143:
0B45    46                        INC         SI 
0B46    83 FE 04                  CMP         SI,0x0004 
0B49    7D 51                     JGE         L$150 
0B4B                          L$144:
0B4B    89 CF                     MOV         DI,CX 
0B4D    01 F7                     ADD         DI,SI 
0B4F    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0B52    84 C0                     TEST        AL,AL 
0B54    74 1A                     JE          L$147 
0B56    3C 41                     CMP         AL,0x41 
0B58    72 0D                     JB          L$145 
0B5A    3C 5A                     CMP         AL,0x5a 
0B5C    77 09                     JA          L$145 
0B5E    30 E4                     XOR         AH,AH 
0B60    89 C2                     MOV         DX,AX 
0B62    83 C2 20                  ADD         DX,0x0020 
0B65    EB 04                     JMP         L$146 
0B67                          L$145:
0B67    30 E4                     XOR         AH,AH 
0B69    89 C2                     MOV         DX,AX 
0B6B                          L$146:
0B6B    3A 52 96                  CMP         DL,byte ptr -0x6a[BP+SI] 
0B6E    74 D5                     JE          L$143 
0B70                          L$147:
0B70    43                        INC         BX 
0B71                          L$148:
0B71    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
0B74    80 3F 00                  CMP         byte ptr [BX],0x00 
0B77    75 03                     JNE         L$149 
0B79    E9 80 FD                  JMP         L$117 
0B7C                          L$149:
0B7C    89 D9                     MOV         CX,BX 
0B7E    8C D8                     MOV         AX,DS 
0B80    8C 5E 6E                  MOV         word ptr 0x6e[BP],DS 
0B83    8D 7E 96                  LEA         DI,-0x6a[BP] 
0B86    16                        PUSH        SS 
0B87    1F                        POP         DS 
0B88    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0B8B    A5                        MOVSW       
0B8C    A5                        MOVSW       
0B8D    A4                        MOVSB       
0B8E    8E D8                     MOV         DS,AX 
0B90    80 3F 26                  CMP         byte ptr [BX],0x26 
0B93    75 DB                     JNE         L$147 
0B95    31 F6                     XOR         SI,SI 
0B97    8E 5E 6E                  MOV         DS,word ptr 0x6e[BP] 
0B9A    EB AF                     JMP         L$144 
0B9C                          L$150:
0B9C    8D 77 05                  LEA         SI,0x5[BX] 
0B9F    89 F0                     MOV         AX,SI 
0BA1    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
0BA4    9A 00 00 00 00            CALL        strlen_ 
0BA9    40                        INC         AX 
0BAA    50                        PUSH        AX 
0BAB    8D 47 01                  LEA         AX,0x1[BX] 
0BAE    89 F3                     MOV         BX,SI 
0BB0    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0BB3    89 CA                     MOV         DX,CX 
0BB5    9A 00 00 00 00            CALL        memmove_ 
0BBA    E9 7E FF                  JMP         L$142 
0BBD                          L$151:
0BBD    8E 5E 1C                  MOV         DS,word ptr 0x1c[BP] 
0BC0    80 3C 23                  CMP         byte ptr [SI],0x23 
0BC3    75 5B                     JNE         L$156 
0BC5    8B 5E 34                  MOV         BX,word ptr 0x34[BP] 
0BC8    89 F9                     MOV         CX,DI 
0BCA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0BCD    8C D2                     MOV         DX,SS 
0BCF    9A 00 00 00 00            CALL        strcpy_ 
0BD4    BB 23 00                  MOV         BX,0x0023 
0BD7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0BDA    8C D2                     MOV         DX,SS 
0BDC    9A 00 00 00 00            CALL        strchr_ 
0BE1    89 C3                     MOV         BX,AX 
0BE3    85 D2                     TEST        DX,DX 
0BE5    75 04                     JNE         L$152 
0BE7    85 C0                     TEST        AX,AX 
0BE9    74 05                     JE          L$153 
0BEB                          L$152:
0BEB    8E DA                     MOV         DS,DX 
0BED    C6 07 00                  MOV         byte ptr [BX],0x00 
0BF0                          L$153:
0BF0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0BF3    8C D2                     MOV         DX,SS 
0BF5    9A 00 00 00 00            CALL        strlen_ 
0BFA    8C D2                     MOV         DX,SS 
0BFC    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0BFF    89 F3                     MOV         BX,SI 
0C01    8B 4E 1C                  MOV         CX,word ptr 0x1c[BP] 
0C04    9A 00 00 00 00            CALL        strcpy_ 
0C09    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C0C    16                        PUSH        SS 
0C0D    1F                        POP         DS 
0C0E    EB 01                     JMP         L$155 
0C10                          L$154:
0C10    43                        INC         BX 
0C11                          L$155:
0C11    8A 07                     MOV         AL,byte ptr [BX] 
0C13    84 C0                     TEST        AL,AL 
0C15    74 0C                     JE          L$157 
0C17    3C 5C                     CMP         AL,0x5c 
0C19    75 F5                     JNE         L$154 
0C1B    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0C1E    EB F0                     JMP         L$154 
0C20                          L$156:
0C20    E9 7C 01                  JMP         L$177 
0C23                          L$157:
0C23    BB 1F 00                  MOV         BX,offset L$486 
0C26    B9 00 00                  MOV         CX,Form_DATA2 
0C29    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C2C    8C D2                     MOV         DX,SS 
0C2E    9A 00 00 00 00            CALL        strstr_ 
0C33    89 C7                     MOV         DI,AX 
0C35    85 D2                     TEST        DX,DX 
0C37    75 04                     JNE         L$158 
0C39    85 C0                     TEST        AX,AX 
0C3B    74 0C                     JE          L$159 
0C3D                          L$158:
0C3D    8D 5D 02                  LEA         BX,0x2[DI] 
0C40    89 D1                     MOV         CX,DX 
0C42    9A 00 00 00 00            CALL        strcpy_ 
0C47    EB DA                     JMP         L$157 
0C49                          L$159:
0C49    BB 23 00                  MOV         BX,offset L$487 
0C4C    B9 00 00                  MOV         CX,Form_DATA2 
0C4F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C52    8C D2                     MOV         DX,SS 
0C54    9A 00 00 00 00            CALL        strstr_ 
0C59    89 46 08                  MOV         word ptr 0x8[BP],AX 
0C5C    89 D7                     MOV         DI,DX 
0C5E    BB 28 00                  MOV         BX,offset L$488 
0C61    B9 00 00                  MOV         CX,Form_DATA2 
0C64    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C67    8C D2                     MOV         DX,SS 
0C69    9A 00 00 00 00            CALL        strstr_ 
0C6E    89 C3                     MOV         BX,AX 
0C70    89 46 78                  MOV         word ptr 0x78[BP],AX 
0C73    85 D2                     TEST        DX,DX 
0C75    75 04                     JNE         L$160 
0C77    85 C0                     TEST        AX,AX 
0C79    74 06                     JE          L$161 
0C7B                          L$160:
0C7B    83 C3 03                  ADD         BX,0x0003 
0C7E    89 5E 78                  MOV         word ptr 0x78[BP],BX 
0C81                          L$161:
0C81    85 FF                     TEST        DI,DI 
0C83    75 06                     JNE         L$162 
0C85    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
0C89    74 24                     JE          L$164 
0C8B                          L$162:
0C8B    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
0C8E    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C91    76 1C                     JBE         L$164 
0C93    89 7E E4                  MOV         word ptr -0x1c[BP],DI 
0C96    89 C6                     MOV         SI,AX 
0C98    4E                        DEC         SI 
0C99    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0C9C                          L$163:
0C9C    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CA0    76 0F                     JBE         L$165 
0CA2    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CA5    74 0A                     JE          L$165 
0CA7    3B 76 78                  CMP         SI,word ptr 0x78[BP] 
0CAA    76 05                     JBE         L$165 
0CAC    4E                        DEC         SI 
0CAD    EB ED                     JMP         L$163 
0CAF                          L$164:
0CAF    EB 6A                     JMP         L$169 
0CB1                          L$165:
0CB1    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0CB4    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CB7    75 06                     JNE         L$166 
0CB9    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CBD    77 33                     JA          L$168 
0CBF                          L$166:
0CBF    85 FF                     TEST        DI,DI 
0CC1    75 06                     JNE         L$167 
0CC3    83 7E 08 00               CMP         word ptr 0x8[BP],0x0000 
0CC7    74 52                     JE          L$169 
0CC9                          L$167:
0CC9    8B 5E 08                  MOV         BX,word ptr 0x8[BP] 
0CCC    83 C3 03                  ADD         BX,0x0003 
0CCF    89 F9                     MOV         CX,DI 
0CD1    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
0CD4    89 FA                     MOV         DX,DI 
0CD6    9A 00 00 00 00            CALL        strcpy_ 
0CDB    BB 31 00                  MOV         BX,offset L$490 
0CDE    B9 00 00                  MOV         CX,Form_DATA2 
0CE1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CE4    8C D2                     MOV         DX,SS 
0CE6    9A 00 00 00 00            CALL        strstr_ 
0CEB    89 46 08                  MOV         word ptr 0x8[BP],AX 
0CEE    89 D7                     MOV         DI,DX 
0CF0    EB CD                     JMP         L$166 
0CF2                          L$168:
0CF2    8B 5E 08                  MOV         BX,word ptr 0x8[BP] 
0CF5    83 C3 03                  ADD         BX,0x0003 
0CF8    89 F9                     MOV         CX,DI 
0CFA    89 F0                     MOV         AX,SI 
0CFC    8C DA                     MOV         DX,DS 
0CFE    9A 00 00 00 00            CALL        strcpy_ 
0D03    BB 2C 00                  MOV         BX,offset L$489 
0D06    B9 00 00                  MOV         CX,Form_DATA2 
0D09    89 F0                     MOV         AX,SI 
0D0B    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0D0E    9A 00 00 00 00            CALL        strstr_ 
0D13    89 46 08                  MOV         word ptr 0x8[BP],AX 
0D16    89 D7                     MOV         DI,DX 
0D18    E9 66 FF                  JMP         L$161 
0D1B                          L$169:
0D1B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D1E    8C 56 02                  MOV         word ptr 0x2[BP],SS 
0D21    16                        PUSH        SS 
0D22    07                        POP         ES 
0D23    EB 01                     JMP         L$171 
0D25                          L$170:
0D25    43                        INC         BX 
0D26                          L$171:
0D26    8E 5E 02                  MOV         DS,word ptr 0x2[BP] 
0D29    80 3F 00                  CMP         byte ptr [BX],0x00 
0D2C    75 03                     JNE         L$172 
0D2E    E9 CB FB                  JMP         L$117 
0D31                          L$172:
0D31    89 D9                     MOV         CX,BX 
0D33    8C D8                     MOV         AX,DS 
0D35    8C 5E 72                  MOV         word ptr 0x72[BP],DS 
0D38    8D 7E A2                  LEA         DI,-0x5e[BP] 
0D3B    16                        PUSH        SS 
0D3C    1F                        POP         DS 
0D3D    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0D40    A5                        MOVSW       
0D41    A5                        MOVSW       
0D42    A4                        MOVSB       
0D43    8E D8                     MOV         DS,AX 
0D45    80 3F 26                  CMP         byte ptr [BX],0x26 
0D48    75 DB                     JNE         L$170 
0D4A    31 F6                     XOR         SI,SI 
0D4C    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0D4F    EB 0F                     JMP         L$175 
0D51                          L$173:
0D51    30 F6                     XOR         DH,DH 
0D53    89 D0                     MOV         AX,DX 
0D55                          L$174:
0D55    3A 42 A2                  CMP         AL,byte ptr -0x5e[BP+SI] 
0D58    75 CB                     JNE         L$170 
0D5A    46                        INC         SI 
0D5B    83 FE 04                  CMP         SI,0x0004 
0D5E    7D 1E                     JGE         L$176 
0D60                          L$175:
0D60    89 CF                     MOV         DI,CX 
0D62    01 F7                     ADD         DI,SI 
0D64    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0D67    84 C0                     TEST        AL,AL 
0D69    74 BA                     JE          L$170 
0D6B    88 C2                     MOV         DL,AL 
0D6D    3C 41                     CMP         AL,0x41 
0D6F    72 E0                     JB          L$173 
0D71    3C 5A                     CMP         AL,0x5a 
0D73    77 DC                     JA          L$173 
0D75    30 F6                     XOR         DH,DH 
0D77    89 D0                     MOV         AX,DX 
0D79    05 20 00                  ADD         AX,0x0020 
0D7C    EB D7                     JMP         L$174 
0D7E                          L$176:
0D7E    8D 77 05                  LEA         SI,0x5[BX] 
0D81    89 F0                     MOV         AX,SI 
0D83    8B 56 02                  MOV         DX,word ptr 0x2[BP] 
0D86    9A 00 00 00 00            CALL        strlen_ 
0D8B    40                        INC         AX 
0D8C    50                        PUSH        AX 
0D8D    8D 47 01                  LEA         AX,0x1[BX] 
0D90    89 F3                     MOV         BX,SI 
0D92    8B 4E 02                  MOV         CX,word ptr 0x2[BP] 
0D95    89 CA                     MOV         DX,CX 
0D97    9A 00 00 00 00            CALL        memmove_ 
0D9C    E9 7C FF                  JMP         L$169 
0D9F                          L$177:
0D9F    BB 3F 00                  MOV         BX,0x003f 
0DA2    8B 46 34                  MOV         AX,word ptr 0x34[BP] 
0DA5    89 FA                     MOV         DX,DI 
0DA7    9A 00 00 00 00            CALL        strchr_ 
0DAC    89 C1                     MOV         CX,AX 
0DAE    85 D2                     TEST        DX,DX 
0DB0    75 04                     JNE         L$178 
0DB2    85 C0                     TEST        AX,AX 
0DB4    74 3C                     JE          L$182 
0DB6                          L$178:
0DB6    BB 2F 00                  MOV         BX,0x002f 
0DB9    8B 46 34                  MOV         AX,word ptr 0x34[BP] 
0DBC    89 FA                     MOV         DX,DI 
0DBE    9A 00 00 00 00            CALL        strchr_ 
0DC3                          L$179:
0DC3    89 46 00                  MOV         word ptr [BP],AX 
0DC6    89 56 36                  MOV         word ptr 0x36[BP],DX 
0DC9    83 7E 36 00               CMP         word ptr 0x36[BP],0x0000 
0DCD    75 06                     JNE         L$180 
0DCF    83 7E 00 00               CMP         word ptr [BP],0x0000 
0DD3    74 3D                     JE          L$184 
0DD5                          L$180:
0DD5    8B 46 00                  MOV         AX,word ptr [BP] 
0DD8    40                        INC         AX 
0DD9    BB 2F 00                  MOV         BX,0x002f 
0DDC    8B 56 36                  MOV         DX,word ptr 0x36[BP] 
0DDF    9A 00 00 00 00            CALL        strchr_ 
0DE4    85 D2                     TEST        DX,DX 
0DE6    75 04                     JNE         L$181 
0DE8    85 C0                     TEST        AX,AX 
0DEA    74 5C                     JE          L$187 
0DEC                          L$181:
0DEC    39 C8                     CMP         AX,CX 
0DEE    73 58                     JAE         L$187 
0DF0    EB D1                     JMP         L$179 
0DF2                          L$182:
0DF2    BB 3F 00                  MOV         BX,offset L$493 
0DF5    B9 00 00                  MOV         CX,Form_DATA2 
0DF8    8B 46 34                  MOV         AX,word ptr 0x34[BP] 
0DFB    89 FA                     MOV         DX,DI 
0DFD    9A 00 00 00 00            CALL        strstr_ 
0E02    85 D2                     TEST        DX,DX 
0E04    75 04                     JNE         L$183 
0E06    85 C0                     TEST        AX,AX 
0E08    74 0A                     JE          L$185 
0E0A                          L$183:
0E0A    05 03 00                  ADD         AX,0x0003 
0E0D    BB 2F 00                  MOV         BX,0x002f 
0E10    EB 0A                     JMP         L$186 
0E12                          L$184:
0E12    EB 34                     JMP         L$187 
0E14                          L$185:
0E14    BB 2F 00                  MOV         BX,0x002f 
0E17    8B 46 34                  MOV         AX,word ptr 0x34[BP] 
0E1A    89 FA                     MOV         DX,DI 
0E1C                          L$186:
0E1C    9A 00 00 00 00            CALL        strrchr_ 
0E21    89 46 00                  MOV         word ptr [BP],AX 
0E24    89 56 36                  MOV         word ptr 0x36[BP],DX 
0E27    83 7E 36 00               CMP         word ptr 0x36[BP],0x0000 
0E2B    75 1B                     JNE         L$187 
0E2D    83 7E 00 00               CMP         word ptr [BP],0x0000 
0E31    75 15                     JNE         L$187 
0E33    8B 46 34                  MOV         AX,word ptr 0x34[BP] 
0E36    89 FA                     MOV         DX,DI 
0E38    9A 00 00 00 00            CALL        strlen_ 
0E3D    89 7E 36                  MOV         word ptr 0x36[BP],DI 
0E40    8B 56 34                  MOV         DX,word ptr 0x34[BP] 
0E43    01 C2                     ADD         DX,AX 
0E45    89 56 00                  MOV         word ptr [BP],DX 
0E48                          L$187:
0E48    8E 5E 1C                  MOV         DS,word ptr 0x1c[BP] 
0E4B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0E4E    75 3C                     JNE         L$192 
0E50    8E 5E 1C                  MOV         DS,word ptr 0x1c[BP] 
0E53                          L$188:
0E53    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0E56    75 03                     JNE         L$189 
0E58    46                        INC         SI 
0E59    EB F8                     JMP         L$188 
0E5B                          L$189:
0E5B    BB 43 00                  MOV         BX,offset L$494 
0E5E    B9 00 00                  MOV         CX,Form_DATA2 
0E61    8B 46 34                  MOV         AX,word ptr 0x34[BP] 
0E64    89 FA                     MOV         DX,DI 
0E66    9A 00 00 00 00            CALL        strstr_ 
0E6B    85 D2                     TEST        DX,DX 
0E6D    75 04                     JNE         L$190 
0E6F    85 C0                     TEST        AX,AX 
0E71    74 19                     JE          L$192 
0E73                          L$190:
0E73    05 03 00                  ADD         AX,0x0003 
0E76    BB 2F 00                  MOV         BX,0x002f 
0E79    9A 00 00 00 00            CALL        strchr_ 
0E7E    85 D2                     TEST        DX,DX 
0E80    75 04                     JNE         L$191 
0E82    85 C0                     TEST        AX,AX 
0E84    74 06                     JE          L$192 
0E86                          L$191:
0E86    89 46 00                  MOV         word ptr [BP],AX 
0E89    89 56 36                  MOV         word ptr 0x36[BP],DX 
0E8C                          L$192:
0E8C    83 7E 36 00               CMP         word ptr 0x36[BP],0x0000 
0E90    75 06                     JNE         L$193 
0E92    83 7E 00 00               CMP         word ptr [BP],0x0000 
0E96    74 42                     JE          L$198 
0E98                          L$193:
0E98    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E9B    16                        PUSH        SS 
0E9C    1F                        POP         DS 
0E9D    8B 56 34                  MOV         DX,word ptr 0x34[BP] 
0EA0    89 F9                     MOV         CX,DI 
0EA2    8E C1                     MOV         ES,CX 
0EA4    EB 0B                     JMP         L$195 
0EA6                          L$194:
0EA6    89 D7                     MOV         DI,DX 
0EA8    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
0EAB    88 07                     MOV         byte ptr [BX],AL 
0EAD    8B 5E 6A                  MOV         BX,word ptr 0x6a[BP] 
0EB0    42                        INC         DX 
0EB1                          L$195:
0EB1    8D 47 01                  LEA         AX,0x1[BX] 
0EB4    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
0EB7    3B 4E 36                  CMP         CX,word ptr 0x36[BP] 
0EBA    75 EA                     JNE         L$194 
0EBC    3B 56 00                  CMP         DX,word ptr [BP] 
0EBF    75 E5                     JNE         L$194 
0EC1    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0EC4    8E 46 1C                  MOV         ES,word ptr 0x1c[BP] 
0EC7    89 C3                     MOV         BX,AX 
0EC9    EB 04                     JMP         L$197 
0ECB                          L$196:
0ECB    88 07                     MOV         byte ptr [BX],AL 
0ECD    43                        INC         BX 
0ECE    46                        INC         SI 
0ECF                          L$197:
0ECF    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0ED2    84 C0                     TEST        AL,AL 
0ED4    75 F5                     JNE         L$196 
0ED6    88 07                     MOV         byte ptr [BX],AL 
0ED8    EB 1F                     JMP         L$199 
0EDA                          L$198:
0EDA    BB 47 00                  MOV         BX,offset L$495 
0EDD    B9 00 00                  MOV         CX,Form_DATA2 
0EE0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0EE3    8C D2                     MOV         DX,SS 
0EE5    9A 00 00 00 00            CALL        strcpy_ 
0EEA    89 F3                     MOV         BX,SI 
0EEC    8B 4E 1C                  MOV         CX,word ptr 0x1c[BP] 
0EEF    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
0EF2    8C D2                     MOV         DX,SS 
0EF4    9A 00 00 00 00            CALL        strcpy_ 
0EF9                          L$199:
0EF9    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0EFC    16                        PUSH        SS 
0EFD    1F                        POP         DS 
0EFE    EB 01                     JMP         L$201 
0F00                          L$200:
0F00    43                        INC         BX 
0F01                          L$201:
0F01    8A 07                     MOV         AL,byte ptr [BX] 
0F03    84 C0                     TEST        AL,AL 
0F05    74 09                     JE          L$202 
0F07    3C 5C                     CMP         AL,0x5c 
0F09    75 F5                     JNE         L$200 
0F0B    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0F0E    EB F0                     JMP         L$200 
0F10                          L$202:
0F10    BB 1F 00                  MOV         BX,offset L$486 
0F13    B9 00 00                  MOV         CX,Form_DATA2 
0F16    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F19    8C D2                     MOV         DX,SS 
0F1B    9A 00 00 00 00            CALL        strstr_ 
0F20    89 C7                     MOV         DI,AX 
0F22    85 D2                     TEST        DX,DX 
0F24    75 04                     JNE         L$203 
0F26    85 C0                     TEST        AX,AX 
0F28    74 0C                     JE          L$204 
0F2A                          L$203:
0F2A    8D 5D 02                  LEA         BX,0x2[DI] 
0F2D    89 D1                     MOV         CX,DX 
0F2F    9A 00 00 00 00            CALL        strcpy_ 
0F34    EB DA                     JMP         L$202 
0F36                          L$204:
0F36    BB 23 00                  MOV         BX,offset L$487 
0F39    B9 00 00                  MOV         CX,Form_DATA2 
0F3C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F3F    8C D2                     MOV         DX,SS 
0F41    9A 00 00 00 00            CALL        strstr_ 
0F46    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
0F49    89 D7                     MOV         DI,DX 
0F4B    BB 28 00                  MOV         BX,offset L$488 
0F4E    B9 00 00                  MOV         CX,Form_DATA2 
0F51    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F54    8C D2                     MOV         DX,SS 
0F56    9A 00 00 00 00            CALL        strstr_ 
0F5B    89 C3                     MOV         BX,AX 
0F5D    89 46 4A                  MOV         word ptr 0x4a[BP],AX 
0F60    85 D2                     TEST        DX,DX 
0F62    75 04                     JNE         L$205 
0F64    85 C0                     TEST        AX,AX 
0F66    74 06                     JE          L$206 
0F68                          L$205:
0F68    83 C3 03                  ADD         BX,0x0003 
0F6B    89 5E 4A                  MOV         word ptr 0x4a[BP],BX 
0F6E                          L$206:
0F6E    85 FF                     TEST        DI,DI 
0F70    75 06                     JNE         L$207 
0F72    83 7E 3E 00               CMP         word ptr 0x3e[BP],0x0000 
0F76    74 24                     JE          L$209 
0F78                          L$207:
0F78    8B 46 3E                  MOV         AX,word ptr 0x3e[BP] 
0F7B    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F7E    76 1C                     JBE         L$209 
0F80    89 7E 0C                  MOV         word ptr 0xc[BP],DI 
0F83    89 C6                     MOV         SI,AX 
0F85    4E                        DEC         SI 
0F86    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0F89                          L$208:
0F89    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F8D    76 0F                     JBE         L$210 
0F8F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0F92    74 0A                     JE          L$210 
0F94    3B 76 4A                  CMP         SI,word ptr 0x4a[BP] 
0F97    76 05                     JBE         L$210 
0F99    4E                        DEC         SI 
0F9A    EB ED                     JMP         L$208 
0F9C                          L$209:
0F9C    EB 6A                     JMP         L$214 
0F9E                          L$210:
0F9E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0FA1    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0FA4    75 06                     JNE         L$211 
0FA6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FAA    77 33                     JA          L$213 
0FAC                          L$211:
0FAC    85 FF                     TEST        DI,DI 
0FAE    75 06                     JNE         L$212 
0FB0    83 7E 3E 00               CMP         word ptr 0x3e[BP],0x0000 
0FB4    74 52                     JE          L$214 
0FB6                          L$212:
0FB6    8B 5E 3E                  MOV         BX,word ptr 0x3e[BP] 
0FB9    83 C3 03                  ADD         BX,0x0003 
0FBC    89 F9                     MOV         CX,DI 
0FBE    8B 46 3E                  MOV         AX,word ptr 0x3e[BP] 
0FC1    89 FA                     MOV         DX,DI 
0FC3    9A 00 00 00 00            CALL        strcpy_ 
0FC8    BB 31 00                  MOV         BX,offset L$490 
0FCB    B9 00 00                  MOV         CX,Form_DATA2 
0FCE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FD1    8C D2                     MOV         DX,SS 
0FD3    9A 00 00 00 00            CALL        strstr_ 
0FD8    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
0FDB    89 D7                     MOV         DI,DX 
0FDD    EB CD                     JMP         L$211 
0FDF                          L$213:
0FDF    8B 5E 3E                  MOV         BX,word ptr 0x3e[BP] 
0FE2    83 C3 03                  ADD         BX,0x0003 
0FE5    89 F9                     MOV         CX,DI 
0FE7    89 F0                     MOV         AX,SI 
0FE9    8C DA                     MOV         DX,DS 
0FEB    9A 00 00 00 00            CALL        strcpy_ 
0FF0    BB 2C 00                  MOV         BX,offset L$489 
0FF3    B9 00 00                  MOV         CX,Form_DATA2 
0FF6    89 F0                     MOV         AX,SI 
0FF8    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0FFB    9A 00 00 00 00            CALL        strstr_ 
1000    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
1003    89 D7                     MOV         DI,DX 
1005    E9 66 FF                  JMP         L$206 
1008                          L$214:
1008    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
100B    8C 56 14                  MOV         word ptr 0x14[BP],SS 
100E    16                        PUSH        SS 
100F    07                        POP         ES 
1010    EB 2C                     JMP         L$220 
1012                          L$215:
1012    46                        INC         SI 
1013    83 FE 04                  CMP         SI,0x0004 
1016    7D 51                     JGE         L$222 
1018                          L$216:
1018    89 CF                     MOV         DI,CX 
101A    01 F7                     ADD         DI,SI 
101C    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
101F    84 C0                     TEST        AL,AL 
1021    74 1A                     JE          L$219 
1023    3C 41                     CMP         AL,0x41 
1025    72 0D                     JB          L$217 
1027    3C 5A                     CMP         AL,0x5a 
1029    77 09                     JA          L$217 
102B    30 E4                     XOR         AH,AH 
102D    89 C2                     MOV         DX,AX 
102F    83 C2 20                  ADD         DX,0x0020 
1032    EB 04                     JMP         L$218 
1034                          L$217:
1034    30 E4                     XOR         AH,AH 
1036    89 C2                     MOV         DX,AX 
1038                          L$218:
1038    3A 52 C6                  CMP         DL,byte ptr -0x3a[BP+SI] 
103B    74 D5                     JE          L$215 
103D                          L$219:
103D    43                        INC         BX 
103E                          L$220:
103E    8E 5E 14                  MOV         DS,word ptr 0x14[BP] 
1041    80 3F 00                  CMP         byte ptr [BX],0x00 
1044    75 03                     JNE         L$221 
1046    E9 B3 F8                  JMP         L$117 
1049                          L$221:
1049    89 D9                     MOV         CX,BX 
104B    8C D8                     MOV         AX,DS 
104D    8C 5E 70                  MOV         word ptr 0x70[BP],DS 
1050    8D 7E C6                  LEA         DI,-0x3a[BP] 
1053    16                        PUSH        SS 
1054    1F                        POP         DS 
1055    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1058    A5                        MOVSW       
1059    A5                        MOVSW       
105A    A4                        MOVSB       
105B    8E D8                     MOV         DS,AX 
105D    80 3F 26                  CMP         byte ptr [BX],0x26 
1060    75 DB                     JNE         L$219 
1062    31 F6                     XOR         SI,SI 
1064    8E 5E 70                  MOV         DS,word ptr 0x70[BP] 
1067    EB AF                     JMP         L$216 
1069                          L$222:
1069    8D 77 05                  LEA         SI,0x5[BX] 
106C    89 F0                     MOV         AX,SI 
106E    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
1071    9A 00 00 00 00            CALL        strlen_ 
1076    40                        INC         AX 
1077    50                        PUSH        AX 
1078    8D 47 01                  LEA         AX,0x1[BX] 
107B    89 F3                     MOV         BX,SI 
107D    8B 4E 14                  MOV         CX,word ptr 0x14[BP] 
1080    89 CA                     MOV         DX,CX 
1082    9A 00 00 00 00            CALL        memmove_ 
1087    E9 7E FF                  JMP         L$214 
108A                          L$223:
108A    B8 51 00                  MOV         AX,offset L$497 
108D    BA 00 00                  MOV         DX,Form_DATA2 
1090                          L$224:
1090    89 C3                     MOV         BX,AX 
1092    89 D1                     MOV         CX,DX 
1094    B8 00 00                  MOV         AX,offset char far FormNode::void far SubmitForm( Node far * )::.j::postContentData[] 
1097    8C D2                     MOV         DX,SS 
1099    9A 00 00 00 00            CALL        strcpy_ 
109E    36 C7 06 04 00 00 00      MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0x4,offset char far FormNode::void far SubmitForm( Node far * )::.j::postContentData[] 
10A5    36 8C 16 06 00            MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0x6,SS 
10AA    30 C0                     XOR         AL,AL 
10AC    36 A2 0C 00               MOV         byte ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0xc,AL 
10B0    30 E4                     XOR         AH,AH 
10B2    36 A3 08 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0x8,AX 
10B6    36 A3 0A 00               MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0xa,AX 
10BA    36 C7 06 00 00 52 00      MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions,offset L$498 
10C1    36 C7 06 02 00 00 00      MOV         word ptr SS:HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions+0x2,Form_DATA2 
10C8    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
10CB    88 04                     MOV         byte ptr [SI],AL 
10CD    16                        PUSH        SS 
10CE    B8 00 00                  MOV         AX,offset HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions 
10D1    50                        PUSH        AX 
10D2    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
10D5    05 42 00                  ADD         AX,0x0042 
10D8    89 46 E0                  MOV         word ptr -0x20[BP],AX 
10DB    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
10DE    89 46 18                  MOV         word ptr 0x18[BP],AX 
10E1    8D B6 90 FD               LEA         SI,-0x270[BP] 
10E5    8C 56 EC                  MOV         word ptr -0x14[BP],SS 
10E8    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
10EE    75 0C                     JNE         L$225 
10F0    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
10F6    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
10FC                          L$225:
10FC    BB 1B 00                  MOV         BX,offset L$485 
10FF    B9 00 00                  MOV         CX,Form_DATA2 
1102    89 F0                     MOV         AX,SI 
1104    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1107    9A 00 00 00 00            CALL        strstr_ 
110C    89 C7                     MOV         DI,AX 
110E    85 D2                     TEST        DX,DX 
1110    75 04                     JNE         L$226 
1112    85 C0                     TEST        AX,AX 
1114    74 65                     JE          L$233 
1116                          L$226:
1116    BB 3F 00                  MOV         BX,0x003f 
1119    89 F0                     MOV         AX,SI 
111B    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
111E    9A 00 00 00 00            CALL        strchr_ 
1123    85 D2                     TEST        DX,DX 
1125    75 04                     JNE         L$227 
1127    85 C0                     TEST        AX,AX 
1129    74 04                     JE          L$228 
112B                          L$227:
112B    39 C7                     CMP         DI,AX 
112D    73 4C                     JAE         L$233 
112F                          L$228:
112F    89 F3                     MOV         BX,SI 
1131    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
1134    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1137    8C D2                     MOV         DX,SS 
1139    9A 00 00 00 00            CALL        strcpy_ 
113E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1141    16                        PUSH        SS 
1142    1F                        POP         DS 
1143    EB 01                     JMP         L$230 
1145                          L$229:
1145    43                        INC         BX 
1146                          L$230:
1146    8A 07                     MOV         AL,byte ptr [BX] 
1148    84 C0                     TEST        AL,AL 
114A    74 09                     JE          L$231 
114C    3C 5C                     CMP         AL,0x5c 
114E    75 F5                     JNE         L$229 
1150    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1153    EB F0                     JMP         L$229 
1155                          L$231:
1155    BB 1F 00                  MOV         BX,offset L$486 
1158    B9 00 00                  MOV         CX,Form_DATA2 
115B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
115E    8C D2                     MOV         DX,SS 
1160    9A 00 00 00 00            CALL        strstr_ 
1165    89 C7                     MOV         DI,AX 
1167    85 D2                     TEST        DX,DX 
1169    75 04                     JNE         L$232 
116B    85 C0                     TEST        AX,AX 
116D    74 0F                     JE          L$234 
116F                          L$232:
116F    8D 5D 02                  LEA         BX,0x2[DI] 
1172    89 D1                     MOV         CX,DX 
1174    9A 00 00 00 00            CALL        strcpy_ 
1179    EB DA                     JMP         L$231 
117B                          L$233:
117B    E9 5D 01                  JMP         L$253 
117E                          L$234:
117E    BB 23 00                  MOV         BX,offset L$487 
1181    B9 00 00                  MOV         CX,Form_DATA2 
1184    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1187    8C D2                     MOV         DX,SS 
1189    9A 00 00 00 00            CALL        strstr_ 
118E    89 46 DA                  MOV         word ptr -0x26[BP],AX 
1191    89 D7                     MOV         DI,DX 
1193    BB 28 00                  MOV         BX,offset L$488 
1196    B9 00 00                  MOV         CX,Form_DATA2 
1199    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
119C    8C D2                     MOV         DX,SS 
119E    9A 00 00 00 00            CALL        strstr_ 
11A3    89 C6                     MOV         SI,AX 
11A5    89 46 48                  MOV         word ptr 0x48[BP],AX 
11A8    85 D2                     TEST        DX,DX 
11AA    75 04                     JNE         L$235 
11AC    85 C0                     TEST        AX,AX 
11AE    74 06                     JE          L$236 
11B0                          L$235:
11B0    83 C6 03                  ADD         SI,0x0003 
11B3    89 76 48                  MOV         word ptr 0x48[BP],SI 
11B6                          L$236:
11B6    85 FF                     TEST        DI,DI 
11B8    75 06                     JNE         L$237 
11BA    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
11BE    74 24                     JE          L$239 
11C0                          L$237:
11C0    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
11C3    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
11C6    76 1C                     JBE         L$239 
11C8    89 7E 1E                  MOV         word ptr 0x1e[BP],DI 
11CB    89 C6                     MOV         SI,AX 
11CD    4E                        DEC         SI 
11CE    8E 5E 1E                  MOV         DS,word ptr 0x1e[BP] 
11D1                          L$238:
11D1    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
11D5    76 0F                     JBE         L$240 
11D7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
11DA    74 0A                     JE          L$240 
11DC    3B 76 48                  CMP         SI,word ptr 0x48[BP] 
11DF    76 05                     JBE         L$240 
11E1    4E                        DEC         SI 
11E2    EB ED                     JMP         L$238 
11E4                          L$239:
11E4    EB 6A                     JMP         L$244 
11E6                          L$240:
11E6    8E 5E 1E                  MOV         DS,word ptr 0x1e[BP] 
11E9    80 3C 2F                  CMP         byte ptr [SI],0x2f 
11EC    75 06                     JNE         L$241 
11EE    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
11F2    77 33                     JA          L$243 
11F4                          L$241:
11F4    85 FF                     TEST        DI,DI 
11F6    75 06                     JNE         L$242 
11F8    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
11FC    74 52                     JE          L$244 
11FE                          L$242:
11FE    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1201    83 C3 03                  ADD         BX,0x0003 
1204    89 F9                     MOV         CX,DI 
1206    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1209    89 FA                     MOV         DX,DI 
120B    9A 00 00 00 00            CALL        strcpy_ 
1210    BB 31 00                  MOV         BX,offset L$490 
1213    B9 00 00                  MOV         CX,Form_DATA2 
1216    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1219    8C D2                     MOV         DX,SS 
121B    9A 00 00 00 00            CALL        strstr_ 
1220    89 46 DA                  MOV         word ptr -0x26[BP],AX 
1223    89 D7                     MOV         DI,DX 
1225    EB CD                     JMP         L$241 
1227                          L$243:
1227    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
122A    83 C3 03                  ADD         BX,0x0003 
122D    89 F9                     MOV         CX,DI 
122F    89 F0                     MOV         AX,SI 
1231    8C DA                     MOV         DX,DS 
1233    9A 00 00 00 00            CALL        strcpy_ 
1238    BB 2C 00                  MOV         BX,offset L$489 
123B    B9 00 00                  MOV         CX,Form_DATA2 
123E    89 F0                     MOV         AX,SI 
1240    8B 56 1E                  MOV         DX,word ptr 0x1e[BP] 
1243    9A 00 00 00 00            CALL        strstr_ 
1248    89 46 DA                  MOV         word ptr -0x26[BP],AX 
124B    89 D7                     MOV         DI,DX 
124D    E9 66 FF                  JMP         L$236 
1250                          L$244:
1250    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1253    8C 56 42                  MOV         word ptr 0x42[BP],SS 
1256    16                        PUSH        SS 
1257    07                        POP         ES 
1258    EB 2C                     JMP         L$250 
125A                          L$245:
125A    46                        INC         SI 
125B    83 FE 04                  CMP         SI,0x0004 
125E    7D 4E                     JGE         L$251 
1260                          L$246:
1260    89 CF                     MOV         DI,CX 
1262    01 F7                     ADD         DI,SI 
1264    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1267    84 C0                     TEST        AL,AL 
1269    74 1A                     JE          L$249 
126B    3C 41                     CMP         AL,0x41 
126D    72 0D                     JB          L$247 
126F    3C 5A                     CMP         AL,0x5a 
1271    77 09                     JA          L$247 
1273    30 E4                     XOR         AH,AH 
1275    89 C2                     MOV         DX,AX 
1277    83 C2 20                  ADD         DX,0x0020 
127A    EB 04                     JMP         L$248 
127C                          L$247:
127C    30 E4                     XOR         AH,AH 
127E    89 C2                     MOV         DX,AX 
1280                          L$248:
1280    3A 52 CC                  CMP         DL,byte ptr -0x34[BP+SI] 
1283    74 D5                     JE          L$245 
1285                          L$249:
1285    43                        INC         BX 
1286                          L$250:
1286    8E 5E 42                  MOV         DS,word ptr 0x42[BP] 
1289    80 3F 00                  CMP         byte ptr [BX],0x00 
128C    74 40                     JE          L$252 
128E    89 D9                     MOV         CX,BX 
1290    8C D8                     MOV         AX,DS 
1292    8C 5E 52                  MOV         word ptr 0x52[BP],DS 
1295    8D 7E CC                  LEA         DI,-0x34[BP] 
1298    16                        PUSH        SS 
1299    1F                        POP         DS 
129A    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
129D    A5                        MOVSW       
129E    A5                        MOVSW       
129F    A4                        MOVSB       
12A0    8E D8                     MOV         DS,AX 
12A2    80 3F 26                  CMP         byte ptr [BX],0x26 
12A5    75 DE                     JNE         L$249 
12A7    31 F6                     XOR         SI,SI 
12A9    8E 5E 52                  MOV         DS,word ptr 0x52[BP] 
12AC    EB B2                     JMP         L$246 
12AE                          L$251:
12AE    8D 77 05                  LEA         SI,0x5[BX] 
12B1    89 F0                     MOV         AX,SI 
12B3    8B 56 42                  MOV         DX,word ptr 0x42[BP] 
12B6    9A 00 00 00 00            CALL        strlen_ 
12BB    40                        INC         AX 
12BC    50                        PUSH        AX 
12BD    8D 47 01                  LEA         AX,0x1[BX] 
12C0    89 F3                     MOV         BX,SI 
12C2    8B 4E 42                  MOV         CX,word ptr 0x42[BP] 
12C5    89 CA                     MOV         DX,CX 
12C7    9A 00 00 00 00            CALL        memmove_ 
12CC    EB 82                     JMP         L$244 
12CE                          L$252:
12CE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12D1    8C D2                     MOV         DX,SS 
12D3    52                        PUSH        DX 
12D4    50                        PUSH        AX 
12D5    BB 01 00                  MOV         BX,0x0001 
12D8    E9 AA 08                  JMP         L$380 
12DB                          L$253:
12DB    BB 36 00                  MOV         BX,offset L$491 
12DE    B9 00 00                  MOV         CX,Form_DATA2 
12E1    89 F0                     MOV         AX,SI 
12E3    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
12E6    9A 00 00 00 00            CALL        strstr_ 
12EB    3B 56 EC                  CMP         DX,word ptr -0x14[BP] 
12EE    75 60                     JNE         L$258 
12F0    39 F0                     CMP         AX,SI 
12F2    75 5C                     JNE         L$258 
12F4    BB 39 00                  MOV         BX,offset L$492 
12F7    B9 00 00                  MOV         CX,Form_DATA2 
12FA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12FD    8C D2                     MOV         DX,SS 
12FF    9A 00 00 00 00            CALL        strcpy_ 
1304    89 F3                     MOV         BX,SI 
1306    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
1309    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
130C    8C D2                     MOV         DX,SS 
130E    9A 00 00 00 00            CALL        strcpy_ 
1313    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1316    16                        PUSH        SS 
1317    1F                        POP         DS 
1318    EB 01                     JMP         L$255 
131A                          L$254:
131A    43                        INC         BX 
131B                          L$255:
131B    8A 07                     MOV         AL,byte ptr [BX] 
131D    84 C0                     TEST        AL,AL 
131F    74 09                     JE          L$256 
1321    3C 5C                     CMP         AL,0x5c 
1323    75 F5                     JNE         L$254 
1325    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1328    EB F0                     JMP         L$254 
132A                          L$256:
132A    BB 1F 00                  MOV         BX,offset L$486 
132D    B9 00 00                  MOV         CX,Form_DATA2 
1330    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1333    8C D2                     MOV         DX,SS 
1335    9A 00 00 00 00            CALL        strstr_ 
133A    89 C7                     MOV         DI,AX 
133C    85 D2                     TEST        DX,DX 
133E    75 04                     JNE         L$257 
1340    85 C0                     TEST        AX,AX 
1342    74 0F                     JE          L$259 
1344                          L$257:
1344    8D 5D 02                  LEA         BX,0x2[DI] 
1347    89 D1                     MOV         CX,DX 
1349    9A 00 00 00 00            CALL        strcpy_ 
134E    EB DA                     JMP         L$256 
1350                          L$258:
1350    E9 54 01                  JMP         L$278 
1353                          L$259:
1353    BB 23 00                  MOV         BX,offset L$487 
1356    B9 00 00                  MOV         CX,Form_DATA2 
1359    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
135C    8C D2                     MOV         DX,SS 
135E    9A 00 00 00 00            CALL        strstr_ 
1363    89 46 20                  MOV         word ptr 0x20[BP],AX 
1366    89 D7                     MOV         DI,DX 
1368    BB 28 00                  MOV         BX,offset L$488 
136B    B9 00 00                  MOV         CX,Form_DATA2 
136E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1371    8C D2                     MOV         DX,SS 
1373    9A 00 00 00 00            CALL        strstr_ 
1378    89 C6                     MOV         SI,AX 
137A    89 46 46                  MOV         word ptr 0x46[BP],AX 
137D    85 D2                     TEST        DX,DX 
137F    75 04                     JNE         L$260 
1381    85 C0                     TEST        AX,AX 
1383    74 06                     JE          L$261 
1385                          L$260:
1385    83 C6 03                  ADD         SI,0x0003 
1388    89 76 46                  MOV         word ptr 0x46[BP],SI 
138B                          L$261:
138B    85 FF                     TEST        DI,DI 
138D    75 06                     JNE         L$262 
138F    83 7E 20 00               CMP         word ptr 0x20[BP],0x0000 
1393    74 24                     JE          L$264 
1395                          L$262:
1395    8B 46 20                  MOV         AX,word ptr 0x20[BP] 
1398    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
139B    76 1C                     JBE         L$264 
139D    89 7E 44                  MOV         word ptr 0x44[BP],DI 
13A0    89 C6                     MOV         SI,AX 
13A2    4E                        DEC         SI 
13A3    8E 5E 44                  MOV         DS,word ptr 0x44[BP] 
13A6                          L$263:
13A6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
13AA    76 0F                     JBE         L$265 
13AC    80 3C 2F                  CMP         byte ptr [SI],0x2f 
13AF    74 0A                     JE          L$265 
13B1    3B 76 46                  CMP         SI,word ptr 0x46[BP] 
13B4    76 05                     JBE         L$265 
13B6    4E                        DEC         SI 
13B7    EB ED                     JMP         L$263 
13B9                          L$264:
13B9    EB 6A                     JMP         L$269 
13BB                          L$265:
13BB    8E 5E 44                  MOV         DS,word ptr 0x44[BP] 
13BE    80 3C 2F                  CMP         byte ptr [SI],0x2f 
13C1    75 06                     JNE         L$266 
13C3    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
13C7    77 33                     JA          L$268 
13C9                          L$266:
13C9    85 FF                     TEST        DI,DI 
13CB    75 06                     JNE         L$267 
13CD    83 7E 20 00               CMP         word ptr 0x20[BP],0x0000 
13D1    74 52                     JE          L$269 
13D3                          L$267:
13D3    8B 5E 20                  MOV         BX,word ptr 0x20[BP] 
13D6    83 C3 03                  ADD         BX,0x0003 
13D9    89 F9                     MOV         CX,DI 
13DB    8B 46 20                  MOV         AX,word ptr 0x20[BP] 
13DE    89 FA                     MOV         DX,DI 
13E0    9A 00 00 00 00            CALL        strcpy_ 
13E5    BB 31 00                  MOV         BX,offset L$490 
13E8    B9 00 00                  MOV         CX,Form_DATA2 
13EB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
13EE    8C D2                     MOV         DX,SS 
13F0    9A 00 00 00 00            CALL        strstr_ 
13F5    89 46 20                  MOV         word ptr 0x20[BP],AX 
13F8    89 D7                     MOV         DI,DX 
13FA    EB CD                     JMP         L$266 
13FC                          L$268:
13FC    8B 5E 20                  MOV         BX,word ptr 0x20[BP] 
13FF    83 C3 03                  ADD         BX,0x0003 
1402    89 F9                     MOV         CX,DI 
1404    89 F0                     MOV         AX,SI 
1406    8C DA                     MOV         DX,DS 
1408    9A 00 00 00 00            CALL        strcpy_ 
140D    BB 2C 00                  MOV         BX,offset L$489 
1410    B9 00 00                  MOV         CX,Form_DATA2 
1413    89 F0                     MOV         AX,SI 
1415    8B 56 44                  MOV         DX,word ptr 0x44[BP] 
1418    9A 00 00 00 00            CALL        strstr_ 
141D    89 46 20                  MOV         word ptr 0x20[BP],AX 
1420    89 D7                     MOV         DI,DX 
1422    E9 66 FF                  JMP         L$261 
1425                          L$269:
1425    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1428    8C 56 26                  MOV         word ptr 0x26[BP],SS 
142B    16                        PUSH        SS 
142C    07                        POP         ES 
142D    EB 2C                     JMP         L$275 
142F                          L$270:
142F    46                        INC         SI 
1430    83 FE 04                  CMP         SI,0x0004 
1433    7D 51                     JGE         L$277 
1435                          L$271:
1435    89 CF                     MOV         DI,CX 
1437    01 F7                     ADD         DI,SI 
1439    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
143C    84 C0                     TEST        AL,AL 
143E    74 1A                     JE          L$274 
1440    3C 41                     CMP         AL,0x41 
1442    72 0D                     JB          L$272 
1444    3C 5A                     CMP         AL,0x5a 
1446    77 09                     JA          L$272 
1448    30 E4                     XOR         AH,AH 
144A    89 C2                     MOV         DX,AX 
144C    83 C2 20                  ADD         DX,0x0020 
144F    EB 04                     JMP         L$273 
1451                          L$272:
1451    30 E4                     XOR         AH,AH 
1453    89 C2                     MOV         DX,AX 
1455                          L$273:
1455    3A 52 9C                  CMP         DL,byte ptr -0x64[BP+SI] 
1458    74 D5                     JE          L$270 
145A                          L$274:
145A    43                        INC         BX 
145B                          L$275:
145B    8E 5E 26                  MOV         DS,word ptr 0x26[BP] 
145E    80 3F 00                  CMP         byte ptr [BX],0x00 
1461    75 03                     JNE         L$276 
1463    E9 68 FE                  JMP         L$252 
1466                          L$276:
1466    89 D9                     MOV         CX,BX 
1468    8C D8                     MOV         AX,DS 
146A    8C 5E 5E                  MOV         word ptr 0x5e[BP],DS 
146D    8D 7E 9C                  LEA         DI,-0x64[BP] 
1470    16                        PUSH        SS 
1471    1F                        POP         DS 
1472    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1475    A5                        MOVSW       
1476    A5                        MOVSW       
1477    A4                        MOVSB       
1478    8E D8                     MOV         DS,AX 
147A    80 3F 26                  CMP         byte ptr [BX],0x26 
147D    75 DB                     JNE         L$274 
147F    31 F6                     XOR         SI,SI 
1481    8E 5E 5E                  MOV         DS,word ptr 0x5e[BP] 
1484    EB AF                     JMP         L$271 
1486                          L$277:
1486    8D 77 05                  LEA         SI,0x5[BX] 
1489    89 F0                     MOV         AX,SI 
148B    8B 56 26                  MOV         DX,word ptr 0x26[BP] 
148E    9A 00 00 00 00            CALL        strlen_ 
1493    40                        INC         AX 
1494    50                        PUSH        AX 
1495    8D 47 01                  LEA         AX,0x1[BX] 
1498    89 F3                     MOV         BX,SI 
149A    8B 4E 26                  MOV         CX,word ptr 0x26[BP] 
149D    89 CA                     MOV         DX,CX 
149F    9A 00 00 00 00            CALL        memmove_ 
14A4    E9 7E FF                  JMP         L$269 
14A7                          L$278:
14A7    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
14AA    80 3C 23                  CMP         byte ptr [SI],0x23 
14AD    75 5C                     JNE         L$283 
14AF    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
14B2    8B 4E 18                  MOV         CX,word ptr 0x18[BP] 
14B5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
14B8    8C D2                     MOV         DX,SS 
14BA    9A 00 00 00 00            CALL        strcpy_ 
14BF    BB 23 00                  MOV         BX,0x0023 
14C2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
14C5    8C D2                     MOV         DX,SS 
14C7    9A 00 00 00 00            CALL        strchr_ 
14CC    89 C3                     MOV         BX,AX 
14CE    85 D2                     TEST        DX,DX 
14D0    75 04                     JNE         L$279 
14D2    85 C0                     TEST        AX,AX 
14D4    74 05                     JE          L$280 
14D6                          L$279:
14D6    8E DA                     MOV         DS,DX 
14D8    C6 07 00                  MOV         byte ptr [BX],0x00 
14DB                          L$280:
14DB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
14DE    8C D2                     MOV         DX,SS 
14E0    9A 00 00 00 00            CALL        strlen_ 
14E5    8C D2                     MOV         DX,SS 
14E7    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
14EA    89 F3                     MOV         BX,SI 
14EC    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
14EF    9A 00 00 00 00            CALL        strcpy_ 
14F4    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
14F7    16                        PUSH        SS 
14F8    1F                        POP         DS 
14F9    EB 01                     JMP         L$282 
14FB                          L$281:
14FB    43                        INC         BX 
14FC                          L$282:
14FC    8A 07                     MOV         AL,byte ptr [BX] 
14FE    84 C0                     TEST        AL,AL 
1500    74 0C                     JE          L$284 
1502    3C 5C                     CMP         AL,0x5c 
1504    75 F5                     JNE         L$281 
1506    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1509    EB F0                     JMP         L$281 
150B                          L$283:
150B    E9 7A 01                  JMP         L$305 
150E                          L$284:
150E    BB 1F 00                  MOV         BX,offset L$486 
1511    B9 00 00                  MOV         CX,Form_DATA2 
1514    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1517    8C D2                     MOV         DX,SS 
1519    9A 00 00 00 00            CALL        strstr_ 
151E    89 C7                     MOV         DI,AX 
1520    85 D2                     TEST        DX,DX 
1522    75 04                     JNE         L$285 
1524    85 C0                     TEST        AX,AX 
1526    74 0C                     JE          L$286 
1528                          L$285:
1528    8D 5D 02                  LEA         BX,0x2[DI] 
152B    89 D1                     MOV         CX,DX 
152D    9A 00 00 00 00            CALL        strcpy_ 
1532    EB DA                     JMP         L$284 
1534                          L$286:
1534    BB 23 00                  MOV         BX,offset L$487 
1537    B9 00 00                  MOV         CX,Form_DATA2 
153A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
153D    8C D2                     MOV         DX,SS 
153F    9A 00 00 00 00            CALL        strstr_ 
1544    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1547    89 D7                     MOV         DI,DX 
1549    BB 28 00                  MOV         BX,offset L$488 
154C    B9 00 00                  MOV         CX,Form_DATA2 
154F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1552    8C D2                     MOV         DX,SS 
1554    9A 00 00 00 00            CALL        strstr_ 
1559    89 C6                     MOV         SI,AX 
155B    89 46 66                  MOV         word ptr 0x66[BP],AX 
155E    85 D2                     TEST        DX,DX 
1560    75 04                     JNE         L$287 
1562    85 C0                     TEST        AX,AX 
1564    74 06                     JE          L$288 
1566                          L$287:
1566    83 C6 03                  ADD         SI,0x0003 
1569    89 76 66                  MOV         word ptr 0x66[BP],SI 
156C                          L$288:
156C    85 FF                     TEST        DI,DI 
156E    75 06                     JNE         L$289 
1570    83 7E DC 00               CMP         word ptr -0x24[BP],0x0000 
1574    74 24                     JE          L$291 
1576                          L$289:
1576    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1579    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
157C    76 1C                     JBE         L$291 
157E    89 7E FC                  MOV         word ptr -0x4[BP],DI 
1581    89 C6                     MOV         SI,AX 
1583    4E                        DEC         SI 
1584    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1587                          L$290:
1587    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
158B    76 0F                     JBE         L$292 
158D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1590    74 0A                     JE          L$292 
1592    3B 76 66                  CMP         SI,word ptr 0x66[BP] 
1595    76 05                     JBE         L$292 
1597    4E                        DEC         SI 
1598    EB ED                     JMP         L$290 
159A                          L$291:
159A    EB 6A                     JMP         L$296 
159C                          L$292:
159C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
159F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
15A2    75 06                     JNE         L$293 
15A4    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15A8    77 33                     JA          L$295 
15AA                          L$293:
15AA    85 FF                     TEST        DI,DI 
15AC    75 06                     JNE         L$294 
15AE    83 7E DC 00               CMP         word ptr -0x24[BP],0x0000 
15B2    74 52                     JE          L$296 
15B4                          L$294:
15B4    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
15B7    83 C3 03                  ADD         BX,0x0003 
15BA    89 F9                     MOV         CX,DI 
15BC    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
15BF    89 FA                     MOV         DX,DI 
15C1    9A 00 00 00 00            CALL        strcpy_ 
15C6    BB 31 00                  MOV         BX,offset L$490 
15C9    B9 00 00                  MOV         CX,Form_DATA2 
15CC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15CF    8C D2                     MOV         DX,SS 
15D1    9A 00 00 00 00            CALL        strstr_ 
15D6    89 46 DC                  MOV         word ptr -0x24[BP],AX 
15D9    89 D7                     MOV         DI,DX 
15DB    EB CD                     JMP         L$293 
15DD                          L$295:
15DD    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
15E0    83 C3 03                  ADD         BX,0x0003 
15E3    89 F9                     MOV         CX,DI 
15E5    89 F0                     MOV         AX,SI 
15E7    8C DA                     MOV         DX,DS 
15E9    9A 00 00 00 00            CALL        strcpy_ 
15EE    BB 2C 00                  MOV         BX,offset L$489 
15F1    B9 00 00                  MOV         CX,Form_DATA2 
15F4    89 F0                     MOV         AX,SI 
15F6    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
15F9    9A 00 00 00 00            CALL        strstr_ 
15FE    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1601    89 D7                     MOV         DI,DX 
1603    E9 66 FF                  JMP         L$288 
1606                          L$296:
1606    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1609    8C 56 28                  MOV         word ptr 0x28[BP],SS 
160C    16                        PUSH        SS 
160D    07                        POP         ES 
160E    EB 2C                     JMP         L$302 
1610                          L$297:
1610    46                        INC         SI 
1611    83 FE 04                  CMP         SI,0x0004 
1614    7D 51                     JGE         L$304 
1616                          L$298:
1616    89 CF                     MOV         DI,CX 
1618    01 F7                     ADD         DI,SI 
161A    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
161D    84 C0                     TEST        AL,AL 
161F    74 1A                     JE          L$301 
1621    3C 41                     CMP         AL,0x41 
1623    72 0D                     JB          L$299 
1625    3C 5A                     CMP         AL,0x5a 
1627    77 09                     JA          L$299 
1629    30 E4                     XOR         AH,AH 
162B    89 C2                     MOV         DX,AX 
162D    83 C2 20                  ADD         DX,0x0020 
1630    EB 04                     JMP         L$300 
1632                          L$299:
1632    30 E4                     XOR         AH,AH 
1634    89 C2                     MOV         DX,AX 
1636                          L$300:
1636    3A 52 C0                  CMP         DL,byte ptr -0x40[BP+SI] 
1639    74 D5                     JE          L$297 
163B                          L$301:
163B    43                        INC         BX 
163C                          L$302:
163C    8E 5E 28                  MOV         DS,word ptr 0x28[BP] 
163F    80 3F 00                  CMP         byte ptr [BX],0x00 
1642    75 03                     JNE         L$303 
1644    E9 87 FC                  JMP         L$252 
1647                          L$303:
1647    89 D9                     MOV         CX,BX 
1649    8C D8                     MOV         AX,DS 
164B    8C 5E 68                  MOV         word ptr 0x68[BP],DS 
164E    8D 7E C0                  LEA         DI,-0x40[BP] 
1651    16                        PUSH        SS 
1652    1F                        POP         DS 
1653    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1656    A5                        MOVSW       
1657    A5                        MOVSW       
1658    A4                        MOVSB       
1659    8E D8                     MOV         DS,AX 
165B    80 3F 26                  CMP         byte ptr [BX],0x26 
165E    75 DB                     JNE         L$301 
1660    31 F6                     XOR         SI,SI 
1662    8E 5E 68                  MOV         DS,word ptr 0x68[BP] 
1665    EB AF                     JMP         L$298 
1667                          L$304:
1667    8D 77 05                  LEA         SI,0x5[BX] 
166A    89 F0                     MOV         AX,SI 
166C    8B 56 28                  MOV         DX,word ptr 0x28[BP] 
166F    9A 00 00 00 00            CALL        strlen_ 
1674    40                        INC         AX 
1675    50                        PUSH        AX 
1676    8D 47 01                  LEA         AX,0x1[BX] 
1679    89 F3                     MOV         BX,SI 
167B    8B 4E 28                  MOV         CX,word ptr 0x28[BP] 
167E    89 CA                     MOV         DX,CX 
1680    9A 00 00 00 00            CALL        memmove_ 
1685    E9 7E FF                  JMP         L$296 
1688                          L$305:
1688    BB 3F 00                  MOV         BX,0x003f 
168B    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
168E    8B 56 18                  MOV         DX,word ptr 0x18[BP] 
1691    9A 00 00 00 00            CALL        strchr_ 
1696    89 C1                     MOV         CX,AX 
1698    85 D2                     TEST        DX,DX 
169A    75 04                     JNE         L$306 
169C    85 C0                     TEST        AX,AX 
169E    74 3D                     JE          L$310 
16A0                          L$306:
16A0    BB 2F 00                  MOV         BX,0x002f 
16A3    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
16A6    8B 56 18                  MOV         DX,word ptr 0x18[BP] 
16A9    9A 00 00 00 00            CALL        strchr_ 
16AE                          L$307:
16AE    89 46 1A                  MOV         word ptr 0x1a[BP],AX 
16B1    89 56 40                  MOV         word ptr 0x40[BP],DX 
16B4    83 7E 40 00               CMP         word ptr 0x40[BP],0x0000 
16B8    75 06                     JNE         L$308 
16BA    83 7E 1A 00               CMP         word ptr 0x1a[BP],0x0000 
16BE    74 3E                     JE          L$312 
16C0                          L$308:
16C0    8B 46 1A                  MOV         AX,word ptr 0x1a[BP] 
16C3    40                        INC         AX 
16C4    BB 2F 00                  MOV         BX,0x002f 
16C7    8B 56 40                  MOV         DX,word ptr 0x40[BP] 
16CA    9A 00 00 00 00            CALL        strchr_ 
16CF    85 D2                     TEST        DX,DX 
16D1    75 04                     JNE         L$309 
16D3    85 C0                     TEST        AX,AX 
16D5    74 62                     JE          L$315 
16D7                          L$309:
16D7    39 C8                     CMP         AX,CX 
16D9    73 5E                     JAE         L$315 
16DB    EB D1                     JMP         L$307 
16DD                          L$310:
16DD    BB 3F 00                  MOV         BX,offset L$493 
16E0    B9 00 00                  MOV         CX,Form_DATA2 
16E3    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
16E6    8B 56 18                  MOV         DX,word ptr 0x18[BP] 
16E9    9A 00 00 00 00            CALL        strstr_ 
16EE    85 D2                     TEST        DX,DX 
16F0    75 04                     JNE         L$311 
16F2    85 C0                     TEST        AX,AX 
16F4    74 0A                     JE          L$313 
16F6                          L$311:
16F6    05 03 00                  ADD         AX,0x0003 
16F9    BB 2F 00                  MOV         BX,0x002f 
16FC    EB 0B                     JMP         L$314 
16FE                          L$312:
16FE    EB 39                     JMP         L$315 
1700                          L$313:
1700    BB 2F 00                  MOV         BX,0x002f 
1703    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
1706    8B 56 18                  MOV         DX,word ptr 0x18[BP] 
1709                          L$314:
1709    9A 00 00 00 00            CALL        strrchr_ 
170E    89 46 1A                  MOV         word ptr 0x1a[BP],AX 
1711    89 56 40                  MOV         word ptr 0x40[BP],DX 
1714    83 7E 40 00               CMP         word ptr 0x40[BP],0x0000 
1718    75 1F                     JNE         L$315 
171A    83 7E 1A 00               CMP         word ptr 0x1a[BP],0x0000 
171E    75 19                     JNE         L$315 
1720    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
1723    8B 56 18                  MOV         DX,word ptr 0x18[BP] 
1726    9A 00 00 00 00            CALL        strlen_ 
172B    8B 56 18                  MOV         DX,word ptr 0x18[BP] 
172E    89 56 40                  MOV         word ptr 0x40[BP],DX 
1731    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1734    01 C2                     ADD         DX,AX 
1736    89 56 1A                  MOV         word ptr 0x1a[BP],DX 
1739                          L$315:
1739    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
173C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
173F    75 3D                     JNE         L$320 
1741    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1744                          L$316:
1744    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1747    75 03                     JNE         L$317 
1749    46                        INC         SI 
174A    EB F8                     JMP         L$316 
174C                          L$317:
174C    BB 43 00                  MOV         BX,offset L$494 
174F    B9 00 00                  MOV         CX,Form_DATA2 
1752    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
1755    8B 56 18                  MOV         DX,word ptr 0x18[BP] 
1758    9A 00 00 00 00            CALL        strstr_ 
175D    85 D2                     TEST        DX,DX 
175F    75 04                     JNE         L$318 
1761    85 C0                     TEST        AX,AX 
1763    74 19                     JE          L$320 
1765                          L$318:
1765    05 03 00                  ADD         AX,0x0003 
1768    BB 2F 00                  MOV         BX,0x002f 
176B    9A 00 00 00 00            CALL        strchr_ 
1770    85 D2                     TEST        DX,DX 
1772    75 04                     JNE         L$319 
1774    85 C0                     TEST        AX,AX 
1776    74 06                     JE          L$320 
1778                          L$319:
1778    89 46 1A                  MOV         word ptr 0x1a[BP],AX 
177B    89 56 40                  MOV         word ptr 0x40[BP],DX 
177E                          L$320:
177E    83 7E 40 00               CMP         word ptr 0x40[BP],0x0000 
1782    75 06                     JNE         L$321 
1784    83 7E 1A 00               CMP         word ptr 0x1a[BP],0x0000 
1788    74 3D                     JE          L$326 
178A                          L$321:
178A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
178D    16                        PUSH        SS 
178E    1F                        POP         DS 
178F    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
1792    8B 56 18                  MOV         DX,word ptr 0x18[BP] 
1795    8E C2                     MOV         ES,DX 
1797    EB 08                     JMP         L$323 
1799                          L$322:
1799    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
179C    88 07                     MOV         byte ptr [BX],AL 
179E    89 CB                     MOV         BX,CX 
17A0    47                        INC         DI 
17A1                          L$323:
17A1    8D 4F 01                  LEA         CX,0x1[BX] 
17A4    3B 56 40                  CMP         DX,word ptr 0x40[BP] 
17A7    75 F0                     JNE         L$322 
17A9    3B 7E 1A                  CMP         DI,word ptr 0x1a[BP] 
17AC    75 EB                     JNE         L$322 
17AE    C6 07 2F                  MOV         byte ptr [BX],0x2f 
17B1    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
17B4    89 CB                     MOV         BX,CX 
17B6    EB 04                     JMP         L$325 
17B8                          L$324:
17B8    88 07                     MOV         byte ptr [BX],AL 
17BA    43                        INC         BX 
17BB    46                        INC         SI 
17BC                          L$325:
17BC    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
17BF    84 C0                     TEST        AL,AL 
17C1    75 F5                     JNE         L$324 
17C3    88 07                     MOV         byte ptr [BX],AL 
17C5    EB 1F                     JMP         L$327 
17C7                          L$326:
17C7    BB 47 00                  MOV         BX,offset L$495 
17CA    B9 00 00                  MOV         CX,Form_DATA2 
17CD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17D0    8C D2                     MOV         DX,SS 
17D2    9A 00 00 00 00            CALL        strcpy_ 
17D7    89 F3                     MOV         BX,SI 
17D9    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
17DC    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
17DF    8C D2                     MOV         DX,SS 
17E1    9A 00 00 00 00            CALL        strcpy_ 
17E6                          L$327:
17E6    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
17E9    16                        PUSH        SS 
17EA    1F                        POP         DS 
17EB    EB 01                     JMP         L$329 
17ED                          L$328:
17ED    43                        INC         BX 
17EE                          L$329:
17EE    8A 07                     MOV         AL,byte ptr [BX] 
17F0    84 C0                     TEST        AL,AL 
17F2    74 09                     JE          L$330 
17F4    3C 5C                     CMP         AL,0x5c 
17F6    75 F5                     JNE         L$328 
17F8    C6 07 2F                  MOV         byte ptr [BX],0x2f 
17FB    EB F0                     JMP         L$328 
17FD                          L$330:
17FD    BB 1F 00                  MOV         BX,offset L$486 
1800    B9 00 00                  MOV         CX,Form_DATA2 
1803    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1806    8C D2                     MOV         DX,SS 
1808    9A 00 00 00 00            CALL        strstr_ 
180D    89 C7                     MOV         DI,AX 
180F    85 D2                     TEST        DX,DX 
1811    75 04                     JNE         L$331 
1813    85 C0                     TEST        AX,AX 
1815    74 0C                     JE          L$332 
1817                          L$331:
1817    8D 5D 02                  LEA         BX,0x2[DI] 
181A    89 D1                     MOV         CX,DX 
181C    9A 00 00 00 00            CALL        strcpy_ 
1821    EB DA                     JMP         L$330 
1823                          L$332:
1823    BB 23 00                  MOV         BX,offset L$487 
1826    B9 00 00                  MOV         CX,Form_DATA2 
1829    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
182C    8C D2                     MOV         DX,SS 
182E    9A 00 00 00 00            CALL        strstr_ 
1833    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1836    89 D7                     MOV         DI,DX 
1838    BB 28 00                  MOV         BX,offset L$488 
183B    B9 00 00                  MOV         CX,Form_DATA2 
183E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1841    8C D2                     MOV         DX,SS 
1843    9A 00 00 00 00            CALL        strstr_ 
1848    89 C3                     MOV         BX,AX 
184A    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
184D    85 D2                     TEST        DX,DX 
184F    75 04                     JNE         L$333 
1851    85 C0                     TEST        AX,AX 
1853    74 06                     JE          L$334 
1855                          L$333:
1855    83 C3 03                  ADD         BX,0x0003 
1858    89 5E 4C                  MOV         word ptr 0x4c[BP],BX 
185B                          L$334:
185B    85 FF                     TEST        DI,DI 
185D    75 06                     JNE         L$335 
185F    83 7E E8 00               CMP         word ptr -0x18[BP],0x0000 
1863    74 24                     JE          L$337 
1865                          L$335:
1865    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1868    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
186B    76 1C                     JBE         L$337 
186D    89 7E 2A                  MOV         word ptr 0x2a[BP],DI 
1870    89 C6                     MOV         SI,AX 
1872    4E                        DEC         SI 
1873    8E 5E 2A                  MOV         DS,word ptr 0x2a[BP] 
1876                          L$336:
1876    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
187A    76 0F                     JBE         L$338 
187C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
187F    74 0A                     JE          L$338 
1881    3B 76 4C                  CMP         SI,word ptr 0x4c[BP] 
1884    76 05                     JBE         L$338 
1886    4E                        DEC         SI 
1887    EB ED                     JMP         L$336 
1889                          L$337:
1889    EB 6A                     JMP         L$342 
188B                          L$338:
188B    8E 5E 2A                  MOV         DS,word ptr 0x2a[BP] 
188E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1891    75 06                     JNE         L$339 
1893    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1897    77 33                     JA          L$341 
1899                          L$339:
1899    85 FF                     TEST        DI,DI 
189B    75 06                     JNE         L$340 
189D    83 7E E8 00               CMP         word ptr -0x18[BP],0x0000 
18A1    74 52                     JE          L$342 
18A3                          L$340:
18A3    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
18A6    83 C3 03                  ADD         BX,0x0003 
18A9    89 F9                     MOV         CX,DI 
18AB    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
18AE    89 FA                     MOV         DX,DI 
18B0    9A 00 00 00 00            CALL        strcpy_ 
18B5    BB 31 00                  MOV         BX,offset L$490 
18B8    B9 00 00                  MOV         CX,Form_DATA2 
18BB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18BE    8C D2                     MOV         DX,SS 
18C0    9A 00 00 00 00            CALL        strstr_ 
18C5    89 46 E8                  MOV         word ptr -0x18[BP],AX 
18C8    89 D7                     MOV         DI,DX 
18CA    EB CD                     JMP         L$339 
18CC                          L$341:
18CC    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
18CF    83 C3 03                  ADD         BX,0x0003 
18D2    89 F9                     MOV         CX,DI 
18D4    89 F0                     MOV         AX,SI 
18D6    8C DA                     MOV         DX,DS 
18D8    9A 00 00 00 00            CALL        strcpy_ 
18DD    BB 2C 00                  MOV         BX,offset L$489 
18E0    B9 00 00                  MOV         CX,Form_DATA2 
18E3    89 F0                     MOV         AX,SI 
18E5    8B 56 2A                  MOV         DX,word ptr 0x2a[BP] 
18E8    9A 00 00 00 00            CALL        strstr_ 
18ED    89 46 E8                  MOV         word ptr -0x18[BP],AX 
18F0    89 D7                     MOV         DI,DX 
18F2    E9 66 FF                  JMP         L$334 
18F5                          L$342:
18F5    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
18F8    8C 56 0A                  MOV         word ptr 0xa[BP],SS 
18FB    16                        PUSH        SS 
18FC    07                        POP         ES 
18FD    EB 2E                     JMP         L$348 
18FF                          L$343:
18FF    46                        INC         SI 
1900    83 FE 04                  CMP         SI,0x0004 
1903    7D 53                     JGE         L$350 
1905                          L$344:
1905    89 CF                     MOV         DI,CX 
1907    01 F7                     ADD         DI,SI 
1909    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
190C    84 C0                     TEST        AL,AL 
190E    74 1C                     JE          L$347 
1910    88 C2                     MOV         DL,AL 
1912    3C 41                     CMP         AL,0x41 
1914    72 0D                     JB          L$345 
1916    3C 5A                     CMP         AL,0x5a 
1918    77 09                     JA          L$345 
191A    30 F6                     XOR         DH,DH 
191C    89 D0                     MOV         AX,DX 
191E    05 20 00                  ADD         AX,0x0020 
1921    EB 04                     JMP         L$346 
1923                          L$345:
1923    30 F6                     XOR         DH,DH 
1925    89 D0                     MOV         AX,DX 
1927                          L$346:
1927    3A 42 90                  CMP         AL,byte ptr -0x70[BP+SI] 
192A    74 D3                     JE          L$343 
192C                          L$347:
192C    43                        INC         BX 
192D                          L$348:
192D    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
1930    80 3F 00                  CMP         byte ptr [BX],0x00 
1933    75 03                     JNE         L$349 
1935    E9 96 F9                  JMP         L$252 
1938                          L$349:
1938    89 D9                     MOV         CX,BX 
193A    8C D8                     MOV         AX,DS 
193C    8C 5E 60                  MOV         word ptr 0x60[BP],DS 
193F    8D 7E 90                  LEA         DI,-0x70[BP] 
1942    16                        PUSH        SS 
1943    1F                        POP         DS 
1944    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1947    A5                        MOVSW       
1948    A5                        MOVSW       
1949    A4                        MOVSB       
194A    8E D8                     MOV         DS,AX 
194C    80 3F 26                  CMP         byte ptr [BX],0x26 
194F    75 DB                     JNE         L$347 
1951    31 F6                     XOR         SI,SI 
1953    8E 5E 60                  MOV         DS,word ptr 0x60[BP] 
1956    EB AD                     JMP         L$344 
1958                          L$350:
1958    8D 77 05                  LEA         SI,0x5[BX] 
195B    89 F0                     MOV         AX,SI 
195D    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
1960    9A 00 00 00 00            CALL        strlen_ 
1965    40                        INC         AX 
1966    50                        PUSH        AX 
1967    8D 47 01                  LEA         AX,0x1[BX] 
196A    89 F3                     MOV         BX,SI 
196C    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
196F    89 CA                     MOV         DX,CX 
1971    9A 00 00 00 00            CALL        memmove_ 
1976    E9 7C FF                  JMP         L$342 
1979                          L$351:
1979    31 C0                     XOR         AX,AX 
197B    50                        PUSH        AX 
197C    50                        PUSH        AX 
197D    8B 7E 0E                  MOV         DI,word ptr 0xe[BP] 
1980    83 C7 42                  ADD         DI,0x0042 
1983    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
1986    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1989    8D B6 90 FD               LEA         SI,-0x270[BP] 
198D    8C 56 2E                  MOV         word ptr 0x2e[BP],SS 
1990    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
1996    75 0C                     JNE         L$352 
1998    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
199E    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
19A4                          L$352:
19A4    BB 1B 00                  MOV         BX,offset L$485 
19A7    B9 00 00                  MOV         CX,Form_DATA2 
19AA    89 F0                     MOV         AX,SI 
19AC    8B 56 2E                  MOV         DX,word ptr 0x2e[BP] 
19AF    9A 00 00 00 00            CALL        strstr_ 
19B4    89 C1                     MOV         CX,AX 
19B6    85 D2                     TEST        DX,DX 
19B8    75 04                     JNE         L$353 
19BA    85 C0                     TEST        AX,AX 
19BC    74 65                     JE          L$360 
19BE                          L$353:
19BE    BB 3F 00                  MOV         BX,0x003f 
19C1    89 F0                     MOV         AX,SI 
19C3    8B 56 2E                  MOV         DX,word ptr 0x2e[BP] 
19C6    9A 00 00 00 00            CALL        strchr_ 
19CB    85 D2                     TEST        DX,DX 
19CD    75 04                     JNE         L$354 
19CF    85 C0                     TEST        AX,AX 
19D1    74 04                     JE          L$355 
19D3                          L$354:
19D3    39 C1                     CMP         CX,AX 
19D5    73 4C                     JAE         L$360 
19D7                          L$355:
19D7    89 F3                     MOV         BX,SI 
19D9    8B 4E 2E                  MOV         CX,word ptr 0x2e[BP] 
19DC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19DF    8C D2                     MOV         DX,SS 
19E1    9A 00 00 00 00            CALL        strcpy_ 
19E6    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
19E9    16                        PUSH        SS 
19EA    1F                        POP         DS 
19EB    EB 01                     JMP         L$357 
19ED                          L$356:
19ED    43                        INC         BX 
19EE                          L$357:
19EE    8A 07                     MOV         AL,byte ptr [BX] 
19F0    84 C0                     TEST        AL,AL 
19F2    74 09                     JE          L$358 
19F4    3C 5C                     CMP         AL,0x5c 
19F6    75 F5                     JNE         L$356 
19F8    C6 07 2F                  MOV         byte ptr [BX],0x2f 
19FB    EB F0                     JMP         L$356 
19FD                          L$358:
19FD    BB 1F 00                  MOV         BX,offset L$486 
1A00    B9 00 00                  MOV         CX,Form_DATA2 
1A03    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A06    8C D2                     MOV         DX,SS 
1A08    9A 00 00 00 00            CALL        strstr_ 
1A0D    89 C6                     MOV         SI,AX 
1A0F    85 D2                     TEST        DX,DX 
1A11    75 04                     JNE         L$359 
1A13    85 C0                     TEST        AX,AX 
1A15    74 0F                     JE          L$361 
1A17                          L$359:
1A17    8D 5C 02                  LEA         BX,0x2[SI] 
1A1A    89 D1                     MOV         CX,DX 
1A1C    9A 00 00 00 00            CALL        strcpy_ 
1A21    EB DA                     JMP         L$358 
1A23                          L$360:
1A23    E9 74 01                  JMP         L$382 
1A26                          L$361:
1A26    BB 23 00                  MOV         BX,offset L$487 
1A29    B9 00 00                  MOV         CX,Form_DATA2 
1A2C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A2F    8C D2                     MOV         DX,SS 
1A31    9A 00 00 00 00            CALL        strstr_ 
1A36    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1A39    89 56 30                  MOV         word ptr 0x30[BP],DX 
1A3C    BB 28 00                  MOV         BX,offset L$488 
1A3F    B9 00 00                  MOV         CX,Form_DATA2 
1A42    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A45    8C D2                     MOV         DX,SS 
1A47    9A 00 00 00 00            CALL        strstr_ 
1A4C    89 C3                     MOV         BX,AX 
1A4E    89 46 4E                  MOV         word ptr 0x4e[BP],AX 
1A51    85 D2                     TEST        DX,DX 
1A53    75 04                     JNE         L$362 
1A55    85 C0                     TEST        AX,AX 
1A57    74 06                     JE          L$363 
1A59                          L$362:
1A59    83 C3 03                  ADD         BX,0x0003 
1A5C    89 5E 4E                  MOV         word ptr 0x4e[BP],BX 
1A5F                          L$363:
1A5F    83 7E 30 00               CMP         word ptr 0x30[BP],0x0000 
1A63    75 06                     JNE         L$364 
1A65    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1A69    74 23                     JE          L$366 
1A6B                          L$364:
1A6B    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1A6E    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A71    76 1B                     JBE         L$366 
1A73    8B 7E 30                  MOV         DI,word ptr 0x30[BP] 
1A76    89 C6                     MOV         SI,AX 
1A78    4E                        DEC         SI 
1A79    8E DF                     MOV         DS,DI 
1A7B                          L$365:
1A7B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A7F    76 0F                     JBE         L$367 
1A81    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1A84    74 0A                     JE          L$367 
1A86    3B 76 4E                  CMP         SI,word ptr 0x4e[BP] 
1A89    76 05                     JBE         L$367 
1A8B    4E                        DEC         SI 
1A8C    EB ED                     JMP         L$365 
1A8E                          L$366:
1A8E    EB 6E                     JMP         L$371 
1A90                          L$367:
1A90    8E DF                     MOV         DS,DI 
1A92    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1A95    75 06                     JNE         L$368 
1A97    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1A9B    77 37                     JA          L$370 
1A9D                          L$368:
1A9D    83 7E 30 00               CMP         word ptr 0x30[BP],0x0000 
1AA1    75 06                     JNE         L$369 
1AA3    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1AA7    74 55                     JE          L$371 
1AA9                          L$369:
1AA9    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1AAC    83 C3 03                  ADD         BX,0x0003 
1AAF    8B 4E 30                  MOV         CX,word ptr 0x30[BP] 
1AB2    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1AB5    89 CA                     MOV         DX,CX 
1AB7    9A 00 00 00 00            CALL        strcpy_ 
1ABC    BB 31 00                  MOV         BX,offset L$490 
1ABF    B9 00 00                  MOV         CX,Form_DATA2 
1AC2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1AC5    8C D2                     MOV         DX,SS 
1AC7    9A 00 00 00 00            CALL        strstr_ 
1ACC    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1ACF    89 56 30                  MOV         word ptr 0x30[BP],DX 
1AD2    EB C9                     JMP         L$368 
1AD4                          L$370:
1AD4    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1AD7    83 C3 03                  ADD         BX,0x0003 
1ADA    8B 4E 30                  MOV         CX,word ptr 0x30[BP] 
1ADD    89 F0                     MOV         AX,SI 
1ADF    89 FA                     MOV         DX,DI 
1AE1    9A 00 00 00 00            CALL        strcpy_ 
1AE6    BB 2C 00                  MOV         BX,offset L$489 
1AE9    B9 00 00                  MOV         CX,Form_DATA2 
1AEC    89 F0                     MOV         AX,SI 
1AEE    89 FA                     MOV         DX,DI 
1AF0    9A 00 00 00 00            CALL        strstr_ 
1AF5    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1AF8    89 56 30                  MOV         word ptr 0x30[BP],DX 
1AFB    E9 61 FF                  JMP         L$363 
1AFE                          L$371:
1AFE    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B01    8C 56 E6                  MOV         word ptr -0x1a[BP],SS 
1B04    16                        PUSH        SS 
1B05    07                        POP         ES 
1B06    EB 2C                     JMP         L$377 
1B08                          L$372:
1B08    46                        INC         SI 
1B09    83 FE 04                  CMP         SI,0x0004 
1B0C    7D 4E                     JGE         L$378 
1B0E                          L$373:
1B0E    89 CF                     MOV         DI,CX 
1B10    01 F7                     ADD         DI,SI 
1B12    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1B15    84 C0                     TEST        AL,AL 
1B17    74 1A                     JE          L$376 
1B19    3C 41                     CMP         AL,0x41 
1B1B    72 0D                     JB          L$374 
1B1D    3C 5A                     CMP         AL,0x5a 
1B1F    77 09                     JA          L$374 
1B21    30 E4                     XOR         AH,AH 
1B23    89 C2                     MOV         DX,AX 
1B25    83 C2 20                  ADD         DX,0x0020 
1B28    EB 04                     JMP         L$375 
1B2A                          L$374:
1B2A    30 E4                     XOR         AH,AH 
1B2C    89 C2                     MOV         DX,AX 
1B2E                          L$375:
1B2E    3A 52 BA                  CMP         DL,byte ptr -0x46[BP+SI] 
1B31    74 D5                     JE          L$372 
1B33                          L$376:
1B33    43                        INC         BX 
1B34                          L$377:
1B34    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1B37    80 3F 00                  CMP         byte ptr [BX],0x00 
1B3A    74 40                     JE          L$379 
1B3C    89 D9                     MOV         CX,BX 
1B3E    8C D8                     MOV         AX,DS 
1B40    8C 5E 6C                  MOV         word ptr 0x6c[BP],DS 
1B43    8D 7E BA                  LEA         DI,-0x46[BP] 
1B46    16                        PUSH        SS 
1B47    1F                        POP         DS 
1B48    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1B4B    A5                        MOVSW       
1B4C    A5                        MOVSW       
1B4D    A4                        MOVSB       
1B4E    8E D8                     MOV         DS,AX 
1B50    80 3F 26                  CMP         byte ptr [BX],0x26 
1B53    75 DE                     JNE         L$376 
1B55    31 F6                     XOR         SI,SI 
1B57    8E 5E 6C                  MOV         DS,word ptr 0x6c[BP] 
1B5A    EB B2                     JMP         L$373 
1B5C                          L$378:
1B5C    8D 77 05                  LEA         SI,0x5[BX] 
1B5F    89 F0                     MOV         AX,SI 
1B61    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B64    9A 00 00 00 00            CALL        strlen_ 
1B69    40                        INC         AX 
1B6A    50                        PUSH        AX 
1B6B    8D 47 01                  LEA         AX,0x1[BX] 
1B6E    89 F3                     MOV         BX,SI 
1B70    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
1B73    89 CA                     MOV         DX,CX 
1B75    9A 00 00 00 00            CALL        memmove_ 
1B7A    EB 82                     JMP         L$371 
1B7C                          L$379:
1B7C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1B7F    8C D2                     MOV         DX,SS 
1B81    52                        PUSH        DX 
1B82    50                        PUSH        AX 
1B83    31 DB                     XOR         BX,BX 
1B85                          L$380:
1B85    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
1B88    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
1B8B    9A 00 00 00 00            CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
1B90                          L$381:
1B90    8D A6 80 00               LEA         SP,0x80[BP] 
1B94    5D                        POP         BP 
1B95    5F                        POP         DI 
1B96    5E                        POP         SI 
1B97    59                        POP         CX 
1B98    5B                        POP         BX 
1B99    CB                        RETF        
1B9A                          L$382:
1B9A    BB 36 00                  MOV         BX,offset L$491 
1B9D    B9 00 00                  MOV         CX,Form_DATA2 
1BA0    89 F0                     MOV         AX,SI 
1BA2    8B 56 2E                  MOV         DX,word ptr 0x2e[BP] 
1BA5    9A 00 00 00 00            CALL        strstr_ 
1BAA    3B 56 2E                  CMP         DX,word ptr 0x2e[BP] 
1BAD    75 60                     JNE         L$387 
1BAF    39 F0                     CMP         AX,SI 
1BB1    75 5C                     JNE         L$387 
1BB3    BB 39 00                  MOV         BX,offset L$492 
1BB6    B9 00 00                  MOV         CX,Form_DATA2 
1BB9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1BBC    8C D2                     MOV         DX,SS 
1BBE    9A 00 00 00 00            CALL        strcpy_ 
1BC3    89 F3                     MOV         BX,SI 
1BC5    8B 4E 2E                  MOV         CX,word ptr 0x2e[BP] 
1BC8    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
1BCB    8C D2                     MOV         DX,SS 
1BCD    9A 00 00 00 00            CALL        strcpy_ 
1BD2    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1BD5    16                        PUSH        SS 
1BD6    1F                        POP         DS 
1BD7    EB 01                     JMP         L$384 
1BD9                          L$383:
1BD9    43                        INC         BX 
1BDA                          L$384:
1BDA    8A 07                     MOV         AL,byte ptr [BX] 
1BDC    84 C0                     TEST        AL,AL 
1BDE    74 09                     JE          L$385 
1BE0    3C 5C                     CMP         AL,0x5c 
1BE2    75 F5                     JNE         L$383 
1BE4    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1BE7    EB F0                     JMP         L$383 
1BE9                          L$385:
1BE9    BB 1F 00                  MOV         BX,offset L$486 
1BEC    B9 00 00                  MOV         CX,Form_DATA2 
1BEF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1BF2    8C D2                     MOV         DX,SS 
1BF4    9A 00 00 00 00            CALL        strstr_ 
1BF9    89 C6                     MOV         SI,AX 
1BFB    85 D2                     TEST        DX,DX 
1BFD    75 04                     JNE         L$386 
1BFF    85 C0                     TEST        AX,AX 
1C01    74 0F                     JE          L$388 
1C03                          L$386:
1C03    8D 5C 02                  LEA         BX,0x2[SI] 
1C06    89 D1                     MOV         CX,DX 
1C08    9A 00 00 00 00            CALL        strcpy_ 
1C0D    EB DA                     JMP         L$385 
1C0F                          L$387:
1C0F    E9 5A 01                  JMP         L$407 
1C12                          L$388:
1C12    BB 23 00                  MOV         BX,offset L$487 
1C15    B9 00 00                  MOV         CX,Form_DATA2 
1C18    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C1B    8C D2                     MOV         DX,SS 
1C1D    9A 00 00 00 00            CALL        strstr_ 
1C22    89 46 06                  MOV         word ptr 0x6[BP],AX 
1C25    89 56 10                  MOV         word ptr 0x10[BP],DX 
1C28    BB 28 00                  MOV         BX,offset L$488 
1C2B    B9 00 00                  MOV         CX,Form_DATA2 
1C2E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C31    8C D2                     MOV         DX,SS 
1C33    9A 00 00 00 00            CALL        strstr_ 
1C38    89 C3                     MOV         BX,AX 
1C3A    89 46 74                  MOV         word ptr 0x74[BP],AX 
1C3D    85 D2                     TEST        DX,DX 
1C3F    75 04                     JNE         L$389 
1C41    85 C0                     TEST        AX,AX 
1C43    74 06                     JE          L$390 
1C45                          L$389:
1C45    83 C3 03                  ADD         BX,0x0003 
1C48    89 5E 74                  MOV         word ptr 0x74[BP],BX 
1C4B                          L$390:
1C4B    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
1C4F    75 06                     JNE         L$391 
1C51    83 7E 06 00               CMP         word ptr 0x6[BP],0x0000 
1C55    74 23                     JE          L$393 
1C57                          L$391:
1C57    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
1C5A    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C5D    76 1B                     JBE         L$393 
1C5F    8B 7E 10                  MOV         DI,word ptr 0x10[BP] 
1C62    89 C6                     MOV         SI,AX 
1C64    4E                        DEC         SI 
1C65    8E DF                     MOV         DS,DI 
1C67                          L$392:
1C67    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C6B    76 0F                     JBE         L$394 
1C6D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1C70    74 0A                     JE          L$394 
1C72    3B 76 74                  CMP         SI,word ptr 0x74[BP] 
1C75    76 05                     JBE         L$394 
1C77    4E                        DEC         SI 
1C78    EB ED                     JMP         L$392 
1C7A                          L$393:
1C7A    EB 6E                     JMP         L$398 
1C7C                          L$394:
1C7C    8E DF                     MOV         DS,DI 
1C7E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1C81    75 06                     JNE         L$395 
1C83    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1C87    77 37                     JA          L$397 
1C89                          L$395:
1C89    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
1C8D    75 06                     JNE         L$396 
1C8F    83 7E 06 00               CMP         word ptr 0x6[BP],0x0000 
1C93    74 55                     JE          L$398 
1C95                          L$396:
1C95    8B 5E 06                  MOV         BX,word ptr 0x6[BP] 
1C98    83 C3 03                  ADD         BX,0x0003 
1C9B    8B 4E 10                  MOV         CX,word ptr 0x10[BP] 
1C9E    8B 46 06                  MOV         AX,word ptr 0x6[BP] 
1CA1    89 CA                     MOV         DX,CX 
1CA3    9A 00 00 00 00            CALL        strcpy_ 
1CA8    BB 31 00                  MOV         BX,offset L$490 
1CAB    B9 00 00                  MOV         CX,Form_DATA2 
1CAE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CB1    8C D2                     MOV         DX,SS 
1CB3    9A 00 00 00 00            CALL        strstr_ 
1CB8    89 46 06                  MOV         word ptr 0x6[BP],AX 
1CBB    89 56 10                  MOV         word ptr 0x10[BP],DX 
1CBE    EB C9                     JMP         L$395 
1CC0                          L$397:
1CC0    8B 5E 06                  MOV         BX,word ptr 0x6[BP] 
1CC3    83 C3 03                  ADD         BX,0x0003 
1CC6    8B 4E 10                  MOV         CX,word ptr 0x10[BP] 
1CC9    89 F0                     MOV         AX,SI 
1CCB    89 FA                     MOV         DX,DI 
1CCD    9A 00 00 00 00            CALL        strcpy_ 
1CD2    BB 2C 00                  MOV         BX,offset L$489 
1CD5    B9 00 00                  MOV         CX,Form_DATA2 
1CD8    89 F0                     MOV         AX,SI 
1CDA    89 FA                     MOV         DX,DI 
1CDC    9A 00 00 00 00            CALL        strstr_ 
1CE1    89 46 06                  MOV         word ptr 0x6[BP],AX 
1CE4    89 56 10                  MOV         word ptr 0x10[BP],DX 
1CE7    E9 61 FF                  JMP         L$390 
1CEA                          L$398:
1CEA    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1CED    8C 56 22                  MOV         word ptr 0x22[BP],SS 
1CF0    16                        PUSH        SS 
1CF1    07                        POP         ES 
1CF2    EB 2C                     JMP         L$404 
1CF4                          L$399:
1CF4    46                        INC         SI 
1CF5    83 FE 04                  CMP         SI,0x0004 
1CF8    7D 51                     JGE         L$406 
1CFA                          L$400:
1CFA    89 CF                     MOV         DI,CX 
1CFC    01 F7                     ADD         DI,SI 
1CFE    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1D01    84 C0                     TEST        AL,AL 
1D03    74 1A                     JE          L$403 
1D05    3C 41                     CMP         AL,0x41 
1D07    72 0D                     JB          L$401 
1D09    3C 5A                     CMP         AL,0x5a 
1D0B    77 09                     JA          L$401 
1D0D    30 E4                     XOR         AH,AH 
1D0F    89 C2                     MOV         DX,AX 
1D11    83 C2 20                  ADD         DX,0x0020 
1D14    EB 04                     JMP         L$402 
1D16                          L$401:
1D16    30 E4                     XOR         AH,AH 
1D18    89 C2                     MOV         DX,AX 
1D1A                          L$402:
1D1A    3A 52 A8                  CMP         DL,byte ptr -0x58[BP+SI] 
1D1D    74 D5                     JE          L$399 
1D1F                          L$403:
1D1F    43                        INC         BX 
1D20                          L$404:
1D20    8E 5E 22                  MOV         DS,word ptr 0x22[BP] 
1D23    80 3F 00                  CMP         byte ptr [BX],0x00 
1D26    75 03                     JNE         L$405 
1D28    E9 51 FE                  JMP         L$379 
1D2B                          L$405:
1D2B    89 D9                     MOV         CX,BX 
1D2D    8C D8                     MOV         AX,DS 
1D2F    8C 5E 76                  MOV         word ptr 0x76[BP],DS 
1D32    8D 7E A8                  LEA         DI,-0x58[BP] 
1D35    16                        PUSH        SS 
1D36    1F                        POP         DS 
1D37    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1D3A    A5                        MOVSW       
1D3B    A5                        MOVSW       
1D3C    A4                        MOVSB       
1D3D    8E D8                     MOV         DS,AX 
1D3F    80 3F 26                  CMP         byte ptr [BX],0x26 
1D42    75 DB                     JNE         L$403 
1D44    31 F6                     XOR         SI,SI 
1D46    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
1D49    EB AF                     JMP         L$400 
1D4B                          L$406:
1D4B    8D 77 05                  LEA         SI,0x5[BX] 
1D4E    89 F0                     MOV         AX,SI 
1D50    8B 56 22                  MOV         DX,word ptr 0x22[BP] 
1D53    9A 00 00 00 00            CALL        strlen_ 
1D58    40                        INC         AX 
1D59    50                        PUSH        AX 
1D5A    8D 47 01                  LEA         AX,0x1[BX] 
1D5D    89 F3                     MOV         BX,SI 
1D5F    8B 4E 22                  MOV         CX,word ptr 0x22[BP] 
1D62    89 CA                     MOV         DX,CX 
1D64    9A 00 00 00 00            CALL        memmove_ 
1D69    E9 7E FF                  JMP         L$398 
1D6C                          L$407:
1D6C    8E 5E 2E                  MOV         DS,word ptr 0x2e[BP] 
1D6F    80 3C 23                  CMP         byte ptr [SI],0x23 
1D72    75 5B                     JNE         L$412 
1D74    89 FB                     MOV         BX,DI 
1D76    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
1D79    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D7C    8C D2                     MOV         DX,SS 
1D7E    9A 00 00 00 00            CALL        strcpy_ 
1D83    BB 23 00                  MOV         BX,0x0023 
1D86    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1D89    8C D2                     MOV         DX,SS 
1D8B    9A 00 00 00 00            CALL        strchr_ 
1D90    89 C3                     MOV         BX,AX 
1D92    85 D2                     TEST        DX,DX 
1D94    75 04                     JNE         L$408 
1D96    85 C0                     TEST        AX,AX 
1D98    74 05                     JE          L$409 
1D9A                          L$408:
1D9A    8E DA                     MOV         DS,DX 
1D9C    C6 07 00                  MOV         byte ptr [BX],0x00 
1D9F                          L$409:
1D9F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1DA2    8C D2                     MOV         DX,SS 
1DA4    9A 00 00 00 00            CALL        strlen_ 
1DA9    8C D2                     MOV         DX,SS 
1DAB    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1DAE    89 F3                     MOV         BX,SI 
1DB0    8B 4E 2E                  MOV         CX,word ptr 0x2e[BP] 
1DB3    9A 00 00 00 00            CALL        strcpy_ 
1DB8    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1DBB    16                        PUSH        SS 
1DBC    1F                        POP         DS 
1DBD    EB 01                     JMP         L$411 
1DBF                          L$410:
1DBF    43                        INC         BX 
1DC0                          L$411:
1DC0    8A 07                     MOV         AL,byte ptr [BX] 
1DC2    84 C0                     TEST        AL,AL 
1DC4    74 0C                     JE          L$413 
1DC6    3C 5C                     CMP         AL,0x5c 
1DC8    75 F5                     JNE         L$410 
1DCA    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1DCD    EB F0                     JMP         L$410 
1DCF                          L$412:
1DCF    E9 80 01                  JMP         L$434 
1DD2                          L$413:
1DD2    BB 1F 00                  MOV         BX,offset L$486 
1DD5    B9 00 00                  MOV         CX,Form_DATA2 
1DD8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1DDB    8C D2                     MOV         DX,SS 
1DDD    9A 00 00 00 00            CALL        strstr_ 
1DE2    89 C6                     MOV         SI,AX 
1DE4    85 D2                     TEST        DX,DX 
1DE6    75 04                     JNE         L$414 
1DE8    85 C0                     TEST        AX,AX 
1DEA    74 0C                     JE          L$415 
1DEC                          L$414:
1DEC    8D 5C 02                  LEA         BX,0x2[SI] 
1DEF    89 D1                     MOV         CX,DX 
1DF1    9A 00 00 00 00            CALL        strcpy_ 
1DF6    EB DA                     JMP         L$413 
1DF8                          L$415:
1DF8    BB 23 00                  MOV         BX,offset L$487 
1DFB    B9 00 00                  MOV         CX,Form_DATA2 
1DFE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E01    8C D2                     MOV         DX,SS 
1E03    9A 00 00 00 00            CALL        strstr_ 
1E08    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1E0B    89 56 24                  MOV         word ptr 0x24[BP],DX 
1E0E    BB 28 00                  MOV         BX,offset L$488 
1E11    B9 00 00                  MOV         CX,Form_DATA2 
1E14    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E17    8C D2                     MOV         DX,SS 
1E19    9A 00 00 00 00            CALL        strstr_ 
1E1E    89 C3                     MOV         BX,AX 
1E20    89 46 56                  MOV         word ptr 0x56[BP],AX 
1E23    85 D2                     TEST        DX,DX 
1E25    75 04                     JNE         L$416 
1E27    85 C0                     TEST        AX,AX 
1E29    74 06                     JE          L$417 
1E2B                          L$416:
1E2B    83 C3 03                  ADD         BX,0x0003 
1E2E    89 5E 56                  MOV         word ptr 0x56[BP],BX 
1E31                          L$417:
1E31    83 7E 24 00               CMP         word ptr 0x24[BP],0x0000 
1E35    75 06                     JNE         L$418 
1E37    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1E3B    74 23                     JE          L$420 
1E3D                          L$418:
1E3D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1E40    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E43    76 1B                     JBE         L$420 
1E45    8B 7E 24                  MOV         DI,word ptr 0x24[BP] 
1E48    89 C6                     MOV         SI,AX 
1E4A    4E                        DEC         SI 
1E4B    8E DF                     MOV         DS,DI 
1E4D                          L$419:
1E4D    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E51    76 0F                     JBE         L$421 
1E53    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1E56    74 0A                     JE          L$421 
1E58    3B 76 56                  CMP         SI,word ptr 0x56[BP] 
1E5B    76 05                     JBE         L$421 
1E5D    4E                        DEC         SI 
1E5E    EB ED                     JMP         L$419 
1E60                          L$420:
1E60    EB 6E                     JMP         L$425 
1E62                          L$421:
1E62    8E DF                     MOV         DS,DI 
1E64    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1E67    75 06                     JNE         L$422 
1E69    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E6D    77 37                     JA          L$424 
1E6F                          L$422:
1E6F    83 7E 24 00               CMP         word ptr 0x24[BP],0x0000 
1E73    75 06                     JNE         L$423 
1E75    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1E79    74 55                     JE          L$425 
1E7B                          L$423:
1E7B    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1E7E    83 C3 03                  ADD         BX,0x0003 
1E81    8B 4E 24                  MOV         CX,word ptr 0x24[BP] 
1E84    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1E87    89 CA                     MOV         DX,CX 
1E89    9A 00 00 00 00            CALL        strcpy_ 
1E8E    BB 31 00                  MOV         BX,offset L$490 
1E91    B9 00 00                  MOV         CX,Form_DATA2 
1E94    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1E97    8C D2                     MOV         DX,SS 
1E99    9A 00 00 00 00            CALL        strstr_ 
1E9E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1EA1    89 56 24                  MOV         word ptr 0x24[BP],DX 
1EA4    EB C9                     JMP         L$422 
1EA6                          L$424:
1EA6    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1EA9    83 C3 03                  ADD         BX,0x0003 
1EAC    8B 4E 24                  MOV         CX,word ptr 0x24[BP] 
1EAF    89 F0                     MOV         AX,SI 
1EB1    89 FA                     MOV         DX,DI 
1EB3    9A 00 00 00 00            CALL        strcpy_ 
1EB8    BB 2C 00                  MOV         BX,offset L$489 
1EBB    B9 00 00                  MOV         CX,Form_DATA2 
1EBE    89 F0                     MOV         AX,SI 
1EC0    89 FA                     MOV         DX,DI 
1EC2    9A 00 00 00 00            CALL        strstr_ 
1EC7    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1ECA    89 56 24                  MOV         word ptr 0x24[BP],DX 
1ECD    E9 61 FF                  JMP         L$417 
1ED0                          L$425:
1ED0    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1ED3    8C 56 F6                  MOV         word ptr -0xa[BP],SS 
1ED6    16                        PUSH        SS 
1ED7    07                        POP         ES 
1ED8    EB 2C                     JMP         L$431 
1EDA                          L$426:
1EDA    46                        INC         SI 
1EDB    83 FE 04                  CMP         SI,0x0004 
1EDE    7D 51                     JGE         L$433 
1EE0                          L$427:
1EE0    89 CF                     MOV         DI,CX 
1EE2    01 F7                     ADD         DI,SI 
1EE4    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1EE7    84 C0                     TEST        AL,AL 
1EE9    74 1A                     JE          L$430 
1EEB    3C 41                     CMP         AL,0x41 
1EED    72 0D                     JB          L$428 
1EEF    3C 5A                     CMP         AL,0x5a 
1EF1    77 09                     JA          L$428 
1EF3    30 E4                     XOR         AH,AH 
1EF5    89 C2                     MOV         DX,AX 
1EF7    83 C2 20                  ADD         DX,0x0020 
1EFA    EB 04                     JMP         L$429 
1EFC                          L$428:
1EFC    30 E4                     XOR         AH,AH 
1EFE    89 C2                     MOV         DX,AX 
1F00                          L$429:
1F00    3A 52 AE                  CMP         DL,byte ptr -0x52[BP+SI] 
1F03    74 D5                     JE          L$426 
1F05                          L$430:
1F05    43                        INC         BX 
1F06                          L$431:
1F06    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1F09    80 3F 00                  CMP         byte ptr [BX],0x00 
1F0C    75 03                     JNE         L$432 
1F0E    E9 6B FC                  JMP         L$379 
1F11                          L$432:
1F11    89 D9                     MOV         CX,BX 
1F13    8C D8                     MOV         AX,DS 
1F15    8C 5E 64                  MOV         word ptr 0x64[BP],DS 
1F18    8D 7E AE                  LEA         DI,-0x52[BP] 
1F1B    16                        PUSH        SS 
1F1C    1F                        POP         DS 
1F1D    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1F20    A5                        MOVSW       
1F21    A5                        MOVSW       
1F22    A4                        MOVSB       
1F23    8E D8                     MOV         DS,AX 
1F25    80 3F 26                  CMP         byte ptr [BX],0x26 
1F28    75 DB                     JNE         L$430 
1F2A    31 F6                     XOR         SI,SI 
1F2C    8E 5E 64                  MOV         DS,word ptr 0x64[BP] 
1F2F    EB AF                     JMP         L$427 
1F31                          L$433:
1F31    8D 77 05                  LEA         SI,0x5[BX] 
1F34    89 F0                     MOV         AX,SI 
1F36    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1F39    9A 00 00 00 00            CALL        strlen_ 
1F3E    40                        INC         AX 
1F3F    50                        PUSH        AX 
1F40    8D 47 01                  LEA         AX,0x1[BX] 
1F43    89 F3                     MOV         BX,SI 
1F45    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
1F48    89 CA                     MOV         DX,CX 
1F4A    9A 00 00 00 00            CALL        memmove_ 
1F4F    E9 7E FF                  JMP         L$425 
1F52                          L$434:
1F52    BB 3F 00                  MOV         BX,0x003f 
1F55    89 F8                     MOV         AX,DI 
1F57    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1F5A    9A 00 00 00 00            CALL        strchr_ 
1F5F    89 C1                     MOV         CX,AX 
1F61    85 D2                     TEST        DX,DX 
1F63    75 04                     JNE         L$435 
1F65    85 C0                     TEST        AX,AX 
1F67    74 3C                     JE          L$439 
1F69                          L$435:
1F69    BB 2F 00                  MOV         BX,0x002f 
1F6C    89 F8                     MOV         AX,DI 
1F6E    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1F71    9A 00 00 00 00            CALL        strchr_ 
1F76                          L$436:
1F76    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1F79    89 56 16                  MOV         word ptr 0x16[BP],DX 
1F7C    83 7E 16 00               CMP         word ptr 0x16[BP],0x0000 
1F80    75 06                     JNE         L$437 
1F82    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
1F86    74 3D                     JE          L$441 
1F88                          L$437:
1F88    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1F8B    40                        INC         AX 
1F8C    BB 2F 00                  MOV         BX,0x002f 
1F8F    8B 56 16                  MOV         DX,word ptr 0x16[BP] 
1F92    9A 00 00 00 00            CALL        strchr_ 
1F97    85 D2                     TEST        DX,DX 
1F99    75 04                     JNE         L$438 
1F9B    85 C0                     TEST        AX,AX 
1F9D    74 5E                     JE          L$444 
1F9F                          L$438:
1F9F    39 C8                     CMP         AX,CX 
1FA1    73 5A                     JAE         L$444 
1FA3    EB D1                     JMP         L$436 
1FA5                          L$439:
1FA5    BB 3F 00                  MOV         BX,offset L$493 
1FA8    B9 00 00                  MOV         CX,Form_DATA2 
1FAB    89 F8                     MOV         AX,DI 
1FAD    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1FB0    9A 00 00 00 00            CALL        strstr_ 
1FB5    85 D2                     TEST        DX,DX 
1FB7    75 04                     JNE         L$440 
1FB9    85 C0                     TEST        AX,AX 
1FBB    74 0A                     JE          L$442 
1FBD                          L$440:
1FBD    05 03 00                  ADD         AX,0x0003 
1FC0    BB 2F 00                  MOV         BX,0x002f 
1FC3    EB 0A                     JMP         L$443 
1FC5                          L$441:
1FC5    EB 36                     JMP         L$444 
1FC7                          L$442:
1FC7    BB 2F 00                  MOV         BX,0x002f 
1FCA    89 F8                     MOV         AX,DI 
1FCC    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1FCF                          L$443:
1FCF    9A 00 00 00 00            CALL        strrchr_ 
1FD4    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1FD7    89 56 16                  MOV         word ptr 0x16[BP],DX 
1FDA    83 7E 16 00               CMP         word ptr 0x16[BP],0x0000 
1FDE    75 1D                     JNE         L$444 
1FE0    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
1FE4    75 17                     JNE         L$444 
1FE6    89 F8                     MOV         AX,DI 
1FE8    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1FEB    9A 00 00 00 00            CALL        strlen_ 
1FF0    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1FF3    89 56 16                  MOV         word ptr 0x16[BP],DX 
1FF6    89 FA                     MOV         DX,DI 
1FF8    01 C2                     ADD         DX,AX 
1FFA    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1FFD                          L$444:
1FFD    8E 5E 2E                  MOV         DS,word ptr 0x2e[BP] 
2000    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2003    75 3C                     JNE         L$449 
2005    8E 5E 2E                  MOV         DS,word ptr 0x2e[BP] 
2008                          L$445:
2008    80 3C 2F                  CMP         byte ptr [SI],0x2f 
200B    75 03                     JNE         L$446 
200D    46                        INC         SI 
200E    EB F8                     JMP         L$445 
2010                          L$446:
2010    BB 43 00                  MOV         BX,offset L$494 
2013    B9 00 00                  MOV         CX,Form_DATA2 
2016    89 F8                     MOV         AX,DI 
2018    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
201B    9A 00 00 00 00            CALL        strstr_ 
2020    85 D2                     TEST        DX,DX 
2022    75 04                     JNE         L$447 
2024    85 C0                     TEST        AX,AX 
2026    74 19                     JE          L$449 
2028                          L$447:
2028    05 03 00                  ADD         AX,0x0003 
202B    BB 2F 00                  MOV         BX,0x002f 
202E    9A 00 00 00 00            CALL        strchr_ 
2033    85 D2                     TEST        DX,DX 
2035    75 04                     JNE         L$448 
2037    85 C0                     TEST        AX,AX 
2039    74 06                     JE          L$449 
203B                          L$448:
203B    89 46 F4                  MOV         word ptr -0xc[BP],AX 
203E    89 56 16                  MOV         word ptr 0x16[BP],DX 
2041                          L$449:
2041    83 7E 16 00               CMP         word ptr 0x16[BP],0x0000 
2045    75 06                     JNE         L$450 
2047    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
204B    74 3A                     JE          L$455 
204D                          L$450:
204D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2050    16                        PUSH        SS 
2051    1F                        POP         DS 
2052    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
2055    8E C2                     MOV         ES,DX 
2057    EB 08                     JMP         L$452 
2059                          L$451:
2059    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
205C    88 07                     MOV         byte ptr [BX],AL 
205E    89 CB                     MOV         BX,CX 
2060    47                        INC         DI 
2061                          L$452:
2061    8D 4F 01                  LEA         CX,0x1[BX] 
2064    3B 56 16                  CMP         DX,word ptr 0x16[BP] 
2067    75 F0                     JNE         L$451 
2069    3B 7E F4                  CMP         DI,word ptr -0xc[BP] 
206C    75 EB                     JNE         L$451 
206E    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2071    8E 46 2E                  MOV         ES,word ptr 0x2e[BP] 
2074    89 CB                     MOV         BX,CX 
2076    EB 04                     JMP         L$454 
2078                          L$453:
2078    88 07                     MOV         byte ptr [BX],AL 
207A    43                        INC         BX 
207B    46                        INC         SI 
207C                          L$454:
207C    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
207F    84 C0                     TEST        AL,AL 
2081    75 F5                     JNE         L$453 
2083    88 07                     MOV         byte ptr [BX],AL 
2085    EB 1F                     JMP         L$456 
2087                          L$455:
2087    BB 47 00                  MOV         BX,offset L$495 
208A    B9 00 00                  MOV         CX,Form_DATA2 
208D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2090    8C D2                     MOV         DX,SS 
2092    9A 00 00 00 00            CALL        strcpy_ 
2097    89 F3                     MOV         BX,SI 
2099    8B 4E 2E                  MOV         CX,word ptr 0x2e[BP] 
209C    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
209F    8C D2                     MOV         DX,SS 
20A1    9A 00 00 00 00            CALL        strcpy_ 
20A6                          L$456:
20A6    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20A9    16                        PUSH        SS 
20AA    1F                        POP         DS 
20AB    EB 01                     JMP         L$458 
20AD                          L$457:
20AD    43                        INC         BX 
20AE                          L$458:
20AE    8A 07                     MOV         AL,byte ptr [BX] 
20B0    84 C0                     TEST        AL,AL 
20B2    74 09                     JE          L$459 
20B4    3C 5C                     CMP         AL,0x5c 
20B6    75 F5                     JNE         L$457 
20B8    C6 07 2F                  MOV         byte ptr [BX],0x2f 
20BB    EB F0                     JMP         L$457 
20BD                          L$459:
20BD    BB 1F 00                  MOV         BX,offset L$486 
20C0    B9 00 00                  MOV         CX,Form_DATA2 
20C3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20C6    8C D2                     MOV         DX,SS 
20C8    9A 00 00 00 00            CALL        strstr_ 
20CD    89 C6                     MOV         SI,AX 
20CF    85 D2                     TEST        DX,DX 
20D1    75 04                     JNE         L$460 
20D3    85 C0                     TEST        AX,AX 
20D5    74 0C                     JE          L$461 
20D7                          L$460:
20D7    8D 5C 02                  LEA         BX,0x2[SI] 
20DA    89 D1                     MOV         CX,DX 
20DC    9A 00 00 00 00            CALL        strcpy_ 
20E1    EB DA                     JMP         L$459 
20E3                          L$461:
20E3    BB 23 00                  MOV         BX,offset L$487 
20E6    B9 00 00                  MOV         CX,Form_DATA2 
20E9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20EC    8C D2                     MOV         DX,SS 
20EE    9A 00 00 00 00            CALL        strstr_ 
20F3    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
20F6    89 56 04                  MOV         word ptr 0x4[BP],DX 
20F9    BB 28 00                  MOV         BX,offset L$488 
20FC    B9 00 00                  MOV         CX,Form_DATA2 
20FF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2102    8C D2                     MOV         DX,SS 
2104    9A 00 00 00 00            CALL        strstr_ 
2109    89 C3                     MOV         BX,AX 
210B    89 46 7E                  MOV         word ptr 0x7e[BP],AX 
210E    85 D2                     TEST        DX,DX 
2110    75 04                     JNE         L$462 
2112    85 C0                     TEST        AX,AX 
2114    74 06                     JE          L$463 
2116                          L$462:
2116    83 C3 03                  ADD         BX,0x0003 
2119    89 5E 7E                  MOV         word ptr 0x7e[BP],BX 
211C                          L$463:
211C    83 7E 04 00               CMP         word ptr 0x4[BP],0x0000 
2120    75 06                     JNE         L$464 
2122    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
2126    74 23                     JE          L$466 
2128                          L$464:
2128    8B 46 3A                  MOV         AX,word ptr 0x3a[BP] 
212B    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
212E    76 1B                     JBE         L$466 
2130    8B 7E 04                  MOV         DI,word ptr 0x4[BP] 
2133    89 C6                     MOV         SI,AX 
2135    4E                        DEC         SI 
2136    8E DF                     MOV         DS,DI 
2138                          L$465:
2138    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
213C    76 0F                     JBE         L$467 
213E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2141    74 0A                     JE          L$467 
2143    3B 76 7E                  CMP         SI,word ptr 0x7e[BP] 
2146    76 05                     JBE         L$467 
2148    4E                        DEC         SI 
2149    EB ED                     JMP         L$465 
214B                          L$466:
214B    EB 6E                     JMP         L$471 
214D                          L$467:
214D    8E DF                     MOV         DS,DI 
214F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2152    75 06                     JNE         L$468 
2154    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2158    77 37                     JA          L$470 
215A                          L$468:
215A    83 7E 04 00               CMP         word ptr 0x4[BP],0x0000 
215E    75 06                     JNE         L$469 
2160    83 7E 3A 00               CMP         word ptr 0x3a[BP],0x0000 
2164    74 55                     JE          L$471 
2166                          L$469:
2166    8B 5E 3A                  MOV         BX,word ptr 0x3a[BP] 
2169    83 C3 03                  ADD         BX,0x0003 
216C    8B 4E 04                  MOV         CX,word ptr 0x4[BP] 
216F    8B 46 3A                  MOV         AX,word ptr 0x3a[BP] 
2172    89 CA                     MOV         DX,CX 
2174    9A 00 00 00 00            CALL        strcpy_ 
2179    BB 31 00                  MOV         BX,offset L$490 
217C    B9 00 00                  MOV         CX,Form_DATA2 
217F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2182    8C D2                     MOV         DX,SS 
2184    9A 00 00 00 00            CALL        strstr_ 
2189    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
218C    89 56 04                  MOV         word ptr 0x4[BP],DX 
218F    EB C9                     JMP         L$468 
2191                          L$470:
2191    8B 5E 3A                  MOV         BX,word ptr 0x3a[BP] 
2194    83 C3 03                  ADD         BX,0x0003 
2197    8B 4E 04                  MOV         CX,word ptr 0x4[BP] 
219A    89 F0                     MOV         AX,SI 
219C    89 FA                     MOV         DX,DI 
219E    9A 00 00 00 00            CALL        strcpy_ 
21A3    BB 2C 00                  MOV         BX,offset L$489 
21A6    B9 00 00                  MOV         CX,Form_DATA2 
21A9    89 F0                     MOV         AX,SI 
21AB    89 FA                     MOV         DX,DI 
21AD    9A 00 00 00 00            CALL        strstr_ 
21B2    89 46 3A                  MOV         word ptr 0x3a[BP],AX 
21B5    89 56 04                  MOV         word ptr 0x4[BP],DX 
21B8    E9 61 FF                  JMP         L$463 
21BB                          L$471:
21BB    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21BE    8C 56 3C                  MOV         word ptr 0x3c[BP],SS 
21C1    16                        PUSH        SS 
21C2    07                        POP         ES 
21C3    EB 2C                     JMP         L$477 
21C5                          L$472:
21C5    46                        INC         SI 
21C6    83 FE 04                  CMP         SI,0x0004 
21C9    7D 51                     JGE         L$479 
21CB                          L$473:
21CB    89 CF                     MOV         DI,CX 
21CD    01 F7                     ADD         DI,SI 
21CF    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
21D2    84 C0                     TEST        AL,AL 
21D4    74 1A                     JE          L$476 
21D6    3C 41                     CMP         AL,0x41 
21D8    72 0D                     JB          L$474 
21DA    3C 5A                     CMP         AL,0x5a 
21DC    77 09                     JA          L$474 
21DE    30 E4                     XOR         AH,AH 
21E0    89 C2                     MOV         DX,AX 
21E2    83 C2 20                  ADD         DX,0x0020 
21E5    EB 04                     JMP         L$475 
21E7                          L$474:
21E7    30 E4                     XOR         AH,AH 
21E9    89 C2                     MOV         DX,AX 
21EB                          L$475:
21EB    3A 52 D2                  CMP         DL,byte ptr -0x2e[BP+SI] 
21EE    74 D5                     JE          L$472 
21F0                          L$476:
21F0    43                        INC         BX 
21F1                          L$477:
21F1    8E 5E 3C                  MOV         DS,word ptr 0x3c[BP] 
21F4    80 3F 00                  CMP         byte ptr [BX],0x00 
21F7    75 03                     JNE         L$478 
21F9    E9 80 F9                  JMP         L$379 
21FC                          L$478:
21FC    89 D9                     MOV         CX,BX 
21FE    8C D8                     MOV         AX,DS 
2200    8C 5E 62                  MOV         word ptr 0x62[BP],DS 
2203    8D 7E D2                  LEA         DI,-0x2e[BP] 
2206    16                        PUSH        SS 
2207    1F                        POP         DS 
2208    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
220B    A5                        MOVSW       
220C    A5                        MOVSW       
220D    A4                        MOVSB       
220E    8E D8                     MOV         DS,AX 
2210    80 3F 26                  CMP         byte ptr [BX],0x26 
2213    75 DB                     JNE         L$476 
2215    31 F6                     XOR         SI,SI 
2217    8E 5E 62                  MOV         DS,word ptr 0x62[BP] 
221A    EB AF                     JMP         L$473 
221C                          L$479:
221C    8D 77 05                  LEA         SI,0x5[BX] 
221F    89 F0                     MOV         AX,SI 
2221    8B 56 3C                  MOV         DX,word ptr 0x3c[BP] 
2224    9A 00 00 00 00            CALL        strlen_ 
2229    40                        INC         AX 
222A    50                        PUSH        AX 
222B    8D 47 01                  LEA         AX,0x1[BX] 
222E    89 F3                     MOV         BX,SI 
2230    8B 4E 3C                  MOV         CX,word ptr 0x3c[BP] 
2233    89 CA                     MOV         DX,CX 
2235    9A 00 00 00 00            CALL        memmove_ 
223A    E9 7E FF                  JMP         L$471 

Routine Size: 7255 bytes,    Routine Base: Form_TEXT + 05E6

223D                          void far FormNode::OnSubmitButtonPressed( Node far * ):
223D    53                        PUSH        BX 
223E    BB 0A 00                  MOV         BX,0x000a 
2241    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
2246    85 D2                     TEST        DX,DX 
2248    75 04                     JNE         L$480 
224A    85 C0                     TEST        AX,AX 
224C    74 04                     JE          L$481 
224E                          L$480:
224E    0E                        PUSH        CS 
224F    E8 00 00                  CALL        void far FormNode::SubmitForm( Node far * ) 
2252                          L$481:
2252    5B                        POP         BX 
2253    CB                        RETF        

Routine Size: 23 bytes,    Routine Base: Form_TEXT + 223D

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	05FF 0604 06B3 06B8 06ED 06F2 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			08C9 0B89 0D3E 1056 129B 1473 1654 1945 1B49 1D38 1F1E 2209 
char const far void far FormAppendUrlEncodedString( char far *, char const far *, int unsigned::.0::hex[]
			01BA 01E4 02EA 0314 
char far FormNode::void far SubmitForm( Node far * )::.j::postContentData[]
			1095 10A3 
char unsigned far FormNode::void far SubmitForm( Node far * )::.j::__onceonly[]
			09B2 09BA 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			0719 0721 10EB 10F3 1993 199B 
FormNode::Data far * far Allocator::Alloc<FormNode::Data far >()
			0001 
FormNode::Data::HiddenInput far * far Allocator::Alloc<FormNode::Data::HiddenInput far >()
			003C 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			0727 0763 076D 078A 07B3 07C8 07F2 0801 081E 0845 087F 08FD 0A0E 0A1D 0A27 0A47 0A70 0A85 0AAF 0ABE 0ADB 0B02 0B3C 0BCB 0BD8 0BF1 0BFD 0C0A 0C2A 0C50 0C65 0C8F 0C9E 0CBB 0CE2 0D1C 0E99 0EE1 0EF0 0EFA 0F17 0F3D 0F52 0F7C 0F8B 0FA8 0FCF 1009 10F9 1135 113F 115C 1185 119A 11C4 11D3 11F0 1217 1251 12CF 12FB 130A 1314 1331 135A 136F 1399 13A8 13C5 13EC 1426 14B6 14C3 14DC 14E8 14F5 1515 153B 1550 157A 1589 15A6 15CD 1607 178B 17CE 17DD 17E7 1804 182A 183F 1869 1878 1895 18BC 18F6 19A1 19DD 19E7 1A04 1A2D 1A43 1A6F 1A7D 1A99 1AC3 1AFF 1B7D 1BBA 1BC9 1BD3 1BF0 1C19 1C2F 1C5B 1C69 1C85 1CAF 1CEB 1D7A 1D87 1DA0 1DAC 1DB9 1DD9 1DFF 1E15 1E41 1E4F 1E6B 1E95 1ED1 204E 208E 209D 20A7 20C4 20EA 2100 212C 213A 2156 2180 21BC 
HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions
			09C1 09C5 09C9 09CD 09D1 09D5 09D9 10A1 10A8 10AE 10B4 10B8 10BD 10C4 10CF 
LinearAllocator far MemoryManager::pageAllocator
			0037 
memmove_		08F6 0BB6 0D98 1083 12C8 14A0 1681 1972 1B76 1D65 1F4B 2236 
Node far * far Node::FindParentOfType( Node::Type )
			04E7 2242 
Node far * far Node::GetNextInTree()
			0573 
strchr_			074D 0BDD 0DA8 0DBF 0DE0 0E7A 111F 14C8 1692 16AA 16CB 176C 19C7 1D8C 1F5B 1F72 1F93 202F 
strcmp_			0647 069F 06E3 
strcpy_			061D 0768 07A3 083A 0862 090C 0A13 0A22 0A60 0AF7 0B1F 0BD0 0C05 0C43 0CD7 0CFF 0EE6 0EF5 0F30 0FC4 0FEC 109A 113A 1175 120C 1234 1300 130F 134A 13E1 1409 14BB 14F0 152E 15C2 15EA 17D3 17E2 181D 18B1 18D9 19E2 1A1D 1AB8 1AE2 1BBF 1BCE 1C09 1CA4 1CCE 1D7F 1DB4 1DF2 1E8A 1EB4 2093 20A2 20DD 2175 219F 
strlen_			00E2 0153 017A 0197 01C1 01EB 0209 0283 02AA 02C7 02F1 031E 08E5 093C 0BA5 0BF6 0D87 0E39 1072 12B7 148F 14E1 1670 1727 1961 1B65 1D54 1DA5 1F3A 1FEC 2225 
strrchr_		0E1D 170A 1FD0 
strstr_			0736 078F 07B8 07CD 084A 0872 0922 09FA 0A4C 0A75 0A8A 0B07 0B2F 0C2F 0C55 0C6A 0CE7 0D0F 0DFE 0E67 0F1C 0F42 0F57 0FD4 0FFC 1108 1161 118A 119F 121C 1244 12E7 1336 135F 1374 13F1 1419 151A 1540 1555 15D2 15FA 16EA 1759 1809 182F 1844 18C1 18E9 19B0 1A09 1A32 1A48 1AC8 1AF1 1BA6 1BF5 1C1E 1C34 1CB4 1CDD 1DDE 1E04 1E1A 1E9A 1EC3 1FB1 201C 20C9 20EF 2105 2185 21AE 
void far App::BeginFileDownload( char const far * )
			06C5 
void far App::CancelFileDownload()
			06F5 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			1B8C 
void far FormNode::AppendParameter( char far *, char const far *, char const far *, int far &, int unsigned )
			03A0 0430 056B 
void far FormNode::BuildAddressParameterList( Node far *, char far *, int far &, int unsigned )
			0480 0962 
void far FormNode::BuildLooseParameterList( Node far *, Node far *, char far *, int far &, int unsigned )
			09A1 
void far FormNode::SubmitForm( Node far * )
			2250 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 PARA USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000211 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:
0002                          HTTPOptions far FormNode::void far SubmitForm( Node far * )::.j::postOptions:
0010                          char far FormNode::void far SubmitForm( Node far * )::.j::postContentData[]:
0210                          char unsigned far FormNode::void far SubmitForm( Node far * )::.j::__onceonly[]:

BSS Size: 529 bytes

Segment: Form_DATA1 PARA USE16 00000000 bytes

Segment: Form_DATA2 BYTE USE16 00000074 bytes
0000                          L$482:
0000    64 6F 77 6E 6C 6F 61 64 3A 2F 2F 00             download://.
000C                          L$483:
000C    70 61 74 68 00                                  path.
0011                          L$484:
0011    63 61 6E 63 65 6C 3A 2F 2F 00                   cancel://.
001B                          L$485:
001B    3A 2F 2F 00                                     ://.
001F                          L$486:
001F    2F 2E 2F 00                                     /./.
0023                          L$487:
0023    2F 2E 2E 2F 00                                  /../.
0028                          L$488:
0028    3A 2F 2F 00                                     ://.
002C                          L$489:
002C    2F 2E 2E 2F 00                                  /../.
0031                          L$490:
0031    2F 2E 2E 2F 00                                  /../.
0036                          L$491:
0036    2F 2F 00                                        //.
0039                          L$492:
0039    68 74 74 70 3A 00                               http:.
003F                          L$493:
003F    3A 2F 2F 00                                     ://.
0043                          L$494:
0043    3A 2F 2F 00                                     ://.
0047                          L$495:
0047    68 74 74 70 3A 2F 2F 00                         http://.
004F                          L$496:
004F    3F 00                                           ?.
0051                          L$497:
0051    00                                              .
0052                          L$498:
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
0012    75 04                     JNE         L$499 
0014    85 C0                     TEST        AX,AX 
0016    74 3A                     JE          L$501 
0018                          L$499:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 1E 00                  MOV         AX,0x001e 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$500 
0028    85 C0                     TEST        AX,AX 
002A    74 2A                     JE          L$502 
002C                          L$500:
002C    BB 0A 00                  MOV         BX,0x000a 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    89 C3                     MOV         BX,AX 
0036    8E DA                     MOV         DS,DX 
0038    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
003D    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
0042    C6 47 18 00               MOV         byte ptr 0x18[BX],0x00 
0046    C7 47 1A 00 00            MOV         word ptr 0x1a[BX],0x0000 
004B    C7 47 1C 00 00            MOV         word ptr 0x1c[BX],0x0000 
0050    EB 04                     JMP         L$502 
0052                          L$501:
0052    31 C0                     XOR         AX,AX 
0054    31 D2                     XOR         DX,DX 
0056                          L$502:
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
0012    75 04                     JNE         L$503 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$504 
0018                          L$503:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$505 
0026                          L$504:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$505:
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
0012    75 04                     JNE         L$506 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$507 
0018                          L$506:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$508 
0026                          L$507:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$508:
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
0012    75 04                     JNE         L$509 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$510 
0018                          L$509:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$511 
0026                          L$510:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$511:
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
void far FormNode::BuildLooseParameterList( Node far *, Node far *, char far *, int far &, int unsigned )
			Form_TEXT		000004A6
void far FormNode::OnSubmitButtonPressed( Node far * )
			Form_TEXT		0000223D
void far FormNode::SubmitForm( Node far * )
			Form_TEXT		000005E6
