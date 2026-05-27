Module: F:\DOS\MICROWEB\dev\src\DOS\XMS.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: XMS_TEXT BYTE USE16 0000031A bytes
0000                          void far XMSManager::Init():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    55                        PUSH        BP 
0005    89 E5                     MOV         BP,SP 
0007    83 EC 16                  SUB         SP,0x0016 
000A    89 C6                     MOV         SI,AX 
000C    89 D7                     MOV         DI,DX 
000E    8E DA                     MOV         DS,DX 
0010    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0015    C7 44 08 00 00            MOV         word ptr 0x8[SI],0x0000 
001A    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
001F    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0024    C6 04 00                  MOV         byte ptr [SI],0x00 
0027    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
002C    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
0031    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
0036    C7 46 EA 00 43            MOV         word ptr -0x16[BP],0x4300 
003B    8D 56 EA                  LEA         DX,-0x16[BP] 
003E    16                        PUSH        SS 
003F    52                        PUSH        DX 
0040    8C D1                     MOV         CX,SS 
0042    8D 5E EA                  LEA         BX,-0x16[BP] 
0045    B8 2F 00                  MOV         AX,0x002f 
0048    9A 00 00 00 00            CALL        int86_ 
004D    80 7E EA 80               CMP         byte ptr -0x16[BP],0x80 
0051    75 46                     JNE         L$2 
0053    C7 46 EA 10 43            MOV         word ptr -0x16[BP],0x4310 
0058    8D 56 F8                  LEA         DX,-0x8[BP] 
005B    16                        PUSH        SS 
005C    52                        PUSH        DX 
005D    8D 56 EA                  LEA         DX,-0x16[BP] 
0060    16                        PUSH        SS 
0061    52                        PUSH        DX 
0062    8C D1                     MOV         CX,SS 
0064    8D 5E EA                  LEA         BX,-0x16[BP] 
0067    B8 2F 00                  MOV         AX,0x002f 
006A    9A 00 00 00 00            CALL        int86x_ 
006F    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0072    36 A3 00 00               MOV         word ptr SS:void (far * far XMSEntry)(),AX 
0076    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0079    36 A3 02 00               MOV         word ptr SS:void (far * far XMSEntry)()+0x2,AX 
007D    85 C0                     TEST        AX,AX 
007F    75 06                     JNE         L$1 
0081    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
0085    74 12                     JE          L$2 
0087                          L$1:
0087    B4 08                     MOV         AH,0x08 
0089    FF 1E 00 00               CALL        dword ptr void (far * far XMSEntry)() 
008D    89 C1                     MOV         CX,AX 
008F    3D 00 40                  CMP         AX,0x4000 
0092    76 08                     JBE         L$3 
0094    B9 00 40                  MOV         CX,0x4000 
0097    EB 07                     JMP         L$4 
0099                          L$2:
0099    E9 76 00                  JMP         L$11 
009C                          L$3:
009C    85 C0                     TEST        AX,AX 
009E    76 F9                     JBE         L$2 
00A0                          L$4:
00A0    89 CA                     MOV         DX,CX 
00A2    B4 09                     MOV         AH,0x09 
00A4    FF 1E 00 00               CALL        dword ptr void (far * far XMSEntry)() 
00A8    83 F8 01                  CMP         AX,0x0001 
00AB    74 02                     JE          L$5 
00AD    33 D2                     XOR         DX,DX 
00AF                          L$5:
00AF    8E DF                     MOV         DS,DI 
00B1    89 54 0E                  MOV         word ptr 0xe[SI],DX 
00B4    85 D2                     TEST        DX,DX 
00B6    74 5A                     JE          L$11 
00B8    89 C8                     MOV         AX,CX 
00BA    31 D2                     XOR         DX,DX 
00BC    B9 0A 00                  MOV         CX,0x000a 
00BF                          L$6:
00BF    D1 E0                     SHL         AX,0x01 
00C1    D1 D2                     RCL         DX,0x01 
00C3    E2 FA                     LOOP        L$6 
00C5    89 44 02                  MOV         word ptr 0x2[SI],AX 
00C8    89 54 04                  MOV         word ptr 0x4[SI],DX 
00CB    B8 00 10                  MOV         AX,0x1000 
00CE    9A 00 00 00 00            CALL        malloc_ 
00D3    8E DF                     MOV         DS,DI 
00D5    89 44 0A                  MOV         word ptr 0xa[SI],AX 
00D8    89 54 0C                  MOV         word ptr 0xc[SI],DX 
00DB    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
00DE    85 D2                     TEST        DX,DX 
00E0    75 04                     JNE         L$7 
00E2    85 C0                     TEST        AX,AX 
00E4    74 04                     JE          L$8 
00E6                          L$7:
00E6    B0 01                     MOV         AL,0x01 
00E8    EB 02                     JMP         L$9 
00EA                          L$8:
00EA    30 C0                     XOR         AL,AL 
00EC                          L$9:
00EC    8E DF                     MOV         DS,DI 
00EE    88 04                     MOV         byte ptr [SI],AL 
00F0    84 C0                     TEST        AL,AL 
00F2    75 1E                     JNE         L$11 
00F4    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
00F7    85 D2                     TEST        DX,DX 
00F9    74 06                     JE          L$10 
00FB    B4 0A                     MOV         AH,0x0a 
00FD    FF 1E 00 00               CALL        dword ptr void (far * far XMSEntry)() 
0101                          L$10:
0101    8E DF                     MOV         DS,DI 
0103    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
0108    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
010D    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0112                          L$11:
0112    89 EC                     MOV         SP,BP 
0114    5D                        POP         BP 
0115    5F                        POP         DI 
0116                          L$12:
0116    5E                        POP         SI 
0117    59                        POP         CX 
0118    5B                        POP         BX 
0119    CB                        RETF        

