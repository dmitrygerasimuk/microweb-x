Module: F:\DOS\MICROWEB\dev\src\Memory\MemBlock.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS,XIB,XI,XIE

File contains no line numbers.
Segment: MemBlock_TEXT BYTE USE16 0000080A bytes
0000                          void far .fn_init():
0000    30 C0                     XOR         AL,AL 
0002    36 A2 00 00               MOV         byte ptr SS:EMSManager far ems,AL 
0006    30 E4                     XOR         AH,AH 
0008    36 A3 02 00               MOV         word ptr SS:EMSManager far ems+0x2,AX 
000C    36 A3 04 00               MOV         word ptr SS:EMSManager far ems+0x4,AX 
0010    36 A3 06 00               MOV         word ptr SS:EMSManager far ems+0x6,AX 
0014    36 A3 08 00               MOV         word ptr SS:EMSManager far ems+0x8,AX 
0018    36 A3 0A 00               MOV         word ptr SS:EMSManager far ems+0xa,AX 
001C    36 A2 14 00               MOV         byte ptr SS:EMSManager far ems+0x14,AL 
0020    36 A2 00 00               MOV         byte ptr SS:XMSManager far xms,AL 
0024    36 A3 02 00               MOV         word ptr SS:XMSManager far xms+0x2,AX 
0028    36 A3 04 00               MOV         word ptr SS:XMSManager far xms+0x4,AX 
002C    36 A3 06 00               MOV         word ptr SS:XMSManager far xms+0x6,AX 
0030    36 A3 08 00               MOV         word ptr SS:XMSManager far xms+0x8,AX 
0034    36 A3 0A 00               MOV         word ptr SS:XMSManager far xms+0xa,AX 
0038    36 A3 0C 00               MOV         word ptr SS:XMSManager far xms+0xc,AX 
003C    36 A3 0E 00               MOV         word ptr SS:XMSManager far xms+0xe,AX 
0040    CB                        RETF        
0041                          void far LogInvalidMemBlockHandle( char const far *, MemBlockHandle far * ):
0041    C3                        RET         

Routine Size: 66 bytes,    Routine Base: MemBlock_TEXT + 0000

0042                          void far * far MemBlockHandle::GetPtr():
0042    53                        PUSH        BX 
0043    51                        PUSH        CX 
0044    31 DB                     XOR         BX,BX 
0046    53                        PUSH        BX 
0047    31 C9                     XOR         CX,CX 
0049    0E                        PUSH        CS 
004A    E8 00 00                  CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
004D    59                        POP         CX 
004E    5B                        POP         BX 
004F    CB                        RETF        

Routine Size: 14 bytes,    Routine Base: MemBlock_TEXT + 0042

0050                          void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ):
0050    56                        PUSH        SI 
0051    57                        PUSH        DI 
0052    55                        PUSH        BP 
0053    89 E5                     MOV         BP,SP 
0055    89 C6                     MOV         SI,AX 
0057    89 D7                     MOV         DI,DX 
0059    8E DA                     MOV         DS,DX 
005B    8A 04                     MOV         AL,byte ptr [SI] 
005D    3C 02                     CMP         AL,0x02 
005F    72 49                     JB          L$7 
0061    76 27                     JBE         L$5 
0063    3C 04                     CMP         AL,0x04 
0065    74 14                     JE          L$4 
0067    3C 03                     CMP         AL,0x03 
0069    74 2F                     JE          L$6 
006B    EB 3F                     JMP         L$8 
006D                          L$1:
006D    30 E4                     XOR         AH,AH 
006F                          L$2:
006F    31 D2                     XOR         DX,DX 
0071    EB 68                     JMP         L$10 
0073                          L$3:
0073    8B 44 01                  MOV         AX,word ptr 0x1[SI] 
0076    8B 54 03                  MOV         DX,word ptr 0x3[SI] 
0079    EB 60                     JMP         L$10 
007B                          L$4:
007B    89 F3                     MOV         BX,SI 
007D    89 D1                     MOV         CX,DX 
007F    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0082    8C D2                     MOV         DX,SS 
0084    0E                        PUSH        CS 
0085    E8 00 00                  CALL        void far * far MemBlockAllocator::AccessSwap( MemBlockHandle far & ) 
0088    EB 51                     JMP         L$10 
008A                          L$5:
008A    89 F3                     MOV         BX,SI 
008C    89 D1                     MOV         CX,DX 
008E    B8 00 00                  MOV         AX,offset EMSManager far ems 
0091    8C D2                     MOV         DX,SS 
0093    9A 00 00 00 00            CALL        void far * far EMSManager::MapBlock( MemBlockHandle far & ) 
0098    EB 41                     JMP         L$10 
009A                          L$6:
009A    89 F3                     MOV         BX,SI 
009C    89 D1                     MOV         CX,DX 
009E    B8 00 00                  MOV         AX,offset XMSManager far xms 
00A1    8C D2                     MOV         DX,SS 
00A3    9A 00 00 00 00            CALL        void far * far XMSManager::MapBlock( MemBlockHandle far & ) 
00A8    EB 31                     JMP         L$10 
00AA                          L$7:
00AA    EB 25                     JMP         L$9 
00AC                          L$8:
00AC    89 F3                     MOV         BX,SI 
00AE    89 F9                     MOV         CX,DI 
00B0    B8 86 00                  MOV         AX,offset L$71 
00B3    BA 00 00                  MOV         DX,MemBlock_DATA2 
00B6    8E DF                     MOV         DS,DI 
00B8    8A 04                     MOV         AL,byte ptr [SI] 
00BA    30 E4                     XOR         AH,AH 
00BC    50                        PUSH        AX 
00BD    B8 00 00                  MOV         AX,MemBlock_DATA2 
00C0    50                        PUSH        AX 
00C1    B8 AF 00                  MOV         AX,offset L$72 
00C4    50                        PUSH        AX 
00C5    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
00CA    83 C4 06                  ADD         SP,0x0006 
00CD    31 C0                     XOR         AX,AX 
00CF    EB 9E                     JMP         L$2 
00D1                          L$9:
00D1    3C 01                     CMP         AL,0x01 
00D3    74 9E                     JE          L$3 
00D5    84 C0                     TEST        AL,AL 
00D7    74 94                     JE          L$1 
00D9    EB D1                     JMP         L$8 
00DB                          L$10:
00DB    5D                        POP         BP 
00DC    5F                        POP         DI 
00DD    5E                        POP         SI 
00DE    CA 02 00                  RETF        0x0002 

Routine Size: 145 bytes,    Routine Base: MemBlock_TEXT + 0050

