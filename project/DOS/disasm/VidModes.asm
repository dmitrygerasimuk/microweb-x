Module: F:\DOS\MICROWEB\dev\src\VidModes.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: VidModes_TEXT BYTE USE16 0000009C bytes
0000                          VideoModeInfo far * far ShowVideoModePicker( int ):
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    89 C6                     MOV         SI,AX 
0005    31 C9                     XOR         CX,CX 
0007    B8 00 00                  MOV         AX,VidModes_DATA2 
000A    50                        PUSH        AX 
000B    B8 00 00                  MOV         AX,offset L$9 
000E    50                        PUSH        AX 
000F    9A 00 00 00 00            CALL        printf_ 
0014    83 C4 04                  ADD         SP,0x0004 
0017                          L$1:
0017    89 C8                     MOV         AX,CX 
0019    BA 1A 00                  MOV         DX,0x001a 
001C    F7 EA                     IMUL        DX 
001E    89 C3                     MOV         BX,AX 
0020    36 8B 87 00 00            MOV         AX,word ptr SS:VideoModeInfo far VideoModeList[][BX] 
0025    36 8B 97 02 00            MOV         DX,word ptr SS:VideoModeInfo far VideoModeList[]+0x2[BX] 
002A    85 D2                     TEST        DX,DX 
002C    75 04                     JNE         L$2 
002E    85 C0                     TEST        AX,AX 
0030    74 1B                     JE          L$3 
0032                          L$2:
0032    52                        PUSH        DX 
0033    50                        PUSH        AX 
0034    89 C8                     MOV         AX,CX 
0036    05 61 00                  ADD         AX,0x0061 
0039    50                        PUSH        AX 
003A    B8 00 00                  MOV         AX,VidModes_DATA2 
003D    50                        PUSH        AX 
003E    B8 14 00                  MOV         AX,offset L$10 
0041    50                        PUSH        AX 
0042    9A 00 00 00 00            CALL        printf_ 
0047    83 C4 0A                  ADD         SP,0x000a 
004A    41                        INC         CX 
004B    EB CA                     JMP         L$1 
004D                          L$3:
004D    8D 44 61                  LEA         AX,0x61[SI] 
0050    50                        PUSH        AX 
0051    B8 00 00                  MOV         AX,VidModes_DATA2 
0054    50                        PUSH        AX 
0055    B8 1D 00                  MOV         AX,offset L$11 
0058    50                        PUSH        AX 
0059    9A 00 00 00 00            CALL        printf_ 
005E    83 C4 06                  ADD         SP,0x0006 
0061    9A 00 00 00 00            CALL        getchar_ 
0066    3C 0D                     CMP         AL,0x0d 
0068    74 04                     JE          L$4 
006A    3C 0A                     CMP         AL,0x0a 
006C    75 0E                     JNE         L$6 
006E                          L$4:
006E    89 F0                     MOV         AX,SI 
0070                          L$5:
0070    BA 1A 00                  MOV         DX,0x001a 
0073    F7 EA                     IMUL        DX 
0075    8C D2                     MOV         DX,SS 
0077    05 00 00                  ADD         AX,offset VideoModeInfo far VideoModeList[] 
007A    EB 18                     JMP         L$8 
007C                          L$6:
007C    30 E4                     XOR         AH,AH 
007E    9A 00 00 00 00            CALL        tolower_ 
0083    30 E4                     XOR         AH,AH 
0085    2D 61 00                  SUB         AX,0x0061 
0088    85 C0                     TEST        AX,AX 
008A    7C 04                     JL          L$7 
008C    39 C8                     CMP         AX,CX 
008E    7C E0                     JL          L$5 
0090                          L$7:
0090    31 C0                     XOR         AX,AX 
0092    31 D2                     XOR         DX,DX 
0094                          L$8:
0094    5E                        POP         SI 
0095    59                        POP         CX 
0096    5B                        POP         BX 
0097    CB                        RETF        

Routine Size: 152 bytes,    Routine Base: VidModes_TEXT + 0000

0098                          int far GetNumVideoModes():
0098    B8 14 00                  MOV         AX,0x0014 
009B    CB                        RETF        

Routine Size: 4 bytes,    Routine Base: VidModes_TEXT + 0098

No disassembly errors

List of external references

SYMBOL
-------
getchar_		0062 
printf_			0010 0043 005A 
tolower_		007F 
VideoModeInfo far VideoModeList[]
			0023 0028 0078 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA WORD USE16 00000208 bytes
