Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\timer.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: timer_TEXT PARA USE16 0000016A bytes
0000                          void far Timer_tick_handler():
0000    50                        PUSH        AX 
0001    51                        PUSH        CX 
0002    52                        PUSH        DX 
0003    53                        PUSH        BX 
0004    54                        PUSH        SP 
0005    55                        PUSH        BP 
0006    56                        PUSH        SI 
0007    57                        PUSH        DI 
0008    1E                        PUSH        DS 
0009    06                        PUSH        ES 
000A    50                        PUSH        AX 
000B    50                        PUSH        AX 
000C    89 E5                     MOV         BP,SP 
000E    FC                        CLD         
000F    B8 00 00                  MOV         AX,DGROUP:CONST 
0012    8E D8                     MOV         DS,AX 
0014    A1 00 00                  MOV         AX,word ptr long unsigned volatile far Timer_CurrentTicks 
0017    A1 02 00                  MOV         AX,word ptr long unsigned volatile far Timer_CurrentTicks+0x2 
001A    83 06 00 00 01            ADD         word ptr long unsigned volatile far Timer_CurrentTicks,0x0001 
001F    83 16 02 00 00            ADC         word ptr long unsigned volatile far Timer_CurrentTicks+0x2,0x0000 
0024    31 C0                     XOR         AX,AX 
0026    BA 00 00                  MOV         DX,DGROUP:CONST 
0029                          L$1:
0029    8E DA                     MOV         DS,DX 
002B    3B 06 00 00               CMP         AX,word ptr short unsigned far activeTimers 
002F    73 14                     JAE         L$3 
0031    89 C6                     MOV         SI,AX 
0033    D1 E6                     SHL         SI,0x01 
0035    D1 E6                     SHL         SI,0x01 
0037    C5 9C 00 00               LDS         BX,dword ptr short unsigned far * far countdownTimers[][SI] 
003B    83 3F 00                  CMP         word ptr [BX],0x0000 
003E    76 02                     JBE         L$2 
0040    FF 0F                     DEC         word ptr [BX] 
0042                          L$2:
0042    40                        INC         AX 
0043    EB E4                     JMP         L$1 
0045                          L$3:
0045    A1 00 00                  MOV         AX,word ptr void (far * far Timer_old_tick_handler)() 
0048    8B 16 02 00               MOV         DX,word ptr void (far * far Timer_old_tick_handler)()+0x2 
004C    9A 00 00 00 00            CALL        _chain_intr_ 
0051    58                        POP         AX 
0052    58                        POP         AX 
0053    07                        POP         ES 
0054    1F                        POP         DS 
0055    5F                        POP         DI 
0056    5E                        POP         SI 
0057    5D                        POP         BP 
0058    5B                        POP         BX 
0059    5B                        POP         BX 
005A    5A                        POP         DX 
005B    59                        POP         CX 
005C    58                        POP         AX 
005D    CF                        IRET        

Routine Size: 94 bytes,    Routine Base: timer_TEXT + 0000

005E                          void far Timer_start():
005E    53                        PUSH        BX 
005F    51                        PUSH        CX 
0060    52                        PUSH        DX 
0061    56                        PUSH        SI 
0062    57                        PUSH        DI 
0063    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far timer_hooked,0x00 
0069    74 06                     JE          L$4 
006B    5F                        POP         DI 
006C    5E                        POP         SI 
006D    5A                        POP         DX 
006E    59                        POP         CX 
006F    5B                        POP         BX 
0070    CB                        RETF        
0071                          L$4:
0071    FA                        CLI         
0072    B8 1C 00                  MOV         AX,0x001c 
0075    9A 00 00 00 00            CALL        _dos_getvect_ 
007A    36 A3 00 00               MOV         word ptr SS:void (far * far Timer_old_tick_handler)(),AX 
007E    36 89 16 02 00            MOV         word ptr SS:void (far * far Timer_old_tick_handler)()+0x2,DX 
0083    BB 00 00                  MOV         BX,offset void far Timer_tick_handler() 
0086    B9 00 00                  MOV         CX,seg void far Timer_tick_handler() 
0089    B8 1C 00                  MOV         AX,0x001c 
008C    9A 00 00 00 00            CALL        _dos_setvect_ 
0091    36 C6 06 00 00 01         MOV         byte ptr SS:char unsigned far timer_hooked,0x01 
0097    FB                        STI         
0098    5F                        POP         DI 
0099    5E                        POP         SI 
009A    5A                        POP         DX 
009B    59                        POP         CX 
009C    5B                        POP         BX 
009D    CB                        RETF        

