Module: IPASM
GROUP: 'DGROUP' _DATA

File contains no line numbers.
Segment: ipasm_TEXT WORD USE16 0000013B bytes
0000                          _ipchksum:
0000    55                        PUSH        BP 
0001    8B EC                     MOV         BP,SP 
0003    1E                        PUSH        DS 
0004    56                        PUSH        SI 
0005    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0008    8B CA                     MOV         CX,DX 
000A    D1 E9                     SHR         CX,0x01 
000C    33 DB                     XOR         BX,BX 
000E    FC                        CLD         
000F    C5 76 06                  LDS         SI,dword ptr 0x6[BP] 
0012    F8                        CLC         
0013                          L$1:
0013    AD                        LODSW       
0014    13 D8                     ADC         BX,AX 
0016    E2 FB                     LOOP        L$1 
0018    83 D3 00                  ADC         BX,0x0000 
001B    83 E2 01                  AND         DX,0x0001 
001E    74 08                     JE          L$2 
0020    AD                        LODSW       
0021    32 E4                     XOR         AH,AH 
0023    03 D8                     ADD         BX,AX 
0025    83 D3 00                  ADC         BX,0x0000 
0028                          L$2:
0028    F7 D3                     NOT         BX 
002A    8B C3                     MOV         AX,BX 
002C    5E                        POP         SI 
002D    1F                        POP         DS 
002E    5D                        POP         BP 
002F    CB                        RETF        

Routine Size: 48 bytes,    Routine Base: ipasm_TEXT + 0000

0030                          _ip_p_chksum:
0030    55                        PUSH        BP 
0031    8B EC                     MOV         BP,SP 
0033    1E                        PUSH        DS 
0034    56                        PUSH        SI 
0035    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
0038    33 DB                     XOR         BX,BX 
003A    FC                        CLD         
003B    F8                        CLC         
003C    C5 76 06                  LDS         SI,dword ptr 0x6[BP] 
003F    AD                        LODSW       
0040    03 D8                     ADD         BX,AX 
0042    AD                        LODSW       
0043    13 D8                     ADC         BX,AX 
0045    C5 76 0A                  LDS         SI,dword ptr 0xa[BP] 
0048    AD                        LODSW       
0049    13 D8                     ADC         BX,AX 
004B    AD                        LODSW       
004C    13 D8                     ADC         BX,AX 
004E    83 D3 00                  ADC         BX,0x0000 
0051    32 C9                     XOR         CL,CL 
0053    8A 6E 12                  MOV         CH,byte ptr 0x12[BP] 
0056    03 D9                     ADD         BX,CX 
0058    86 F2                     XCHG        DL,DH 
005A    13 DA                     ADC         BX,DX 
005C    83 D3 00                  ADC         BX,0x0000 
005F    86 F2                     XCHG        DL,DH 
0061    8B CA                     MOV         CX,DX 
0063    D1 E9                     SHR         CX,0x01 
0065    D1 E9                     SHR         CX,0x01 
0067    D1 E9                     SHR         CX,0x01 
0069    F8                        CLC         
006A    C5 76 0E                  LDS         SI,dword ptr 0xe[BP] 
006D                          L$3:
006D    AD                        LODSW       
006E    13 D8                     ADC         BX,AX 
0070    AD                        LODSW       
0071    13 D8                     ADC         BX,AX 
0073    AD                        LODSW       
0074    13 D8                     ADC         BX,AX 
0076    AD                        LODSW       
0077    13 D8                     ADC         BX,AX 
0079    E2 F2                     LOOP        L$3 
007B    83 D3 00                  ADC         BX,0x0000 
007E    8B CA                     MOV         CX,DX 
0080    D1 E9                     SHR         CX,0x01 
0082    83 E1 03                  AND         CX,0x0003 
0085    74 09                     JE          L$5 
0087    F8                        CLC         
0088                          L$4:
0088    AD                        LODSW       
0089    13 D8                     ADC         BX,AX 
008B    E2 FB                     LOOP        L$4 
008D    83 D3 00                  ADC         BX,0x0000 
0090                          L$5:
0090    83 E2 01                  AND         DX,0x0001 
0093    74 08                     JE          L$6 
0095    AD                        LODSW       
0096    32 E4                     XOR         AH,AH 
0098    03 D8                     ADD         BX,AX 
009A    83 D3 00                  ADC         BX,0x0000 
009D                          L$6:
009D    F7 D3                     NOT         BX 
009F    8B C3                     MOV         AX,BX 
00A1    5E                        POP         SI 
00A2    1F                        POP         DS 
00A3    5D                        POP         BP 
00A4    CB                        RETF        

