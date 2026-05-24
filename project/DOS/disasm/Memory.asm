Module: F:\DOS\MICROWEB\dev\src\Memory\Memory.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS,XIB,XI,XIE

File contains no line numbers.
Segment: Memory_TEXT BYTE USE16 0000035C bytes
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
004A    B8 00 00                  MOV         AX,offset L$21 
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

006B                          void far MemoryDebugLogSetEnabled( bool ):
006B    53                        PUSH        BX 
006C    51                        PUSH        CX 
006D    52                        PUSH        DX 
006E    36 80 3E 00 00 00         CMP         byte ptr SS:bool far memoryDebugLogEnabled,0x00 
0074    74 04                     JE          L$1 
0076    B4 01                     MOV         AH,0x01 
0078    EB 02                     JMP         L$2 
007A                          L$1:
007A    30 E4                     XOR         AH,AH 
007C                          L$2:
007C    88 E2                     MOV         DL,AH 
007E    84 C0                     TEST        AL,AL 
0080    74 04                     JE          L$3 
0082    B4 01                     MOV         AH,0x01 
0084    EB 02                     JMP         L$4 
0086                          L$3:
0086    30 E4                     XOR         AH,AH 
0088                          L$4:
0088    36 88 26 00 00            MOV         byte ptr SS:bool far memoryDebugLogEnabled,AH 
008D    84 C0                     TEST        AL,AL 
008F    74 59                     JE          L$7 
0091    84 D2                     TEST        DL,DL 
0093    75 55                     JNE         L$7 
0095    BB 24 01                  MOV         BX,offset L$29 
0098    B9 00 00                  MOV         CX,Memory_DATA3 
009B    B8 26 01                  MOV         AX,offset L$30 
009E    89 CA                     MOV         DX,CX 
00A0    9A 00 00 00 00            CALL        fopen_ 
00A5    89 D1                     MOV         CX,DX 
00A7    89 C2                     MOV         DX,AX 
00A9    89 CB                     MOV         BX,CX 
00AB    85 C9                     TEST        CX,CX 
00AD    75 18                     JNE         L$5 
00AF    85 C0                     TEST        AX,AX 
00B1    75 14                     JNE         L$5 
00B3    BB 34 01                  MOV         BX,offset L$31 
00B6    B9 00 00                  MOV         CX,Memory_DATA3 
00B9    B8 36 01                  MOV         AX,offset L$32 
00BC    89 CA                     MOV         DX,CX 
00BE    9A 00 00 00 00            CALL        fopen_ 
00C3    89 D3                     MOV         BX,DX 
00C5    89 C2                     MOV         DX,AX 
00C7                          L$5:
00C7    85 DB                     TEST        BX,BX 
00C9    75 04                     JNE         L$6 
00CB    85 D2                     TEST        DX,DX 
00CD    74 1B                     JE          L$7 
00CF                          L$6:
00CF    B8 00 00                  MOV         AX,Memory_DATA3 
00D2    50                        PUSH        AX 
00D3    B8 41 01                  MOV         AX,offset L$33 
00D6    50                        PUSH        AX 
00D7    53                        PUSH        BX 
00D8    52                        PUSH        DX 
00D9    9A 00 00 00 00            CALL        fprintf_ 
00DE    83 C4 08                  ADD         SP,0x0008 
00E1    89 D0                     MOV         AX,DX 
00E3    89 DA                     MOV         DX,BX 
00E5    9A 00 00 00 00            CALL        fclose_ 
00EA                          L$7:
00EA    5A                        POP         DX 
00EB    59                        POP         CX 
00EC    5B                        POP         BX 
00ED    CB                        RETF        

Routine Size: 131 bytes,    Routine Base: Memory_TEXT + 006B

00EE                          void far MemoryDebugLogEnableFromArgs( int, char far * far * ):
00EE    52                        PUSH        DX 
00EF    56                        PUSH        SI 
00F0    57                        PUSH        DI 
00F1    55                        PUSH        BP 
00F2    89 E5                     MOV         BP,SP 
00F4    50                        PUSH        AX 
00F5    50                        PUSH        AX 
00F6    53                        PUSH        BX 
00F7    51                        PUSH        CX 
00F8    BF 01 00                  MOV         DI,0x0001 
00FB    EB 01                     JMP         L$9 
00FD                          L$8:
00FD    47                        INC         DI 
00FE                          L$9:
00FE    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
0101    7C 03                     JL          L$10 
0103    E9 93 00                  JMP         L$12 
0106                          L$10:
0106    89 F8                     MOV         AX,DI 
0108    D1 E0                     SHL         AX,0x01 
010A    D1 E0                     SHL         AX,0x01 
010C    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
010F    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0112    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0115    01 C6                     ADD         SI,AX 
0117    8E DB                     MOV         DS,BX 
0119    8B 04                     MOV         AX,word ptr [SI] 
011B    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
011E    BB 51 01                  MOV         BX,offset L$34 
0121    B9 00 00                  MOV         CX,Memory_DATA3 
0124    9A 00 00 00 00            CALL        stricmp_ 
0129    85 C0                     TEST        AX,AX 
012B    74 45                     JE          L$11 
012D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0130    8B 04                     MOV         AX,word ptr [SI] 
0132    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0135    BB 58 01                  MOV         BX,offset L$35 
0138    B9 00 00                  MOV         CX,Memory_DATA3 
013B    9A 00 00 00 00            CALL        stricmp_ 
0140    85 C0                     TEST        AX,AX 
0142    74 2E                     JE          L$11 
0144    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0147    8B 04                     MOV         AX,word ptr [SI] 
0149    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
014C    BB 62 01                  MOV         BX,offset L$36 
014F    B9 00 00                  MOV         CX,Memory_DATA3 
0152    9A 00 00 00 00            CALL        stricmp_ 
0157    85 C0                     TEST        AX,AX 
0159    74 17                     JE          L$11 
015B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
015E    8B 04                     MOV         AX,word ptr [SI] 
0160    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0163    BB 6A 01                  MOV         BX,offset L$37 
0166    B9 00 00                  MOV         CX,Memory_DATA3 
0169    9A 00 00 00 00            CALL        stricmp_ 
016E    85 C0                     TEST        AX,AX 
0170    75 8B                     JNE         L$8 
0172                          L$11:
0172    B8 01 00                  MOV         AX,0x0001 
0175    0E                        PUSH        CS 
0176    E8 00 00                  CALL        void far MemoryDebugLogSetEnabled( bool ) 
0179    89 FB                     MOV         BX,DI 
017B    D1 E3                     SHL         BX,0x01 
017D    D1 E3                     SHL         BX,0x01 
017F    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0182    03 5E FA                  ADD         BX,word ptr -0x6[BP] 
0185    FF 77 02                  PUSH        word ptr 0x2[BX] 
0188    FF 37                     PUSH        word ptr [BX] 
018A    B8 00 00                  MOV         AX,Memory_DATA3 
018D    50                        PUSH        AX 
018E    B8 73 01                  MOV         AX,offset L$38 
0191    50                        PUSH        AX 
0192    0E                        PUSH        CS 
0193    E8 00 00                  CALL        void far MemoryDebugLog( char const far *, ... ) 
0196    83 C4 08                  ADD         SP,0x0008 
0199                          L$12:
0199    89 EC                     MOV         SP,BP 
019B    5D                        POP         BP 
019C    5F                        POP         DI 
019D    5E                        POP         SI 
019E    5A                        POP         DX 
019F    CB                        RETF        

