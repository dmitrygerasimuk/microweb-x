Module: F:\DOS\MICROWEB\dev\src\Memory\Memory.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS,XIB,XI,XIE

File contains no line numbers.
Segment: Memory_TEXT BYTE USE16 00000187 bytes
0000                          void far .fn_init():
0000    52                        PUSH        DX 
0001    31 C0                     XOR         AX,AX 
0003    36 A3 04 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x4,AX 
0007    36 A3 06 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x6,AX 
000B    36 A3 08 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,AX 
000F    36 A3 0A 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xa,AX 
0013    36 A3 0C 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,AX 
0017    B8 00 40                  MOV         AX,0x4000 
001A    36 A3 0E 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xe,AX 
001E    30 E4                     XOR         AH,AH 
0020    36 A3 10 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x10,AX 
0024    36 A3 12 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x12,AX 
0028    36 A3 14 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14,AX 
002C    36 A3 16 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16,AX 
0030    36 A3 18 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18,AX 
0034    36 A3 1A 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a,AX 
0038    36 A2 1C 00               MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,AL 
003C    36 C7 06 00 00 04 00      MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator,offset void (far * const far __vftbl[])()+0x4 
0043    36 C7 06 02 00 00 00      MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2,seg void (far * const far __vftbl[])() 
004A    B8 00 00                  MOV         AX,offset L$4 
004D    BA 00 00                  MOV         DX,Memory_DATA2 
0050    9A 00 00 00 00            CALL        __wcpp_4_lcl_register__ 
0055    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
0058    8C D2                     MOV         DX,SS 
005A    9A 00 00 00 00            CALL        far MallocWrapper::MallocWrapper() 
005F    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0062    8C D2                     MOV         DX,SS 
0064    9A 00 00 00 00            CALL        far MemBlockAllocator::MemBlockAllocator() 
0069    5A                        POP         DX 
006A    CB                        RETF        

Routine Size: 107 bytes,    Routine Base: Memory_TEXT + 0000

