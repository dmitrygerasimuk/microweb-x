Module: F:\DOS\MICROWEB\dev\src\MicroWeb.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: MicroWeb_TEXT BYTE USE16 00000063 bytes
0000                          main_:
0000    52                        PUSH        DX 
0001    56                        PUSH        SI 
0002    57                        PUSH        DI 
0003    55                        PUSH        BP 
0004    89 E5                     MOV         BP,SP 
0006    50                        PUSH        AX 
0007    89 C6                     MOV         SI,AX 
0009    89 5E FE                  MOV         word ptr -0x2[BP],BX 
000C    89 CF                     MOV         DI,CX 
000E    9A 00 00 00 00            CALL        bool far Platform::Init( int, char far * far * ) 
0013    84 C0                     TEST        AL,AL 
0015    75 04                     JNE         L$1 
0017    30 E4                     XOR         AH,AH 
0019    EB 41                     JMP         L$6 
001B                          L$1:
001B    B8 32 28                  MOV         AX,0x2832 
001E    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0023    85 D2                     TEST        DX,DX 
0025    75 04                     JNE         L$2 
0027    85 C0                     TEST        AX,AX 
0029    74 05                     JE          L$3 
002B                          L$2:
002B    9A 00 00 00 00            CALL        far App::App() 
0030                          L$3:
0030    85 D2                     TEST        DX,DX 
0032    75 16                     JNE         L$4 
0034    85 C0                     TEST        AX,AX 
0036    75 12                     JNE         L$4 
0038    B8 00 00                  MOV         AX,MicroWeb_DATA2 
003B    50                        PUSH        AX 
003C    B8 7C 00                  MOV         AX,offset L$7 
003F    50                        PUSH        AX 
0040    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0045    83 C4 04                  ADD         SP,0x0004 
0048    EB 10                     JMP         L$5 
004A                          L$4:
004A    57                        PUSH        DI 
004B    FF 76 FE                  PUSH        word ptr -0x2[BP] 
004E    89 F3                     MOV         BX,SI 
0050    9A 00 00 00 00            CALL        void far App::Run( int, char far * far * ) 
0055    9A 00 00 00 00            CALL        void far Platform::Shutdown() 
005A                          L$5:
005A    31 C0                     XOR         AX,AX 
005C                          L$6:
005C    89 EC                     MOV         SP,BP 
005E    5D                        POP         BP 
005F    5F                        POP         DI 
0060    5E                        POP         SI 
0061    5A                        POP         DX 
0062    CB                        RETF        

Routine Size: 99 bytes,    Routine Base: MicroWeb_TEXT + 0000

No disassembly errors

List of external references

SYMBOL
-------
bool far Platform::Init( int, char far * far * )
			000F 
far App::App()		002C 
void far * far operator new( int unsigned )
			001F 
void far App::Run( int, char far * far * )
			0051 
void far Platform::FatalError( char const far *, ... )
			0041 
void far Platform::Shutdown()
			0056 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: MicroWeb_DATA1 PARA USE16 00000000 bytes

Segment: MicroWeb_DATA2 BYTE USE16 00000102 bytes
0000    42 4F 4F 54 20 6D 61 69 6E 20 62 65 67 69 6E 20 BOOT main begin 
0010    61 72 67 63 3D 25 64 00 42 4F 4F 54 20 70 6C 61 argc=%d.BOOT pla
0020    74 66 6F 72 6D 20 69 6E 69 74 20 62 65 67 69 6E tform init begin
0030    00 42 4F 4F 54 20 70 6C 61 74 66 6F 72 6D 20 69 .BOOT platform i
0040    6E 69 74 20 63 61 6E 63 65 6C 6C 65 64 00 42 4F nit cancelled.BO
0050    4F 54 20 70 6C 61 74 66 6F 72 6D 20 69 6E 69 74 OT platform init
0060    20 64 6F 6E 65 00 42 4F 4F 54 20 61 70 70 20 61  done.BOOT app a
0070    6C 6C 6F 63 20 66 61 69 6C 65 64 00             lloc failed.
007C                          L$7:
007C    45 72 72 6F 72 20 61 6C 6C 6F 63 61 74 69 6E 67 Error allocating
008C    20 6D 65 6D 6F 72 79 20 66 6F 72 20 61 70 70 6C  memory for appl
009C    69 63 61 74 69 6F 6E 00 42 4F 4F 54 20 61 70 70 ication.BOOT app
00AC    20 72 75 6E 20 62 65 67 69 6E 00 42 4F 4F 54 20  run begin.BOOT 
00BC    61 70 70 20 72 75 6E 20 64 6F 6E 65 00 42 4F 4F app run done.BOO
00CC    54 20 70 6C 61 74 66 6F 72 6D 20 73 68 75 74 64 T platform shutd
00DC    6F 77 6E 20 62 65 67 69 6E 00 42 4F 4F 54 20 70 own begin.BOOT p
00EC    6C 61 74 66 6F 72 6D 20 73 68 75 74 64 6F 77 6E latform shutdown
00FC    20 64 6F 6E 65 00                                done.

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
0012    75 04                     JNE         L$8 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$9 
0018                          L$8:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$10 
0026                          L$9:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$10:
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
0012    75 04                     JNE         L$11 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$12 
0018                          L$11:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$13 
0026                          L$12:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$13:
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