Routine Size: 178 bytes,    Routine Base: Memory_TEXT + 00EE

01A0                          bool far MemoryDebugLogIsEnabled():
01A0    36 A0 00 00               MOV         AL,byte ptr SS:bool far memoryDebugLogEnabled 
01A4    84 C0                     TEST        AL,AL 
01A6    74 02                     JE          L$13 
01A8    B0 01                     MOV         AL,0x01 
01AA                          L$13:
01AA    CB                        RETF        

Routine Size: 11 bytes,    Routine Base: Memory_TEXT + 01A0

01AB                          void far MemoryDebugLog( char const far *, ... ):
01AB    53                        PUSH        BX 
01AC    51                        PUSH        CX 
01AD    52                        PUSH        DX 
01AE    56                        PUSH        SI 
01AF    57                        PUSH        DI 
01B0    55                        PUSH        BP 
01B1    89 E5                     MOV         BP,SP 
01B3    50                        PUSH        AX 
01B4    50                        PUSH        AX 
01B5    36 80 3E 00 00 00         CMP         byte ptr SS:bool far memoryDebugLogEnabled,0x00 
01BB    75 03                     JNE         L$14 
01BD    E9 78 00                  JMP         L$17 
01C0                          L$14:
01C0    BB 94 01                  MOV         BX,offset L$39 
01C3    B9 00 00                  MOV         CX,Memory_DATA3 
01C6    B8 96 01                  MOV         AX,offset L$40 
01C9    89 CA                     MOV         DX,CX 
01CB    9A 00 00 00 00            CALL        fopen_ 
01D0    89 C7                     MOV         DI,AX 
01D2    89 D6                     MOV         SI,DX 
01D4    85 D2                     TEST        DX,DX 
01D6    75 18                     JNE         L$15 
01D8    85 C0                     TEST        AX,AX 
01DA    75 14                     JNE         L$15 
01DC    BB A4 01                  MOV         BX,offset L$41 
01DF    B9 00 00                  MOV         CX,Memory_DATA3 
01E2    B8 A6 01                  MOV         AX,offset L$42 
01E5    89 CA                     MOV         DX,CX 
01E7    9A 00 00 00 00            CALL        fopen_ 
01EC    89 D6                     MOV         SI,DX 
01EE    89 C7                     MOV         DI,AX 
01F0                          L$15:
01F0    85 F6                     TEST        SI,SI 
01F2    75 04                     JNE         L$16 
01F4    85 FF                     TEST        DI,DI 
01F6    74 40                     JE          L$17 
01F8                          L$16:
01F8    8D 5E 14                  LEA         BX,0x14[BP] 
01FB    89 5E FC                  MOV         word ptr -0x4[BP],BX 
01FE    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
0201    8D 5E FC                  LEA         BX,-0x4[BP] 
0204    16                        PUSH        SS 
0205    53                        PUSH        BX 
0206    8B 5E 10                  MOV         BX,word ptr 0x10[BP] 
0209    8B 4E 12                  MOV         CX,word ptr 0x12[BP] 
020C    89 F8                     MOV         AX,DI 
020E    89 F2                     MOV         DX,SI 
0210    9A 00 00 00 00            CALL        vfprintf_ 
0215    31 C0                     XOR         AX,AX 
0217    89 46 FC                  MOV         word ptr -0x4[BP],AX 
021A    89 46 FE                  MOV         word ptr -0x2[BP],AX 
021D    B8 00 00                  MOV         AX,Memory_DATA3 
0220    50                        PUSH        AX 
0221    B8 B1 01                  MOV         AX,offset L$43 
0224    50                        PUSH        AX 
0225    56                        PUSH        SI 
0226    57                        PUSH        DI 
0227    9A 00 00 00 00            CALL        fprintf_ 
022C    83 C4 08                  ADD         SP,0x0008 
022F    89 F8                     MOV         AX,DI 
0231    89 F2                     MOV         DX,SI 
0233    9A 00 00 00 00            CALL        fclose_ 
0238                          L$17:
0238    89 EC                     MOV         SP,BP 
023A    5D                        POP         BP 
023B    5F                        POP         DI 
023C    5E                        POP         SI 
023D    E9 AA FE                  JMP         L$7 

