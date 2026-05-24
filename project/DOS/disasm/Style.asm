Module: F:\DOS\MICROWEB\dev\src\Style.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS,XIB,XI,XIE

File contains no line numbers.
Segment: Style_TEXT BYTE USE16 00000116 bytes
0000                          void far .fn_init():
0000    31 C0                     XOR         AX,AX 
0002    36 A3 18 00               MOV         word ptr SS:StylePool far pool+0x18,AX 
0006    CB                        RETF        

Routine Size: 7 bytes,    Routine Base: Style_TEXT + 0000

0007                          StylePool far & far StylePool::Get():
0007    B8 00 00                  MOV         AX,offset StylePool far pool 
000A    8C D2                     MOV         DX,SS 
000C    CB                        RETF        

Routine Size: 6 bytes,    Routine Base: Style_TEXT + 0007

000D                          short unsigned far StylePool::AddStyle( ElementStyle const far & ):
000D    56                        PUSH        SI 
000E    57                        PUSH        DI 
000F    55                        PUSH        BP 
0010    89 E5                     MOV         BP,SP 
0012    50                        PUSH        AX 
0013    50                        PUSH        AX 
0014    52                        PUSH        DX 
0015    53                        PUSH        BX 
0016    51                        PUSH        CX 
0017    31 F6                     XOR         SI,SI 
0019    EB 01                     JMP         L$2 
001B                          L$1:
001B    46                        INC         SI 
001C                          L$2:
001C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
001F    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0022    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
0025    39 C6                     CMP         SI,AX 
0027    73 27                     JAE         L$3 
0029    B8 05 00                  MOV         AX,0x0005 
002C    50                        PUSH        AX 
002D    89 F3                     MOV         BX,SI 
002F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0032    8C DA                     MOV         DX,DS 
0034    0E                        PUSH        CS 
0035    E8 00 00                  CALL        ElementStyle const far & far StylePool::GetStyle( short unsigned ) 
0038    89 D1                     MOV         CX,DX 
003A    89 C3                     MOV         BX,AX 
003C    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
003F    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0042    9A 00 00 00 00            CALL        memcmp_ 
0047    85 C0                     TEST        AX,AX 
0049    75 D0                     JNE         L$1 
004B    89 F0                     MOV         AX,SI 
004D    E9 73 00                  JMP         L$7 
0050                          L$3:
0050    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0053    3D 80 01                  CMP         AX,0x0180 
0056    72 04                     JB          L$5 
0058                          L$4:
0058    31 C0                     XOR         AX,AX 
005A    EB 67                     JMP         L$7 
005C                          L$5:
005C    B1 06                     MOV         CL,0x06 
005E    D3 E8                     SHR         AX,CL 
0060    89 C1                     MOV         CX,AX 
0062    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
0065    83 E6 3F                  AND         SI,0x003f 
0068    85 C0                     TEST        AX,AX 
006A    7E 29                     JLE         L$6 
006C    85 F6                     TEST        SI,SI 
006E    75 25                     JNE         L$6 
0070    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0073    8C D2                     MOV         DX,SS 
0075    9A 00 00 00 00            CALL        StylePool::PoolChunk far * far Allocator::Alloc<StylePool::PoolChunk far >() 
007A    89 CB                     MOV         BX,CX 
007C    D1 E3                     SHL         BX,0x01 
007E    D1 E3                     SHL         BX,0x01 
0080    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0083    03 5E FC                  ADD         BX,word ptr -0x4[BP] 
0086    89 07                     MOV         word ptr [BX],AX 
0088    89 57 02                  MOV         word ptr 0x2[BX],DX 
008B    8B 07                     MOV         AX,word ptr [BX] 
008D    85 D2                     TEST        DX,DX 
008F    75 04                     JNE         L$6 
0091    85 C0                     TEST        AX,AX 
0093    74 C3                     JE          L$4 
0095                          L$6:
0095    89 CB                     MOV         BX,CX 
0097    D1 E3                     SHL         BX,0x01 
0099    D1 E3                     SHL         BX,0x01 
009B    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
009E    03 5E FC                  ADD         BX,word ptr -0x4[BP] 
00A1    89 F0                     MOV         AX,SI 
00A3    BA 05 00                  MOV         DX,0x0005 
00A6    F7 EA                     IMUL        DX 
00A8    C4 0F                     LES         CX,dword ptr [BX] 
00AA    89 C7                     MOV         DI,AX 
00AC    01 CF                     ADD         DI,CX 
00AE    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
00B1    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
00B4    A5                        MOVSW       
00B5    A5                        MOVSW       
00B6    A4                        MOVSB       
00B7    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
00BA    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
00BD    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
00C0    FF 47 18                  INC         word ptr 0x18[BX] 
00C3                          L$7:
00C3    89 EC                     MOV         SP,BP 
00C5    5D                        POP         BP 
00C6    5F                        POP         DI 
00C7    5E                        POP         SI 
00C8    CB                        RETF        

