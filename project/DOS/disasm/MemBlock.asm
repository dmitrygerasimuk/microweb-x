Module: F:\DOS\MICROWEB\dev\src\Memory\MemBlock.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS,XIB,XI,XIE

File contains no line numbers.
Segment: MemBlock_TEXT BYTE USE16 00000B56 bytes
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
0041    56                        PUSH        SI 
0042    57                        PUSH        DI 
0043    89 C6                     MOV         SI,AX 
0045    89 D7                     MOV         DI,DX 
0047    8E D9                     MOV         DS,CX 
0049    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
004C    80 E4 03                  AND         AH,0x03 
004F    50                        PUSH        AX 
0050    8B 57 01                  MOV         DX,word ptr 0x1[BX] 
0053    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
0056    89 C1                     MOV         CX,AX 
0058    30 E5                     XOR         CH,AH 
005A    80 E1 3F                  AND         CL,0x3f 
005D    51                        PUSH        CX 
005E    52                        PUSH        DX 
005F    50                        PUSH        AX 
0060    52                        PUSH        DX 
0061    50                        PUSH        AX 
0062    52                        PUSH        DX 
0063    50                        PUSH        AX 
0064    52                        PUSH        DX 
0065    8A 07                     MOV         AL,byte ptr [BX] 
0067    30 E4                     XOR         AH,AH 
0069    50                        PUSH        AX 
006A    8A 57 04                  MOV         DL,byte ptr 0x4[BX] 
006D    30 F6                     XOR         DH,DH 
006F    52                        PUSH        DX 
0070    8A 57 03                  MOV         DL,byte ptr 0x3[BX] 
0073    52                        PUSH        DX 
0074    8A 57 02                  MOV         DL,byte ptr 0x2[BX] 
0077    52                        PUSH        DX 
0078    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
007B    52                        PUSH        DX 
007C    50                        PUSH        AX 
007D    1E                        PUSH        DS 
007E    53                        PUSH        BX 
007F    57                        PUSH        DI 
0080    56                        PUSH        SI 
0081    B8 00 00                  MOV         AX,MemBlock_DATA2 
0084    50                        PUSH        AX 
0085    B8 00 00                  MOV         AX,offset L$78 
0088    50                        PUSH        AX 
0089    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
008E    83 C4 2A                  ADD         SP,0x002a 
0091    5F                        POP         DI 
0092    5E                        POP         SI 
0093    C3                        RET         

Routine Size: 148 bytes,    Routine Base: MemBlock_TEXT + 0000

0094                          void far * far MemBlockHandle::GetPtr():
0094    53                        PUSH        BX 
0095    51                        PUSH        CX 
0096    31 DB                     XOR         BX,BX 
0098    53                        PUSH        BX 
0099    31 C9                     XOR         CX,CX 
009B    0E                        PUSH        CS 
009C    E8 00 00                  CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
009F    59                        POP         CX 
00A0    5B                        POP         BX 
00A1    CB                        RETF        

Routine Size: 14 bytes,    Routine Base: MemBlock_TEXT + 0094

00A2                          void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ):
00A2    56                        PUSH        SI 
00A3    57                        PUSH        DI 
00A4    55                        PUSH        BP 
00A5    89 E5                     MOV         BP,SP 
00A7    50                        PUSH        AX 
00A8    50                        PUSH        AX 
00A9    89 C6                     MOV         SI,AX 
00AB    89 56 FE                  MOV         word ptr -0x2[BP],DX 
00AE    89 5E FC                  MOV         word ptr -0x4[BP],BX 
00B1    89 CF                     MOV         DI,CX 
00B3    8E DA                     MOV         DS,DX 
00B5    8A 04                     MOV         AL,byte ptr [SI] 
00B7    3C 02                     CMP         AL,0x02 
00B9    72 4C                     JB          L$7 
00BB    76 2A                     JBE         L$5 
00BD    3C 04                     CMP         AL,0x04 
00BF    74 16                     JE          L$4 
00C1    3C 03                     CMP         AL,0x03 
00C3    74 32                     JE          L$6 
00C5    EB 42                     JMP         L$8 
00C7                          L$1:
00C7    30 E4                     XOR         AH,AH 
00C9                          L$2:
00C9    31 D2                     XOR         DX,DX 
00CB    E9 95 00                  JMP         L$13 
00CE                          L$3:
00CE    8B 44 01                  MOV         AX,word ptr 0x1[SI] 
00D1    8B 54 03                  MOV         DX,word ptr 0x3[SI] 
00D4    E9 8C 00                  JMP         L$13 
00D7                          L$4:
00D7    89 F3                     MOV         BX,SI 
00D9    89 D1                     MOV         CX,DX 
00DB    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
00DE    8C D2                     MOV         DX,SS 
00E0    0E                        PUSH        CS 
00E1    E8 00 00                  CALL        void far * far MemBlockAllocator::AccessSwap( MemBlockHandle far & ) 
00E4    E9 7C 00                  JMP         L$13 
00E7                          L$5:
00E7    89 F3                     MOV         BX,SI 
00E9    89 D1                     MOV         CX,DX 
00EB    B8 00 00                  MOV         AX,offset EMSManager far ems 
00EE    8C D2                     MOV         DX,SS 
00F0    9A 00 00 00 00            CALL        void far * far EMSManager::MapBlock( MemBlockHandle far & ) 
00F5    EB 6C                     JMP         L$13 
00F7                          L$6:
00F7    89 F3                     MOV         BX,SI 
00F9    89 D1                     MOV         CX,DX 
00FB    B8 00 00                  MOV         AX,offset XMSManager far xms 
00FE    8C D2                     MOV         DX,SS 
0100    9A 00 00 00 00            CALL        void far * far XMSManager::MapBlock( MemBlockHandle far & ) 
0105    EB 5C                     JMP         L$13 
0107                          L$7:
0107    EB 4C                     JMP         L$11 
0109                          L$8:
0109    89 F3                     MOV         BX,SI 
010B    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
010E    B8 86 00                  MOV         AX,offset L$79 
0111    BA 00 00                  MOV         DX,MemBlock_DATA2 
0114    E8 00 00                  CALL        void far LogInvalidMemBlockHandle( char const far *, MemBlockHandle far * ) 
0117    85 FF                     TEST        DI,DI 
0119    75 06                     JNE         L$9 
011B    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
011F    74 17                     JE          L$10 
0121                          L$9:
0121    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0124    57                        PUSH        DI 
0125    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0128    B8 00 00                  MOV         AX,MemBlock_DATA2 
012B    50                        PUSH        AX 
012C    B8 8A 00                  MOV         AX,offset L$80 
012F    50                        PUSH        AX 
0130    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0135    83 C4 0A                  ADD         SP,0x000a 
0138                          L$10:
0138    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
013B    8A 04                     MOV         AL,byte ptr [SI] 
013D    30 E4                     XOR         AH,AH 
013F    50                        PUSH        AX 
0140    B8 00 00                  MOV         AX,MemBlock_DATA2 
0143    50                        PUSH        AX 
0144    B8 AF 00                  MOV         AX,offset L$81 
0147    50                        PUSH        AX 
0148    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
014D    83 C4 06                  ADD         SP,0x0006 
0150    31 C0                     XOR         AX,AX 
0152    E9 74 FF                  JMP         L$2 
0155                          L$11:
0155    3C 01                     CMP         AL,0x01 
0157    75 03                     JNE         L$12 
0159    E9 72 FF                  JMP         L$3 
015C                          L$12:
015C    84 C0                     TEST        AL,AL 
015E    75 A9                     JNE         L$8 
0160    E9 64 FF                  JMP         L$1 
0163                          L$13:
0163    89 EC                     MOV         SP,BP 
0165    5D                        POP         BP 
0166    5F                        POP         DI 
0167    5E                        POP         SI 
0168    CA 02 00                  RETF        0x0002 

Routine Size: 201 bytes,    Routine Base: MemBlock_TEXT + 00A2