Routine Size: 149 bytes,    Routine Base: Memory_TEXT + 01AB

0240                          void far MemoryManager::GenerateMemoryReport( char far * ):
0240    53                        PUSH        BX 
0241    51                        PUSH        CX 
0242    56                        PUSH        SI 
0243    57                        PUSH        DI 
0244    55                        PUSH        BP 
0245    89 E5                     MOV         BP,SP 
0247    83 EC 06                  SUB         SP,0x0006 
024A    50                        PUSH        AX 
024B    52                        PUSH        DX 
024C    36 A1 02 00               MOV         AX,word ptr SS:EMSManager far ems+0x2 
0250    99                        CWD         
0251    89 C3                     MOV         BX,AX 
0253    B9 0E 00                  MOV         CX,0x000e 
0256                          L$18:
0256    D1 E3                     SHL         BX,0x01 
0258    D1 D2                     RCL         DX,0x01 
025A    E2 FA                     LOOP        L$18 
025C    89 D8                     MOV         AX,BX 
025E    BB 00 04                  MOV         BX,0x0400 
0261    31 C9                     XOR         CX,CX 
0263    9A 00 00 00 00            CALL        __I4D 
0268    89 46 FA                  MOV         word ptr -0x6[BP],AX 
026B    36 A1 08 00               MOV         AX,word ptr SS:EMSManager far ems+0x8 
026F    31 D2                     XOR         DX,DX 
0271    B9 0E 00                  MOV         CX,0x000e 
0274                          L$19:
0274    D1 E0                     SHL         AX,0x01 
0276    D1 D2                     RCL         DX,0x01 
0278    E2 FA                     LOOP        L$19 
027A    36 8B 36 0A 00            MOV         SI,word ptr SS:EMSManager far ems+0xa 
027F    31 DB                     XOR         BX,BX 
0281    01 F0                     ADD         AX,SI 
0283    11 DA                     ADC         DX,BX 
0285    BB 00 04                  MOV         BX,0x0400 
0288    31 C9                     XOR         CX,CX 
028A    9A 00 00 00 00            CALL        __I4D 
028F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0292    36 A1 02 00               MOV         AX,word ptr SS:XMSManager far xms+0x2 
0296    36 8B 16 04 00            MOV         DX,word ptr SS:XMSManager far xms+0x4 
029B    BB 00 04                  MOV         BX,0x0400 
029E    31 C9                     XOR         CX,CX 
02A0    9A 00 00 00 00            CALL        __I4D 
02A5    89 C6                     MOV         SI,AX 
02A7    36 A1 06 00               MOV         AX,word ptr SS:XMSManager far xms+0x6 
02AB    36 8B 16 08 00            MOV         DX,word ptr SS:XMSManager far xms+0x8 
02B0    BB 00 04                  MOV         BX,0x0400 
02B3    31 C9                     XOR         CX,CX 
02B5    9A 00 00 00 00            CALL        __I4D 
02BA    89 C7                     MOV         DI,AX 
02BC    0E                        PUSH        CS 
02BD    E8 00 00                  CALL        long far MemoryManager::GetConventionalMemoryAvailableKB() 
02C0    89 46 FE                  MOV         word ptr -0x2[BP],AX 
02C3    36 A1 04 00               MOV         AX,word ptr SS:MemBlockAllocator far MemoryManager::pageBlockAllocator+0x4 
02C7    36 8B 16 06 00            MOV         DX,word ptr SS:MemBlockAllocator far MemoryManager::pageBlockAllocator+0x6 
02CC    BB 00 04                  MOV         BX,0x0400 
02CF    31 C9                     XOR         CX,CX 
02D1    9A 00 00 00 00            CALL        __I4D 
02D6    89 C2                     MOV         DX,AX 
02D8    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
02DC    98                        CBW         
02DD    50                        PUSH        AX 
02DE    52                        PUSH        DX 
02DF    36 A1 14 00               MOV         AX,word ptr SS:MemBlockAllocator far MemoryManager::pageBlockAllocator+0x14 
02E3    36 8B 16 16 00            MOV         DX,word ptr SS:MemBlockAllocator far MemoryManager::pageBlockAllocator+0x16 
02E8    BB 00 04                  MOV         BX,0x0400 
02EB    31 C9                     XOR         CX,CX 
02ED    9A 00 00 00 00            CALL        __I4D 
02F2    50                        PUSH        AX 
02F3    56                        PUSH        SI 
02F4    57                        PUSH        DI 
02F5    FF 76 FA                  PUSH        word ptr -0x6[BP] 
02F8    FF 76 FC                  PUSH        word ptr -0x4[BP] 
02FB    FF 76 FE                  PUSH        word ptr -0x2[BP] 
02FE    36 A1 14 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x14 
0302    36 8B 16 16 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x16 
0307    BB 00 04                  MOV         BX,0x0400 
030A    31 C9                     XOR         CX,CX 
030C    9A 00 00 00 00            CALL        __I4D 
0311    50                        PUSH        AX 
0312    36 A1 18 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18 
0316    36 8B 16 1A 00            MOV         DX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a 
031B    BB 00 04                  MOV         BX,0x0400 
031E    31 C9                     XOR         CX,CX 
0320    9A 00 00 00 00            CALL        __I4D 
0325    50                        PUSH        AX 
0326    B8 00 00                  MOV         AX,Memory_DATA3 
0329    50                        PUSH        AX 
032A    B8 B3 01                  MOV         AX,offset L$44 
032D    50                        PUSH        AX 
032E    B8 64 00                  MOV         AX,0x0064 
0331    50                        PUSH        AX 
0332    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0335    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0338    9A 00 00 00 00            CALL        snprintf_ 
033D    83 C4 1E                  ADD         SP,0x001e 
0340    89 EC                     MOV         SP,BP 
0342    5D                        POP         BP 
0343    5F                        POP         DI 
0344    5E                        POP         SI 
0345    59                        POP         CX 
0346    5B                        POP         BX 
0347    CB                        RETF        