Routine Size: 282 bytes,    Routine Base: XMS_TEXT + 0000

011A                          void far XMSManager::Reset():
011A    53                        PUSH        BX 
011B    89 C3                     MOV         BX,AX 
011D    8E DA                     MOV         DS,DX 
011F    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0124    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
0129    5B                        POP         BX 
012A    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: XMS_TEXT + 011A

012B                          void far XMSManager::Shutdown():
012B    53                        PUSH        BX 
012C    51                        PUSH        CX 
012D    56                        PUSH        SI 
012E    89 C6                     MOV         SI,AX 
0130    89 D1                     MOV         CX,DX 
0132    8E DA                     MOV         DS,DX 
0134    80 3C 00                  CMP         byte ptr [SI],0x00 
0137    74 0D                     JE          L$13 
0139    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
013C    85 D2                     TEST        DX,DX 
013E    74 06                     JE          L$13 
0140    B4 0A                     MOV         AH,0x0a 
0142    FF 1E 00 00               CALL        dword ptr void (far * far XMSEntry)() 
0146                          L$13:
0146    8E D9                     MOV         DS,CX 
0148    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
014B    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
014E    85 C0                     TEST        AX,AX 
0150    75 04                     JNE         L$14 
0152    85 D2                     TEST        DX,DX 
0154    74 16                     JE          L$15 
0156                          L$14:
0156    89 D0                     MOV         AX,DX 
0158    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
015B    9A 00 00 00 00            CALL        free_ 
0160    8E D9                     MOV         DS,CX 
0162    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
0167    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
016C                          L$15:
016C    8E D9                     MOV         DS,CX 
016E    C6 04 00                  MOV         byte ptr [SI],0x00 
0171    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
0176    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
017B    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0180    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0185    C7 44 08 00 00            MOV         word ptr 0x8[SI],0x0000 
018A    EB 8A                     JMP         L$12 

Routine Size: 97 bytes,    Routine Base: XMS_TEXT + 012B