00E1                          void far MemBlockHandle::Commit():
00E1    53                        PUSH        BX 
00E2    51                        PUSH        CX 
00E3    56                        PUSH        SI 
00E4    57                        PUSH        DI 
00E5    89 C6                     MOV         SI,AX 
00E7    89 D7                     MOV         DI,DX 
00E9    8E DA                     MOV         DS,DX 
00EB    8A 04                     MOV         AL,byte ptr [SI] 
00ED    3C 02                     CMP         AL,0x02 
00EF    72 4E                     JB          L$14 
00F1    76 54                     JBE         L$15 
00F3    3C 04                     CMP         AL,0x04 
00F5    74 06                     JE          L$11 
00F7    3C 03                     CMP         AL,0x03 
00F9    74 11                     JE          L$12 
00FB    EB 1F                     JMP         L$13 
00FD                          L$11:
00FD    89 F3                     MOV         BX,SI 
00FF    89 D1                     MOV         CX,DX 
0101    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0104    8C D2                     MOV         DX,SS 
0106    0E                        PUSH        CS 
0107    E8 00 00                  CALL        void far MemBlockAllocator::CommitSwap( MemBlockHandle far & ) 
010A    EB 3B                     JMP         L$15 
010C                          L$12:
010C    89 F3                     MOV         BX,SI 
010E    89 D1                     MOV         CX,DX 
0110    B8 00 00                  MOV         AX,offset XMSManager far xms 
0113    8C D2                     MOV         DX,SS 
0115    9A 00 00 00 00            CALL        void far XMSManager::Commit( MemBlockHandle far & ) 
011A    EB 2B                     JMP         L$15 
011C                          L$13:
011C    89 F3                     MOV         BX,SI 
011E    89 F9                     MOV         CX,DI 
0120    B8 C9 00                  MOV         AX,offset L$73 
0123    BA 00 00                  MOV         DX,MemBlock_DATA2 
0126    8E DF                     MOV         DS,DI 
0128    8A 04                     MOV         AL,byte ptr [SI] 
012A    30 E4                     XOR         AH,AH 
012C    50                        PUSH        AX 
012D    B8 00 00                  MOV         AX,MemBlock_DATA2 
0130    50                        PUSH        AX 
0131    B8 D0 00                  MOV         AX,offset L$74 
0134    50                        PUSH        AX 
0135    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
013A    83 C4 06                  ADD         SP,0x0006 
013D    EB 08                     JMP         L$15 
013F                          L$14:
013F    3C 01                     CMP         AL,0x01 
0141    74 04                     JE          L$15 
0143    84 C0                     TEST        AL,AL 
0145    75 D5                     JNE         L$13 
0147                          L$15:
0147    5F                        POP         DI 
0148    5E                        POP         SI 
0149    59                        POP         CX 
014A    5B                        POP         BX 
014B    CB                        RETF        

Routine Size: 107 bytes,    Routine Base: MemBlock_TEXT + 00E1

014C                          far MemBlockAllocator::MemBlockAllocator():
014C    53                        PUSH        BX 
014D    89 C3                     MOV         BX,AX 
014F    8E DA                     MOV         DS,DX 
0151    C7 07 00 00               MOV         word ptr [BX],0x0000 
0155    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
015A    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
015F    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0164    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
0169    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
016E    C7 47 0C FF FF            MOV         word ptr 0xc[BX],0xffff 
0173    C7 47 0E FF FF            MOV         word ptr 0xe[BX],0xffff 
0178    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
017D    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
0182    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
0187    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
018C    5B                        POP         BX 
018D    CB                        RETF        

Routine Size: 66 bytes,    Routine Base: MemBlock_TEXT + 014C

018E                          void far MemBlockAllocator::Init():
018E    53                        PUSH        BX 
018F    51                        PUSH        CX 
0190    56                        PUSH        SI 
0191    57                        PUSH        DI 
0192    89 C6                     MOV         SI,AX 
0194    89 D7                     MOV         DI,DX 
0196    B1 03                     MOV         CL,0x03 
0198    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
019C    D2 E8                     SHR         AL,CL 
019E    24 01                     AND         AL,0x01 
01A0    74 34                     JE          L$16 
01A2    BB 17 01                  MOV         BX,offset L$75 
01A5    B9 00 00                  MOV         CX,MemBlock_DATA2 
01A8    B8 1B 01                  MOV         AX,offset L$76 
01AB    89 CA                     MOV         DX,CX 
01AD    9A 00 00 00 00            CALL        fopen_ 
01B2    8E DF                     MOV         DS,DI 
01B4    89 04                     MOV         word ptr [SI],AX 
01B6    89 54 02                  MOV         word ptr 0x2[SI],DX 
01B9    8B 14                     MOV         DX,word ptr [SI] 
01BB    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
01BE    85 C0                     TEST        AX,AX 
01C0    75 14                     JNE         L$16 
01C2    85 D2                     TEST        DX,DX 
01C4    75 10                     JNE         L$16 
01C6    B8 00 00                  MOV         AX,MemBlock_DATA2 
01C9    50                        PUSH        AX 
01CA    B8 28 01                  MOV         AX,offset L$77 
01CD    50                        PUSH        AX 
01CE    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
01D3    83 C4 04                  ADD         SP,0x0004 
01D6                          L$16:
01D6    8E DF                     MOV         DS,DI 
01D8    8B 04                     MOV         AX,word ptr [SI] 
01DA    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
01DD    85 D2                     TEST        DX,DX 
01DF    75 04                     JNE         L$17 
01E1    85 C0                     TEST        AX,AX 
01E3    74 2E                     JE          L$18 
01E5                          L$17:
01E5    B8 00 04                  MOV         AX,0x0400 
01E8    9A 00 00 00 00            CALL        malloc_ 
01ED    8E DF                     MOV         DS,DI 
01EF    89 44 08                  MOV         word ptr 0x8[SI],AX 
01F2    89 54 0A                  MOV         word ptr 0xa[SI],DX 
01F5    C7 44 0C FF FF            MOV         word ptr 0xc[SI],0xffff 
01FA    C7 44 0E FF FF            MOV         word ptr 0xe[SI],0xffff 
01FF    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0204    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0209    C7 44 10 00 00            MOV         word ptr 0x10[SI],0x0000 
020E    C7 44 12 10 00            MOV         word ptr 0x12[SI],0x0010 
0213                          L$18:
0213    B1 04                     MOV         CL,0x04 
0215    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0219    D2 E8                     SHR         AL,CL 
021B    24 01                     AND         AL,0x01 
021D    74 0A                     JE          L$19 
021F    B8 00 00                  MOV         AX,offset EMSManager far ems 
0222    8C D2                     MOV         DX,SS 
0224    9A 00 00 00 00            CALL        void far EMSManager::Init() 
0229                          L$19:
0229    B1 05                     MOV         CL,0x05 
022B    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
022F    D2 E8                     SHR         AL,CL 
0231    24 01                     AND         AL,0x01 
0233    75 03                     JNE         L$21 
0235                          L$20:
0235    E9 0F FF                  JMP         L$15 
0238                          L$21:
0238    B8 00 00                  MOV         AX,offset XMSManager far xms 
023B    8C D2                     MOV         DX,SS 
023D    9A 00 00 00 00            CALL        void far XMSManager::Init() 
0242    EB F1                     JMP         L$20 

Routine Size: 182 bytes,    Routine Base: MemBlock_TEXT + 018E