Routine Size: 264 bytes,    Routine Base: Memory_TEXT + 0240

0348                          long far MemoryManager::GetConventionalMemoryAvailableKB():
0348    53                        PUSH        BX 
0349    51                        PUSH        CX 
034A    B4 48                     MOV         AH,0x48 
034C    BB FF FF                  MOV         BX,0xffff 
034F    CD 21                     INT         0x21 
0351    8B C3                     MOV         AX,BX 
0353    B1 06                     MOV         CL,0x06 
0355    D3 E8                     SHR         AX,CL 
0357    31 D2                     XOR         DX,DX 
0359    59                        POP         CX 
035A    5B                        POP         BX 
035B    CB                        RETF        

Routine Size: 20 bytes,    Routine Base: Memory_TEXT + 0348

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0264 028B 02A1 02B6 02D2 02EE 030D 0321 
__wcpp_4_lcl_register__	0051 
bool far memoryDebugLogEnabled
			0071 008B 01A2 01B8 
EMSManager far ems	024E 026D 027D 
far MallocWrapper::MallocWrapper()
			005B 
far MemBlockAllocator::MemBlockAllocator()
			0065 
fclose_			00E6 0234 
fopen_			00A1 00BF 01CC 01E8 
fprintf_		00DA 0228 
LinearAllocator far MemoryManager::pageAllocator
			0005 0009 000D 0011 0015 001C 0022 0026 002A 002E 0032 0036 003A 003F 0046 02DA 0300 0305 0314 0319 
long far MemoryManager::GetConventionalMemoryAvailableKB()
			02BE 
MallocWrapper far MemoryManager::interfaceAllocator
			0056 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0060 02C5 02CA 02E1 02E6 
snprintf_		0339 
stricmp_		0125 013C 0153 016A 
vfprintf_		0211 
void (far * const far __vftbl[])()
			0041 0048 
void far MemoryDebugLog( char const far *, ... )
			0194 
void far MemoryDebugLogSetEnabled( bool )
			0177 
XMSManager far xms	0294 0299 02A9 02AE 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS WORD USE16 0000003B bytes
0000                          LinearAllocator far MemoryManager::pageAllocator:
001E                          MallocWrapper far MemoryManager::interfaceAllocator:
0022                          MemBlockAllocator far MemoryManager::pageBlockAllocator:
003A                          bool far memoryDebugLogEnabled:

BSS Size: 59 bytes

Segment: XIB WORD USE16 00000000 bytes

Segment: XI WORD USE16 00000006 bytes
0000                          void (far * far .mod_init)():
0000    01 40                                           .@
0002    00 00 00 00                                     DD	void far .fn_init()

Segment: XIE WORD USE16 00000000 bytes

Segment: Memory_DATA1 PARA USE16 0000000A bytes
0000                          L$20:
0000    04 00                                           ..
0002    00 00 00 00                                     DD	far LinearAllocator::~LinearAllocator()
0006    00 00 00 00                                     DD	LinearAllocator far MemoryManager::pageAllocator

Segment: Memory_DATA2 BYTE USE16 0000000E bytes
0000                          L$21:
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$20
0008    01 00                                           ..
000A    00 00 00 00                                     DD	LinearAllocator far MemoryManager::pageAllocator

File contains no line numbers.
Comdat: void far * far MallocWrapper::Allocate( int unsigned ) SEGMENT ANY 'Memory_TEXT' 00000015 bytes
0000                          L$22:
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