006B                          void far MemoryManager::GenerateMemoryReport( char far * ):
006B    53                        PUSH        BX 
006C    51                        PUSH        CX 
006D    56                        PUSH        SI 
006E    57                        PUSH        DI 
006F    55                        PUSH        BP 
0070    89 E5                     MOV         BP,SP 
0072    83 EC 06                  SUB         SP,0x0006 
0075    50                        PUSH        AX 
0076    52                        PUSH        DX 
0077    36 A1 02 00               MOV         AX,word ptr SS:EMSManager far ems+0x2 
007B    99                        CWD         
007C    89 C3                     MOV         BX,AX 
007E    B9 0E 00                  MOV         CX,0x000e 
0081                          L$1:
0081    D1 E3                     SHL         BX,0x01 
0083    D1 D2                     RCL         DX,0x01 
0085    E2 FA                     LOOP        L$1 
0087    89 D8                     MOV         AX,BX 
0089    BB 00 04                  MOV         BX,0x0400 
008C    31 C9                     XOR         CX,CX 
008E    9A 00 00 00 00            CALL        __I4D 
0093    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0096    36 A1 08 00               MOV         AX,word ptr SS:EMSManager far ems+0x8 
009A    31 D2                     XOR         DX,DX 
009C    B9 0E 00                  MOV         CX,0x000e 
009F                          L$2:
009F    D1 E0                     SHL         AX,0x01 
00A1    D1 D2                     RCL         DX,0x01 
00A3    E2 FA                     LOOP        L$2 
00A5    36 8B 36 0A 00            MOV         SI,word ptr SS:EMSManager far ems+0xa 
00AA    31 DB                     XOR         BX,BX 
00AC    01 F0                     ADD         AX,SI 
00AE    11 DA                     ADC         DX,BX 
00B0    BB 00 04                  MOV         BX,0x0400 
00B3    31 C9                     XOR         CX,CX 
00B5    9A 00 00 00 00            CALL        __I4D 
00BA    89 46 FC                  MOV         word ptr -0x4[BP],AX 
00BD    36 A1 02 00               MOV         AX,word ptr SS:XMSManager far xms+0x2 
00C1    36 8B 16 04 00            MOV         DX,word ptr SS:XMSManager far xms+0x4 
00C6    BB 00 04                  MOV         BX,0x0400 
00C9    31 C9                     XOR         CX,CX 
00CB    9A 00 00 00 00            CALL        __I4D 
00D0    89 C6                     MOV         SI,AX 
00D2    36 A1 06 00               MOV         AX,word ptr SS:XMSManager far xms+0x6 
00D6    36 8B 16 08 00            MOV         DX,word ptr SS:XMSManager far xms+0x8 
00DB    BB 00 04                  MOV         BX,0x0400 
00DE    31 C9                     XOR         CX,CX 
00E0    9A 00 00 00 00            CALL        __I4D 
00E5    89 C7                     MOV         DI,AX 
00E7    0E                        PUSH        CS 
00E8    E8 00 00                  CALL        long far MemoryManager::GetConventionalMemoryAvailableKB() 
00EB    89 46 FE                  MOV         word ptr -0x2[BP],AX 
00EE    36 A1 04 00               MOV         AX,word ptr SS:MemBlockAllocator far MemoryManager::pageBlockAllocator+0x4 
00F2    36 8B 16 06 00            MOV         DX,word ptr SS:MemBlockAllocator far MemoryManager::pageBlockAllocator+0x6 
00F7    BB 00 04                  MOV         BX,0x0400 
00FA    31 C9                     XOR         CX,CX 
00FC    9A 00 00 00 00            CALL        __I4D 
0101    89 C2                     MOV         DX,AX 
0103    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0107    98                        CBW         
0108    50                        PUSH        AX 
0109    52                        PUSH        DX 
010A    36 A1 14 00               MOV         AX,word ptr SS:MemBlockAllocator far MemoryManager::pageBlockAllocator+0x14 
010E    36 8B 16 16 00            MOV         DX,word ptr SS:MemBlockAllocator far MemoryManager::pageBlockAllocator+0x16 
0113    BB 00 04                  MOV         BX,0x0400 
0116    31 C9                     XOR         CX,CX 
0118    9A 00 00 00 00            CALL        __I4D 
011D    50                        PUSH        AX 
011E    56                        PUSH        SI 
011F    57                        PUSH        DI 
0120    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0123    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0126    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0129    36 A1 14 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14 
012D    36 8B 16 16 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16 
0132    BB 00 04                  MOV         BX,0x0400 
0135    31 C9                     XOR         CX,CX 
0137    9A 00 00 00 00            CALL        __I4D 
013C    50                        PUSH        AX 
013D    36 A1 18 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
0141    36 8B 16 1A 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
0146    BB 00 04                  MOV         BX,0x0400 
0149    31 C9                     XOR         CX,CX 
014B    9A 00 00 00 00            CALL        __I4D 
0150    50                        PUSH        AX 
0151    B8 00 00                  MOV         AX,Memory_DATA3 
0154    50                        PUSH        AX 
0155    B8 24 01                  MOV         AX,offset L$6 
0158    50                        PUSH        AX 
0159    B8 64 00                  MOV         AX,0x0064 
015C    50                        PUSH        AX 
015D    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0160    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0163    9A 00 00 00 00            CALL        snprintf_ 
0168    83 C4 1E                  ADD         SP,0x001e 
016B    89 EC                     MOV         SP,BP 
016D    5D                        POP         BP 
016E    5F                        POP         DI 
016F    5E                        POP         SI 
0170    59                        POP         CX 
0171    5B                        POP         BX 
0172    CB                        RETF        

Routine Size: 264 bytes,    Routine Base: Memory_TEXT + 006B

0173                          long far MemoryManager::GetConventionalMemoryAvailableKB():
0173    53                        PUSH        BX 
0174    51                        PUSH        CX 
0175    B4 48                     MOV         AH,0x48 
0177    BB FF FF                  MOV         BX,0xffff 
017A    CD 21                     INT         0x21 
017C    8B C3                     MOV         AX,BX 
017E    B1 06                     MOV         CL,0x06 
0180    D3 E8                     SHR         AX,CL 
0182    31 D2                     XOR         DX,DX 
0184    59                        POP         CX 
0185    5B                        POP         BX 
0186    CB                        RETF        

Routine Size: 20 bytes,    Routine Base: Memory_TEXT + 0173

No disassembly errors

List of external references

SYMBOL
-------
__I4D			008F 00B6 00CC 00E1 00FD 0119 0138 014C 
__wcpp_4_lcl_register__	0051 
EMSManager far ems	0079 0098 00A8 
far MallocWrapper::MallocWrapper()
			005B 