0244                          void far MemBlockAllocator::Shutdown():
0244    53                        PUSH        BX 
0245    51                        PUSH        CX 
0246    89 C3                     MOV         BX,AX 
0248    89 D1                     MOV         CX,DX 
024A    B8 00 00                  MOV         AX,offset EMSManager far ems 
024D    8C D2                     MOV         DX,SS 
024F    9A 00 00 00 00            CALL        void far EMSManager::Shutdown() 
0254    B8 00 00                  MOV         AX,offset XMSManager far xms 
0257    8C D2                     MOV         DX,SS 
0259    9A 00 00 00 00            CALL        void far XMSManager::Shutdown() 
025E    8E D9                     MOV         DS,CX 
0260    8B 07                     MOV         AX,word ptr [BX] 
0262    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0265    85 D2                     TEST        DX,DX 
0267    75 04                     JNE         L$22 
0269    85 C0                     TEST        AX,AX 
026B    74 10                     JE          L$23 
026D                          L$22:
026D    9A 00 00 00 00            CALL        fclose_ 
0272    8E D9                     MOV         DS,CX 
0274    C7 07 00 00               MOV         word ptr [BX],0x0000 
0278    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
027D                          L$23:
027D    59                        POP         CX 
027E    5B                        POP         BX 
027F    CB                        RETF        

Routine Size: 60 bytes,    Routine Base: MemBlock_TEXT + 0244

0280                          MemBlockHandle far MemBlockAllocator::AllocString( char const far * ):
0280    57                        PUSH        DI 
0281    55                        PUSH        BP 
0282    89 E5                     MOV         BP,SP 
0284    83 EC 14                  SUB         SP,0x0014 
0287    56                        PUSH        SI 
0288    89 C6                     MOV         SI,AX 
028A    89 D7                     MOV         DI,DX 
028C    89 5E FC                  MOV         word ptr -0x4[BP],BX 
028F    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0292    89 D8                     MOV         AX,BX 
0294    89 CA                     MOV         DX,CX 
0296    9A 00 00 00 00            CALL        strlen_ 
029B    89 C3                     MOV         BX,AX 
029D    43                        INC         BX 
029E    89 F0                     MOV         AX,SI 
02A0    89 FA                     MOV         DX,DI 
02A2    8D 76 EC                  LEA         SI,-0x14[BP] 
02A5    0E                        PUSH        CS 
02A6    E8 00 00                  CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
02A9    16                        PUSH        SS 
02AA    07                        POP         ES 
02AB    8D 7E F4                  LEA         DI,-0xc[BP] 
02AE    16                        PUSH        SS 
02AF    1F                        POP         DS 
02B0    8D 76 EC                  LEA         SI,-0x14[BP] 
02B3    A5                        MOVSW       
02B4    A5                        MOVSW       
02B5    A5                        MOVSW       
02B6    A4                        MOVSB       
02B7    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
02BA    84 C0                     TEST        AL,AL 
02BC    76 2B                     JBE         L$24 
02BE    3C 04                     CMP         AL,0x04 
02C0    77 27                     JA          L$24 
02C2    B8 9C 00                  MOV         AX,0x009c 
02C5    50                        PUSH        AX 
02C6    BB A0 01                  MOV         BX,offset L$78 
02C9    B9 00 00                  MOV         CX,MemBlock_DATA2 
02CC    8C D2                     MOV         DX,SS 
02CE    8D 46 F4                  LEA         AX,-0xc[BP] 
02D1    0E                        PUSH        CS 
02D2    E8 00 00                  CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
02D5    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
02D8    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
02DB    9A 00 00 00 00            CALL        strcpy_ 
02E0    8C D2                     MOV         DX,SS 
02E2    8D 46 F4                  LEA         AX,-0xc[BP] 
02E5    0E                        PUSH        CS 
02E6    E8 00 00                  CALL        void far MemBlockHandle::Commit() 
02E9                          L$24:
02E9    16                        PUSH        SS 
02EA    07                        POP         ES 
02EB    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
02EE    16                        PUSH        SS 
02EF    1F                        POP         DS 
02F0    8D 76 F4                  LEA         SI,-0xc[BP] 
02F3    A5                        MOVSW       
02F4    A5                        MOVSW       
02F5    A5                        MOVSW       
02F6    A4                        MOVSB       
02F7    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
02FA    89 EC                     MOV         SP,BP 
02FC    5D                        POP         BP 
02FD    5F                        POP         DI 
02FE    CB                        RETF        

Routine Size: 127 bytes,    Routine Base: MemBlock_TEXT + 0280