Segment: Memory_DATA3 BYTE USE16 00000204 bytes
0000                          L$23:
0000    4C 49 4E 41 4C 4C 4F 43 20 73 68 75 74 64 6F 77 LINALLOC shutdow
0010    6E 20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 n chunks=%ld use
0020    64 3D 25 6C 64 00                               d=%ld.
0026                          L$24:
0026    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 74 6F LINALLOC fail-to
0036    6F 2D 6C 61 72 67 65 20 73 69 7A 65 3D 25 6C 75 o-large size=%lu
0046    20 63 68 75 6E 6B 44 61 74 61 3D 25 75 00        chunkData=%u.
0054                          L$25:
0054    4C 49 4E 41 4C 4C 4F 43 20 69 6E 69 74 20 66 69 LINALLOC init fi
0064    72 73 74 3D 25 70 20 63 68 75 6E 6B 3D 25 75 00 rst=%p chunk=%u.
0074                          L$26:
0074    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 6E 6F LINALLOC fail-no
0084    2D 63 75 72 72 65 6E 74 20 73 69 7A 65 3D 25 6C -current size=%l
0094    75 20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 u chunks=%ld use
00A4    64 3D 25 6C 64 00                               d=%ld.
00AA                          L$27:
00AA    4C 49 4E 41 4C 4C 4F 43 20 66 61 69 6C 2D 6E 65 LINALLOC fail-ne
00BA    77 2D 63 68 75 6E 6B 20 73 69 7A 65 3D 25 6C 75 w-chunk size=%lu
00CA    20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 64  chunks=%ld used
00DA    3D 25 6C 64 20 63 68 75 6E 6B 3D 25 75 00       =%ld chunk=%u.
00E8                          L$28:
00E8    4C 49 4E 41 4C 4C 4F 43 20 6E 65 77 2D 63 68 75 LINALLOC new-chu
00F8    6E 6B 20 63 68 75 6E 6B 73 3D 25 6C 64 20 75 73 nk chunks=%ld us
0108    65 64 3D 25 6C 64 20 72 65 71 75 65 73 74 3D 25 ed=%ld request=%
0118    6C 75 20 63 68 75 6E 6B 3D 25 75 00             lu chunk=%u.
0124                          L$29:
0124    77 00                                           w.
0126                          L$30:
0126    43 3A 5C 4D 45 4D 4C 4F 47 2E 54 58 54 00       C:\MEMLOG.TXT.
0134                          L$31:
0134    77 00                                           w.
0136                          L$32:
0136    4D 45 4D 4C 4F 47 2E 54 58 54 00                MEMLOG.TXT.
0141                          L$33:
0141    4D 45 4D 4C 4F 47 20 65 6E 61 62 6C 65 64 0A 00 MEMLOG enabled..
0151                          L$34:
0151    2D 64 65 62 75 67 00                            -debug.
0158                          L$35:
0158    2D 64 65 62 75 67 6D 65 6D 00                   -debugmem.
0162                          L$36:
0162    2D 6D 65 6D 6C 6F 67 00                         -memlog.
016A                          L$37:
016A    2D 62 6F 6F 74 6C 6F 67 00                      -bootlog.
0173                          L$38:
0173    42 4F 4F 54 20 6D 65 6D 6C 6F 67 20 65 61 72 6C BOOT memlog earl
0183    79 2D 65 6E 61 62 6C 65 64 20 61 72 67 3D 25 73 y-enabled arg=%s
0193    00                                              .
0194                          L$39:
0194    61 00                                           a.
0196                          L$40:
0196    43 3A 5C 4D 45 4D 4C 4F 47 2E 54 58 54 00       C:\MEMLOG.TXT.
01A4                          L$41:
01A4    61 00                                           a.
01A6                          L$42:
01A6    4D 45 4D 4C 4F 47 2E 54 58 54 00                MEMLOG.TXT.
01B1                          L$43:
01B1    0A 00                                           ..
01B3                          L$44:
01B3    43 6F 6E 76 3A 20 25 64 2F 25 64 4B 20 44 4F 53 Conv: %d/%dK DOS
01C3    20 66 72 65 65 3A 20 25 64 4B 20 45 4D 53 3A 20  free: %dK EMS: 
01D3    25 64 2F 25 64 4B 20 58 4D 53 3A 20 25 64 2F 25 %d/%dK XMS: %d/%
01E3    64 4B 20 42 6C 6F 63 6B 3A 20 25 64 4B 20 53 77 dK Block: %dK Sw
01F3    61 70 3A 20 25 64 4B 20 45 72 72 3A 20 25 64 0A ap: %dK Err: %d.
0203    00                                              .

File contains no line numbers.
Comdat: far LinearAllocator::LinearAllocator() SEGMENT ANY 'Memory_TEXT' 00000050 bytes
0000                          L$45:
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
Comdat: far LinearAllocator::~LinearAllocator() SEGMENT ANY 'Memory_TEXT' 00000063 bytes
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
001D                          L$46:
001D    85 D2                     TEST        DX,DX 
001F    75 04                     JNE         L$47 
0021    85 F6                     TEST        SI,SI 
0023    74 14                     JE          L$48 
0025                          L$47:
0025    8E DA                     MOV         DS,DX 
0027    8B 0C                     MOV         CX,word ptr [SI] 
0029    8B 7C 02                  MOV         DI,word ptr 0x2[SI] 
002C    89 F0                     MOV         AX,SI 
002E    9A 00 00 00 00            CALL        void far operator delete []( void far * ) 
0033    89 CE                     MOV         SI,CX 
0035    89 FA                     MOV         DX,DI 
0037    EB E4                     JMP         L$46 
0039                          L$48:
0039    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
003C    FF 77 1A                  PUSH        word ptr 0x1a[BX] 
003F    FF 77 18                  PUSH        word ptr 0x18[BX] 
0042    FF 77 12                  PUSH        word ptr 0x12[BX] 
0045    FF 77 10                  PUSH        word ptr 0x10[BX] 
0048    B8 00 00                  MOV         AX,Memory_DATA3 
004B    50                        PUSH        AX 
004C    B8 00 00                  MOV         AX,offset L$23 
004F    50                        PUSH        AX 
0050    0E                        PUSH        CS 
0051    E8 00 00                  CALL        void far MemoryDebugLog( char const far *, ... ) 
0054    83 C4 0C                  ADD         SP,0x000c 
0057    89 D8                     MOV         AX,BX 
0059    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
005C    89 EC                     MOV         SP,BP 
005E    5D                        POP         BP 
005F    5F                        POP         DI 
0060    5E                        POP         SI 
0061    59                        POP         CX 
0062    CB                        RETF        

Routine Size: 99 bytes,    Routine Base: W?$dt:LinearAllocator$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0010 0015 
void far MemoryDebugLog( char const far *, ... )
			0052 
void far operator delete []( void far * )
			002F 