016B                          void far MemBlockHandle::Commit():
016B    53                        PUSH        BX 
016C    51                        PUSH        CX 
016D    56                        PUSH        SI 
016E    57                        PUSH        DI 
016F    89 C6                     MOV         SI,AX 
0171    89 D7                     MOV         DI,DX 
0173    8E DA                     MOV         DS,DX 
0175    8A 04                     MOV         AL,byte ptr [SI] 
0177    3C 02                     CMP         AL,0x02 
0179    72 51                     JB          L$17 
017B    76 57                     JBE         L$18 
017D    3C 04                     CMP         AL,0x04 
017F    74 06                     JE          L$14 
0181    3C 03                     CMP         AL,0x03 
0183    74 11                     JE          L$15 
0185    EB 1F                     JMP         L$16 
0187                          L$14:
0187    89 F3                     MOV         BX,SI 
0189    89 D1                     MOV         CX,DX 
018B    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
018E    8C D2                     MOV         DX,SS 
0190    0E                        PUSH        CS 
0191    E8 00 00                  CALL        void far MemBlockAllocator::CommitSwap( MemBlockHandle far & ) 
0194    EB 3E                     JMP         L$18 
0196                          L$15:
0196    89 F3                     MOV         BX,SI 
0198    89 D1                     MOV         CX,DX 
019A    B8 00 00                  MOV         AX,offset XMSManager far xms 
019D    8C D2                     MOV         DX,SS 
019F    9A 00 00 00 00            CALL        void far XMSManager::Commit( MemBlockHandle far & ) 
01A4    EB 2E                     JMP         L$18 
01A6                          L$16:
01A6    89 F3                     MOV         BX,SI 
01A8    89 F9                     MOV         CX,DI 
01AA    B8 C9 00                  MOV         AX,offset L$82 
01AD    BA 00 00                  MOV         DX,MemBlock_DATA2 
01B0    E8 00 00                  CALL        void far LogInvalidMemBlockHandle( char const far *, MemBlockHandle far * ) 
01B3    8E DF                     MOV         DS,DI 
01B5    8A 04                     MOV         AL,byte ptr [SI] 
01B7    30 E4                     XOR         AH,AH 
01B9    50                        PUSH        AX 
01BA    B8 00 00                  MOV         AX,MemBlock_DATA2 
01BD    50                        PUSH        AX 
01BE    B8 D0 00                  MOV         AX,offset L$83 
01C1    50                        PUSH        AX 
01C2    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
01C7    83 C4 06                  ADD         SP,0x0006 
01CA    EB 08                     JMP         L$18 
01CC                          L$17:
01CC    3C 01                     CMP         AL,0x01 
01CE    74 04                     JE          L$18 
01D0    84 C0                     TEST        AL,AL 
01D2    75 D2                     JNE         L$16 
01D4                          L$18:
01D4    5F                        POP         DI 
01D5    5E                        POP         SI 
01D6    59                        POP         CX 
01D7    5B                        POP         BX 
01D8    CB                        RETF        

Routine Size: 110 bytes,    Routine Base: MemBlock_TEXT + 016B

01D9                          far MemBlockAllocator::MemBlockAllocator():
01D9    53                        PUSH        BX 
01DA    89 C3                     MOV         BX,AX 
01DC    8E DA                     MOV         DS,DX 
01DE    C7 07 00 00               MOV         word ptr [BX],0x0000 
01E2    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
01E7    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
01EC    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
01F1    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
01F6    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
01FB    C7 47 0C FF FF            MOV         word ptr 0xc[BX],0xffff 
0200    C7 47 0E FF FF            MOV         word ptr 0xe[BX],0xffff 
0205    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
020A    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
020F    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
0214    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
0219    5B                        POP         BX 
021A    CB                        RETF        

Routine Size: 66 bytes,    Routine Base: MemBlock_TEXT + 01D9

021B                          void far MemBlockAllocator::Init():
021B    53                        PUSH        BX 
021C    51                        PUSH        CX 
021D    56                        PUSH        SI 
021E    57                        PUSH        DI 
021F    89 C6                     MOV         SI,AX 
0221    89 D7                     MOV         DI,DX 
0223    B1 05                     MOV         CL,0x05 
0225    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0229    D2 E8                     SHR         AL,CL 
022B    24 01                     AND         AL,0x01 
022D    30 E4                     XOR         AH,AH 
022F    50                        PUSH        AX 
0230    B1 04                     MOV         CL,0x04 
0232    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0236    D2 E8                     SHR         AL,CL 
0238    24 01                     AND         AL,0x01 
023A    50                        PUSH        AX 
023B    B1 03                     MOV         CL,0x03 
023D    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0241    D2 E8                     SHR         AL,CL 
0243    24 01                     AND         AL,0x01 
0245    50                        PUSH        AX 
0246    B8 00 00                  MOV         AX,MemBlock_DATA2 
0249    50                        PUSH        AX 
024A    B8 EA 00                  MOV         AX,offset L$84 
024D    50                        PUSH        AX 
024E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0253    83 C4 0A                  ADD         SP,0x000a 
0256    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
025A    D2 E8                     SHR         AL,CL 
025C    24 01                     AND         AL,0x01 
025E    74 34                     JE          L$19 
0260    BB 17 01                  MOV         BX,offset L$85 
0263    B9 00 00                  MOV         CX,MemBlock_DATA2 
0266    B8 1B 01                  MOV         AX,offset L$86 
0269    89 CA                     MOV         DX,CX 
026B    9A 00 00 00 00            CALL        fopen_ 
0270    8E DF                     MOV         DS,DI 
0272    89 04                     MOV         word ptr [SI],AX 
0274    89 54 02                  MOV         word ptr 0x2[SI],DX 
0277    8B 14                     MOV         DX,word ptr [SI] 
0279    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
027C    85 C0                     TEST        AX,AX 
027E    75 14                     JNE         L$19 
0280    85 D2                     TEST        DX,DX 
0282    75 10                     JNE         L$19 
0284    B8 00 00                  MOV         AX,MemBlock_DATA2 
0287    50                        PUSH        AX 
0288    B8 28 01                  MOV         AX,offset L$87 
028B    50                        PUSH        AX 
028C    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0291    83 C4 04                  ADD         SP,0x0004 
0294                          L$19:
0294    8E DF                     MOV         DS,DI 
0296    8B 14                     MOV         DX,word ptr [SI] 
0298    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
029B    85 C0                     TEST        AX,AX 
029D    75 04                     JNE         L$20 
029F    85 D2                     TEST        DX,DX 
02A1    74 4E                     JE          L$21 
02A3                          L$20:
02A3    B8 00 04                  MOV         AX,0x0400 
02A6    9A 00 00 00 00            CALL        malloc_ 
02AB    8E DF                     MOV         DS,DI 
02AD    89 44 08                  MOV         word ptr 0x8[SI],AX 
02B0    89 54 0A                  MOV         word ptr 0xa[SI],DX 
02B3    C7 44 0C FF FF            MOV         word ptr 0xc[SI],0xffff 
02B8    C7 44 0E FF FF            MOV         word ptr 0xe[SI],0xffff 
02BD    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
02C2    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
02C7    C7 44 10 00 00            MOV         word ptr 0x10[SI],0x0000 
02CC    C7 44 12 10 00            MOV         word ptr 0x12[SI],0x0010 
02D1    FF 74 12                  PUSH        word ptr 0x12[SI] 
02D4    FF 74 10                  PUSH        word ptr 0x10[SI] 
02D7    B8 00 04                  MOV         AX,0x0400 
02DA    50                        PUSH        AX 
02DB    FF 74 0A                  PUSH        word ptr 0xa[SI] 
02DE    FF 74 08                  PUSH        word ptr 0x8[SI] 
02E1    B8 00 00                  MOV         AX,MemBlock_DATA2 
02E4    50                        PUSH        AX 
02E5    B8 4F 01                  MOV         AX,offset L$88 
02E8    50                        PUSH        AX 
02E9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
02EE    83 C4 0E                  ADD         SP,0x000e 
02F1                          L$21:
02F1    B1 04                     MOV         CL,0x04 
02F3    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
02F7    D2 E8                     SHR         AL,CL 
02F9    24 01                     AND         AL,0x01 
02FB    74 0A                     JE          L$22 
02FD    B8 00 00                  MOV         AX,offset EMSManager far ems 
0300    8C D2                     MOV         DX,SS 
0302    9A 00 00 00 00            CALL        void far EMSManager::Init() 
0307                          L$22:
0307    B1 05                     MOV         CL,0x05 
0309    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
030D    D2 E8                     SHR         AL,CL 
030F    24 01                     AND         AL,0x01 
0311    75 03                     JNE         L$24 
0313                          L$23:
0313    E9 BE FE                  JMP         L$18 
0316                          L$24:
0316    B8 00 00                  MOV         AX,offset XMSManager far xms 
0319    8C D2                     MOV         DX,SS 
031B    9A 00 00 00 00            CALL        void far XMSManager::Init() 
0320    EB F1                     JMP         L$23 

Routine Size: 263 bytes,    Routine Base: MemBlock_TEXT + 021B