far MemBlockAllocator::MemBlockAllocator()
			0065 
LinearAllocator far MemoryManager::pageAllocator
			0005 0009 000D 0011 0015 001C 0022 0026 002A 002E 0032 0036 003A 003F 0046 0105 012B 0130 013F 0144 
long far MemoryManager::GetConventionalMemoryAvailableKB()
			00E9 
MallocWrapper far MemoryManager::interfaceAllocator
			0056 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0060 00F0 00F5 010C 0111 
snprintf_		0164 
void (far * const far __vftbl[])()
			0041 0048 
XMSManager far xms	00BF 00C4 00D4 00D9 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS WORD USE16 0000003A bytes
0000                          LinearAllocator far MemoryManager::pageAllocator:
001E                          MallocWrapper far MemoryManager::interfaceAllocator:
0022                          MemBlockAllocator far MemoryManager::pageBlockAllocator:

BSS Size: 58 bytes

Segment: XIB WORD USE16 00000000 bytes

Segment: XI WORD USE16 00000006 bytes
0000                          void (far * far .mod_init)():
0000    01 40                                           .@
0002    00 00 00 00                                     DD	void far .fn_init()

Segment: XIE WORD USE16 00000000 bytes

Segment: Memory_DATA1 PARA USE16 0000000A bytes
0000                          L$3:
0000    04 00                                           ..
0002    00 00 00 00                                     DD	far LinearAllocator::~LinearAllocator()
0006    00 00 00 00                                     DD	LinearAllocator far MemoryManager::pageAllocator

Segment: Memory_DATA2 BYTE USE16 0000000E bytes
0000                          L$4:
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$3
0008    01 00                                           ..
000A    00 00 00 00                                     DD	LinearAllocator far MemoryManager::pageAllocator

File contains no line numbers.
Comdat: void far * far MallocWrapper::Allocate( int unsigned ) SEGMENT ANY 'Memory_TEXT' 00000015 bytes
0000                          L$5:
0000                          void far * far MallocWrapper::Allocate( int unsigned ):
0000    51                        PUSH        CX 
0001    89 D8                     MOV         AX,BX 
0003    9A 00 00 00 00            CALL        malloc_ 
0008    B1 04                     MOV         CL,0x04 
000A    89 C3                     MOV         BX,AX 
000C    D3 EB                     SHR         BX,CL 
000E    01 DA                     ADD         DX,BX 
0010    25 0F 00                  AND         AX,0x000f 
0013    59                        POP         CX 
0014    CB                        RETF        

Routine Size: 21 bytes,    Routine Base: W?Allocate$:MallocWrapper$f(ui)pfv + 0000

No disassembly errors

List of external references

SYMBOL
-------
malloc_			0004 

Segment: Memory_DATA3 BYTE USE16 00000175 bytes
0000    4C 49 4E 41 4C 4C 4F 43 20 73 68 75 74 64 6F 77 LINALLOC shutdow
0010    6E 20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 n chunks=%ld use
0020    64 3D 25 6C 64 00 4C 49 4E 41 4C 4C 4F 43 20 66 d=%ld.LINALLOC f
0030    61 69 6C 2D 74 6F 6F 2D 6C 61 72 67 65 20 73 69 ail-too-large si
0040    7A 65 3D 25 6C 75 20 63 68 75 6E 6B 44 61 74 61 ze=%lu chunkData
0050    3D 25 75 00 4C 49 4E 41 4C 4C 4F 43 20 69 6E 69 =%u.LINALLOC ini
0060    74 20 66 69 72 73 74 3D 25 70 20 63 68 75 6E 6B t first=%p chunk
0070    3D 25 75 00 4C 49 4E 41 4C 4C 4F 43 20 66 61 69 =%u.LINALLOC fai
0080    6C 2D 6E 6F 2D 63 75 72 72 65 6E 74 20 73 69 7A l-no-current siz
0090    65 3D 25 6C 75 20 63 68 75 6E 6B 73 3D 25 6C 64 e=%lu chunks=%ld
00A0    20 75 73 65 64 3D 25 6C 64 00 4C 49 4E 41 4C 4C  used=%ld.LINALL
00B0    4F 43 20 66 61 69 6C 2D 6E 65 77 2D 63 68 75 6E OC fail-new-chun
00C0    6B 20 73 69 7A 65 3D 25 6C 75 20 63 68 75 6E 6B k size=%lu chunk
00D0    73 3D 25 6C 64 20 75 73 65 64 3D 25 6C 64 20 63 s=%ld used=%ld c
00E0    68 75 6E 6B 3D 25 75 00 4C 49 4E 41 4C 4C 4F 43 hunk=%u.LINALLOC
00F0    20 6E 65 77 2D 63 68 75 6E 6B 20 63 68 75 6E 6B  new-chunk chunk
0100    73 3D 25 6C 64 20 75 73 65 64 3D 25 6C 64 20 72 s=%ld used=%ld r
0110    65 71 75 65 73 74 3D 25 6C 75 20 63 68 75 6E 6B equest=%lu chunk
0120    3D 25 75 00                                     =%u.
0124                          L$6:
0124    43 6F 6E 76 3A 20 25 64 2F 25 64 4B 20 44 4F 53 Conv: %d/%dK DOS
0134    20 66 72 65 65 3A 20 25 64 4B 20 45 4D 53 3A 20  free: %dK EMS: 
0144    25 64 2F 25 64 4B 20 58 4D 53 3A 20 25 64 2F 25 %d/%dK XMS: %d/%
0154    64 4B 20 42 6C 6F 63 6B 3A 20 25 64 4B 20 53 77 dK Block: %dK Sw
0164    61 70 3A 20 25 64 4B 20 45 72 72 3A 20 25 64 0A ap: %dK Err: %d.
0174    00                                              .