File contains no line numbers.
Comdat: void far * far LinearAllocator::Allocate( int unsigned ) SEGMENT ANY 'Memory_TEXT' 000002F1 bytes
0000                          L$49:
0000                          void far * far LinearAllocator::Allocate( int unsigned ):
0000    51                        PUSH        CX 
0001    56                        PUSH        SI 
0002    57                        PUSH        DI 
0003    55                        PUSH        BP 
0004    89 E5                     MOV         BP,SP 
0006    83 EC 06                  SUB         SP,0x0006 
0009    89 C6                     MOV         SI,AX 
000B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
000E    89 D9                     MOV         CX,BX 
0010    8E DA                     MOV         DS,DX 
0012    8B 5C 0E                  MOV         BX,word ptr 0xe[SI] 
0015    89 D8                     MOV         AX,BX 
0017    81 FB 00 04               CMP         BX,0x0400 
001B    73 05                     JAE         L$50 
001D    B8 00 04                  MOV         AX,0x0400 
0020    EB 09                     JMP         L$51 
0022                          L$50:
0022    81 FB 00 40               CMP         BX,0x4000 
0026    76 03                     JBE         L$51 
0028    B8 00 40                  MOV         AX,0x4000 
002B                          L$51:
002B    2D 08 00                  SUB         AX,0x0008 
002E    39 C1                     CMP         CX,AX 
0030    76 3C                     JBE         L$55 
0032    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0035    C6 44 1C 01               MOV         byte ptr 0x1c[SI],0x01 
0039    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
003C    89 C3                     MOV         BX,AX 
003E    3D 00 04                  CMP         AX,0x0400 
0041    73 05                     JAE         L$52 
0043    BB 00 04                  MOV         BX,0x0400 
0046    EB 08                     JMP         L$53 
0048                          L$52:
0048    3D 00 40                  CMP         AX,0x4000 
004B    76 03                     JBE         L$53 
004D    BB 00 40                  MOV         BX,0x4000 
0050                          L$53:
0050    83 EB 08                  SUB         BX,0x0008 
0053    53                        PUSH        BX 
0054    31 C0                     XOR         AX,AX 
0056    50                        PUSH        AX 
0057    51                        PUSH        CX 
0058    B8 00 00                  MOV         AX,Memory_DATA3 
005B    50                        PUSH        AX 
005C    B8 26 00                  MOV         AX,offset L$24 
005F    50                        PUSH        AX 
0060    0E                        PUSH        CS 
0061    E8 00 00                  CALL        void far MemoryDebugLog( char const far *, ... ) 
0064    83 C4 0A                  ADD         SP,0x000a 
0067                          L$54:
0067    31 C0                     XOR         AX,AX 
0069    31 DB                     XOR         BX,BX 
006B    E9 7A 02                  JMP         L$77 
006E                          L$55:
006E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0071    8B 54 08                  MOV         DX,word ptr 0x8[SI] 
0074    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
0077    85 C0                     TEST        AX,AX 
0079    75 59                     JNE         L$59 
007B    85 D2                     TEST        DX,DX 
007D    75 55                     JNE         L$59 
007F    89 F3                     MOV         BX,SI 
0081    8C 5E FC                  MOV         word ptr -0x4[BP],DS 
0084    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
0087    89 46 FA                  MOV         word ptr -0x6[BP],AX 
008A    3D 00 04                  CMP         AX,0x0400 
008D    73 07                     JAE         L$56 
008F    C7 46 FA 00 04            MOV         word ptr -0x6[BP],0x0400 
0094    EB 0A                     JMP         L$57 
0096                          L$56:
0096    3D 00 40                  CMP         AX,0x4000 
0099    76 05                     JBE         L$57 
009B    C7 46 FA 00 40            MOV         word ptr -0x6[BP],0x4000 
00A0                          L$57:
00A0    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
00A3    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
00A8    89 C7                     MOV         DI,AX 
00AA    89 D0                     MOV         AX,DX 
00AC    85 D2                     TEST        DX,DX 
00AE    75 0A                     JNE         L$58 
00B0    85 FF                     TEST        DI,DI 
00B2    75 06                     JNE         L$58 
00B4    31 D2                     XOR         DX,DX 
00B6    31 C0                     XOR         AX,AX 
00B8    EB 34                     JMP         L$62 
00BA                          L$58:
00BA    89 FA                     MOV         DX,DI 
00BC    8E D8                     MOV         DS,AX 
00BE    C7 05 00 00               MOV         word ptr [DI],0x0000 
00C2    C7 45 02 00 00            MOV         word ptr 0x2[DI],0x0000 
00C7    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
00CA    3D 00 04                  CMP         AX,0x0400 
00CD    73 08                     JAE         L$60 
00CF    B8 00 04                  MOV         AX,0x0400 
00D2    EB 0B                     JMP         L$61 
00D4                          L$59:
00D4    E9 9F 00                  JMP         L$65 
00D7                          L$60:
00D7    3D 00 40                  CMP         AX,0x4000 
00DA    76 03                     JBE         L$61 
00DC    B8 00 40                  MOV         AX,0x4000 
00DF                          L$61:
00DF    2D 08 00                  SUB         AX,0x0008 
00E2    89 D7                     MOV         DI,DX 
00E4    89 45 04                  MOV         word ptr 0x4[DI],AX 
00E7    C7 45 06 00 00            MOV         word ptr 0x6[DI],0x0000 
00EC    8C D8                     MOV         AX,DS 
00EE                          L$62:
00EE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
00F1    89 57 04                  MOV         word ptr 0x4[BX],DX 
00F4    89 47 06                  MOV         word ptr 0x6[BX],AX 
00F7    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
00FA    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
00FD    89 47 08                  MOV         word ptr 0x8[BX],AX 
0100    89 57 0A                  MOV         word ptr 0xa[BX],DX 
0103    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0106    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0109    85 D2                     TEST        DX,DX 
010B    75 04                     JNE         L$63 
010D    85 C0                     TEST        AX,AX 
010F    74 3C                     JE          L$64 
0111                          L$63:
0111    C7 47 10 01 00            MOV         word ptr 0x10[BX],0x0001 
0116    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
011B    C5 7F 04                  LDS         DI,dword ptr 0x4[BX] 
011E    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0121    05 08 00                  ADD         AX,0x0008 
0124    8B 7D 06                  MOV         DI,word ptr 0x6[DI] 
0127    83 D7 00                  ADC         DI,0x0000 
012A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
012D    89 47 14                  MOV         word ptr 0x14[BX],AX 
0130    89 7F 16                  MOV         word ptr 0x16[BX],DI 
0133    FF 77 0E                  PUSH        word ptr 0xe[BX] 
0136    FF 77 06                  PUSH        word ptr 0x6[BX] 
0139    FF 77 04                  PUSH        word ptr 0x4[BX] 
013C    B8 00 00                  MOV         AX,Memory_DATA3 
013F    50                        PUSH        AX 
0140    B8 54 00                  MOV         AX,offset L$25 
0143    50                        PUSH        AX 
0144    0E                        PUSH        CS 
0145    E8 00 00                  CALL        void far MemoryDebugLog( char const far *, ... ) 
0148    83 C4 0A                  ADD         SP,0x000a 
014B    EB 29                     JMP         L$65 
014D                          L$64:
014D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0150    C6 44 1C 02               MOV         byte ptr 0x1c[SI],0x02 
0154    FF 74 1A                  PUSH        word ptr 0x1a[SI] 
0157    FF 74 18                  PUSH        word ptr 0x18[SI] 
015A    FF 74 12                  PUSH        word ptr 0x12[SI] 
015D    FF 74 10                  PUSH        word ptr 0x10[SI] 
0160    31 C0                     XOR         AX,AX 
0162    50                        PUSH        AX 
0163    51                        PUSH        CX 
0164    B8 00 00                  MOV         AX,Memory_DATA3 
0167    50                        PUSH        AX 
0168    B8 74 00                  MOV         AX,offset L$26 
016B    50                        PUSH        AX 
016C    0E                        PUSH        CS 
016D    E8 00 00                  CALL        void far MemoryDebugLog( char const far *, ... ) 
0170    83 C4 10                  ADD         SP,0x0010 
0173    E9 F1 FE                  JMP         L$54 
0176                          L$65:
0176    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0179    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
017C    8D 47 08                  LEA         AX,0x8[BX] 
017F    8C DA                     MOV         DX,DS 
0181    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0184    26 03 44 0C               ADD         AX,word ptr ES:0xc[SI] 
0188    26 8B 7C 0C               MOV         DI,word ptr ES:0xc[SI] 
018C    01 CF                     ADD         DI,CX 
018E    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
0192    75 5E                     JNE         L$69 
0194    3B 7F 04                  CMP         DI,word ptr 0x4[BX] 
0197    76 59                     JBE         L$69 
0199    8B 17                     MOV         DX,word ptr [BX] 
019B    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
019E    85 C0                     TEST        AX,AX 
01A0    75 53                     JNE         L$70 
01A2    85 D2                     TEST        DX,DX 
01A4    75 4F                     JNE         L$70 
01A6    06                        PUSH        ES 
01A7    1F                        POP         DS 
01A8    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
01AB    89 C7                     MOV         DI,AX 
01AD    3D 00 04                  CMP         AX,0x0400 
01B0    73 05                     JAE         L$66 
01B2    BF 00 04                  MOV         DI,0x0400 
01B5    EB 08                     JMP         L$67 
01B7                          L$66:
01B7    3D 00 40                  CMP         AX,0x4000 
01BA    76 03                     JBE         L$67 
01BC    BF 00 40                  MOV         DI,0x4000 
01BF                          L$67:
01BF    89 F8                     MOV         AX,DI 
01C1    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
01C6    89 C3                     MOV         BX,AX 
01C8    89 D0                     MOV         AX,DX 
01CA    85 D2                     TEST        DX,DX 
01CC    75 0A                     JNE         L$68 
01CE    85 DB                     TEST        BX,BX 
01D0    75 06                     JNE         L$68 
01D2    31 D0                     XOR         AX,DX 
01D4    31 D2                     XOR         DX,DX 
01D6    EB 3A                     JMP         L$73 
01D8                          L$68:
01D8    89 DA                     MOV         DX,BX 
01DA    8E D8                     MOV         DS,AX 
01DC    C7 07 00 00               MOV         word ptr [BX],0x0000 
01E0    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
01E5    89 F8                     MOV         AX,DI 
01E7    81 FF 00 04               CMP         DI,0x0400 
01EB    73 0B                     JAE         L$71 
01ED    B8 00 04                  MOV         AX,0x0400 
01F0    EB 0F                     JMP         L$72 
01F2                          L$69:
01F2    E9 DA 00                  JMP         L$76 
01F5                          L$70:
01F5    E9 B5 00                  JMP         L$75 
01F8                          L$71:
01F8    81 FF 00 40               CMP         DI,0x4000 
01FC    76 03                     JBE         L$72 
01FE    B8 00 40                  MOV         AX,0x4000 
0201                          L$72:
0201    2D 08 00                  SUB         AX,0x0008 
0204    89 D3                     MOV         BX,DX 
0206    89 47 04                  MOV         word ptr 0x4[BX],AX 
0209    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
020E    89 D0                     MOV         AX,DX 
0210    8C DA                     MOV         DX,DS 
0212                          L$73:
0212    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0215    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
0218    89 07                     MOV         word ptr [BX],AX 
021A    89 57 02                  MOV         word ptr 0x2[BX],DX 
021D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0220    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
0223    8B 17                     MOV         DX,word ptr [BX] 
0225    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0228    85 C0                     TEST        AX,AX 
022A    75 30                     JNE         L$74 
022C    85 D2                     TEST        DX,DX 
022E    75 2C                     JNE         L$74 
0230    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0233    C6 44 1C 02               MOV         byte ptr 0x1c[SI],0x02 
0237    FF 74 0E                  PUSH        word ptr 0xe[SI] 
023A    FF 74 1A                  PUSH        word ptr 0x1a[SI] 
023D    FF 74 18                  PUSH        word ptr 0x18[SI] 
0240    FF 74 12                  PUSH        word ptr 0x12[SI] 
0243    FF 74 10                  PUSH        word ptr 0x10[SI] 
0246    31 C0                     XOR         AX,AX 
0248    50                        PUSH        AX 
0249    51                        PUSH        CX 
024A    B8 00 00                  MOV         AX,Memory_DATA3 
024D    50                        PUSH        AX 
024E    B8 AA 00                  MOV         AX,offset L$27 
0251    50                        PUSH        AX 
0252    0E                        PUSH        CS 
0253    E8 00 00                  CALL        void far MemoryDebugLog( char const far *, ... ) 
0256    83 C4 12                  ADD         SP,0x0012 
0259    E9 0B FE                  JMP         L$54 
025C                          L$74:
025C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
025F    83 44 10 01               ADD         word ptr 0x10[SI],0x0001 
0263    83 54 12 00               ADC         word ptr 0x12[SI],0x0000 
0267    C5 7C 08                  LDS         DI,dword ptr 0x8[SI] 
026A    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
026D    8D 5C 14                  LEA         BX,0x14[SI] 
0270    C5 15                     LDS         DX,dword ptr [DI] 
0272    89 D7                     MOV         DI,DX 
0274    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0277    05 08 00                  ADD         AX,0x0008 
027A    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
027D    83 D2 00                  ADC         DX,0x0000 
0280    26 01 07                  ADD         word ptr ES:[BX],AX 
0283    89 D0                     MOV         AX,DX 
0285    26 11 57 02               ADC         word ptr ES:0x2[BX],DX 
0289    06                        PUSH        ES 
028A    1F                        POP         DS 
028B    FF 74 0E                  PUSH        word ptr 0xe[SI] 
028E    31 D0                     XOR         AX,DX 
0290    50                        PUSH        AX 
0291    51                        PUSH        CX 
0292    FF 74 1A                  PUSH        word ptr 0x1a[SI] 
0295    FF 74 18                  PUSH        word ptr 0x18[SI] 
0298    FF 74 12                  PUSH        word ptr 0x12[SI] 
029B    FF 74 10                  PUSH        word ptr 0x10[SI] 
029E    B8 00 00                  MOV         AX,Memory_DATA3 
02A1    50                        PUSH        AX 
02A2    B8 E8 00                  MOV         AX,offset L$28 
02A5    50                        PUSH        AX 
02A6    0E                        PUSH        CS 
02A7    E8 00 00                  CALL        void far MemoryDebugLog( char const far *, ... ) 
02AA    83 C4 12                  ADD         SP,0x0012 
02AD                          L$75:
02AD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02B0    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
02B3    8B 07                     MOV         AX,word ptr [BX] 
02B5    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
02B8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02BB    89 44 08                  MOV         word ptr 0x8[SI],AX 
02BE    89 54 0A                  MOV         word ptr 0xa[SI],DX 
02C1    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
02C6    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
02C9    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
02CC    05 08 00                  ADD         AX,0x0008 
02CF                          L$76:
02CF    31 DB                     XOR         BX,BX 
02D1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02D4    01 4C 18                  ADD         word ptr 0x18[SI],CX 
02D7    11 5C 1A                  ADC         word ptr 0x1a[SI],BX 
02DA    01 4C 0C                  ADD         word ptr 0xc[SI],CX 
02DD    B1 04                     MOV         CL,0x04 
02DF    89 C3                     MOV         BX,AX 
02E1    D3 EB                     SHR         BX,CL 
02E3    01 D3                     ADD         BX,DX 
02E5    25 0F 00                  AND         AX,0x000f 
02E8                          L$77:
02E8    89 DA                     MOV         DX,BX 
02EA    89 EC                     MOV         SP,BP 
02EC    5D                        POP         BP 
02ED    5F                        POP         DI 
02EE    5E                        POP         SI 
02EF    59                        POP         CX 
02F0    CB                        RETF        