0322                          void far MemBlockAllocator::Shutdown():
0322    53                        PUSH        BX 
0323    51                        PUSH        CX 
0324    89 C3                     MOV         BX,AX 
0326    89 D1                     MOV         CX,DX 
0328    8E DA                     MOV         DS,DX 
032A    FF 77 06                  PUSH        word ptr 0x6[BX] 
032D    FF 77 04                  PUSH        word ptr 0x4[BX] 
0330    FF 77 16                  PUSH        word ptr 0x16[BX] 
0333    FF 77 14                  PUSH        word ptr 0x14[BX] 
0336    B8 00 00                  MOV         AX,MemBlock_DATA2 
0339    50                        PUSH        AX 
033A    B8 7B 01                  MOV         AX,offset L$89 
033D    50                        PUSH        AX 
033E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0343    83 C4 0C                  ADD         SP,0x000c 
0346    B8 00 00                  MOV         AX,offset EMSManager far ems 
0349    8C D2                     MOV         DX,SS 
034B    9A 00 00 00 00            CALL        void far EMSManager::Shutdown() 
0350    B8 00 00                  MOV         AX,offset XMSManager far xms 
0353    8C D2                     MOV         DX,SS 
0355    9A 00 00 00 00            CALL        void far XMSManager::Shutdown() 
035A    8E D9                     MOV         DS,CX 
035C    8B 07                     MOV         AX,word ptr [BX] 
035E    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0361    85 D2                     TEST        DX,DX 
0363    75 04                     JNE         L$25 
0365    85 C0                     TEST        AX,AX 
0367    74 10                     JE          L$26 
0369                          L$25:
0369    9A 00 00 00 00            CALL        fclose_ 
036E    8E D9                     MOV         DS,CX 
0370    C7 07 00 00               MOV         word ptr [BX],0x0000 
0374    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0379                          L$26:
0379    59                        POP         CX 
037A    5B                        POP         BX 
037B    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: MemBlock_TEXT + 0322

037C                          MemBlockHandle far MemBlockAllocator::AllocString( char const far * ):
037C    57                        PUSH        DI 
037D    55                        PUSH        BP 
037E    89 E5                     MOV         BP,SP 
0380    83 EC 14                  SUB         SP,0x0014 
0383    56                        PUSH        SI 
0384    89 C6                     MOV         SI,AX 
0386    89 D7                     MOV         DI,DX 
0388    89 5E FC                  MOV         word ptr -0x4[BP],BX 
038B    89 4E FE                  MOV         word ptr -0x2[BP],CX 
038E    89 D8                     MOV         AX,BX 
0390    89 CA                     MOV         DX,CX 
0392    9A 00 00 00 00            CALL        strlen_ 
0397    89 C3                     MOV         BX,AX 
0399    43                        INC         BX 
039A    89 F0                     MOV         AX,SI 
039C    89 FA                     MOV         DX,DI 
039E    8D 76 EC                  LEA         SI,-0x14[BP] 
03A1    0E                        PUSH        CS 
03A2    E8 00 00                  CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
03A5    16                        PUSH        SS 
03A6    07                        POP         ES 
03A7    8D 7E F4                  LEA         DI,-0xc[BP] 
03AA    16                        PUSH        SS 
03AB    1F                        POP         DS 
03AC    8D 76 EC                  LEA         SI,-0x14[BP] 
03AF    A5                        MOVSW       
03B0    A5                        MOVSW       
03B1    A5                        MOVSW       
03B2    A4                        MOVSB       
03B3    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
03B6    84 C0                     TEST        AL,AL 
03B8    76 2B                     JBE         L$27 
03BA    3C 04                     CMP         AL,0x04 
03BC    77 27                     JA          L$27 
03BE    B8 9C 00                  MOV         AX,0x009c 
03C1    50                        PUSH        AX 
03C2    BB A0 01                  MOV         BX,offset L$90 
03C5    B9 00 00                  MOV         CX,MemBlock_DATA2 
03C8    8C D2                     MOV         DX,SS 
03CA    8D 46 F4                  LEA         AX,-0xc[BP] 
03CD    0E                        PUSH        CS 
03CE    E8 00 00                  CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
03D1    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
03D4    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
03D7    9A 00 00 00 00            CALL        strcpy_ 
03DC    8C D2                     MOV         DX,SS 
03DE    8D 46 F4                  LEA         AX,-0xc[BP] 
03E1    0E                        PUSH        CS 
03E2    E8 00 00                  CALL        void far MemBlockHandle::Commit() 
03E5                          L$27:
03E5    16                        PUSH        SS 
03E6    07                        POP         ES 
03E7    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
03EA    16                        PUSH        SS 
03EB    1F                        POP         DS 
03EC    8D 76 F4                  LEA         SI,-0xc[BP] 
03EF    A5                        MOVSW       
03F0    A5                        MOVSW       
03F1    A5                        MOVSW       
03F2    A4                        MOVSB       
03F3    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
03F6    89 EC                     MOV         SP,BP 
03F8    5D                        POP         BP 
03F9    5F                        POP         DI 
03FA    CB                        RETF        

Routine Size: 127 bytes,    Routine Base: MemBlock_TEXT + 037C

