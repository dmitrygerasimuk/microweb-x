Module: F:\DOS\MICROWEB\dev\src\MicroWeb.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: MicroWeb_TEXT BYTE USE16 000000FD bytes
0000                          main_:
0000    52                        PUSH        DX 
0001    56                        PUSH        SI 
0002    57                        PUSH        DI 
0003    55                        PUSH        BP 
0004    89 E5                     MOV         BP,SP 
0006    50                        PUSH        AX 
0007    89 C6                     MOV         SI,AX 
0009    89 DF                     MOV         DI,BX 
000B    89 4E FE                  MOV         word ptr -0x2[BP],CX 
000E    9A 00 00 00 00            CALL        void far MemoryDebugLogEnableFromArgs( int, char far * far * ) 
0013    56                        PUSH        SI 
0014    B8 00 00                  MOV         AX,MicroWeb_DATA2 
0017    50                        PUSH        AX 
0018    B8 00 00                  MOV         AX,offset L$6 
001B    50                        PUSH        AX 
001C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0021    83 C4 06                  ADD         SP,0x0006 
0024    B8 00 00                  MOV         AX,MicroWeb_DATA2 
0027    50                        PUSH        AX 
0028    B8 18 00                  MOV         AX,offset L$7 
002B    50                        PUSH        AX 
002C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0031    83 C4 04                  ADD         SP,0x0004 
0034    89 FB                     MOV         BX,DI 
0036    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0039    89 F0                     MOV         AX,SI 
003B    9A 00 00 00 00            CALL        bool far Platform::Init( int, char far * far * ) 
0040    84 C0                     TEST        AL,AL 
0042    75 10                     JNE         L$1 
0044    B8 00 00                  MOV         AX,MicroWeb_DATA2 
0047    50                        PUSH        AX 
0048    B8 31 00                  MOV         AX,offset L$8 
004B    50                        PUSH        AX 
004C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0051    E9 9D 00                  JMP         L$5 
0054                          L$1:
0054    B8 00 00                  MOV         AX,MicroWeb_DATA2 
0057    50                        PUSH        AX 
0058    B8 4E 00                  MOV         AX,offset L$9 
005B    50                        PUSH        AX 
005C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0061    83 C4 04                  ADD         SP,0x0004 
0064    B8 B6 28                  MOV         AX,0x28b6 
0067    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
006C    85 D2                     TEST        DX,DX 
006E    75 04                     JNE         L$2 
0070    85 C0                     TEST        AX,AX 
0072    74 05                     JE          L$3 
0074                          L$2:
0074    9A 00 00 00 00            CALL        far App::App() 
0079                          L$3:
0079    89 C1                     MOV         CX,AX 
007B    85 D2                     TEST        DX,DX 
007D    75 23                     JNE         L$4 
007F    85 C9                     TEST        CX,CX 
0081    75 1F                     JNE         L$4 
0083    B8 00 00                  MOV         AX,MicroWeb_DATA2 
0086    50                        PUSH        AX 
0087    B8 66 00                  MOV         AX,offset L$10 
008A    50                        PUSH        AX 
008B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0090    83 C4 04                  ADD         SP,0x0004 
0093    B8 00 00                  MOV         AX,MicroWeb_DATA2 
0096    50                        PUSH        AX 
0097    B8 7C 00                  MOV         AX,offset L$11 
009A    50                        PUSH        AX 
009B    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
00A0    EB 4F                     JMP         L$5 
00A2                          L$4:
00A2    B8 00 00                  MOV         AX,MicroWeb_DATA2 
00A5    50                        PUSH        AX 
00A6    B8 A4 00                  MOV         AX,offset L$12 
00A9    50                        PUSH        AX 
00AA    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00AF    83 C4 04                  ADD         SP,0x0004 
00B2    FF 76 FE                  PUSH        word ptr -0x2[BP] 
00B5    57                        PUSH        DI 
00B6    89 F3                     MOV         BX,SI 
00B8    89 C8                     MOV         AX,CX 
00BA    9A 00 00 00 00            CALL        void far App::Run( int, char far * far * ) 
00BF    B8 00 00                  MOV         AX,MicroWeb_DATA2 
00C2    50                        PUSH        AX 
00C3    B8 B7 00                  MOV         AX,offset L$13 
00C6    50                        PUSH        AX 
00C7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00CC    83 C4 04                  ADD         SP,0x0004 
00CF    B8 00 00                  MOV         AX,MicroWeb_DATA2 
00D2    50                        PUSH        AX 
00D3    B8 C9 00                  MOV         AX,offset L$14 
00D6    50                        PUSH        AX 
00D7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00DC    83 C4 04                  ADD         SP,0x0004 
00DF    9A 00 00 00 00            CALL        void far Platform::Shutdown() 
00E4    B8 00 00                  MOV         AX,MicroWeb_DATA2 
00E7    50                        PUSH        AX 
00E8    B8 E6 00                  MOV         AX,offset L$15 
00EB    50                        PUSH        AX 
00EC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00F1                          L$5:
00F1    83 C4 04                  ADD         SP,0x0004 
00F4    31 C0                     XOR         AX,AX 
00F6    89 EC                     MOV         SP,BP 
00F8    5D                        POP         BP 
00F9    5F                        POP         DI 
00FA    5E                        POP         SI 
00FB    5A                        POP         DX 
00FC    CB                        RETF        