Routine Size: 64 bytes,    Routine Base: timer_TEXT + 005E

009E                          void far Timer_stop():
009E    53                        PUSH        BX 
009F    51                        PUSH        CX 
00A0    52                        PUSH        DX 
00A1    56                        PUSH        SI 
00A2    57                        PUSH        DI 
00A3    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far timer_hooked,0x00 
00A9    75 06                     JNE         L$5 
00AB    5F                        POP         DI 
00AC    5E                        POP         SI 
00AD    5A                        POP         DX 
00AE    59                        POP         CX 
00AF    5B                        POP         BX 
00B0    CB                        RETF        
00B1                          L$5:
00B1    FA                        CLI         
00B2    36 8B 1E 00 00            MOV         BX,word ptr SS:void (far * far Timer_old_tick_handler)() 
00B7    36 8B 0E 02 00            MOV         CX,word ptr SS:void (far * far Timer_old_tick_handler)()+0x2 
00BC    B8 1C 00                  MOV         AX,0x001c 
00BF    9A 00 00 00 00            CALL        _dos_setvect_ 
00C4    36 C6 06 00 00 00         MOV         byte ptr SS:char unsigned far timer_hooked,0x00 
00CA    FB                        STI         
00CB    5F                        POP         DI 
00CC    5E                        POP         SI 
00CD    5A                        POP         DX 
00CE    59                        POP         CX 
00CF    5B                        POP         BX 
00D0    CB                        RETF        
00D1    FC                        CLD         

Routine Size: 52 bytes,    Routine Base: timer_TEXT + 009E

00D2                          void far Timer_manageTimer( short unsigned far * ):
00D2    53                        PUSH        BX 
00D3    51                        PUSH        CX 
00D4    36 8B 0E 00 00            MOV         CX,word ptr SS:short unsigned far activeTimers 
00D9    83 F9 0A                  CMP         CX,0x000a 
00DC    72 08                     JB          L$6 
00DE    36 89 0E 00 00            MOV         word ptr SS:short unsigned far activeTimers,CX 
00E3    59                        POP         CX 
00E4    5B                        POP         BX 
00E5    CB                        RETF        
00E6                          L$6:
00E6    89 CB                     MOV         BX,CX 
00E8    D1 E3                     SHL         BX,0x01 
00EA    D1 E3                     SHL         BX,0x01 
00EC    36 89 87 00 00            MOV         word ptr SS:short unsigned far * far countdownTimers[][BX],AX 
00F1    36 89 97 02 00            MOV         word ptr SS:short unsigned far * far countdownTimers[]+0x2[BX],DX 
00F6    41                        INC         CX 
00F7    36 89 0E 00 00            MOV         word ptr SS:short unsigned far activeTimers,CX 
00FC    59                        POP         CX 
00FD    5B                        POP         BX 
00FE    CB                        RETF        
00FF    FC                        CLD         

Routine Size: 46 bytes,    Routine Base: timer_TEXT + 00D2