03FB                          MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ):
03FB    51                        PUSH        CX 
03FC    57                        PUSH        DI 
03FD    55                        PUSH        BP 
03FE    89 E5                     MOV         BP,SP 
0400    83 EC 16                  SUB         SP,0x0016 
0403    56                        PUSH        SI 
0404    89 C7                     MOV         DI,AX 
0406    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0409    89 5E F2                  MOV         word ptr -0xe[BP],BX 
040C    C6 46 EA 00               MOV         byte ptr -0x16[BP],0x00 
0410    36 80 3E 00 00 00         CMP         byte ptr SS:EMSManager far ems,0x00 
0416    74 6F                     JE          L$30 
0418    B8 00 00                  MOV         AX,offset EMSManager far ems 
041B    8C D2                     MOV         DX,SS 
041D    8D 76 EA                  LEA         SI,-0x16[BP] 
0420    9A 00 00 00 00            CALL        MemBlockHandle far EMSManager::Allocate( int unsigned ) 
0425    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
0428    84 C0                     TEST        AL,AL 
042A    76 5B                     JBE         L$30 
042C    3C 04                     CMP         AL,0x04 
042E    77 57                     JA          L$30 
0430    31 D2                     XOR         DX,DX 
0432    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0435    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0438    01 45 14                  ADD         word ptr 0x14[DI],AX 
043B    11 55 16                  ADC         word ptr 0x16[DI],DX 
043E    36 A1 02 00               MOV         AX,word ptr SS:EMSManager far ems+0x2 
0442    99                        CWD         
0443    89 D3                     MOV         BX,DX 
0445    B9 0E 00                  MOV         CX,0x000e 
0448                          L$28:
0448    D1 E0                     SHL         AX,0x01 
044A    D1 D3                     RCL         BX,0x01 
044C    E2 FA                     LOOP        L$28 
044E    53                        PUSH        BX 
044F    50                        PUSH        AX 
0450    36 A1 08 00               MOV         AX,word ptr SS:EMSManager far ems+0x8 
0454    31 DB                     XOR         BX,BX 
0456    B9 0E 00                  MOV         CX,0x000e 
0459                          L$29:
0459    D1 E0                     SHL         AX,0x01 
045B    D1 D3                     RCL         BX,0x01 
045D    E2 FA                     LOOP        L$29 
045F    36 8B 36 0A 00            MOV         SI,word ptr SS:EMSManager far ems+0xa 
0464    31 D2                     XOR         DX,DX 
0466    01 C6                     ADD         SI,AX 
0468    89 D8                     MOV         AX,BX 
046A    11 D0                     ADC         AX,DX 
046C    50                        PUSH        AX 
046D    56                        PUSH        SI 
046E    FF 75 16                  PUSH        word ptr 0x16[DI] 
0471    FF 75 14                  PUSH        word ptr 0x14[DI] 
0474    FF 76 ED                  PUSH        word ptr -0x13[BP] 
0477    FF 76 EB                  PUSH        word ptr -0x15[BP] 
047A    FF 76 F2                  PUSH        word ptr -0xe[BP] 
047D    B8 00 00                  MOV         AX,MemBlock_DATA2 
0480    50                        PUSH        AX 
0481    B8 BE 01                  MOV         AX,offset L$91 
0484    E9 0E 05                  JMP         L$71 
0487                          L$30:
0487    36 80 3E 00 00 00         CMP         byte ptr SS:XMSManager far xms,0x00 
048D    74 6C                     JE          L$31 
048F    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0492    B8 00 00                  MOV         AX,offset XMSManager far xms 
0495    8C D2                     MOV         DX,SS 
0497    8D 76 EA                  LEA         SI,-0x16[BP] 
049A    9A 00 00 00 00            CALL        MemBlockHandle far XMSManager::Allocate( int unsigned ) 
049F    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
04A2    84 C0                     TEST        AL,AL 
04A4    76 55                     JBE         L$31 
04A6    3C 04                     CMP         AL,0x04 
04A8    77 51                     JA          L$31 
04AA    31 D2                     XOR         DX,DX 
04AC    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
04AF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
04B2    01 45 14                  ADD         word ptr 0x14[DI],AX 
04B5    11 55 16                  ADC         word ptr 0x16[DI],DX 
04B8    36 8B 16 02 00            MOV         DX,word ptr SS:XMSManager far xms+0x2 
04BD    36 A1 04 00               MOV         AX,word ptr SS:XMSManager far xms+0x4 
04C1    50                        PUSH        AX 
04C2    52                        PUSH        DX 
04C3    36 8B 16 06 00            MOV         DX,word ptr SS:XMSManager far xms+0x6 
04C8    36 A1 08 00               MOV         AX,word ptr SS:XMSManager far xms+0x8 
04CC    50                        PUSH        AX 
04CD    52                        PUSH        DX 
04CE    FF 75 16                  PUSH        word ptr 0x16[DI] 
04D1    FF 75 14                  PUSH        word ptr 0x14[DI] 
04D4    8B 46 EF                  MOV         AX,word ptr -0x11[BP] 
04D7    80 E4 03                  AND         AH,0x03 
04DA    50                        PUSH        AX 
04DB    8B 46 ED                  MOV         AX,word ptr -0x13[BP] 
04DE    25 3F 00                  AND         AX,0x003f 
04E1    50                        PUSH        AX 
04E2    FF 76 EB                  PUSH        word ptr -0x15[BP] 
04E5    FF 76 F2                  PUSH        word ptr -0xe[BP] 
04E8    B8 00 00                  MOV         AX,MemBlock_DATA2 
04EB    50                        PUSH        AX 
04EC    B8 02 02                  MOV         AX,offset L$92 
04EF    50                        PUSH        AX 
04F0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
04F5    83 C4 18                  ADD         SP,0x0018 
04F8    E9 A3 04                  JMP         L$72 
04FB                          L$31:
04FB    9A 00 00 00 00            CALL        long far MemoryManager::GetConventionalMemoryAvailableKB() 
0500    89 D3                     MOV         BX,DX 
0502    B9 0A 00                  MOV         CX,0x000a 
0505                          L$32:
0505    D1 E0                     SHL         AX,0x01 
0507    D1 D3                     RCL         BX,0x01 
0509    E2 FA                     LOOP        L$32 
050B    36 8B 16 14 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14 
0510    36 8B 36 16 00            MOV         SI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16 
0515    89 76 F4                  MOV         word ptr -0xc[BP],SI 
0518    36 8B 36 18 00            MOV         SI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
051D    89 76 F6                  MOV         word ptr -0xa[BP],SI 
0520    36 8B 36 1A 00            MOV         SI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
0525    2B 56 F6                  SUB         DX,word ptr -0xa[BP] 
0528    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
052B    19 F1                     SBB         CX,SI 
052D    01 C2                     ADD         DX,AX 
052F    11 CB                     ADC         BX,CX 
0531    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0534    8B 35                     MOV         SI,word ptr [DI] 
0536    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0539    85 C0                     TEST        AX,AX 
053B    75 07                     JNE         L$34 
053D    85 F6                     TEST        SI,SI 
053F    75 03                     JNE         L$34 
0541                          L$33:
0541    E9 E0 00                  JMP         L$40 
0544                          L$34:
0544    85 DB                     TEST        BX,BX 
0546    7C 08                     JL          L$35 
0548    75 F7                     JNE         L$33 
054A    81 FA 00 40               CMP         DX,0x4000 
054E    73 F1                     JAE         L$33 
0550                          L$35:
0550    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
0553    46                        INC         SI 
0554    46                        INC         SI 
0555    81 FE 00 04               CMP         SI,0x0400 
0559    77 E6                     JA          L$33 
055B    31 C0                     XOR         AX,AX 
055D    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
0560    01 F2                     ADD         DX,SI 
0562    13 45 06                  ADC         AX,word ptr 0x6[DI] 
0565    3B 45 12                  CMP         AX,word ptr 0x12[DI] 
0568    7C 07                     JL          L$36 
056A    75 D5                     JNE         L$33 
056C    3B 55 10                  CMP         DX,word ptr 0x10[DI] 
056F    73 D0                     JAE         L$33 
0571                          L$36:
0571    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0574    89 46 EB                  MOV         word ptr -0x15[BP],AX 
0577    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
057A    89 46 ED                  MOV         word ptr -0x13[BP],AX 
057D    31 C0                     XOR         AX,AX 
057F    50                        PUSH        AX 
0580    8B 5D 04                  MOV         BX,word ptr 0x4[DI] 
0583    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
0586    8B 05                     MOV         AX,word ptr [DI] 
0588    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
058B    89 4E F8                  MOV         word ptr -0x8[BP],CX 
058E    89 D1                     MOV         CX,DX 
0590    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0593    9A 00 00 00 00            CALL        fseek_ 
0598    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
059B    FF 75 02                  PUSH        word ptr 0x2[DI] 
059E    FF 35                     PUSH        word ptr [DI] 
05A0    B9 01 00                  MOV         CX,0x0001 
05A3    BB 02 00                  MOV         BX,0x0002 
05A6    8C D2                     MOV         DX,SS 
05A8    8D 46 F2                  LEA         AX,-0xe[BP] 
05AB    9A 00 00 00 00            CALL        fwrite_ 
05B0    C6 46 FE AA               MOV         byte ptr -0x2[BP],0xaa 
05B4    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
05B7    89 46 FA                  MOV         word ptr -0x6[BP],AX 
05BA                          L$37:
05BA    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
05BE    76 26                     JBE         L$39 
05C0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
05C3    FF 75 02                  PUSH        word ptr 0x2[DI] 
05C6    FF 35                     PUSH        word ptr [DI] 
05C8    B9 01 00                  MOV         CX,0x0001 
05CB    89 CB                     MOV         BX,CX 
05CD    8C D2                     MOV         DX,SS 
05CF    8D 46 FE                  LEA         AX,-0x2[BP] 
05D2    9A 00 00 00 00            CALL        fwrite_ 
05D7    85 C0                     TEST        AX,AX 
05D9    75 06                     JNE         L$38 
05DB    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
05DE    E9 BD 03                  JMP         L$72 
05E1                          L$38:
05E1    FF 4E FA                  DEC         word ptr -0x6[BP] 
05E4    EB D4                     JMP         L$37 
05E6                          L$39:
05E6    31 C0                     XOR         AX,AX 
05E8    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
05EB    01 75 04                  ADD         word ptr 0x4[DI],SI 
05EE    11 45 06                  ADC         word ptr 0x6[DI],AX 
05F1    C6 46 EA 04               MOV         byte ptr -0x16[BP],0x04 
05F5    01 75 14                  ADD         word ptr 0x14[DI],SI 
05F8    11 45 16                  ADC         word ptr 0x16[DI],AX 
05FB    FF 75 06                  PUSH        word ptr 0x6[DI] 
05FE    FF 75 04                  PUSH        word ptr 0x4[DI] 
0601    FF 75 16                  PUSH        word ptr 0x16[DI] 
0604    FF 75 14                  PUSH        word ptr 0x14[DI] 
0607    FF 76 ED                  PUSH        word ptr -0x13[BP] 
060A    FF 76 EB                  PUSH        word ptr -0x15[BP] 
060D    56                        PUSH        SI 
060E    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0611    B8 00 00                  MOV         AX,MemBlock_DATA2 
0614    50                        PUSH        AX 
0615    B8 46 02                  MOV         AX,offset L$93 
0618    50                        PUSH        AX 
0619    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
061E    83 C4 14                  ADD         SP,0x0014 
0621    E9 7A 03                  JMP         L$72 
0624                          L$40:
0624    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
0627    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
062B    89 C2                     MOV         DX,AX 
062D    3D 00 04                  CMP         AX,0x0400 
0630    73 05                     JAE         L$41 
0632    BA 00 04                  MOV         DX,0x0400 
0635    EB 08                     JMP         L$42 
0637                          L$41:
0637    3D 00 40                  CMP         AX,0x4000 
063A    76 03                     JBE         L$42 
063C    BA 00 40                  MOV         DX,0x4000 
063F                          L$42:
063F    83 EA 08                  SUB         DX,0x0008 
0642    39 D6                     CMP         SI,DX 
0644    76 40                     JBE         L$46 
0646    36 C6 06 1C 00 01         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x01 
064C    36 8B 16 0E 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0651    89 D0                     MOV         AX,DX 
0653    81 FA 00 04               CMP         DX,0x0400 
0657    73 05                     JAE         L$43 
0659    B8 00 04                  MOV         AX,0x0400 
065C    EB 09                     JMP         L$44 
065E                          L$43:
065E    81 FA 00 40               CMP         DX,0x4000 
0662    76 03                     JBE         L$44 
0664    B8 00 40                  MOV         AX,0x4000 
0667                          L$44:
0667    2D 08 00                  SUB         AX,0x0008 
066A    50                        PUSH        AX 
066B    31 C0                     XOR         AX,AX 
066D    50                        PUSH        AX 
066E    56                        PUSH        SI 
066F    B8 00 00                  MOV         AX,MemBlock_DATA2 
0672    50                        PUSH        AX 
0673    B8 87 02                  MOV         AX,offset L$94 
0676    50                        PUSH        AX 
0677    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
067C    83 C4 0A                  ADD         SP,0x000a 
067F                          L$45:
067F    31 C9                     XOR         CX,CX 
0681    31 C0                     XOR         AX,AX 
0683    E9 7E 02                  JMP         L$68 
0686                          L$46:
0686    36 A1 08 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
068A    36 8B 16 0A 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa 
068F    85 D2                     TEST        DX,DX 
0691    75 4F                     JNE         L$50 
0693    85 C0                     TEST        AX,AX 
0695    75 4B                     JNE         L$50 
0697    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
069B    89 C1                     MOV         CX,AX 
069D    3D 00 04                  CMP         AX,0x0400 
06A0    73 05                     JAE         L$47 
06A2    B9 00 04                  MOV         CX,0x0400 
06A5    EB 08                     JMP         L$48 
06A7                          L$47:
06A7    3D 00 40                  CMP         AX,0x4000 
06AA    76 03                     JBE         L$48 
06AC    B9 00 40                  MOV         CX,0x4000 
06AF                          L$48:
06AF    89 C8                     MOV         AX,CX 
06B1    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
06B6    89 C3                     MOV         BX,AX 
06B8    89 D0                     MOV         AX,DX 
06BA    85 D2                     TEST        DX,DX 
06BC    75 0A                     JNE         L$49 
06BE    85 DB                     TEST        BX,BX 
06C0    75 06                     JNE         L$49 
06C2    31 DB                     XOR         BX,BX 
06C4    31 C9                     XOR         CX,CX 
06C6    EB 35                     JMP         L$53 
06C8                          L$49:
06C8    89 DA                     MOV         DX,BX 
06CA    8E D8                     MOV         DS,AX 
06CC    C7 07 00 00               MOV         word ptr [BX],0x0000 
06D0    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
06D5    89 C8                     MOV         AX,CX 
06D7    81 F9 00 04               CMP         CX,0x0400 
06DB    73 08                     JAE         L$51 
06DD    B8 00 04                  MOV         AX,0x0400 
06E0    EB 0C                     JMP         L$52 
06E2                          L$50:
06E2    E9 A2 00                  JMP         L$56 
06E5                          L$51:
06E5    81 F9 00 40               CMP         CX,0x4000 
06E9    76 03                     JBE         L$52 
06EB    B8 00 40                  MOV         AX,0x4000 
06EE                          L$52:
06EE    2D 08 00                  SUB         AX,0x0008 
06F1    89 D3                     MOV         BX,DX 
06F3    89 47 04                  MOV         word ptr 0x4[BX],AX 
06F6    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
06FB    8C D9                     MOV         CX,DS 
06FD                          L$53:
06FD    36 89 1E 04 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x4,BX 
0702    36 89 0E 06 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x6,CX 
0707    36 89 1E 08 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,BX 
070C    36 89 0E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,CX 
0711    85 C9                     TEST        CX,CX 
0713    75 04                     JNE         L$54 
0715    85 DB                     TEST        BX,BX 
0717    74 3D                     JE          L$55 
0719                          L$54:
0719    B8 01 00                  MOV         AX,0x0001 
071C    36 A3 10 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,AX 
0720    30 C0                     XOR         AL,AL 
0722    36 A3 12 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,AX 
0726    8E D9                     MOV         DS,CX 
0728    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
072B    83 C2 08                  ADD         DX,0x0008 
072E    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0731    15 00 00                  ADC         AX,0x0000 
0734    36 89 16 14 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,DX 
0739    36 A3 16 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,AX 
073D    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0742    51                        PUSH        CX 
0743    53                        PUSH        BX 
0744    B8 00 00                  MOV         AX,MemBlock_DATA2 
0747    50                        PUSH        AX 
0748    B8 B5 02                  MOV         AX,offset L$95 
074B    50                        PUSH        AX 
074C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0751    83 C4 0A                  ADD         SP,0x000a 
0754    EB 31                     JMP         L$56 
0756                          L$55:
0756    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
075C    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
0761    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
0766    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
076B    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
0770    31 C0                     XOR         AX,AX 
0772    50                        PUSH        AX 
0773    56                        PUSH        SI 
0774    B8 00 00                  MOV         AX,MemBlock_DATA2 
0777    50                        PUSH        AX 
0778    B8 D5 02                  MOV         AX,offset L$96 
077B    50                        PUSH        AX 
077C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0781    83 C4 10                  ADD         SP,0x0010 
0784    E9 F8 FE                  JMP         L$45 
0787                          L$56:
0787    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
078C    8D 47 08                  LEA         AX,0x8[BX] 
078F    8C DA                     MOV         DX,DS 
0791    36 03 06 0C 00            ADD         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
0796    36 8B 0E 0C 00            MOV         CX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc 
079B    01 F1                     ADD         CX,SI 
079D    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
07A1    75 5D                     JNE         L$60 
07A3    3B 4F 04                  CMP         CX,word ptr 0x4[BX] 
07A6    76 58                     JBE         L$60 
07A8    8B 17                     MOV         DX,word ptr [BX] 
07AA    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
07AD    85 C0                     TEST        AX,AX 
07AF    75 52                     JNE         L$61 
07B1    85 D2                     TEST        DX,DX 
07B3    75 4E                     JNE         L$61 
07B5    36 A1 0E 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
07B9    89 C1                     MOV         CX,AX 
07BB    3D 00 04                  CMP         AX,0x0400 
07BE    73 05                     JAE         L$57 
07C0    B9 00 04                  MOV         CX,0x0400 
07C3    EB 08                     JMP         L$58 
07C5                          L$57:
07C5    3D 00 40                  CMP         AX,0x4000 
07C8    76 03                     JBE         L$58 
07CA    B9 00 40                  MOV         CX,0x4000 
07CD                          L$58:
07CD    89 C8                     MOV         AX,CX 
07CF    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
07D4    89 C3                     MOV         BX,AX 
07D6    89 D0                     MOV         AX,DX 
07D8    85 D2                     TEST        DX,DX 
07DA    75 0A                     JNE         L$59 
07DC    85 DB                     TEST        BX,BX 
07DE    75 06                     JNE         L$59 
07E0    31 D2                     XOR         DX,DX 
07E2    31 C0                     XOR         AX,AX 
07E4    EB 38                     JMP         L$64 
07E6                          L$59:
07E6    89 DA                     MOV         DX,BX 
07E8    8E D8                     MOV         DS,AX 
07EA    C7 07 00 00               MOV         word ptr [BX],0x0000 
07EE    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
07F3    89 C8                     MOV         AX,CX 
07F5    81 F9 00 04               CMP         CX,0x0400 
07F9    73 0B                     JAE         L$62 
07FB    B8 00 04                  MOV         AX,0x0400 
07FE    EB 0F                     JMP         L$63 
0800                          L$60:
0800    E9 DF 00                  JMP         L$67 
0803                          L$61:
0803    E9 BD 00                  JMP         L$66 
0806                          L$62:
0806    81 F9 00 40               CMP         CX,0x4000 
080A    76 03                     JBE         L$63 
080C    B8 00 40                  MOV         AX,0x4000 
080F                          L$63:
080F    2D 08 00                  SUB         AX,0x0008 
0812    89 D3                     MOV         BX,DX 
0814    89 47 04                  MOV         word ptr 0x4[BX],AX 
0817    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
081C    8C D8                     MOV         AX,DS 
081E                          L$64:
081E    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
0823    89 17                     MOV         word ptr [BX],DX 
0825    89 47 02                  MOV         word ptr 0x2[BX],AX 
0828    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
082D    8B 17                     MOV         DX,word ptr [BX] 
082F    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0832    85 C0                     TEST        AX,AX 
0834    75 3A                     JNE         L$65 
0836    85 D2                     TEST        DX,DX 
0838    75 36                     JNE         L$65 
083A    36 C6 06 1C 00 02         MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,0x02 
0840    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
0845    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
084A    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
084F    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
0854    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
0859    31 C0                     XOR         AX,AX 
085B    50                        PUSH        AX 
085C    56                        PUSH        SI 
085D    B8 00 00                  MOV         AX,MemBlock_DATA2 
0860    50                        PUSH        AX 
0861    B8 0B 03                  MOV         AX,offset L$97 
0864    50                        PUSH        AX 
0865    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
086A    83 C4 12                  ADD         SP,0x0012 
086D    E9 0F FE                  JMP         L$45 
0870                          L$65:
0870    36 83 06 10 00 01         ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,0x0001 
0876    36 83 16 12 00 00         ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,0x0000 
087C    C5 07                     LDS         AX,dword ptr [BX] 
087E    89 C3                     MOV         BX,AX 
0880    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0883    83 C2 08                  ADD         DX,0x0008 
0886    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0889    15 00 00                  ADC         AX,0x0000 
088C    36 01 16 14 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,DX 
0891    36 11 06 16 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,AX 
0896    36 FF 36 0E 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe 
089B    31 C0                     XOR         AX,AX 
089D    50                        PUSH        AX 
089E    56                        PUSH        SI 
089F    36 FF 36 1A 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
08A4    36 FF 36 18 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
08A9    36 FF 36 12 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12 
08AE    36 FF 36 10 00            PUSH        word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10 
08B3    B8 00 00                  MOV         AX,MemBlock_DATA2 
08B6    50                        PUSH        AX 
08B7    B8 49 03                  MOV         AX,offset L$98 
08BA    50                        PUSH        AX 
08BB    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
08C0    83 C4 12                  ADD         SP,0x0012 
08C3                          L$66:
08C3    36 C5 1E 08 00            LDS         BX,dword ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8 
08C8    8B 07                     MOV         AX,word ptr [BX] 
08CA    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
08CD    36 A3 08 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,AX 
08D1    36 89 0E 0A 00            MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,CX 
08D6    36 C7 06 0C 00 00 00      MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,0x0000 
08DD    05 08 00                  ADD         AX,0x0008 
08E0    89 CA                     MOV         DX,CX 
08E2                          L$67:
08E2    31 DB                     XOR         BX,BX 
08E4    36 01 36 18 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18,SI 
08E9    36 11 1E 1A 00            ADC         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a,BX 
08EE    36 01 36 0C 00            ADD         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,SI 
08F3    B1 04                     MOV         CL,0x04 
08F5    89 C3                     MOV         BX,AX 
08F7    D3 EB                     SHR         BX,CL 
08F9    01 DA                     ADD         DX,BX 
08FB    89 C1                     MOV         CX,AX 
08FD    30 E5                     XOR         CH,AH 
08FF    80 E1 0F                  AND         CL,0x0f 
0902    89 D0                     MOV         AX,DX 
0904                          L$68:
0904    89 4E EB                  MOV         word ptr -0x15[BP],CX 
0907    89 46 ED                  MOV         word ptr -0x13[BP],AX 
090A    85 C0                     TEST        AX,AX 
090C    75 04                     JNE         L$69 
090E    85 C9                     TEST        CX,CX 
0910    74 53                     JE          L$70 
0912                          L$69:
0912    C6 46 EA 01               MOV         byte ptr -0x16[BP],0x01 
0916    31 D2                     XOR         DX,DX 
0918    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
091B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
091E    01 45 14                  ADD         word ptr 0x14[DI],AX 
0921    11 55 16                  ADC         word ptr 0x16[DI],DX 
0924    9A 00 00 00 00            CALL        long far MemoryManager::GetConventionalMemoryAvailableKB() 
0929    52                        PUSH        DX 
092A    50                        PUSH        AX 
092B    36 8B 16 14 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14 
0930    36 A1 16 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16 
0934    50                        PUSH        AX 
0935    52                        PUSH        DX 
0936    36 8B 16 18 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
093B    36 A1 1A 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
093F    50                        PUSH        AX 
0940    52                        PUSH        DX 
0941    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0944    FF 75 16                  PUSH        word ptr 0x16[DI] 
0947    FF 75 14                  PUSH        word ptr 0x14[DI] 
094A    FF 76 ED                  PUSH        word ptr -0x13[BP] 
094D    FF 76 EB                  PUSH        word ptr -0x15[BP] 
0950    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0953    B8 00 00                  MOV         AX,MemBlock_DATA2 
0956    50                        PUSH        AX 
0957    B8 85 03                  MOV         AX,offset L$99 
095A    50                        PUSH        AX 
095B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0960    83 C4 1A                  ADD         SP,0x001a 
0963    EB 39                     JMP         L$72 
0965                          L$70:
0965    9A 00 00 00 00            CALL        long far MemoryManager::GetConventionalMemoryAvailableKB() 
096A    52                        PUSH        DX 
096B    50                        PUSH        AX 
096C    36 8B 16 14 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14 
0971    36 A1 16 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16 
0975    50                        PUSH        AX 
0976    52                        PUSH        DX 
0977    36 8B 16 18 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
097C    36 A1 1A 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
0980    50                        PUSH        AX 
0981    52                        PUSH        DX 
0982    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0985    FF 75 16                  PUSH        word ptr 0x16[DI] 
0988    FF 75 14                  PUSH        word ptr 0x14[DI] 
098B    FF 76 F2                  PUSH        word ptr -0xe[BP] 
098E    B8 00 00                  MOV         AX,MemBlock_DATA2 
0991    50                        PUSH        AX 
0992    B8 D0 03                  MOV         AX,offset L$100 
0995                          L$71:
0995    50                        PUSH        AX 
0996    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
099B    83 C4 16                  ADD         SP,0x0016 
099E                          L$72:
099E    16                        PUSH        SS 
099F    07                        POP         ES 
09A0    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
09A3    16                        PUSH        SS 
09A4    1F                        POP         DS 
09A5    8D 76 EA                  LEA         SI,-0x16[BP] 
09A8    A5                        MOVSW       
09A9    A5                        MOVSW       
09AA    A5                        MOVSW       
09AB    A4                        MOVSB       
09AC    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
09AF    89 EC                     MOV         SP,BP 
09B1    5D                        POP         BP 
09B2    5F                        POP         DI 
09B3    59                        POP         CX 
09B4    CB                        RETF        