Routine Size: 117 bytes,    Routine Base: ipasm_TEXT + 0030

00A5                          _ip_p_chksum2:
00A5    55                        PUSH        BP 
00A6    8B EC                     MOV         BP,SP 
00A8    1E                        PUSH        DS 
00A9    56                        PUSH        SI 
00AA    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
00AD    03 56 1A                  ADD         DX,word ptr 0x1a[BP] 
00B0    33 DB                     XOR         BX,BX 
00B2    FC                        CLD         
00B3    F8                        CLC         
00B4    C5 76 06                  LDS         SI,dword ptr 0x6[BP] 
00B7    AD                        LODSW       
00B8    03 D8                     ADD         BX,AX 
00BA    AD                        LODSW       
00BB    13 D8                     ADC         BX,AX 
00BD    C5 76 0A                  LDS         SI,dword ptr 0xa[BP] 
00C0    AD                        LODSW       
00C1    13 D8                     ADC         BX,AX 
00C3    AD                        LODSW       
00C4    13 D8                     ADC         BX,AX 
00C6    83 D3 00                  ADC         BX,0x0000 
00C9    32 C9                     XOR         CL,CL 
00CB    8A 6E 12                  MOV         CH,byte ptr 0x12[BP] 
00CE    03 D9                     ADD         BX,CX 
00D0    86 F2                     XCHG        DL,DH 
00D2    13 DA                     ADC         BX,DX 
00D4    83 D3 00                  ADC         BX,0x0000 
00D7    86 F2                     XCHG        DL,DH 
00D9    8B 4E 14                  MOV         CX,word ptr 0x14[BP] 
00DC    D1 E9                     SHR         CX,0x01 
00DE    D1 E9                     SHR         CX,0x01 
00E0    F8                        CLC         
00E1    C5 76 0E                  LDS         SI,dword ptr 0xe[BP] 
00E4                          L$7:
00E4    AD                        LODSW       
00E5    13 D8                     ADC         BX,AX 
00E7    AD                        LODSW       
00E8    13 D8                     ADC         BX,AX 
00EA    E2 F8                     LOOP        L$7 
00EC    83 D3 00                  ADC         BX,0x0000 
00EF    C5 76 16                  LDS         SI,dword ptr 0x16[BP] 
00F2    8B 4E 1A                  MOV         CX,word ptr 0x1a[BP] 
00F5    8B D1                     MOV         DX,CX 
00F7    83 F9 08                  CMP         CX,0x0008 
00FA    72 18                     JB          L$9 
00FC    D1 E9                     SHR         CX,0x01 
00FE    D1 E9                     SHR         CX,0x01 
0100    D1 E9                     SHR         CX,0x01 
0102    F8                        CLC         
0103                          L$8:
0103    AD                        LODSW       
0104    13 D8                     ADC         BX,AX 
0106    AD                        LODSW       
0107    13 D8                     ADC         BX,AX 
0109    AD                        LODSW       
010A    13 D8                     ADC         BX,AX 
010C    AD                        LODSW       
010D    13 D8                     ADC         BX,AX 
010F    E2 F2                     LOOP        L$8 
0111    83 D3 00                  ADC         BX,0x0000 
0114                          L$9:
0114    8B CA                     MOV         CX,DX 
0116    D1 E9                     SHR         CX,0x01 
0118    83 E1 03                  AND         CX,0x0003 
011B    74 09                     JE          L$11 
011D    F8                        CLC         
011E                          L$10:
011E    AD                        LODSW       
011F    13 D8                     ADC         BX,AX 
0121    E2 FB                     LOOP        L$10 
0123    83 D3 00                  ADC         BX,0x0000 
0126                          L$11:
0126    83 E2 01                  AND         DX,0x0001 
0129    74 08                     JE          L$12 
012B    AD                        LODSW       
012C    32 E4                     XOR         AH,AH 
012E    03 D8                     ADD         BX,AX 
0130    83 D3 00                  ADC         BX,0x0000 
0133                          L$12:
0133    F7 D3                     NOT         BX 
0135    8B C3                     MOV         AX,BX 
0137    5E                        POP         SI 
0138    1F                        POP         DS 
0139    5D                        POP         BP 
013A    CB                        RETF        

Routine Size: 150 bytes,    Routine Base: ipasm_TEXT + 00A5

No disassembly errors

List of external references

SYMBOL
-------

Segment: _DATA WORD USE16 00000000 bytes

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
_ip_p_chksum		ipasm_TEXT		00000030
_ip_p_chksum2		ipasm_TEXT		000000A5
_ipchksum		ipasm_TEXT		00000000