02FF                          MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ):
02FF    51                        PUSH        CX 
0300    57                        PUSH        DI 
0301    55                        PUSH        BP 
0302    89 E5                     MOV         BP,SP 
0304    83 EC 18                  SUB         SP,0x0018 
0307    56                        PUSH        SI 
0308    89 C7                     MOV         DI,AX 
030A    89 56 FC                  MOV         word ptr -0x4[BP],DX 
030D    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0310    C6 46 E8 00               MOV         byte ptr -0x18[BP],0x00 
0314    36 80 3E 00 00 00         CMP         byte ptr SS:EMSManager far ems,0x00 
031A    74 1B                     JE          L$26 
031C    B8 00 00                  MOV         AX,offset EMSManager far ems 
031F    8C D2                     MOV         DX,SS 
0321    8D 76 E8                  LEA         SI,-0x18[BP] 
0324    9A 00 00 00 00            CALL        MemBlockHandle far EMSManager::Allocate( int unsigned ) 
0329    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
032C    84 C0                     TEST        AL,AL 
032E    76 07                     JBE         L$26 
0330    3C 04                     CMP         AL,0x04 
0332    77 03                     JA          L$26 
0334                          L$25:
0334    E9 45 03                  JMP         L$64 
0337                          L$26:
0337    36 80 3E 00 00 00         CMP         byte ptr SS:XMSManager far xms,0x00 
033D    74 1B                     JE          L$27 
033F    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0342    B8 00 00                  MOV         AX,offset XMSManager far xms 
0345    8C D2                     MOV         DX,SS 
0347    8D 76 E8                  LEA         SI,-0x18[BP] 
034A    9A 00 00 00 00            CALL        MemBlockHandle far XMSManager::Allocate( int unsigned ) 
034F    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
0352    84 C0                     TEST        AL,AL 
0354    76 04                     JBE         L$27 
0356    3C 04                     CMP         AL,0x04 
0358    76 DA                     JBE         L$25 
035A                          L$27:
035A    9A 00 00 00 00            CALL        long far MemoryManager::GetConventionalMemoryAvailableKB() 
035F    89 D3                     MOV         BX,DX 
0361    B9 0A 00                  MOV         CX,0x000a 
0364                          L$28:
0364    D1 E0                     SHL         AX,0x01 
0366    D1 D3                     RCL         BX,0x01 
0368    E2 FA                     LOOP        L$28 
036A    36 8B 16 14 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14 
036F    36 8B 36 16 00            MOV         SI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16 
0374    89 76 F0                  MOV         word ptr -0x10[BP],SI 
0377    36 8B 36 18 00            MOV         SI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
037C    89 76 F6                  MOV         word ptr -0xa[BP],SI 
037F    36 8B 36 1A 00            MOV         SI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
0384    2B 56 F6                  SUB         DX,word ptr -0xa[BP] 
0387    89 56 F4                  MOV         word ptr -0xc[BP],DX 
038A    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
038D    19 F2                     SBB         DX,SI 
038F    03 46 F4                  ADD         AX,word ptr -0xc[BP] 
0392    11 D3                     ADC         BX,DX 
0394    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0397    8B 15                     MOV         DX,word ptr [DI] 
0399    8B 75 02                  MOV         SI,word ptr 0x2[DI] 
039C    85 F6                     TEST        SI,SI 
039E    75 07                     JNE         L$30 
03A0    85 D2                     TEST        DX,DX 
03A2    75 03                     JNE         L$30 
03A4                          L$29:
03A4    E9 B7 00                  JMP         L$36 
03A7                          L$30:
03A7    85 DB                     TEST        BX,BX 
03A9    7C 07                     JL          L$31 
03AB    75 F7                     JNE         L$29 
03AD    3D 00 40                  CMP         AX,0x4000 
03B0    73 F2                     JAE         L$29 
03B2                          L$31:
03B2    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
03B5    46                        INC         SI 
03B6    46                        INC         SI 
03B7    81 FE 00 04               CMP         SI,0x0400 
03BB    77 E7                     JA          L$29 
03BD    31 C0                     XOR         AX,AX 
03BF    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
03C2    01 F2                     ADD         DX,SI 
03C4    13 45 06                  ADC         AX,word ptr 0x6[DI] 
03C7    3B 45 12                  CMP         AX,word ptr 0x12[DI] 
03CA    7C 07                     JL          L$32 
03CC    75 D6                     JNE         L$29 
03CE    3B 55 10                  CMP         DX,word ptr 0x10[DI] 
03D1    73 D1                     JAE         L$29 
03D3                          L$32:
03D3    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
03D6    89 46 E9                  MOV         word ptr -0x17[BP],AX 
03D9    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
03DC    89 46 EB                  MOV         word ptr -0x15[BP],AX 
03DF    31 C0                     XOR         AX,AX 
03E1    50                        PUSH        AX 
03E2    8B 5D 04                  MOV         BX,word ptr 0x4[DI] 
03E5    8B 4D 06                  MOV         CX,word ptr 0x6[DI] 
03E8    8B 15                     MOV         DX,word ptr [DI] 
03EA    89 56 F4                  MOV         word ptr -0xc[BP],DX 
03ED    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
03F0    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
03F3    9A 00 00 00 00            CALL        fseek_ 
03F8    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
03FB    FF 75 02                  PUSH        word ptr 0x2[DI] 
03FE    FF 35                     PUSH        word ptr [DI] 
0400    B9 01 00                  MOV         CX,0x0001 
0403    BB 02 00                  MOV         BX,0x0002 
0406    8C D2                     MOV         DX,SS 
0408    8D 46 F2                  LEA         AX,-0xe[BP] 
040B    9A 00 00 00 00            CALL        fwrite_ 
0410    C6 46 FE AA               MOV         byte ptr -0x2[BP],0xaa 
0414    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0417    89 46 F8                  MOV         word ptr -0x8[BP],AX 
041A                          L$33:
041A    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
041E    76 26                     JBE         L$35 
0420    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0423    FF 75 02                  PUSH        word ptr 0x2[DI] 
0426    FF 35                     PUSH        word ptr [DI] 
0428    B9 01 00                  MOV         CX,0x0001 
042B    89 CB                     MOV         BX,CX 
042D    8C D2                     MOV         DX,SS 
042F    8D 46 FE                  LEA         AX,-0x2[BP] 
0432    9A 00 00 00 00            CALL        fwrite_ 
0437    85 C0                     TEST        AX,AX 
0439    75 06                     JNE         L$34 
043B    88 46 E8                  MOV         byte ptr -0x18[BP],AL 
043E    E9 49 02                  JMP         L$65 
0441                          L$34:
0441    FF 4E F8                  DEC         word ptr -0x8[BP] 
0444    EB D4                     JMP         L$33 
0446                          L$35:
0446    31 C0                     XOR         AX,AX 
0448    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
044B    01 75 04                  ADD         word ptr 0x4[DI],SI 
044E    11 45 06                  ADC         word ptr 0x6[DI],AX 
0451    C6 46 E8 04               MOV         byte ptr -0x18[BP],0x04 
0455    01 75 14                  ADD         word ptr 0x14[DI],SI 
0458    11 45 16                  ADC         word ptr 0x16[DI],AX 
045B    E9 2C 02                  JMP         L$65 
045E                          L$36:
045E    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0461    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0464    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0468    89 C2                     MOV         DX,AX 
046A    3D 00 04                  CMP         AX,0x0400 
046D    73 05                     JAE         L$37 
046F    BA 00 04                  MOV         DX,0x0400 
0472    EB 08                     JMP         L$38 
0474                          L$37:
0474    3D 00 40                  CMP         AX,0x4000 
0477    76 03                     JBE         L$38 
0479    BA 00 40                  MOV         DX,0x4000 
047C                          L$38:
047C    83 EA 08                  SUB         DX,0x0008 
047F    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
0482    73 09                     JAE         L$39 
0484    36 C6 06 1C 00 01         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x01 
048A    E9 BC 00                  JMP         L$49 
048D                          L$39:
048D    36 8B 16 08 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0492    36 A1 0A 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa 
0496    85 C0                     TEST        AX,AX 
0498    75 4D                     JNE         L$43 
049A    85 D2                     TEST        DX,DX 
049C    75 49                     JNE         L$43 
049E    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
04A2    89 C1                     MOV         CX,AX 
04A4    3D 00 04                  CMP         AX,0x0400 
04A7    73 05                     JAE         L$40 
04A9    B9 00 04                  MOV         CX,0x0400 
04AC    EB 08                     JMP         L$41 
04AE                          L$40:
04AE    3D 00 40                  CMP         AX,0x4000 
04B1    76 03                     JBE         L$41 
04B3    B9 00 40                  MOV         CX,0x4000 
04B6                          L$41:
04B6    89 C8                     MOV         AX,CX 
04B8    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
04BD    89 C3                     MOV         BX,AX 
04BF    85 D2                     TEST        DX,DX 
04C1    75 0A                     JNE         L$42 
04C3    85 C0                     TEST        AX,AX 
04C5    75 06                     JNE         L$42 
04C7    31 C3                     XOR         BX,AX 
04C9    31 F6                     XOR         SI,SI 
04CB    EB 34                     JMP         L$46 
04CD                          L$42:
04CD    89 C6                     MOV         SI,AX 
04CF    8E DA                     MOV         DS,DX 
04D1    C7 07 00 00               MOV         word ptr [BX],0x0000 
04D5    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
04DA    89 C8                     MOV         AX,CX 
04DC    81 F9 00 04               CMP         CX,0x0400 
04E0    73 07                     JAE         L$44 
04E2    B8 00 04                  MOV         AX,0x0400 
04E5    EB 0B                     JMP         L$45 
04E7                          L$43:
04E7    EB 67                     JMP         L$50 
04E9                          L$44:
04E9    81 F9 00 40               CMP         CX,0x4000 
04ED    76 03                     JBE         L$45 
04EF    B8 00 40                  MOV         AX,0x4000 
04F2                          L$45:
04F2    2D 08 00                  SUB         AX,0x0008 
04F5    89 44 04                  MOV         word ptr 0x4[SI],AX 
04F8    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
04FD    89 F3                     MOV         BX,SI 
04FF    8C DE                     MOV         SI,DS 
0501                          L$46:
0501    36 89 1E 04 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x4,BX 
0506    36 89 36 06 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x6,SI 
050B    36 89 1E 08 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,BX 
0510    36 89 36 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,SI 
0515    85 F6                     TEST        SI,SI 
0517    75 04                     JNE         L$47 
0519    85 DB                     TEST        BX,BX 
051B    74 26                     JE          L$48 
051D                          L$47:
051D    B8 01 00                  MOV         AX,0x0001 
0520    36 A3 10 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,AX 
0524    30 C0                     XOR         AL,AL 
0526    36 A3 12 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,AX 
052A    8E DE                     MOV         DS,SI 
052C    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
052F    05 08 00                  ADD         AX,0x0008 
0532    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0535    83 D2 00                  ADC         DX,0x0000 
0538    36 A3 14 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,AX 
053C    36 89 16 16 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,DX 
0541    EB 0D                     JMP         L$50 
0543                          L$48:
0543    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
0549                          L$49:
0549    31 DB                     XOR         BX,BX 
054B    31 C9                     XOR         CX,CX 
054D    E9 1A 01                  JMP         L$62 
0550                          L$50:
0550    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0555    8D 47 08                  LEA         AX,0x8[BX] 
0558    8C DE                     MOV         SI,DS 
055A    36 03 06 0C 00            ADD         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
055F    36 8B 16 0C 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
0564    03 56 FA                  ADD         DX,word ptr -0x6[BP] 
0567    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
056B    75 5B                     JNE         L$54 
056D    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
0570    76 56                     JBE         L$54 
0572    8B 17                     MOV         DX,word ptr [BX] 
0574    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0577    85 C0                     TEST        AX,AX 
0579    75 50                     JNE         L$55 
057B    85 D2                     TEST        DX,DX 
057D    75 4C                     JNE         L$55 
057F    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0583    89 C1                     MOV         CX,AX 
0585    3D 00 04                  CMP         AX,0x0400 
0588    73 05                     JAE         L$51 
058A    B9 00 04                  MOV         CX,0x0400 
058D    EB 08                     JMP         L$52 
058F                          L$51:
058F    3D 00 40                  CMP         AX,0x4000 
0592    76 03                     JBE         L$52 
0594    B9 00 40                  MOV         CX,0x4000 
0597                          L$52:
0597    89 C8                     MOV         AX,CX 
0599    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
059E    89 C3                     MOV         BX,AX 
05A0    85 D2                     TEST        DX,DX 
05A2    75 0A                     JNE         L$53 
05A4    85 C0                     TEST        AX,AX 
05A6    75 06                     JNE         L$53 
05A8    31 F6                     XOR         SI,SI 
05AA    31 C0                     XOR         AX,AX 
05AC    EB 35                     JMP         L$58 
05AE                          L$53:
05AE    89 C6                     MOV         SI,AX 
05B0    8E DA                     MOV         DS,DX 
05B2    C7 07 00 00               MOV         word ptr [BX],0x0000 
05B6    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
05BB    89 C8                     MOV         AX,CX 
05BD    81 F9 00 04               CMP         CX,0x0400 
05C1    73 0A                     JAE         L$56 
05C3    B8 00 04                  MOV         AX,0x0400 
05C6    EB 0E                     JMP         L$57 
05C8                          L$54:
05C8    E9 7A 00                  JMP         L$61 
05CB                          L$55:
05CB    EB 59                     JMP         L$60 
05CD                          L$56:
05CD    81 F9 00 40               CMP         CX,0x4000 
05D1    76 03                     JBE         L$57 
05D3    B8 00 40                  MOV         AX,0x4000 
05D6                          L$57:
05D6    2D 08 00                  SUB         AX,0x0008 
05D9    89 44 04                  MOV         word ptr 0x4[SI],AX 
05DC    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
05E1    8C D8                     MOV         AX,DS 
05E3                          L$58:
05E3    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
05E8    89 37                     MOV         word ptr [BX],SI 
05EA    89 47 02                  MOV         word ptr 0x2[BX],AX 
05ED    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
05F2    8B 17                     MOV         DX,word ptr [BX] 
05F4    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
05F7    85 C0                     TEST        AX,AX 
05F9    75 07                     JNE         L$59 
05FB    85 D2                     TEST        DX,DX 
05FD    75 03                     JNE         L$59 
05FF    E9 41 FF                  JMP         L$48 
0602                          L$59:
0602    36 83 06 10 00 01         ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,0x0001 
0608    36 83 16 12 00 00         ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,0x0000 
060E    C5 37                     LDS         SI,dword ptr [BX] 
0610    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0613    05 08 00                  ADD         AX,0x0008 
0616    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0619    83 D2 00                  ADC         DX,0x0000 
061C    36 01 06 14 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,AX 
0621    36 11 16 16 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,DX 
0626                          L$60:
0626    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
062B    8B 07                     MOV         AX,word ptr [BX] 
062D    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0630    36 A3 08 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,AX 
0634    36 89 0E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,CX 
0639    36 C7 06 0C 00 00 00      MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,0x0000 
0640    05 08 00                  ADD         AX,0x0008 
0643    89 CE                     MOV         SI,CX 
0645                          L$61:
0645    31 D2                     XOR         DX,DX 
0647    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
064A    36 01 1E 18 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18,BX 
064F    36 11 16 1A 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a,DX 
0654    36 01 1E 0C 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,BX 
0659    B1 04                     MOV         CL,0x04 
065B    89 C2                     MOV         DX,AX 
065D    D3 EA                     SHR         DX,CL 
065F    89 F1                     MOV         CX,SI 
0661    01 D1                     ADD         CX,DX 
0663    89 C3                     MOV         BX,AX 
0665    30 E7                     XOR         BH,AH 
0667    80 E3 0F                  AND         BL,0x0f 
066A                          L$62:
066A    89 5E E9                  MOV         word ptr -0x17[BP],BX 
066D    89 4E EB                  MOV         word ptr -0x15[BP],CX 
0670    85 C9                     TEST        CX,CX 
0672    75 04                     JNE         L$63 
0674    85 DB                     TEST        BX,BX 
0676    74 12                     JE          L$65 
0678                          L$63:
0678    C6 46 E8 01               MOV         byte ptr -0x18[BP],0x01 
067C                          L$64:
067C    31 D2                     XOR         DX,DX 
067E    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0681    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0684    01 45 14                  ADD         word ptr 0x14[DI],AX 
0687    11 55 16                  ADC         word ptr 0x16[DI],DX 
068A                          L$65:
068A    16                        PUSH        SS 
068B    07                        POP         ES 
068C    8B 7E E6                  MOV         DI,word ptr -0x1a[BP] 
068F    16                        PUSH        SS 
0690    1F                        POP         DS 
0691    8D 76 E8                  LEA         SI,-0x18[BP] 
0694    A5                        MOVSW       
0695    A5                        MOVSW       
0696    A5                        MOVSW       
0697    A4                        MOVSB       
0698    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
069B    89 EC                     MOV         SP,BP 
069D    5D                        POP         BP 
069E    5F                        POP         DI 
069F    59                        POP         CX 
06A0    CB                        RETF        

