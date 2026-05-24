Module: F:\DOS\MICROWEB\dev\src\Nodes\Section.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Section_TEXT BYTE USE16 00000011 bytes
0000                          SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type ):
0000    51                        PUSH        CX 
0001    89 C1                     MOV         CX,AX 
0003    88 D8                     MOV         AL,BL 
0005    98                        CBW         
0006    89 C3                     MOV         BX,AX 
0008    89 C8                     MOV         AX,CX 
000A    9A 00 00 00 00            CALL        SectionElement::Data far * far Allocator::Alloc<SectionElement::Data far,SectionElement::Type far >( SectionElement::Type ) 
000F    59                        POP         CX 
0010    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Section_TEXT + 0000

No disassembly errors

List of external references

SYMBOL
-------
SectionElement::Data far * far Allocator::Alloc<SectionElement::Data far,SectionElement::Type far >( SectionElement::Type )
			000B 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Section_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: SectionElement::Data far * far Allocator::Alloc<SectionElement::Data far,SectionElement::Type far >( SectionElement::Type ) SEGMENT ANY 'Section_TEXT' 00000052 bytes
0000                          SectionElement::Data far * far Allocator::Alloc<SectionElement::Data far,SectionElement::Type far >( SectionElement::Type ):
0000    51                        PUSH        CX 
0001    56                        PUSH        SI 
0002    57                        PUSH        DI 
0003    55                        PUSH        BP 
0004    89 E5                     MOV         BP,SP 
0006    50                        PUSH        AX 
0007    89 C6                     MOV         SI,AX 
0009    8E DA                     MOV         DS,DX 
000B    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
000E    C4 3C                     LES         DI,dword ptr [SI] 
0010    BB 15 00                  MOV         BX,0x0015 
0013    26 FF 1D                  CALL        dword ptr ES:[DI] 
0016    85 D2                     TEST        DX,DX 
0018    75 04                     JNE         L$1 
001A    85 C0                     TEST        AX,AX 
001C    74 29                     JE          L$3 
001E                          L$1:
001E    89 C3                     MOV         BX,AX 
0020    89 D1                     MOV         CX,DX 
0022    B8 15 00                  MOV         AX,0x0015 
0025    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002A    85 D2                     TEST        DX,DX 
002C    75 04                     JNE         L$2 
002E    85 C0                     TEST        AX,AX 
0030    74 19                     JE          L$4 
0032                          L$2:
0032    31 DB                     XOR         BX,BX 
0034    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0039    89 C3                     MOV         BX,AX 
003B    8E DA                     MOV         DS,DX 
003D    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0040    88 47 14                  MOV         byte ptr 0x14[BX],AL 
0043    89 D8                     MOV         AX,BX 
0045    EB 04                     JMP         L$4 
0047                          L$3:
0047    31 C0                     XOR         AX,AX 
0049    31 D2                     XOR         DX,DX 
004B                          L$4:
004B    89 EC                     MOV         SP,BP 
004D    5D                        POP         BP 
004E    5F                        POP         DI 
004F    5E                        POP         SI 
0050    59                        POP         CX 
0051    CB                        RETF        

Routine Size: 82 bytes,    Routine Base: W?Alloc$::1f$Data$:SectionElement$$1f$Type$:2$:Allocator$f($3:2$)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0035 
void far * far operator new( int unsigned, void far * )
			0026 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Section_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$5 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$6 
0018                          L$5:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$7 
0026                          L$6:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$7:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Section_TEXT' 0000002F bytes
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

Routine Size: 47 bytes,    Routine Base: W?Alloc$::1f$Entry$:Stack$::1f$LayoutParams$$$:Allocator$f()pf$1:2::1f$3$$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void far * far operator new( int unsigned, void far * )
			0020 

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			Section_TEXT		00000000