Routine Size: 1466 bytes,    Routine Base: MemBlock_TEXT + 03FB

09B5                          void far * far MemBlockAllocator::AccessSwap( MemBlockHandle far & ):
09B5    56                        PUSH        SI 
09B6    57                        PUSH        DI 
09B7    55                        PUSH        BP 
09B8    89 E5                     MOV         BP,SP 
09BA    83 EC 06                  SUB         SP,0x0006 
09BD    89 C6                     MOV         SI,AX 
09BF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
09C2    89 DF                     MOV         DI,BX 
09C4    89 4E FC                  MOV         word ptr -0x4[BP],CX 
09C7    8E DA                     MOV         DS,DX 
09C9    8B 14                     MOV         DX,word ptr [SI] 
09CB    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
09CE    85 C0                     TEST        AX,AX 
09D0    75 04                     JNE         L$73 
09D2    85 D2                     TEST        DX,DX 
09D4    74 70                     JE          L$75 
09D6                          L$73:
09D6    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
09D9    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
09DC    8E D9                     MOV         DS,CX 
09DE    3B 55 03                  CMP         DX,word ptr 0x3[DI] 
09E1    75 05                     JNE         L$74 
09E3    3B 45 01                  CMP         AX,word ptr 0x1[DI] 
09E6    74 5E                     JE          L$75 
09E8                          L$74:
09E8    31 C0                     XOR         AX,AX 
09EA    50                        PUSH        AX 
09EB    8B 5D 01                  MOV         BX,word ptr 0x1[DI] 
09EE    8B 4D 03                  MOV         CX,word ptr 0x3[DI] 
09F1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09F4    8B 04                     MOV         AX,word ptr [SI] 
09F6    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
09F9    9A 00 00 00 00            CALL        fseek_ 
09FE    C7 46 FA 00 00            MOV         word ptr -0x6[BP],0x0000 
0A03    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A06    FF 74 02                  PUSH        word ptr 0x2[SI] 
0A09    FF 34                     PUSH        word ptr [SI] 
0A0B    B9 01 00                  MOV         CX,0x0001 
0A0E    BB 02 00                  MOV         BX,0x0002 
0A11    8C D2                     MOV         DX,SS 
0A13    8D 46 FA                  LEA         AX,-0x6[BP] 
0A16    9A 00 00 00 00            CALL        fread_ 
0A1B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A1E    FF 74 02                  PUSH        word ptr 0x2[SI] 
0A21    FF 34                     PUSH        word ptr [SI] 
0A23    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0A26    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
0A29    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0A2C    BB 01 00                  MOV         BX,0x0001 
0A2F    9A 00 00 00 00            CALL        fread_ 
0A34    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A37    8B 45 01                  MOV         AX,word ptr 0x1[DI] 
0A3A    8B 55 03                  MOV         DX,word ptr 0x3[DI] 
0A3D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A40    89 44 0C                  MOV         word ptr 0xc[SI],AX 
0A43    89 54 0E                  MOV         word ptr 0xe[SI],DX 
0A46                          L$75:
0A46    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A49    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0A4C    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
0A4F                          L$76:
0A4F    89 EC                     MOV         SP,BP 
0A51    5D                        POP         BP 
0A52    5F                        POP         DI 
0A53    5E                        POP         SI 
0A54    CB                        RETF        