018C                          MemBlockHandle far XMSManager::Allocate( int unsigned ):
018C    57                        PUSH        DI 
018D    55                        PUSH        BP 
018E    89 E5                     MOV         BP,SP 
0190    83 EC 0C                  SUB         SP,0x000c 
0193    56                        PUSH        SI 
0194    89 C6                     MOV         SI,AX 
0196    8E DA                     MOV         DS,DX 
0198    30 C0                     XOR         AL,AL 
019A    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
019D    83 C3 03                  ADD         BX,0x0003 
01A0    80 E3 FC                  AND         BL,0xfc 
01A3    81 FB 00 10               CMP         BX,0x1000 
01A7    73 60                     JAE         L$17 
01A9    30 E4                     XOR         AH,AH 
01AB    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
01AE    01 DA                     ADD         DX,BX 
01B0    89 56 FC                  MOV         word ptr -0x4[BP],DX 
01B3    8B 54 08                  MOV         DX,word ptr 0x8[SI] 
01B6    11 C2                     ADC         DX,AX 
01B8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
01BB    3B 54 04                  CMP         DX,word ptr 0x4[SI] 
01BE    7C 0A                     JL          L$16 
01C0    75 47                     JNE         L$17 
01C2    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
01C5    3B 44 02                  CMP         AX,word ptr 0x2[SI] 
01C8    73 3F                     JAE         L$17 
01CA                          L$16:
01CA    C6 46 F4 03               MOV         byte ptr -0xc[BP],0x03 
01CE    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
01D1    8B 54 08                  MOV         DX,word ptr 0x8[SI] 
01D4    D1 FA                     SAR         DX,0x01 
01D6    D1 D8                     RCR         AX,0x01 
01D8    D1 FA                     SAR         DX,0x01 
01DA    D1 D8                     RCR         AX,0x01 
01DC    83 E2 3F                  AND         DX,0x003f 
01DF    C7 46 F5 00 00            MOV         word ptr -0xb[BP],0x0000 
01E4    80 66 F7 C0               AND         byte ptr -0x9[BP],0xc0 
01E8    89 46 F5                  MOV         word ptr -0xb[BP],AX 
01EB    09 56 F7                  OR          word ptr -0x9[BP],DX 
01EE    D1 EB                     SHR         BX,0x01 
01F0    D1 EB                     SHR         BX,0x01 
01F2    80 E7 03                  AND         BH,0x03 
01F5    81 66 F9 00 FC            AND         word ptr -0x7[BP],0xfc00 
01FA    09 5E F9                  OR          word ptr -0x7[BP],BX 
01FD    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0200    89 44 06                  MOV         word ptr 0x6[SI],AX 
0203    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0206    89 44 08                  MOV         word ptr 0x8[SI],AX 
0209                          L$17:
0209    16                        PUSH        SS 
020A    07                        POP         ES 
020B    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
020E    16                        PUSH        SS 
020F    1F                        POP         DS 
0210    8D 76 F4                  LEA         SI,-0xc[BP] 
0213    A5                        MOVSW       
0214    A5                        MOVSW       
0215    A5                        MOVSW       
0216    A4                        MOVSB       
0217    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
021A    89 EC                     MOV         SP,BP 
021C    5D                        POP         BP 
021D    5F                        POP         DI 
021E    CB                        RETF        

Routine Size: 147 bytes,    Routine Base: XMS_TEXT + 018C