Routine Size: 188 bytes,    Routine Base: Style_TEXT + 000D

00C9                          ElementStyle const far & far StylePool::GetStyle( short unsigned ):
00C9    51                        PUSH        CX 
00CA    56                        PUSH        SI 
00CB    89 C6                     MOV         SI,AX 
00CD    8E DA                     MOV         DS,DX 
00CF    89 D8                     MOV         AX,BX 
00D1    3B 5C 18                  CMP         BX,word ptr 0x18[SI] 
00D4    73 20                     JAE         L$8 
00D6    B1 06                     MOV         CL,0x06 
00D8    89 DA                     MOV         DX,BX 
00DA    D3 EA                     SHR         DX,CL 
00DC    D1 E2                     SHL         DX,0x01 
00DE    D1 E2                     SHL         DX,0x01 
00E0    89 F3                     MOV         BX,SI 
00E2    01 D3                     ADD         BX,DX 
00E4    25 3F 00                  AND         AX,0x003f 
00E7    BA 05 00                  MOV         DX,0x0005 
00EA    F7 EA                     IMUL        DX 
00EC    8B 37                     MOV         SI,word ptr [BX] 
00EE    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
00F1    01 F0                     ADD         AX,SI 
00F3    5E                        POP         SI 
00F4    59                        POP         CX 
00F5    CB                        RETF        
00F6                          L$8:
00F6    8B 04                     MOV         AX,word ptr [SI] 
00F8    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
00FB    5E                        POP         SI 
00FC    59                        POP         CX 
00FD    CB                        RETF        

Routine Size: 53 bytes,    Routine Base: Style_TEXT + 00C9

00FE                          void far StylePool::Init():
00FE    53                        PUSH        BX 
00FF    51                        PUSH        CX 
0100    89 C3                     MOV         BX,AX 
0102    89 D1                     MOV         CX,DX 
0104    B8 40 01                  MOV         AX,0x0140 
0107    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
010C    8E D9                     MOV         DS,CX 
010E    89 07                     MOV         word ptr [BX],AX 
0110    89 57 02                  MOV         word ptr 0x2[BX],DX 
0113    59                        POP         CX 
0114    5B                        POP         BX 
0115    CB                        RETF        

Routine Size: 24 bytes,    Routine Base: Style_TEXT + 00FE

No disassembly errors

List of external references

SYMBOL
-------
ElementStyle const far & far StylePool::GetStyle( short unsigned )
			0036 
LinearAllocator far MemoryManager::pageAllocator
			0071 
memcmp_			0043 
StylePool far pool	0004 0008 
StylePool::PoolChunk far * far Allocator::Alloc<StylePool::PoolChunk far >()
			0076 
void far * far operator new( int unsigned )
			0108 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS PARA USE16 0000001C bytes
0000                          StylePool far pool:

BSS Size: 28 bytes

Segment: XIB WORD USE16 00000000 bytes

Segment: XI WORD USE16 00000006 bytes
0000                          void (far * far .mod_init)():
0000    01 40                                           .@
0002    00 00 00 00                                     DD	void far .fn_init()

Segment: XIE WORD USE16 00000000 bytes

Segment: Style_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: StylePool::PoolChunk far * far Allocator::Alloc<StylePool::PoolChunk far >() SEGMENT ANY 'Style_TEXT' 0000002F bytes
0000                          StylePool::PoolChunk far * far Allocator::Alloc<StylePool::PoolChunk far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 40 01                  MOV         BX,0x0140 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$9 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$10 
0018                          L$9:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 40 01                  MOV         AX,0x0140 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$11 
0026                          L$10:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$11:
002A    5F                        POP         DI 
002B    5E                        POP         SI 
002C    59                        POP         CX 
002D    5B                        POP         BX 
002E    CB                        RETF        

Routine Size: 47 bytes,    Routine Base: W?Alloc$::1f$PoolChunk$:StylePool$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void far * far operator new( int unsigned, void far * )
			0020 

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
ElementStyle const far & far StylePool::GetStyle( short unsigned )
			Style_TEXT		000000C9
short unsigned far StylePool::AddStyle( ElementStyle const far & )
			Style_TEXT		0000000D
StylePool far & far StylePool::Get()
			Style_TEXT		00000007
void far StylePool::Init()
			Style_TEXT		000000FE