Routine Size: 160 bytes,    Routine Base: MemBlock_TEXT + 09B5

0A55                          void far MemBlockAllocator::CommitSwap( MemBlockHandle far & ):
0A55    56                        PUSH        SI 
0A56    57                        PUSH        DI 
0A57    55                        PUSH        BP 
0A58    89 E5                     MOV         BP,SP 
0A5A    83 EC 06                  SUB         SP,0x0006 
0A5D    89 C6                     MOV         SI,AX 
0A5F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0A62    89 DF                     MOV         DI,BX 
0A64    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0A67    8E DA                     MOV         DS,DX 
0A69    8B 14                     MOV         DX,word ptr [SI] 
0A6B    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0A6E    85 C0                     TEST        AX,AX 
0A70    75 04                     JNE         L$77 
0A72    85 D2                     TEST        DX,DX 
0A74    74 D9                     JE          L$76 
0A76                          L$77:
0A76    31 C0                     XOR         AX,AX 
0A78    50                        PUSH        AX 
0A79    8E D9                     MOV         DS,CX 
0A7B    8B 5D 01                  MOV         BX,word ptr 0x1[DI] 
0A7E    8B 4D 03                  MOV         CX,word ptr 0x3[DI] 
0A81    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A84    8B 04                     MOV         AX,word ptr [SI] 
0A86    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0A89    9A 00 00 00 00            CALL        fseek_ 
0A8E    C7 46 FA 00 00            MOV         word ptr -0x6[BP],0x0000 
0A93    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A96    FF 74 02                  PUSH        word ptr 0x2[SI] 
0A99    FF 34                     PUSH        word ptr [SI] 
0A9B    B9 01 00                  MOV         CX,0x0001 
0A9E    BB 02 00                  MOV         BX,0x0002 
0AA1    8C D2                     MOV         DX,SS 
0AA3    8D 46 FA                  LEA         AX,-0x6[BP] 
0AA6    9A 00 00 00 00            CALL        fread_ 
0AAB    31 C0                     XOR         AX,AX 
0AAD    50                        PUSH        AX 
0AAE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0AB1    8B 5D 01                  MOV         BX,word ptr 0x1[DI] 
0AB4    83 C3 02                  ADD         BX,0x0002 
0AB7    8B 4D 03                  MOV         CX,word ptr 0x3[DI] 
0ABA    11 C1                     ADC         CX,AX 
0ABC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0ABF    8B 04                     MOV         AX,word ptr [SI] 
0AC1    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0AC4    9A 00 00 00 00            CALL        fseek_ 
0AC9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0ACC    FF 74 02                  PUSH        word ptr 0x2[SI] 
0ACF    FF 34                     PUSH        word ptr [SI] 
0AD1    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0AD4    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
0AD7    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0ADA    BB 01 00                  MOV         BX,0x0001 
0ADD    9A 00 00 00 00            CALL        fwrite_ 
0AE2    E9 6A FF                  JMP         L$76 