Routine Size: 930 bytes,    Routine Base: MemBlock_TEXT + 02FF

06A1                          void far * far MemBlockAllocator::AccessSwap( MemBlockHandle far & ):
06A1    56                        PUSH        SI 
06A2    57                        PUSH        DI 
06A3    55                        PUSH        BP 
06A4    89 E5                     MOV         BP,SP 
06A6    83 EC 06                  SUB         SP,0x0006 
06A9    89 C6                     MOV         SI,AX 
06AB    89 56 FE                  MOV         word ptr -0x2[BP],DX 
06AE    89 DF                     MOV         DI,BX 
06B0    89 4E FC                  MOV         word ptr -0x4[BP],CX 
06B3    8E DA                     MOV         DS,DX 
06B5    8B 14                     MOV         DX,word ptr [SI] 
06B7    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
06BA    85 C0                     TEST        AX,AX 
06BC    75 04                     JNE         L$66 
06BE    85 D2                     TEST        DX,DX 
06C0    74 70                     JE          L$68 
06C2                          L$66:
06C2    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
06C5    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
06C8    8E D9                     MOV         DS,CX 
06CA    3B 55 03                  CMP         DX,word ptr 0x3[DI] 
06CD    75 05                     JNE         L$67 
06CF    3B 45 01                  CMP         AX,word ptr 0x1[DI] 
06D2    74 5E                     JE          L$68 
06D4                          L$67:
06D4    31 C0                     XOR         AX,AX 
06D6    50                        PUSH        AX 
06D7    8B 5D 01                  MOV         BX,word ptr 0x1[DI] 
06DA    8B 4D 03                  MOV         CX,word ptr 0x3[DI] 
06DD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06E0    8B 04                     MOV         AX,word ptr [SI] 
06E2    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
06E5    9A 00 00 00 00            CALL        fseek_ 
06EA    C7 46 FA 00 00            MOV         word ptr -0x6[BP],0x0000 
06EF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06F2    FF 74 02                  PUSH        word ptr 0x2[SI] 
06F5    FF 34                     PUSH        word ptr [SI] 
06F7    B9 01 00                  MOV         CX,0x0001 
06FA    BB 02 00                  MOV         BX,0x0002 
06FD    8C D2                     MOV         DX,SS 
06FF    8D 46 FA                  LEA         AX,-0x6[BP] 
0702    9A 00 00 00 00            CALL        fread_ 
0707    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
070A    FF 74 02                  PUSH        word ptr 0x2[SI] 
070D    FF 34                     PUSH        word ptr [SI] 
070F    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0712    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
0715    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0718    BB 01 00                  MOV         BX,0x0001 
071B    9A 00 00 00 00            CALL        fread_ 
0720    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0723    8B 45 01                  MOV         AX,word ptr 0x1[DI] 
0726    8B 55 03                  MOV         DX,word ptr 0x3[DI] 
0729    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
072C    89 44 0C                  MOV         word ptr 0xc[SI],AX 
072F    89 54 0E                  MOV         word ptr 0xe[SI],DX 
0732                          L$68:
0732    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0735    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0738    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
073B                          L$69:
073B    89 EC                     MOV         SP,BP 
073D    5D                        POP         BP 
073E    5F                        POP         DI 
073F    5E                        POP         SI 
0740    CB                        RETF        