021F                          void far * far XMSManager::MapBlock( MemBlockHandle far & ):
021F    56                        PUSH        SI 
0220    57                        PUSH        DI 
0221    55                        PUSH        BP 
0222    89 E5                     MOV         BP,SP 
0224    50                        PUSH        AX 
0225    52                        PUSH        DX 
0226    8E D9                     MOV         DS,CX 
0228    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
022B    80 E4 03                  AND         AH,0x03 
022E    D1 E0                     SHL         AX,0x01 
0230    D1 E0                     SHL         AX,0x01 
0232    36 A3 00 00               MOV         word ptr SS:XMSMove far g_XMSMove,AX 
0236    31 C0                     XOR         AX,AX 
0238    36 A3 02 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x2,AX 
023C    36 A3 0A 00               MOV         word ptr SS:XMSMove far g_XMSMove+0xa,AX 
0240    8E C2                     MOV         ES,DX 
0242    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
0245    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
0249    26 8B 54 0C               MOV         DX,word ptr ES:0xc[SI] 
024D    36 A3 0C 00               MOV         word ptr SS:XMSMove far g_XMSMove+0xc,AX 
0251    36 89 16 0E 00            MOV         word ptr SS:XMSMove far g_XMSMove+0xe,DX 
0256    26 8B 44 0E               MOV         AX,word ptr ES:0xe[SI] 
025A    36 A3 04 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x4,AX 
025E    8B 47 01                  MOV         AX,word ptr 0x1[BX] 
0261    8B 5F 03                  MOV         BX,word ptr 0x3[BX] 
0264    89 DA                     MOV         DX,BX 
0266    30 FE                     XOR         DH,BH 
0268    80 E2 3F                  AND         DL,0x3f 
026B    D1 E0                     SHL         AX,0x01 
026D    D1 D2                     RCL         DX,0x01 
026F    D1 E0                     SHL         AX,0x01 
0271    D1 D2                     RCL         DX,0x01 
0273    36 A3 06 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x6,AX 
0277    36 89 16 08 00            MOV         word ptr SS:XMSMove far g_XMSMove+0x8,DX 
027C    B8 00 00                  MOV         AX,seg void (far * far XMSEntry)() 
027F    8E C0                     MOV         ES,AX 
0281    BB 00 00                  MOV         BX,offset void (far * far XMSEntry)() 
0284    1E                        PUSH        DS 
0285    BE 00 00                  MOV         SI,offset XMSMove far g_XMSMove 
0288    B8 00 00                  MOV         AX,seg XMSMove far g_XMSMove 
028B    8E D8                     MOV         DS,AX 
028D    B4 0B                     MOV         AH,0x0b 
028F    26 FF 1F                  CALL        dword ptr ES:[BX] 
0292    1F                        POP         DS 
0293    85 C0                     TEST        AX,AX 
0295    74 0E                     JE          L$18 
0297    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
029A    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
029D    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
02A0    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
02A3    EB 02                     JMP         L$19 
02A5                          L$18:
02A5    31 D2                     XOR         DX,DX 
02A7                          L$19:
02A7    89 EC                     MOV         SP,BP 
02A9    5D                        POP         BP 
02AA    5F                        POP         DI 
02AB    5E                        POP         SI 
02AC    CB                        RETF        

Routine Size: 142 bytes,    Routine Base: XMS_TEXT + 021F

02AD                          void far XMSManager::Commit( MemBlockHandle far & ):
02AD    56                        PUSH        SI 
02AE    57                        PUSH        DI 
02AF    89 C6                     MOV         SI,AX 
02B1    8E C2                     MOV         ES,DX 
02B3    8E D9                     MOV         DS,CX 
02B5    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
02B8    80 E4 03                  AND         AH,0x03 
02BB    D1 E0                     SHL         AX,0x01 
02BD    D1 E0                     SHL         AX,0x01 
02BF    36 A3 00 00               MOV         word ptr SS:XMSMove far g_XMSMove,AX 
02C3    31 C0                     XOR         AX,AX 
02C5    36 A3 02 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x2,AX 
02C9    36 A3 04 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x4,AX 
02CD    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
02D1    26 8B 54 0C               MOV         DX,word ptr ES:0xc[SI] 
02D5    36 A3 06 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x6,AX 
02D9    36 89 16 08 00            MOV         word ptr SS:XMSMove far g_XMSMove+0x8,DX 
02DE    26 8B 44 0E               MOV         AX,word ptr ES:0xe[SI] 
02E2    36 A3 0A 00               MOV         word ptr SS:XMSMove far g_XMSMove+0xa,AX 
02E6    8B 47 01                  MOV         AX,word ptr 0x1[BX] 
02E9    8B 57 03                  MOV         DX,word ptr 0x3[BX] 
02EC    83 E2 3F                  AND         DX,0x003f 
02EF    D1 E0                     SHL         AX,0x01 
02F1    D1 D2                     RCL         DX,0x01 
02F3    D1 E0                     SHL         AX,0x01 
02F5    D1 D2                     RCL         DX,0x01 
02F7    36 A3 0C 00               MOV         word ptr SS:XMSMove far g_XMSMove+0xc,AX 
02FB    36 89 16 0E 00            MOV         word ptr SS:XMSMove far g_XMSMove+0xe,DX 
0300    B8 00 00                  MOV         AX,seg void (far * far XMSEntry)() 
0303    8E C0                     MOV         ES,AX 
0305    BB 00 00                  MOV         BX,offset void (far * far XMSEntry)() 
0308    1E                        PUSH        DS 
0309    BE 00 00                  MOV         SI,offset XMSMove far g_XMSMove 
030C    B8 00 00                  MOV         AX,seg XMSMove far g_XMSMove 
030F    8E D8                     MOV         DS,AX 
0311    B4 0B                     MOV         AH,0x0b 
0313    26 FF 1F                  CALL        dword ptr ES:[BX] 
0316    1F                        POP         DS 
0317    5F                        POP         DI 
0318    5E                        POP         SI 
0319    CB                        RETF        