Routine Size: 144 bytes,    Routine Base: MemBlock_TEXT + 0A55

0AE5                          void far MemBlockAllocator::Reset():
0AE5    53                        PUSH        BX 
0AE6    51                        PUSH        CX 
0AE7    89 C3                     MOV         BX,AX 
0AE9    89 D1                     MOV         CX,DX 
0AEB    36 8B 16 14 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14 
0AF0    36 A1 16 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16 
0AF4    50                        PUSH        AX 
0AF5    52                        PUSH        DX 
0AF6    36 8B 16 18 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
0AFB    36 A1 1A 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
0AFF    50                        PUSH        AX 
0B00    52                        PUSH        DX 
0B01    8E D9                     MOV         DS,CX 
0B03    FF 77 06                  PUSH        word ptr 0x6[BX] 
0B06    FF 77 04                  PUSH        word ptr 0x4[BX] 
0B09    FF 77 16                  PUSH        word ptr 0x16[BX] 
0B0C    FF 77 14                  PUSH        word ptr 0x14[BX] 
0B0F    B8 00 00                  MOV         AX,MemBlock_DATA2 
0B12    50                        PUSH        AX 
0B13    B8 14 04                  MOV         AX,offset L$101 
0B16    50                        PUSH        AX 
0B17    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0B1C    83 C4 14                  ADD         SP,0x0014 
0B1F    8E D9                     MOV         DS,CX 
0B21    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0B26    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0B2B    C7 47 0C FF FF            MOV         word ptr 0xc[BX],0xffff 
0B30    C7 47 0E FF FF            MOV         word ptr 0xe[BX],0xffff 
0B35    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
0B3A    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
0B3F    B8 00 00                  MOV         AX,offset EMSManager far ems 
0B42    8C D2                     MOV         DX,SS 
0B44    9A 00 00 00 00            CALL        void far EMSManager::Reset() 
0B49    B8 00 00                  MOV         AX,offset XMSManager far xms 
0B4C    8C D2                     MOV         DX,SS 
0B4E    9A 00 00 00 00            CALL        void far XMSManager::Reset() 
0B53    59                        POP         CX 
0B54    5B                        POP         BX 
0B55    CB                        RETF        

Routine Size: 113 bytes,    Routine Base: MemBlock_TEXT + 0AE5

No disassembly errors

List of external references

SYMBOL
-------
AppConfig far App::config
			0227 0234 023F 0258 02F5 030B 
EMSManager far ems	0004 000A 000E 0012 0016 001A 001E 00EC 02FE 0347 0413 0419 0440 0452 0462 0B40 
fclose_			036A 
fopen_			026C 
fread_			0A17 0A30 0AA7 
fseek_			0594 09FA 0A8A 0AC5 
fwrite_			05AC 05D3 0ADE 
LinearAllocator far MemoryManager::pageAllocator
			050E 0513 051B 0523 0629 0649 064F 0688 068D 0699 0700 0705 070A 070F 071E 0724 0737 073B 0740 0759 075F 0764 0769 076E 078A 0794 0799 07B7 0821 082B 083D 0843 0848 084D 0852 0857 0873 0879 088F 0894 0899 08A2 08A7 08AC 08B1 08C6 08CF 08D4 08D9 08E7 08EC 08F1 092E 0932 0939 093D 096F 0973 097A 097E 0AEE 0AF2 0AF9 0AFD 
long far MemoryManager::GetConventionalMemoryAvailableKB()
			04FC 0925 0966 
malloc_			02A7 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			00DC 018C 
MemBlockHandle far EMSManager::Allocate( int unsigned )
			0421 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			03A3 
MemBlockHandle far XMSManager::Allocate( int unsigned )
			049B 
strcpy_			03D8 
strlen_			0393 
void far * far EMSManager::MapBlock( MemBlockHandle far & )
			00F1 
void far * far MemBlockAllocator::AccessSwap( MemBlockHandle far & )
			00E2 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			009D 03CF 
void far * far operator new []( int unsigned )
			06B2 07D0 
void far * far XMSManager::MapBlock( MemBlockHandle far & )
			0101 
void far EMSManager::Init()
			0303 
void far EMSManager::Reset()
			0B45 
void far EMSManager::Shutdown()
			034C 
void far LogInvalidMemBlockHandle( char const far *, MemBlockHandle far * )
			0115 01B1 
void far MemBlockAllocator::CommitSwap( MemBlockHandle far & )
			0192 
void far MemBlockHandle::Commit()
			03E3 
void far MemoryDebugLog( char const far *, ... )
			008A 0131 024F 02EA 033F 04F1 061A 0678 074D 077D 0866 08BC 095C 0997 0B18 
void far Platform::FatalError( char const far *, ... )
			0149 01C3 028D 
void far XMSManager::Commit( MemBlockHandle far & )
			01A0 
void far XMSManager::Init()
			031C 
void far XMSManager::Reset()
			0B4F 
void far XMSManager::Shutdown()
			0356 