Routine Size: 160 bytes,    Routine Base: MemBlock_TEXT + 06A1

0741                          void far MemBlockAllocator::CommitSwap( MemBlockHandle far & ):
0741    56                        PUSH        SI 
0742    57                        PUSH        DI 
0743    55                        PUSH        BP 
0744    89 E5                     MOV         BP,SP 
0746    83 EC 06                  SUB         SP,0x0006 
0749    89 C6                     MOV         SI,AX 
074B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
074E    89 DF                     MOV         DI,BX 
0750    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0753    8E DA                     MOV         DS,DX 
0755    8B 14                     MOV         DX,word ptr [SI] 
0757    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
075A    85 C0                     TEST        AX,AX 
075C    75 04                     JNE         L$70 
075E    85 D2                     TEST        DX,DX 
0760    74 D9                     JE          L$69 
0762                          L$70:
0762    31 C0                     XOR         AX,AX 
0764    50                        PUSH        AX 
0765    8E D9                     MOV         DS,CX 
0767    8B 5D 01                  MOV         BX,word ptr 0x1[DI] 
076A    8B 4D 03                  MOV         CX,word ptr 0x3[DI] 
076D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0770    8B 04                     MOV         AX,word ptr [SI] 
0772    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0775    9A 00 00 00 00            CALL        fseek_ 
077A    C7 46 FA 00 00            MOV         word ptr -0x6[BP],0x0000 
077F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0782    FF 74 02                  PUSH        word ptr 0x2[SI] 
0785    FF 34                     PUSH        word ptr [SI] 
0787    B9 01 00                  MOV         CX,0x0001 
078A    BB 02 00                  MOV         BX,0x0002 
078D    8C D2                     MOV         DX,SS 
078F    8D 46 FA                  LEA         AX,-0x6[BP] 
0792    9A 00 00 00 00            CALL        fread_ 
0797    31 C0                     XOR         AX,AX 
0799    50                        PUSH        AX 
079A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
079D    8B 5D 01                  MOV         BX,word ptr 0x1[DI] 
07A0    83 C3 02                  ADD         BX,0x0002 
07A3    8B 4D 03                  MOV         CX,word ptr 0x3[DI] 
07A6    11 C1                     ADC         CX,AX 
07A8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07AB    8B 04                     MOV         AX,word ptr [SI] 
07AD    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
07B0    9A 00 00 00 00            CALL        fseek_ 
07B5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07B8    FF 74 02                  PUSH        word ptr 0x2[SI] 
07BB    FF 34                     PUSH        word ptr [SI] 
07BD    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
07C0    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
07C3    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
07C6    BB 01 00                  MOV         BX,0x0001 
07C9    9A 00 00 00 00            CALL        fwrite_ 
07CE    E9 6A FF                  JMP         L$69 

Routine Size: 144 bytes,    Routine Base: MemBlock_TEXT + 0741