File contains no line numbers.
Comdat: far LinearAllocator::LinearAllocator() SEGMENT ANY 'Memory_TEXT' 00000050 bytes
0000                          L$7:
0000                          far LinearAllocator::LinearAllocator():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
000A    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
000F    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
0014    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
0019    C7 47 0C 00 00            MOV         word ptr 0xc[BX],0x0000 
001E    C7 47 0E 00 40            MOV         word ptr 0xe[BX],0x4000 
0023    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
0028    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
002D    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
0032    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
0037    C7 47 18 00 00            MOV         word ptr 0x18[BX],0x0000 
003C    C7 47 1A 00 00            MOV         word ptr 0x1a[BX],0x0000 
0041    C6 47 1C 00               MOV         byte ptr 0x1c[BX],0x00 
0045    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0049    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
004E    5B                        POP         BX 
004F    CB                        RETF        

Routine Size: 80 bytes,    Routine Base: W?$ct:LinearAllocator$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0047 004C 

File contains no line numbers.
Comdat: far LinearAllocator::~LinearAllocator() SEGMENT ANY 'Memory_TEXT' 00000045 bytes
0000                          far LinearAllocator::~LinearAllocator():
0000    51                        PUSH        CX 
0001    56                        PUSH        SI 
0002    57                        PUSH        DI 
0003    55                        PUSH        BP 
0004    89 E5                     MOV         BP,SP 
0006    50                        PUSH        AX 
0007    89 C3                     MOV         BX,AX 
0009    89 56 FE                  MOV         word ptr -0x2[BP],DX 
000C    8E DA                     MOV         DS,DX 
000E    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0012    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
0017    8B 77 04                  MOV         SI,word ptr 0x4[BX] 
001A    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
001D                          L$8:
001D    85 D2                     TEST        DX,DX 
001F    75 04                     JNE         L$9 
0021    85 F6                     TEST        SI,SI 
0023    74 14                     JE          L$10 
0025                          L$9:
0025    8E DA                     MOV         DS,DX 
0027    8B 3C                     MOV         DI,word ptr [SI] 
0029    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
002C    89 F0                     MOV         AX,SI 
002E    9A 00 00 00 00            CALL        void far operator delete []( void far * ) 
0033    89 FE                     MOV         SI,DI 
0035    89 CA                     MOV         DX,CX 
0037    EB E4                     JMP         L$8 
0039                          L$10:
0039    89 D8                     MOV         AX,BX 
003B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
003E    89 EC                     MOV         SP,BP 
0040    5D                        POP         BP 
0041    5F                        POP         DI 
0042    5E                        POP         SI 
0043    59                        POP         CX 
0044    CB                        RETF        

Routine Size: 69 bytes,    Routine Base: W?$dt:LinearAllocator$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0010 0015 
void far operator delete []( void far * )
			002F 