Routine Size: 753 bytes,    Routine Base: W?Allocate$:LinearAllocator$f(ui)pfv + 0000

No disassembly errors

List of external references

SYMBOL
-------
void far * far operator new []( int unsigned )
			00A4 01C2 
void far MemoryDebugLog( char const far *, ... )
			0062 0146 016E 0254 02A8 

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Memory_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$49

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Memory_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$78:
0004    00 00 00 00                                     DD	L$22

File contains no line numbers.
Comdat: far MallocWrapper::MallocWrapper() SEGMENT ANY 'Memory_TEXT' 00000010 bytes
0000                          far MallocWrapper::MallocWrapper():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset L$78 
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
0004    00 00 00 00                                     DD	L$45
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
bool far MemoryDebugLogIsEnabled()
			Memory_TEXT		000001A0
LinearAllocator far MemoryManager::pageAllocator
			_BSS			00000000
long far MemoryManager::GetConventionalMemoryAvailableKB()
			Memory_TEXT		00000348
MallocWrapper far MemoryManager::interfaceAllocator
			_BSS			0000001E
MemBlockAllocator far MemoryManager::pageBlockAllocator
			_BSS			00000022
void far MemoryDebugLog( char const far *, ... )
			Memory_TEXT		000001AB
void far MemoryDebugLogEnableFromArgs( int, char far * far * )
			Memory_TEXT		000000EE
void far MemoryDebugLogSetEnabled( bool )
			Memory_TEXT		0000006B
void far MemoryManager::GenerateMemoryReport( char far * )
			Memory_TEXT		00000240