XMSManager far xms	0022 0026 002A 002E 0032 0036 003A 003E 00FC 019B 0317 0351 048A 0493 04BB 04BF 04C6 04CA 0B4A 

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
0000                          L$78:
0000    4D 45 4D 42 4C 4F 43 4B 20 69 6E 76 61 6C 69 64 MEMBLOCK invalid
0010    2D 68 61 6E 64 6C 65 20 6F 70 3D 25 73 20 73 65 -handle op=%s se
0020    6C 66 3D 25 70 20 72 61 77 3D 25 30 32 78 20 25 lf=%p raw=%02x %
0030    30 32 78 20 25 30 32 78 20 25 30 32 78 20 25 30 02x %02x %02x %0
0040    32 78 20 74 79 70 65 3D 25 75 20 63 6F 6E 76 3D 2x type=%u conv=
0050    25 70 20 73 77 61 70 3D 25 6C 64 20 65 6D 73 50 %p swap=%ld emsP
0060    61 67 65 3D 25 75 20 65 6D 73 4F 66 66 3D 25 75 age=%u emsOff=%u
0070    20 78 6D 73 50 74 72 3D 25 6C 75 20 78 6D 73 4C  xmsPtr=%lu xmsL
0080    65 6E 3D 25 75 00                               en=%u.
0086                          L$79:
0086    67 65 74 00                                     get.
008A                          L$80:
008A    4D 45 4D 42 4C 4F 43 4B 20 69 6E 76 61 6C 69 64 MEMBLOCK invalid
009A    2D 75 73 65 20 66 69 6C 65 3D 25 73 20 6C 69 6E -use file=%s lin
00AA    65 3D 25 75 00                                  e=%u.
00AF                          L$81:
00AF    49 6E 76 61 6C 69 64 20 70 6F 69 6E 74 65 72 20 Invalid pointer 
00BF    74 79 70 65 3A 20 25 75 0A 00                   type: %u..
00C9                          L$82:
00C9    63 6F 6D 6D 69 74 00                            commit.
00D0                          L$83:
00D0    49 6E 76 61 6C 69 64 20 70 6F 69 6E 74 65 72 20 Invalid pointer 
00E0    74 79 70 65 3A 20 25 75 0A 00                   type: %u..
00EA                          L$84:
00EA    4D 45 4D 42 4C 4F 43 4B 20 69 6E 69 74 20 75 73 MEMBLOCK init us
00FA    65 53 77 61 70 3D 25 64 20 75 73 65 45 4D 53 3D eSwap=%d useEMS=
010A    25 64 20 75 73 65 58 4D 53 3D 25 64 00          %d useXMS=%d.
0117                          L$85:
0117    77 62 2B 00                                     wb+.
011B                          L$86:
011B    4D 69 63 72 6F 77 65 62 2E 73 77 70 00          Microweb.swp.
0128                          L$87:
0128    43 6F 75 6C 64 20 6E 6F 74 20 6F 70 65 6E 20 4D Could not open M
0138    69 63 72 6F 77 65 62 2E 73 77 70 20 73 77 61 70 icroweb.swp swap
0148    20 66 69 6C 65 21 00                             file!.
014F                          L$88:
014F    53 57 41 50 20 69 6E 69 74 20 62 75 66 66 65 72 SWAP init buffer
015F    3D 25 70 20 6D 61 78 41 6C 6C 6F 63 3D 25 75 20 =%p maxAlloc=%u 
016F    6D 61 78 53 69 7A 65 3D 25 6C 64 00             maxSize=%ld.
017B                          L$89:
017B    4D 45 4D 42 4C 4F 43 4B 20 73 68 75 74 64 6F 77 MEMBLOCK shutdow
018B    6E 20 74 6F 74 61 6C 3D 25 6C 64 20 73 77 61 70 n total=%ld swap
019B    3D 25 6C 64 00                                  =%ld.
01A0                          L$90:
01A0    2E 2E 5C 2E 2E 5C 73 72 63 5C 4D 65 6D 6F 72 79 ..\..\src\Memory
01B0    5C 4D 65 6D 42 6C 6F 63 6B 2E 63 70 70 00       \MemBlock.cpp.
01BE                          L$91:
01BE    4D 45 4D 42 4C 4F 43 4B 20 61 6C 6C 6F 63 20 45 MEMBLOCK alloc E
01CE    4D 53 20 73 69 7A 65 3D 25 75 20 70 61 67 65 3D MS size=%u page=
01DE    25 75 20 6F 66 66 3D 25 75 20 74 6F 74 61 6C 3D %u off=%u total=
01EE    25 6C 64 20 65 6D 73 55 73 65 64 3D 25 6C 64 2F %ld emsUsed=%ld/
01FE    25 6C 64 00                                     %ld.
0202                          L$92:
0202    4D 45 4D 42 4C 4F 43 4B 20 61 6C 6C 6F 63 20 58 MEMBLOCK alloc X
0212    4D 53 20 73 69 7A 65 3D 25 75 20 70 74 72 3D 25 MS size=%u ptr=%
0222    6C 75 20 6C 65 6E 3D 25 75 20 74 6F 74 61 6C 3D lu len=%u total=
0232    25 6C 64 20 78 6D 73 55 73 65 64 3D 25 6C 64 2F %ld xmsUsed=%ld/
0242    25 6C 64 00                                     %ld.
0246                          L$93:
0246    4D 45 4D 42 4C 4F 43 4B 20 61 6C 6C 6F 63 20 53 MEMBLOCK alloc S
0256    57 41 50 20 73 69 7A 65 3D 25 75 20 73 74 6F 72 WAP size=%u stor
0266    65 64 3D 25 75 20 70 6F 73 3D 25 6C 64 20 74 6F ed=%u pos=%ld to
0276    74 61 6C 3D 25 6C 64 20 73 77 61 70 3D 25 6C 64 tal=%ld swap=%ld
0286    00                                              .
0287                          L$94:
0287    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 74 6F LINALLOC fail-to
0297    6F 2D 6C 61 72 67 65 20 73 69 7A 65 3D 25 6C 75 o-large size=%lu
02A7    20 63 68 75 6E 6B 44 61 74 61 3D 25 75 00        chunkData=%u.
02B5                          L$95:
02B5    4C 49 4E 41 4C 4C 4F 43 20 69 6E 69 74 20 66 69 LINALLOC init fi
02C5    72 73 74 3D 25 70 20 63 68 75 6E 6B 3D 25 75 00 rst=%p chunk=%u.
02D5                          L$96:
02D5    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 6E 6F LINALLOC fail-no
02E5    2D 63 75 72 72 65 6E 74 20 73 69 7A 65 3D 25 6C -current size=%l
02F5    75 20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 u chunks=%ld use
0305    64 3D 25 6C 64 00                               d=%ld.
030B                          L$97:
030B    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 6E 65 LINALLOC fail-ne
031B    77 2D 63 68 75 6E 6B 20 73 69 7A 65 3D 25 6C 75 w-chunk size=%lu
032B    20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 64  chunks=%ld used
033B    3D 25 6C 64 20 63 68 75 6E 6B 3D 25 75 00       =%ld chunk=%u.
0349                          L$98:
0349    4C 49 4E 41 4C 4C 4F 43 20 6E 65 77 2D 63 68 75 LINALLOC new-chu
0359    6E 6B 20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 nk chunks=%ld us
0369    65 64 3D 25 6C 64 20 72 65 71 75 65 73 74 3D 25 ed=%ld request=%
0379    6C 75 20 63 68 75 6E 6B 3D 25 75 00             lu chunk=%u.
0385                          L$99:
0385    4D 45 4D 42 4C 4F 43 4B 20 61 6C 6C 6F 63 20 43 MEMBLOCK alloc C
0395    4F 4E 56 20 73 69 7A 65 3D 25 75 20 70 74 72 3D ONV size=%u ptr=
03A5    25 70 20 74 6F 74 61 6C 3D 25 6C 64 20 70 61 67 %p total=%ld pag
03B5    65 55 73 65 64 3D 25 6C 64 2F 25 6C 64 20 64 6F eUsed=%ld/%ld do
03C5    73 46 72 65 65 3D 25 6C 64 4B 00                sFree=%ldK.
03D0                          L$100:
03D0    4D 45 4D 42 4C 4F 43 4B 20 61 6C 6C 6F 63 20 46 MEMBLOCK alloc F
03E0    41 49 4C 20 73 69 7A 65 3D 25 75 20 74 6F 74 61 AIL size=%u tota
03F0    6C 3D 25 6C 64 20 70 61 67 65 55 73 65 64 3D 25 l=%ld pageUsed=%
0400    6C 64 2F 25 6C 64 20 64 6F 73 46 72 65 65 3D 25 ld/%ld dosFree=%
0410    6C 64 4B 00                                     ldK.
0414                          L$101:
0414    4D 45 4D 42 4C 4F 43 4B 20 72 65 73 65 74 20 74 MEMBLOCK reset t
0424    6F 74 61 6C 3D 25 6C 64 20 73 77 61 70 3D 25 6C otal=%ld swap=%l
0434    64 20 70 61 67 65 55 73 65 64 3D 25 6C 64 2F 25 d pageUsed=%ld/%
0444    6C 64 00                                        ld.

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
0012    75 04                     JNE         L$102 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$103 
0018                          L$102:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$104 
0026                          L$103:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$104:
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
0012    75 04                     JNE         L$105 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$106 
0018                          L$105:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$107 
0026                          L$106:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$107:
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
			MemBlock_TEXT		000001D9
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			MemBlock_TEXT		000003FB
MemBlockHandle far MemBlockAllocator::AllocString( char const far * )
			MemBlock_TEXT		0000037C
void far * far MemBlockAllocator::AccessSwap( MemBlockHandle far & )
			MemBlock_TEXT		000009B5
void far * far MemBlockHandle::GetPtr()
			MemBlock_TEXT		00000094
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			MemBlock_TEXT		000000A2
void far MemBlockAllocator::CommitSwap( MemBlockHandle far & )
			MemBlock_TEXT		00000A55
void far MemBlockAllocator::Init()
			MemBlock_TEXT		0000021B
void far MemBlockAllocator::Reset()
			MemBlock_TEXT		00000AE5
void far MemBlockAllocator::Shutdown()
			MemBlock_TEXT		00000322
void far MemBlockHandle::Commit()
			MemBlock_TEXT		0000016B
XMSManager far xms	_BSS			00000016