Routine Size: 253 bytes,    Routine Base: MicroWeb_TEXT + 0000

No disassembly errors

List of external references

SYMBOL
-------
bool far Platform::Init( int, char far * far * )
			003C 
far App::App()		0075 
void far * far operator new( int unsigned )
			0068 
void far App::Run( int, char far * far * )
			00BB 
void far MemoryDebugLog( char const far *, ... )
			001D 002D 004D 005D 008C 00AB 00C8 00D8 00ED 
void far MemoryDebugLogEnableFromArgs( int, char far * far * )
			000F 
void far Platform::FatalError( char const far *, ... )
			009C 
void far Platform::Shutdown()
			00E0 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: MicroWeb_DATA1 PARA USE16 00000000 bytes

Segment: MicroWeb_DATA2 BYTE USE16 00000102 bytes
0000                          L$6:
0000    42 4F 4F 54 20 6D 61 69 6E 20 62 65 67 69 6E 20 BOOT main begin 
0010    61 72 67 63 3D 25 64 00                         argc=%d.
0018                          L$7:
0018    42 4F 4F 54 20 70 6C 61 74 66 6F 72 6D 20 69 6E BOOT platform in
0028    69 74 20 62 65 67 69 6E 00                      it begin.
0031                          L$8:
0031    42 4F 4F 54 20 70 6C 61 74 66 6F 72 6D 20 69 6E BOOT platform in
0041    69 74 20 63 61 6E 63 65 6C 6C 65 64 00          it cancelled.
004E                          L$9:
004E    42 4F 4F 54 20 70 6C 61 74 66 6F 72 6D 20 69 6E BOOT platform in
005E    69 74 20 64 6F 6E 65 00                         it done.
0066                          L$10:
0066    42 4F 4F 54 20 61 70 70 20 61 6C 6C 6F 63 20 66 BOOT app alloc f
0076    61 69 6C 65 64 00                               ailed.
007C                          L$11:
007C    45 72 72 6F 72 20 61 6C 6C 6F 63 61 74 69 6E 67 Error allocating
008C    20 6D 65 6D 6F 72 79 20 66 6F 72 20 61 70 70 6C  memory for appl
009C    69 63 61 74 69 6F 6E 00                         ication.
00A4                          L$12:
00A4    42 4F 4F 54 20 61 70 70 20 72 75 6E 20 62 65 67 BOOT app run beg
00B4    69 6E 00                                        in.
00B7                          L$13:
00B7    42 4F 4F 54 20 61 70 70 20 72 75 6E 20 64 6F 6E BOOT app run don
00C7    65 00                                           e.
00C9                          L$14:
00C9    42 4F 4F 54 20 70 6C 61 74 66 6F 72 6D 20 73 68 BOOT platform sh
00D9    75 74 64 6F 77 6E 20 62 65 67 69 6E 00          utdown begin.
00E6                          L$15:
00E6    42 4F 4F 54 20 70 6C 61 74 66 6F 72 6D 20 73 68 BOOT platform sh
00F6    75 74 64 6F 77 6E 20 64 6F 6E 65 00             utdown done.

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'MicroWeb_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$16 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$17 
0018                          L$16:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$18 
0026                          L$17:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$18:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'MicroWeb_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$19 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$20 
0018                          L$19:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$21 
0026                          L$20:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$21:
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
main_			MicroWeb_TEXT		00000000