07D1                          void far MemBlockAllocator::Reset():
07D1    53                        PUSH        BX 
07D2    89 C3                     MOV         BX,AX 
07D4    8E DA                     MOV         DS,DX 
07D6    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
07DB    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
07E0    C7 47 0C FF FF            MOV         word ptr 0xc[BX],0xffff 
07E5    C7 47 0E FF FF            MOV         word ptr 0xe[BX],0xffff 
07EA    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
07EF    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
07F4    B8 00 00                  MOV         AX,offset EMSManager far ems 
07F7    8C D2                     MOV         DX,SS 
07F9    9A 00 00 00 00            CALL        void far EMSManager::Reset() 
07FE    B8 00 00                  MOV         AX,offset XMSManager far xms 
0801    8C D2                     MOV         DX,SS 
0803    9A 00 00 00 00            CALL        void far XMSManager::Reset() 
0808    5B                        POP         BX 
0809    CB                        RETF        

Routine Size: 57 bytes,    Routine Base: MemBlock_TEXT + 07D1

No disassembly errors

List of external references

SYMBOL
-------
AppConfig far App::config
			019A 0217 022D 
EMSManager far ems	0004 000A 000E 0012 0016 001A 001E 008F 0220 024B 0317 031D 07F5 
fclose_			026E 
fopen_			01AE 
fread_			0703 071C 0793 
fseek_			03F4 06E6 0776 07B1 
fwrite_			040C 0433 07CA 
LinearAllocator far MemoryManager::pageAllocator
			036D 0372 037A 0382 0466 0487 0490 0494 04A0 0504 0509 050E 0513 0522 0528 053A 053F 0546 0553 055D 0562 0581 05E6 05F0 0605 060B 061F 0624 0629 0632 0637 063C 064D 0652 0657 
long far MemoryManager::GetConventionalMemoryAvailableKB()
			035B 
malloc_			01E9 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0080 0102 
MemBlockHandle far EMSManager::Allocate( int unsigned )
			0325 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			02A7 
MemBlockHandle far XMSManager::Allocate( int unsigned )
			034B 
strcpy_			02DC 
strlen_			0297 
void far * far EMSManager::MapBlock( MemBlockHandle far & )
			0094 
void far * far MemBlockAllocator::AccessSwap( MemBlockHandle far & )
			0086 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			004B 02D3 
void far * far operator new []( int unsigned )
			04B9 059A 
void far * far XMSManager::MapBlock( MemBlockHandle far & )
			00A4 
void far EMSManager::Init()
			0225 
void far EMSManager::Reset()
			07FA 
void far EMSManager::Shutdown()
			0250 
void far MemBlockAllocator::CommitSwap( MemBlockHandle far & )
			0108 
void far MemBlockHandle::Commit()
			02E7 
void far Platform::FatalError( char const far *, ... )
			00C6 0136 01CF 
void far XMSManager::Commit( MemBlockHandle far & )
			0116 
void far XMSManager::Init()
			023E 
void far XMSManager::Reset()
			0804 
void far XMSManager::Shutdown()
			025A 
XMSManager far xms	0022 0026 002A 002E 0032 0036 003A 003E 009F 0111 0239 0255 033A 0343 07FF 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000026 bytes
0000                          EMSManager far ems:
0016                          XMSManager far xms:

BSS Size: 38 bytes

Segment: XIB WORD USE16 00000000 bytes

Segment: XI WORD USE16 00000006 bytes
0000                          void (far * far .mod_init)():
0000    01 40                                           .@
0002    00 00 00 00                                     DD	void far .fn_init()

Segment: XIE WORD USE16 00000000 bytes

Segment: MemBlock_DATA1 PARA USE16 00000000 bytes