File contains no line numbers.
Comdat: void far * far LinearAllocator::Allocate( int unsigned ) SEGMENT ANY 'Memory_TEXT' 0000023E bytes
0000                          L$11:
0000                          void far * far LinearAllocator::Allocate( int unsigned ):
0000    51                        PUSH        CX 
0001    56                        PUSH        SI 
0002    57                        PUSH        DI 
0003    55                        PUSH        BP 
0004    89 E5                     MOV         BP,SP 
0006    83 EC 06                  SUB         SP,0x0006 
0009    89 C6                     MOV         SI,AX 
000B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
000E    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0011    8E DA                     MOV         DS,DX 
0013    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
0016    89 C3                     MOV         BX,AX 
0018    3D 00 04                  CMP         AX,0x0400 
001B    73 05                     JAE         L$12 
001D    BB 00 04                  MOV         BX,0x0400 
0020    EB 08                     JMP         L$13 
0022                          L$12:
0022    3D 00 40                  CMP         AX,0x4000 
0025    76 03                     JBE         L$13 
0027    BB 00 40                  MOV         BX,0x4000 
002A                          L$13:
002A    83 EB 08                  SUB         BX,0x0008 
002D    3B 5E FA                  CMP         BX,word ptr -0x6[BP] 
0030    73 0A                     JAE         L$14 
0032    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0035    C6 44 1C 01               MOV         byte ptr 0x1c[SI],0x01 
0039    E9 CA 00                  JMP         L$24 
003C                          L$14:
003C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
003F    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0042    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
0045    85 D2                     TEST        DX,DX 
0047    75 53                     JNE         L$18 
0049    85 C0                     TEST        AX,AX 
004B    75 4F                     JNE         L$18 
004D    89 F3                     MOV         BX,SI 
004F    8C 5E FC                  MOV         word ptr -0x4[BP],DS 
0052    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
0055    89 C1                     MOV         CX,AX 
0057    3D 00 04                  CMP         AX,0x0400 
005A    73 05                     JAE         L$15 
005C    B9 00 04                  MOV         CX,0x0400 
005F    EB 08                     JMP         L$16 
0061                          L$15:
0061    3D 00 40                  CMP         AX,0x4000 
0064    76 03                     JBE         L$16 
0066    B9 00 40                  MOV         CX,0x4000 
0069                          L$16:
0069    89 C8                     MOV         AX,CX 
006B    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0070    89 C7                     MOV         DI,AX 
0072    89 D0                     MOV         AX,DX 
0074    85 D2                     TEST        DX,DX 
0076    75 0A                     JNE         L$17 
0078    85 FF                     TEST        DI,DI 
007A    75 06                     JNE         L$17 
007C    31 C9                     XOR         CX,CX 
007E    31 D0                     XOR         AX,DX 
0080    EB 36                     JMP         L$21 
0082                          L$17:
0082    89 FA                     MOV         DX,DI 
0084    8E D8                     MOV         DS,AX 
0086    C7 05 00 00               MOV         word ptr [DI],0x0000 
008A    C7 45 02 00 00            MOV         word ptr 0x2[DI],0x0000 
008F    89 C8                     MOV         AX,CX 
0091    81 F9 00 04               CMP         CX,0x0400 
0095    73 07                     JAE         L$19 
0097    B8 00 04                  MOV         AX,0x0400 
009A    EB 0B                     JMP         L$20 
009C                          L$18:
009C    EB 6F                     JMP         L$25 
009E                          L$19:
009E    81 F9 00 40               CMP         CX,0x4000 
00A2    76 03                     JBE         L$20 
00A4    B8 00 40                  MOV         AX,0x4000 
00A7                          L$20:
00A7    2D 08 00                  SUB         AX,0x0008 
00AA    89 D7                     MOV         DI,DX 
00AC    89 45 04                  MOV         word ptr 0x4[DI],AX 
00AF    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
00B4    89 D1                     MOV         CX,DX 
00B6    8C D8                     MOV         AX,DS 
00B8                          L$21:
00B8    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
00BB    89 4F 04                  MOV         word ptr 0x4[BX],CX 
00BE    89 47 06                  MOV         word ptr 0x6[BX],AX 
00C1    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
00C4    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
00C7    89 47 08                  MOV         word ptr 0x8[BX],AX 
00CA    89 57 0A                  MOV         word ptr 0xa[BX],DX 
00CD    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
00D0    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
00D3    85 D2                     TEST        DX,DX 
00D5    75 04                     JNE         L$22 
00D7    85 C0                     TEST        AX,AX 
00D9    74 24                     JE          L$23 
00DB                          L$22:
00DB    C7 47 10 01 00            MOV         word ptr 0x10[BX],0x0001 
00E0    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
00E5    C5 7F 04                  LDS         DI,dword ptr 0x4[BX] 
00E8    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
00EB    05 08 00                  ADD         AX,0x0008 
00EE    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
00F1    83 D2 00                  ADC         DX,0x0000 
00F4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
00F7    89 47 14                  MOV         word ptr 0x14[BX],AX 
00FA    89 57 16                  MOV         word ptr 0x16[BX],DX 
00FD    EB 0E                     JMP         L$25 
00FF                          L$23:
00FF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0102    C6 44 1C 02               MOV         byte ptr 0x1c[SI],0x02 
0106                          L$24:
0106    31 DB                     XOR         BX,BX 
0108    31 C9                     XOR         CX,CX 
010A    E9 26 01                  JMP         L$37 
010D                          L$25:
010D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0110    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
0113    8D 47 08                  LEA         AX,0x8[BX] 
0116    8C DA                     MOV         DX,DS 
0118    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
011B    26 03 44 0C               ADD         AX,word ptr ES:0xc[SI] 
011F    26 8B 4C 0C               MOV         CX,word ptr ES:0xc[SI] 
0123    03 4E FA                  ADD         CX,word ptr -0x6[BP] 
0126    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
012A    75 5C                     JNE         L$29 
012C    3B 4F 04                  CMP         CX,word ptr 0x4[BX] 
012F    76 57                     JBE         L$29 
0131    8B 17                     MOV         DX,word ptr [BX] 
0133    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0136    85 C0                     TEST        AX,AX 
0138    75 51                     JNE         L$30 
013A    85 D2                     TEST        DX,DX 
013C    75 4D                     JNE         L$30 
013E    06                        PUSH        ES 
013F    1F                        POP         DS 
0140    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
0143    89 C1                     MOV         CX,AX 
0145    3D 00 04                  CMP         AX,0x0400 
0148    73 05                     JAE         L$26 
014A    B9 00 04                  MOV         CX,0x0400 
014D    EB 08                     JMP         L$27 
014F                          L$26:
014F    3D 00 40                  CMP         AX,0x4000 
0152    76 03                     JBE         L$27 
0154    B9 00 40                  MOV         CX,0x4000 
0157                          L$27:
0157    89 C8                     MOV         AX,CX 
0159    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
015E    89 C3                     MOV         BX,AX 
0160    85 D2                     TEST        DX,DX 
0162    75 0A                     JNE         L$28 
0164    85 C0                     TEST        AX,AX 
0166    75 06                     JNE         L$28 
0168    31 FF                     XOR         DI,DI 
016A    31 C0                     XOR         AX,AX 
016C    EB 35                     JMP         L$33 
016E                          L$28:
016E    89 C7                     MOV         DI,AX 
0170    8E DA                     MOV         DS,DX 
0172    C7 07 00 00               MOV         word ptr [BX],0x0000 
0176    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
017B    89 C8                     MOV         AX,CX 
017D    81 F9 00 04               CMP         CX,0x0400 
0181    73 0A                     JAE         L$31 
0183    B8 00 04                  MOV         AX,0x0400 
0186    EB 0E                     JMP         L$32 
0188                          L$29:
0188    E9 86 00                  JMP         L$36 
018B                          L$30:
018B    EB 62                     JMP         L$35 
018D                          L$31:
018D    81 F9 00 40               CMP         CX,0x4000 
0191    76 03                     JBE         L$32 
0193    B8 00 40                  MOV         AX,0x4000 
0196                          L$32:
0196    2D 08 00                  SUB         AX,0x0008 
0199    89 45 04                  MOV         word ptr 0x4[DI],AX 
019C    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
01A1    8C D8                     MOV         AX,DS 
01A3                          L$33:
01A3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01A6    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
01A9    89 3F                     MOV         word ptr [BX],DI 
01AB    89 47 02                  MOV         word ptr 0x2[BX],AX 
01AE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01B1    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
01B4    8B 17                     MOV         DX,word ptr [BX] 
01B6    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
01B9    85 C0                     TEST        AX,AX 
01BB    75 07                     JNE         L$34 
01BD    85 D2                     TEST        DX,DX 
01BF    75 03                     JNE         L$34 
01C1    E9 3B FF                  JMP         L$23 
01C4                          L$34:
01C4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01C7    83 44 10 01               ADD         word ptr 0x10[SI],0x0001 
01CB    83 54 12 00               ADC         word ptr 0x12[SI],0x0000 
01CF    C5 7C 08                  LDS         DI,dword ptr 0x8[SI] 
01D2    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
01D5    8D 5C 14                  LEA         BX,0x14[SI] 
01D8    C5 15                     LDS         DX,dword ptr [DI] 
01DA    89 D7                     MOV         DI,DX 
01DC    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
01DF    05 08 00                  ADD         AX,0x0008 
01E2    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
01E5    83 D2 00                  ADC         DX,0x0000 
01E8    26 01 07                  ADD         word ptr ES:[BX],AX 
01EB    26 11 57 02               ADC         word ptr ES:0x2[BX],DX 
01EF                          L$35:
01EF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01F2    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
01F5    8B 07                     MOV         AX,word ptr [BX] 
01F7    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
01FA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01FD    89 44 08                  MOV         word ptr 0x8[SI],AX 
0200    89 54 0A                  MOV         word ptr 0xa[SI],DX 
0203    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
0208    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
020B    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
020E    05 08 00                  ADD         AX,0x0008 
0211                          L$36:
0211    31 DB                     XOR         BX,BX 
0213    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0216    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0219    01 4C 18                  ADD         word ptr 0x18[SI],CX 
021C    11 5C 1A                  ADC         word ptr 0x1a[SI],BX 
021F    01 4C 0C                  ADD         word ptr 0xc[SI],CX 
0222    B1 04                     MOV         CL,0x04 
0224    89 C3                     MOV         BX,AX 
0226    D3 EB                     SHR         BX,CL 
0228    89 D1                     MOV         CX,DX 
022A    01 D9                     ADD         CX,BX 
022C    89 C3                     MOV         BX,AX 
022E    30 E7                     XOR         BH,AH 
0230    80 E3 0F                  AND         BL,0x0f 
0233                          L$37:
0233    89 D8                     MOV         AX,BX 
0235    89 CA                     MOV         DX,CX 
0237    89 EC                     MOV         SP,BP 
0239    5D                        POP         BP 
023A    5F                        POP         DI 
023B    5E                        POP         SI 
023C    59                        POP         CX 
023D    CB                        RETF        