0000                          VideoModeInfo far VideoModeList[]:
0000    23 00 00 00                                     DD	L$12
0004    06 00 80 02 C8 00 00 00 F0 00 64 00 00 01 00 B8 ..........d.....
0014    00 BA 00 00 00 00                               ......
001A    3C 00 00 00                                     DD	L$13
001E    06 00 80 02 C8 00 00 00 64 00 64 00 02 01 00 B8 ........d.d.....
002E    00 BA 00 00 00 00                               ......
0034    65 00 00 00                                     DD	L$14
0038    05 00 40 01 C8 00 01 00 78 00 46 00 03 01 00 B8 ..@.....x.F.....
0048    00 BA 00 00 00 00                               ......
004E    7D 00 00 00                                     DD	L$15
0052    04 00 40 01 C8 00 01 00 78 00 46 00 00 01 00 B8 ..@.....x.F.....
0062    00 BA 00 00 00 00                               ......
0068    A0 00 00 00                                     DD	L$16
006C    0E 00 80 02 C8 00 03 00 F0 00 64 00 00 01 00 A0 ..........d.....
007C    00 00 00 00 00 00                               ......
0082    B9 00 00 00                                     DD	L$17
0086    0F 00 80 02 5E 01 03 00 89 00 64 00 01 01 00 A0 ....^.....d.....
0096    00 00 00 00 00 00                               ......
009C    D2 00 00 00                                     DD	L$18
00A0    10 00 80 02 5E 01 03 00 89 00 64 00 01 01 00 A0 ....^.....d.....
00B0    00 00 00 00 00 00                               ......
00B6    EB 00 00 00                                     DD	L$19
00BA    11 00 80 02 E0 01 00 00 64 00 64 00 02 01 00 A0 ........d.d.....
00CA    00 00 00 00 00 00                               ......
00D0    04 01 00 00                                     DD	L$20
00D4    12 00 80 02 E0 01 03 00 64 00 64 00 02 01 00 A0 ........d.d.....
00E4    00 00 00 00 00 00                               ......
00EA    1D 01 00 00                                     DD	L$21
00EE    13 00 40 01 C8 00 02 00 78 00 46 00 03 01 00 A0 ..@.....x.F.....
00FE    00 00 00 00 00 00                               ......
0104    37 01 00 00                                     DD	L$22
0108    00 00 D0 02 5C 01 00 00 9B 00 64 00 01 00 00 B0 ....\.....d.....
0118    00 B2 00 B4 00 B6                               ......
011E    55 01 00 00                                     DD	L$23
0122    40 00 80 02 90 01 00 00 64 00 64 00 02 00 00 B8 @.......d.d.....
0132    00 BA 00 BC 00 BE                               ......
0138    77 01 00 00                                     DD	L$24
013C    74 00 80 02 90 01 00 00 64 00 64 00 02 00 00 B8 t.......d.d.....
014C    00 BA 00 BC 00 BE                               ......
0152    9A 01 00 00                                     DD	L$25
0156    20 00 F0 00 80 00 00 00 64 00 32 00 03 00 00 B0  .......d.2.....
0166    00 00 00 00 00 00                               ......
016C    B7 01 00 00                                     DD	L$26
0170    06 00 80 02 C8 00 04 00 F0 00 64 00 00 00 00 B8 ..........d.....
0180    00 BA 00 00 00 00                               ......
0186    DB 01 00 00                                     DD	L$27
018A    00 01 80 02 90 01 05 00 78 00 64 00 02 00 00 A0 ........x.d.....
019A    00 00 00 00 00 00                               ......
01A0    FB 01 00 00                                     DD	L$28
01A4    01 01 80 02 E0 01 05 00 64 00 64 00 02 00 00 A0 ........d.d.....
01B4    00 00 00 00 00 00                               ......
01BA    1B 02 00 00                                     DD	L$29
01BE    03 01 20 03 58 02 05 00 64 00 64 00 02 00 00 A0 .. .X...d.d.....
01CE    00 00 00 00 00 00                               ......
01D4    3B 02 00 00                                     DD	L$30
01D8    05 01 00 04 00 03 05 00 64 00 64 00 02 00 00 A0 ........d.d.....
01E8    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
01F8    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: VidModes_DATA1 WORD USE16 00000000 bytes