Segment: MemBlock_DATA2 BYTE USE16 00000447 bytes
0000    4D 45 4D 42 4C 4F 43 4B 20 69 6E 76 61 6C 69 64 MEMBLOCK invalid
0010    2D 68 61 6E 64 6C 65 20 6F 70 3D 25 73 20 73 65 -handle op=%s se
0020    6C 66 3D 25 70 20 72 61 77 3D 25 30 32 78 20 25 lf=%p raw=%02x %
0030    30 32 78 20 25 30 32 78 20 25 30 32 78 20 25 30 02x %02x %02x %0
0040    32 78 20 74 79 70 65 3D 25 75 20 63 6F 6E 76 3D 2x type=%u conv=
0050    25 70 20 73 77 61 70 3D 25 6C 64 20 65 6D 73 50 %p swap=%ld emsP
0060    61 67 65 3D 25 75 20 65 6D 73 4F 66 66 3D 25 75 age=%u emsOff=%u
0070    20 78 6D 73 50 74 72 3D 25 6C 75 20 78 6D 73 4C  xmsPtr=%lu xmsL
0080    65 6E 3D 25 75 00                               en=%u.
0086                          L$71:
0086    67 65 74 00 4D 45 4D 42 4C 4F 43 4B 20 69 6E 76 get.MEMBLOCK inv
0096    61 6C 69 64 2D 75 73 65 20 66 69 6C 65 3D 25 73 alid-use file=%s
00A6    20 6C 69 6E 65 3D 25 75 00                       line=%u.
00AF                          L$72:
00AF    49 6E 76 61 6C 69 64 20 70 6F 69 6E 74 65 72 20 Invalid pointer 
00BF    74 79 70 65 3A 20 25 75 0A 00                   type: %u..
00C9                          L$73:
00C9    63 6F 6D 6D 69 74 00                            commit.
00D0                          L$74:
00D0    49 6E 76 61 6C 69 64 20 70 6F 69 6E 74 65 72 20 Invalid pointer 
00E0    74 79 70 65 3A 20 25 75 0A 00 4D 45 4D 42 4C 4F type: %u..MEMBLO
00F0    43 4B 20 69 6E 69 74 20 75 73 65 53 77 61 70 3D CK init useSwap=
0100    25 64 20 75 73 65 45 4D 53 3D 25 64 20 75 73 65 %d useEMS=%d use
0110    58 4D 53 3D 25 64 00                            XMS=%d.
0117                          L$75:
0117    77 62 2B 00                                     wb+.
011B                          L$76:
011B    4D 69 63 72 6F 77 65 62 2E 73 77 70 00          Microweb.swp.
0128                          L$77:
0128    43 6F 75 6C 64 20 6E 6F 74 20 6F 70 65 6E 20 4D Could not open M
0138    69 63 72 6F 77 65 62 2E 73 77 70 20 73 77 61 70 icroweb.swp swap
0148    20 66 69 6C 65 21 00 53 57 41 50 20 69 6E 69 74  file!.SWAP init
0158    20 62 75 66 66 65 72 3D 25 70 20 6D 61 78 41 6C  buffer=%p maxAl
0168    6C 6F 63 3D 25 75 20 6D 61 78 53 69 7A 65 3D 25 loc=%u maxSize=%
0178    6C 64 00 4D 45 4D 42 4C 4F 43 4B 20 73 68 75 74 ld.MEMBLOCK shut
0188    64 6F 77 6E 20 74 6F 74 61 6C 3D 25 6C 64 20 73 down total=%ld s
0198    77 61 70 3D 25 6C 64 00                         wap=%ld.
01A0                          L$78:
01A0    2E 2E 5C 2E 2E 5C 73 72 63 5C 4D 65 6D 6F 72 79 ..\..\src\Memory
01B0    5C 4D 65 6D 42 6C 6F 63 6B 2E 63 70 70 00 4D 45 \MemBlock.cpp.ME
01C0    4D 42 4C 4F 43 4B 20 61 6C 6C 6F 63 20 45 4D 53 MBLOCK alloc EMS
01D0    20 73 69 7A 65 3D 25 75 20 70 61 67 65 3D 25 75  size=%u page=%u
01E0    20 6F 66 66 3D 25 75 20 74 6F 74 61 6C 3D 25 6C  off=%u total=%l
01F0    64 20 65 6D 73 55 73 65 64 3D 25 6C 64 2F 25 6C d emsUsed=%ld/%l
0200    64 00 4D 45 4D 42 4C 4F 43 4B 20 61 6C 6C 6F 63 d.MEMBLOCK alloc
0210    20 58 4D 53 20 73 69 7A 65 3D 25 75 20 70 74 72  XMS size=%u ptr
0220    3D 25 6C 75 20 6C 65 6E 3D 25 75 20 74 6F 74 61 =%lu len=%u tota
0230    6C 3D 25 6C 64 20 78 6D 73 55 73 65 64 3D 25 6C l=%ld xmsUsed=%l
0240    64 2F 25 6C 64 00 4D 45 4D 42 4C 4F 43 4B 20 61 d/%ld.MEMBLOCK a
0250    6C 6C 6F 63 20 53 57 41 50 20 73 69 7A 65 3D 25 lloc SWAP size=%
0260    75 20 73 74 6F 72 65 64 3D 25 75 20 70 6F 73 3D u stored=%u pos=
0270    25 6C 64 20 74 6F 74 61 6C 3D 25 6C 64 20 73 77 %ld total=%ld sw
0280    61 70 3D 25 6C 64 00 4C 49 4E 41 4C 4C 4F 43 20 ap=%ld.LINALLOC 
0290    66 61 69 6C 2D 74 6F 6F 2D 6C 61 72 67 65 20 73 fail-too-large s
02A0    69 7A 65 3D 25 6C 75 20 63 68 75 6E 6B 44 61 74 ize=%lu chunkDat
02B0    61 3D 25 75 00 4C 49 4E 41 4C 4C 4F 43 20 69 6E a=%u.LINALLOC in
02C0    69 74 20 66 69 72 73 74 3D 25 70 20 63 68 75 6E it first=%p chun
02D0    6B 3D 25 75 00 4C 49 4E 41 4C 4C 4F 43 20 66 61 k=%u.LINALLOC fa
02E0    69 6C 2D 6E 6F 2D 63 75 72 72 65 6E 74 20 73 69 il-no-current si
02F0    7A 65 3D 25 6C 75 20 63 68 75 6E 6B 73 3D 25 6C ze=%lu chunks=%l
0300    64 20 75 73 65 64 3D 25 6C 64 00 4C 49 4E 41 4C d used=%ld.LINAL
0310    4C 4F 43 20 66 61 69 6C 2D 6E 65 77 2D 63 68 75 LOC fail-new-chu
0320    6E 6B 20 73 69 7A 65 3D 25 6C 75 20 63 68 75 6E nk size=%lu chun
0330    6B 73 3D 25 6C 64 20 75 73 65 64 3D 25 6C 64 20 ks=%ld used=%ld 
0340    63 68 75 6E 6B 3D 25 75 00 4C 49 4E 41 4C 4C 4F chunk=%u.LINALLO
0350    43 20 6E 65 77 2D 63 68 75 6E 6B 20 63 68 75 6E C new-chunk chun
0360    6B 73 3D 25 6C 64 20 75 73 65 64 3D 25 6C 64 20 ks=%ld used=%ld 
0370    72 65 71 75 65 73 74 3D 25 6C 75 20 63 68 75 6E request=%lu chun
0380    6B 3D 25 75 00 4D 45 4D 42 4C 4F 43 4B 20 61 6C k=%u.MEMBLOCK al
0390    6C 6F 63 20 43 4F 4E 56 20 73 69 7A 65 3D 25 75 loc CONV size=%u
03A0    20 70 74 72 3D 25 70 20 74 6F 74 61 6C 3D 25 6C  ptr=%p total=%l
03B0    64 20 70 61 67 65 55 73 65 64 3D 25 6C 64 2F 25 d pageUsed=%ld/%
03C0    6C 64 20 64 6F 73 46 72 65 65 3D 25 6C 64 4B 00 ld dosFree=%ldK.
03D0    4D 45 4D 42 4C 4F 43 4B 20 61 6C 6C 6F 63 20 46 MEMBLOCK alloc F
03E0    41 49 4C 20 73 69 7A 65 3D 25 75 20 74 6F 74 61 AIL size=%u tota
03F0    6C 3D 25 6C 64 20 70 61 67 65 55 73 65 64 3D 25 l=%ld pageUsed=%
0400    6C 64 2F 25 6C 64 20 64 6F 73 46 72 65 65 3D 25 ld/%ld dosFree=%
0410    6C 64 4B 00 4D 45 4D 42 4C 4F 43 4B 20 72 65 73 ldK.MEMBLOCK res
0420    65 74 20 74 6F 74 61 6C 3D 25 6C 64 20 73 77 61 et total=%ld swa
0430    70 3D 25 6C 64 20 70 61 67 65 55 73 65 64 3D 25 p=%ld pageUsed=%
0440    6C 64 2F 25 6C 64 00                            ld/%ld.

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'MemBlock_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$79 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$80 
0018                          L$79:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$81 
0026                          L$80:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$81:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'MemBlock_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$82 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$83 
0018                          L$82:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$84 
0026                          L$83:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$84:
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
EMSManager far ems	_BSS			00000000
far MemBlockAllocator::MemBlockAllocator()
			MemBlock_TEXT		0000014C
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			MemBlock_TEXT		000002FF
MemBlockHandle far MemBlockAllocator::AllocString( char const far * )
			MemBlock_TEXT		00000280
void far * far MemBlockAllocator::AccessSwap( MemBlockHandle far & )
			MemBlock_TEXT		000006A1
void far * far MemBlockHandle::GetPtr()
			MemBlock_TEXT		00000042
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			MemBlock_TEXT		00000050
void far MemBlockAllocator::CommitSwap( MemBlockHandle far & )
			MemBlock_TEXT		00000741
void far MemBlockAllocator::Init()
			MemBlock_TEXT		0000018E
void far MemBlockAllocator::Reset()
			MemBlock_TEXT		000007D1
void far MemBlockAllocator::Shutdown()
			MemBlock_TEXT		00000244
void far MemBlockHandle::Commit()
			MemBlock_TEXT		000000E1
XMSManager far xms	_BSS			00000016