0100                          void far Timer_stopManagingTimer( short unsigned far * ):
0100    53                        PUSH        BX 
0101    51                        PUSH        CX 
0102    56                        PUSH        SI 
0103    57                        PUSH        DI 
0104    55                        PUSH        BP 
0105    89 E5                     MOV         BP,SP 
0107    50                        PUSH        AX 
0108    52                        PUSH        DX 
0109    FA                        CLI         
010A    31 C0                     XOR         AX,AX 
010C                          L$7:
010C    36 8B 16 00 00            MOV         DX,word ptr SS:short unsigned far activeTimers 
0111    89 D3                     MOV         BX,DX 
0113    43                        INC         BX 
0114    36 89 1E 00 00            MOV         word ptr SS:short unsigned far activeTimers,BX 
0119    39 D0                     CMP         AX,DX 
011B    73 44                     JAE         L$10 
011D    89 C3                     MOV         BX,AX 
011F    D1 E3                     SHL         BX,0x01 
0121    D1 E3                     SHL         BX,0x01 
0123    36 8B 97 00 00            MOV         DX,word ptr SS:short unsigned far * far countdownTimers[][BX] 
0128    36 8B 8F 02 00            MOV         CX,word ptr SS:short unsigned far * far countdownTimers[]+0x2[BX] 
012D    3B 4E FC                  CMP         CX,word ptr -0x4[BP] 
0130    75 05                     JNE         L$8 
0132    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
0135    74 03                     JE          L$9 
0137                          L$8:
0137    40                        INC         AX 
0138    EB D2                     JMP         L$7 
013A                          L$9:
013A    36 8B 16 00 00            MOV         DX,word ptr SS:short unsigned far activeTimers 
013F    89 D6                     MOV         SI,DX 
0141    D1 E6                     SHL         SI,0x01 
0143    D1 E6                     SHL         SI,0x01 
0145    36 8B 8C FC FF            MOV         CX,word ptr SS:short unsigned far * far countdownTimers[]-0x4[SI] 
014A    36 8B B4 FE FF            MOV         SI,word ptr SS:short unsigned far * far countdownTimers[]-0x2[SI] 
014F    36 89 8F 00 00            MOV         word ptr SS:short unsigned far * far countdownTimers[][BX],CX 
0154    36 89 B7 02 00            MOV         word ptr SS:short unsigned far * far countdownTimers[]+0x2[BX],SI 
0159    4A                        DEC         DX 
015A    36 89 16 00 00            MOV         word ptr SS:short unsigned far activeTimers,DX 
015F    EB D6                     JMP         L$8 
0161                          L$10:
0161    FB                        STI         
0162    89 EC                     MOV         SP,BP 
0164    5D                        POP         BP 
0165    5F                        POP         DI 
0166    5E                        POP         SI 
0167    59                        POP         CX 
0168    5B                        POP         BX 
0169    CB                        RETF        

Routine Size: 106 bytes,    Routine Base: timer_TEXT + 0100

No disassembly errors

List of external references

SYMBOL
-------
_chain_intr_		004D 
_dos_getvect_		0076 
_dos_setvect_		008D 00C0 
char unsigned far timer_hooked
			0066 0094 00A6 00C7 
long unsigned volatile far Timer_CurrentTicks
			0015 0018 001C 0021 
short unsigned far * far countdownTimers[]
			0039 00EF 00F4 0126 012B 0148 014D 0152 0157 
short unsigned far activeTimers
			002D 00D7 00E1 00FA 010F 0117 013D 015D 
void (far * far Timer_old_tick_handler)()
			0046 004A 007C 0081 00B5 00BA 
void far Timer_tick_handler()
			0084 0087 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS PARA USE16 00000034 bytes
0000                          long unsigned volatile far Timer_CurrentTicks:
0004                          char unsigned far timer_hooked:
0006                          short unsigned far * far countdownTimers[]:
002E                          short unsigned far activeTimers:
0030                          void (far * far Timer_old_tick_handler)():

BSS Size: 52 bytes

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
long unsigned volatile far Timer_CurrentTicks
			_BSS			00000000
void (far * far Timer_old_tick_handler)()
			_BSS			00000030
void far Timer_manageTimer( short unsigned far * )
			timer_TEXT		000000D2
void far Timer_start()	timer_TEXT		0000005E
void far Timer_stop()	timer_TEXT		0000009E
void far Timer_stopManagingTimer( short unsigned far * )
			timer_TEXT		00000100
void far Timer_tick_handler()
			timer_TEXT		00000000