Segment: VidModes_DATA2 BYTE USE16 0000025C bytes
0000                          L$9:
0000    50 69 63 6B 20 61 20 76 69 64 65 6F 20 6D 6F 64 Pick a video mod
0010    65 3A 0A 00                                     e:..
0014                          L$10:
0014    28 25 63 29 20 25 73 0A 00                      (%c) %s..
001D                          L$11:
001D    3F 20 25 63 08 00                               ? %c..
0023                          L$12:
0023    36 34 30 78 32 30 30 20 6D 6F 6E 6F 63 68 72 6F 640x200 monochro
0033    6D 65 20 28 43 47 41 29 00                      me (CGA).
003C                          L$13:
003C    36 34 30 78 32 30 30 20 69 6E 76 65 72 73 65 20 640x200 inverse 
004C    6D 6F 6E 6F 63 68 72 6F 6D 65 20 28 50 61 6C 6D monochrome (Palm
005C    74 6F 70 20 43 47 41 29 00                      top CGA).
0065                          L$14:
0065    33 32 30 78 32 30 30 20 34 20 63 6F 6C 6F 75 72 320x200 4 colour
0075    73 20 28 43 47 41 29 00                         s (CGA).
007D                          L$15:
007D    33 32 30 78 32 30 30 20 31 36 20 63 6F 6C 6F 75 320x200 16 colou
008D    72 73 20 28 43 6F 6D 70 6F 73 69 74 65 20 43 47 rs (Composite CG
009D    41 29 00                                        A).
00A0                          L$16:
00A0    36 34 30 78 32 30 30 20 31 36 20 63 6F 6C 6F 75 640x200 16 colou
00B0    72 73 20 28 45 47 41 29 00                      rs (EGA).
00B9                          L$17:
00B9    36 34 30 78 33 35 30 20 6D 6F 6E 6F 63 68 72 6F 640x350 monochro
00C9    6D 65 20 28 45 47 41 29 00                      me (EGA).
00D2                          L$18:
00D2    36 34 30 78 33 35 30 20 31 36 20 63 6F 6C 6F 75 640x350 16 colou
00E2    72 73 20 28 45 47 41 29 00                      rs (EGA).
00EB                          L$19:
00EB    36 34 30 78 34 38 30 20 6D 6F 6E 6F 63 68 72 6F 640x480 monochro
00FB    6D 65 20 28 56 47 41 29 00                      me (VGA).
0104                          L$20:
0104    36 34 30 78 34 38 30 20 31 36 20 63 6F 6C 6F 75 640x480 16 colou
0114    72 73 20 28 56 47 41 29 00                      rs (VGA).
011D                          L$21:
011D    33 32 30 78 32 30 30 20 32 35 36 20 63 6F 6C 6F 320x200 256 colo
012D    75 72 73 20 28 56 47 41 29 00                   urs (VGA).
0137                          L$22:
0137    37 32 30 78 33 34 38 20 6D 6F 6E 6F 63 68 72 6F 720x348 monochro
0147    6D 65 20 28 48 65 72 63 75 6C 65 73 29 00       me (Hercules).
0155                          L$23:
0155    36 34 30 78 34 30 30 20 6D 6F 6E 6F 63 68 72 6F 640x400 monochro
0165    6D 65 20 28 4F 6C 69 76 65 74 74 69 20 4D 32 34 me (Olivetti M24
0175    29 00                                           ).
0177                          L$24:
0177    36 34 30 78 34 30 30 20 6D 6F 6E 6F 63 68 72 6F 640x400 monochro
0187    6D 65 20 28 54 6F 73 68 69 62 61 20 54 33 31 30 me (Toshiba T310
0197    30 29 00                                        0).
019A                          L$25:
019A    32 34 30 78 31 32 38 20 6D 6F 6E 6F 63 68 72 6F 240x128 monochro
01AA    6D 65 20 28 48 50 20 39 35 4C 58 29 00          me (HP 95LX).
01B7                          L$26:
01B7    36 34 30 78 32 30 30 20 31 36 20 63 6F 6C 6F 75 640x200 16 colou
01C7    72 73 20 28 41 6D 73 74 72 61 64 20 50 43 31 35 rs (Amstrad PC15
01D7    31 32 29 00                                     12).
01DB                          L$27:
01DB    36 34 30 78 34 30 30 20 32 35 36 20 63 6F 6C 6F 640x400 256 colo
01EB    75 72 73 20 28 56 45 53 41 20 53 56 47 41 29 00 urs (VESA SVGA).
01FB                          L$28:
01FB    36 34 30 78 34 38 30 20 32 35 36 20 63 6F 6C 6F 640x480 256 colo
020B    75 72 73 20 28 56 45 53 41 20 53 56 47 41 29 00 urs (VESA SVGA).
021B                          L$29:
021B    38 30 30 78 36 30 30 20 32 35 36 20 63 6F 6C 6F 800x600 256 colo
022B    75 72 73 20 28 56 45 53 41 20 53 56 47 41 29 00 urs (VESA SVGA).
023B                          L$30:
023B    31 30 32 34 78 37 36 38 20 32 35 36 20 63 6F 6C 1024x768 256 col
024B    6F 75 72 73 20 28 56 45 53 41 20 53 56 47 41 29 ours (VESA SVGA)
025B    00                                              .

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
int far GetNumVideoModes()
			VidModes_TEXT		00000098
VideoModeInfo far * far ShowVideoModePicker( int )
			VidModes_TEXT		00000000
VideoModeInfo far VideoModeList[]
			_DATA			00000000