Routine Size: 109 bytes,    Routine Base: XMS_TEXT + 02AD

No disassembly errors

List of external references

SYMBOL
-------
free_			015C 
int86_			0049 
int86x_			006B 
malloc_			00CF 
void (far * far XMSEntry)()
			0074 007B 008B 00A6 00FF 0144 027D 0282 0301 0306 
XMSMove far g_XMSMove	0234 023A 023E 024F 0254 025C 0275 027A 0286 0289 02C1 02C7 02CB 02D7 02DC 02E4 02F9 02FE 030A 030D 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS WORD USE16 00000014 bytes
0000                          XMSMove far g_XMSMove:
0010                          void (far * far XMSEntry)():

BSS Size: 20 bytes

Segment: XMS_DATA1 BYTE USE16 000000CE bytes
0000    58 4D 53 20 69 6E 69 74 20 6F 6B 20 68 61 6E 64 XMS init ok hand
0010    6C 65 3D 25 75 20 74 6F 74 61 6C 3D 25 6C 64 20 le=%u total=%ld 
0020    62 75 66 66 65 72 3D 25 70 00 58 4D 53 20 69 6E buffer=%p.XMS in
0030    69 74 20 62 75 66 66 65 72 2D 66 61 69 6C 2F 66 it buffer-fail/f
0040    72 65 65 20 68 61 6E 64 6C 65 3D 25 75 00 58 4D ree handle=%u.XM
0050    53 20 69 6E 69 74 20 75 6E 61 76 61 69 6C 61 62 S init unavailab
0060    6C 65 00 58 4D 53 20 72 65 73 65 74 20 75 73 65 le.XMS reset use
0070    64 3D 25 6C 64 2F 25 6C 64 00 58 4D 53 20 73 68 d=%ld/%ld.XMS sh
0080    75 74 64 6F 77 6E 2F 66 72 65 65 20 68 61 6E 64 utdown/free hand
0090    6C 65 3D 25 75 20 75 73 65 64 3D 25 6C 64 2F 25 le=%u used=%ld/%
00A0    6C 64 20 62 75 66 66 65 72 3D 25 70 00 58 4D 53 ld buffer=%p.XMS
00B0    20 73 68 75 74 64 6F 77 6E 2F 66 72 65 65 20 64  shutdown/free d
00C0    6F 6E 65 20 68 61 6E 64 6C 65 3D 25 75 00       one handle=%u.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
MemBlockHandle far XMSManager::Allocate( int unsigned )
			XMS_TEXT		0000018C
void (far * far XMSEntry)()
			_BSS			00000010
void far * far XMSManager::MapBlock( MemBlockHandle far & )
			XMS_TEXT		0000021F
void far XMSManager::Commit( MemBlockHandle far & )
			XMS_TEXT		000002AD
void far XMSManager::Init()
			XMS_TEXT		00000000
void far XMSManager::Reset()
			XMS_TEXT		0000011A
void far XMSManager::Shutdown()
			XMS_TEXT		0000012B