Routine Size: 574 bytes,    Routine Base: W?Allocate$:LinearAllocator$f(ui)pfv + 0000

No disassembly errors

List of external references

SYMBOL
-------
void far * far operator new []( int unsigned )
			006C 015A 

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Memory_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$11

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Memory_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$38:
0004    00 00 00 00                                     DD	L$5

File contains no line numbers.
Comdat: far MallocWrapper::MallocWrapper() SEGMENT ANY 'Memory_TEXT' 00000010 bytes
0000                          far MallocWrapper::MallocWrapper():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset L$38 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:MallocWrapper$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

Comdat: char unsigned const far __typesig[] SEGMENT ANY 'Memory_DATA1' 00000016 bytes
0000                          char unsigned const far __typesig[]:
0000    00 01 02 00                                     ....
0004    00 00 00 00                                     DD	L$7
0008    00 00 00 00                                     DD	far LinearAllocator::LinearAllocator( LinearAllocator const far & )
000C    00 00 00 00                                     DD	far LinearAllocator::~LinearAllocator()
0010    1E 00                                           ..
0012    04 00 00 00                                     DD	char unsigned far __typeid[]+0x4

Comdat: char unsigned far __typeid[] SEGMENT ANY 'Memory_DATA2' 00000017 bytes
0000                          char unsigned far __typeid[]:
0000    00 00 00 00 24 4C 69 6E 65 61 72 41 6C 6C 6F 63 ....$LinearAlloc
0010    61 74 6F 72 24 24 00                            ator$$.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
LinearAllocator far MemoryManager::pageAllocator
			_BSS			00000000
long far MemoryManager::GetConventionalMemoryAvailableKB()
			Memory_TEXT		00000173
MallocWrapper far MemoryManager::interfaceAllocator
			_BSS			0000001E
MemBlockAllocator far MemoryManager::pageBlockAllocator
			_BSS			00000022
void far MemoryManager::GenerateMemoryReport( char far * )
			Memory_TEXT		0000006B
