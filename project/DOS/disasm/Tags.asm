Module: F:\DOS\MICROWEB\dev\src\Tags.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS,XIB,XI,XIE

File contains no line numbers.
Segment: Tags_TEXT BYTE USE16 00001EC1 bytes
0000                          void far .fn_init():
0000    53                        PUSH        BX 
0001    52                        PUSH        DX 
0002    55                        PUSH        BP 
0003    31 ED                     XOR         BP,BP 
0005    B8 08 00                  MOV         AX,0x0008 
0008    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
000D    89 C3                     MOV         BX,AX 
000F    89 D0                     MOV         AX,DX 
0011    85 D2                     TEST        DX,DX 
0013    75 04                     JNE         L$1 
0015    85 DB                     TEST        BX,BX 
0017    74 15                     JE          L$2 
0019                          L$1:
0019    8E DA                     MOV         DS,DX 
001B    C7 07 00 00               MOV         word ptr [BX],offset L$274 
001F    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0024    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0029    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
002E                          L$2:
002E    89 9E 00 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[][BP],BX 
0032    36 A3 02 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x2,AX 
0036    B8 0A 00                  MOV         AX,0x000a 
0039    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
003E    89 C3                     MOV         BX,AX 
0040    89 D0                     MOV         AX,DX 
0042    85 D2                     TEST        DX,DX 
0044    75 04                     JNE         L$3 
0046    85 DB                     TEST        BX,BX 
0048    74 23                     JE          L$4 
004A                          L$3:
004A    8E DA                     MOV         DS,DX 
004C    C7 07 08 00               MOV         word ptr [BX],offset L$275 
0050    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0055    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
005A    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
005F    C6 47 08 01               MOV         byte ptr 0x8[BX],0x01 
0063    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0068    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
006D                          L$4:
006D    89 9E 04 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x4[BP],BX 
0071    36 A3 06 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x6,AX 
0075    B8 0A 00                  MOV         AX,0x000a 
0078    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
007D    89 C3                     MOV         BX,AX 
007F    89 D0                     MOV         AX,DX 
0081    85 D2                     TEST        DX,DX 
0083    75 04                     JNE         L$5 
0085    85 DB                     TEST        BX,BX 
0087    74 23                     JE          L$6 
0089                          L$5:
0089    8E DA                     MOV         DS,DX 
008B    C7 07 0D 00               MOV         word ptr [BX],offset L$276 
008F    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0094    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0099    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
009E    C6 47 08 02               MOV         byte ptr 0x8[BX],0x02 
00A2    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
00A7    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
00AC                          L$6:
00AC    89 9E 08 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x8[BP],BX 
00B0    36 A3 0A 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xa,AX 
00B4    B8 0A 00                  MOV         AX,0x000a 
00B7    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
00BC    89 C3                     MOV         BX,AX 
00BE    89 D0                     MOV         AX,DX 
00C0    85 D2                     TEST        DX,DX 
00C2    75 04                     JNE         L$7 
00C4    85 DB                     TEST        BX,BX 
00C6    74 23                     JE          L$8 
00C8                          L$7:
00C8    8E DA                     MOV         DS,DX 
00CA    C7 07 12 00               MOV         word ptr [BX],offset L$277 
00CE    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
00D3    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
00D8    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
00DD    C6 47 08 03               MOV         byte ptr 0x8[BX],0x03 
00E1    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
00E6    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
00EB                          L$8:
00EB    89 9E 0C 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xc[BP],BX 
00EF    36 A3 0E 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xe,AX 
00F3    B8 0A 00                  MOV         AX,0x000a 
00F6    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
00FB    89 C3                     MOV         BX,AX 
00FD    89 D0                     MOV         AX,DX 
00FF    85 D2                     TEST        DX,DX 
0101    75 04                     JNE         L$9 
0103    85 DB                     TEST        BX,BX 
0105    74 23                     JE          L$10 
0107                          L$9:
0107    8E DA                     MOV         DS,DX 
0109    C7 07 17 00               MOV         word ptr [BX],offset L$278 
010D    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0112    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0117    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
011C    C6 47 08 04               MOV         byte ptr 0x8[BX],0x04 
0120    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0125    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
012A                          L$10:
012A    89 9E 10 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x10[BP],BX 
012E    36 A3 12 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x12,AX 
0132    B8 0A 00                  MOV         AX,0x000a 
0135    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
013A    89 C3                     MOV         BX,AX 
013C    89 D0                     MOV         AX,DX 
013E    85 D2                     TEST        DX,DX 
0140    75 04                     JNE         L$11 
0142    85 DB                     TEST        BX,BX 
0144    74 23                     JE          L$12 
0146                          L$11:
0146    8E DA                     MOV         DS,DX 
0148    C7 07 1E 00               MOV         word ptr [BX],offset L$279 
014C    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0151    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0156    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
015B    C6 47 08 05               MOV         byte ptr 0x8[BX],0x05 
015F    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0164    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0169                          L$12:
0169    89 9E 14 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x14[BP],BX 
016D    36 A3 16 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x16,AX 
0171    B8 0A 00                  MOV         AX,0x000a 
0174    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0179    89 C3                     MOV         BX,AX 
017B    89 D0                     MOV         AX,DX 
017D    85 D2                     TEST        DX,DX 
017F    75 04                     JNE         L$13 
0181    85 DB                     TEST        BX,BX 
0183    74 23                     JE          L$14 
0185                          L$13:
0185    8E DA                     MOV         DS,DX 
0187    C7 07 24 00               MOV         word ptr [BX],offset L$280 
018B    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0190    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0195    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
019A    C6 47 08 06               MOV         byte ptr 0x8[BX],0x06 
019E    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
01A3    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
01A8                          L$14:
01A8    89 9E 18 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x18[BP],BX 
01AC    36 A3 1A 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x1a,AX 
01B0    B8 0A 00                  MOV         AX,0x000a 
01B3    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
01B8    89 C3                     MOV         BX,AX 
01BA    89 D0                     MOV         AX,DX 
01BC    85 D2                     TEST        DX,DX 
01BE    75 04                     JNE         L$15 
01C0    85 DB                     TEST        BX,BX 
01C2    74 24                     JE          L$16 
01C4                          L$15:
01C4    8E DA                     MOV         DS,DX 
01C6    C7 07 2A 00               MOV         word ptr [BX],offset L$281 
01CA    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
01CF    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
01D4    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
01D9    C7 47 08 01 00            MOV         word ptr 0x8[BX],0x0001 
01DE    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
01E3    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
01E8                          L$16:
01E8    89 9E 1C 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x1c[BP],BX 
01EC    36 A3 1E 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x1e,AX 
01F0    B8 0A 00                  MOV         AX,0x000a 
01F3    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
01F8    89 C3                     MOV         BX,AX 
01FA    89 D0                     MOV         AX,DX 
01FC    85 D2                     TEST        DX,DX 
01FE    75 04                     JNE         L$17 
0200    85 DB                     TEST        BX,BX 
0202    74 24                     JE          L$18 
0204                          L$17:
0204    8E DA                     MOV         DS,DX 
0206    C7 07 2D 00               MOV         word ptr [BX],offset L$282 
020A    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
020F    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0214    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0219    C7 47 08 02 00            MOV         word ptr 0x8[BX],0x0002 
021E    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0223    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0228                          L$18:
0228    89 9E 20 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x20[BP],BX 
022C    36 A3 22 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x22,AX 
0230    B8 0A 00                  MOV         AX,0x000a 
0233    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0238    89 C3                     MOV         BX,AX 
023A    89 D0                     MOV         AX,DX 
023C    85 D2                     TEST        DX,DX 
023E    75 04                     JNE         L$19 
0240    85 DB                     TEST        BX,BX 
0242    74 24                     JE          L$20 
0244                          L$19:
0244    8E DA                     MOV         DS,DX 
0246    C7 07 30 00               MOV         word ptr [BX],offset L$283 
024A    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
024F    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0254    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0259    C7 47 08 03 00            MOV         word ptr 0x8[BX],0x0003 
025E    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0263    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0268                          L$20:
0268    89 9E 24 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x24[BP],BX 
026C    36 A3 26 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x26,AX 
0270    B8 0A 00                  MOV         AX,0x000a 
0273    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0278    89 C3                     MOV         BX,AX 
027A    89 D0                     MOV         AX,DX 
027C    85 D2                     TEST        DX,DX 
027E    75 04                     JNE         L$21 
0280    85 DB                     TEST        BX,BX 
0282    74 24                     JE          L$22 
0284                          L$21:
0284    8E DA                     MOV         DS,DX 
0286    C7 07 33 00               MOV         word ptr [BX],offset L$284 
028A    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
028F    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0294    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0299    C7 47 08 04 00            MOV         word ptr 0x8[BX],0x0004 
029E    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
02A3    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
02A8                          L$22:
02A8    89 9E 28 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x28[BP],BX 
02AC    36 A3 2A 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x2a,AX 
02B0    B8 0A 00                  MOV         AX,0x000a 
02B3    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
02B8    89 C3                     MOV         BX,AX 
02BA    89 D0                     MOV         AX,DX 
02BC    85 D2                     TEST        DX,DX 
02BE    75 04                     JNE         L$23 
02C0    85 DB                     TEST        BX,BX 
02C2    74 24                     JE          L$24 
02C4                          L$23:
02C4    8E DA                     MOV         DS,DX 
02C6    C7 07 36 00               MOV         word ptr [BX],offset L$285 
02CA    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
02CF    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
02D4    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
02D9    C7 47 08 05 00            MOV         word ptr 0x8[BX],0x0005 
02DE    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
02E3    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
02E8                          L$24:
02E8    89 9E 2C 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x2c[BP],BX 
02EC    36 A3 2E 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x2e,AX 
02F0    B8 0A 00                  MOV         AX,0x000a 
02F3    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
02F8    89 C3                     MOV         BX,AX 
02FA    89 D0                     MOV         AX,DX 
02FC    85 D2                     TEST        DX,DX 
02FE    75 04                     JNE         L$25 
0300    85 DB                     TEST        BX,BX 
0302    74 24                     JE          L$26 
0304                          L$25:
0304    8E DA                     MOV         DS,DX 
0306    C7 07 39 00               MOV         word ptr [BX],offset L$286 
030A    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
030F    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0314    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0319    C7 47 08 06 00            MOV         word ptr 0x8[BX],0x0006 
031E    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0323    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0328                          L$26:
0328    89 9E 30 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x30[BP],BX 
032C    36 A3 32 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x32,AX 
0330    B8 0C 00                  MOV         AX,0x000c 
0333    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0338    89 C3                     MOV         BX,AX 
033A    89 D0                     MOV         AX,DX 
033C    85 D2                     TEST        DX,DX 
033E    75 04                     JNE         L$27 
0340    85 DB                     TEST        BX,BX 
0342    74 28                     JE          L$28 
0344                          L$27:
0344    8E DA                     MOV         DS,DX 
0346    C7 07 3C 00               MOV         word ptr [BX],offset L$287 
034A    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
034F    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0354    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0359    C6 47 08 01               MOV         byte ptr 0x8[BX],0x01 
035D    C7 47 0A 10 00            MOV         word ptr 0xa[BX],0x0010 
0362    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0367    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
036C                          L$28:
036C    89 9E 34 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x34[BP],BX 
0370    36 A3 36 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x36,AX 
0374    B8 0C 00                  MOV         AX,0x000c 
0377    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
037C    89 C3                     MOV         BX,AX 
037E    89 D0                     MOV         AX,DX 
0380    85 D2                     TEST        DX,DX 
0382    75 04                     JNE         L$29 
0384    85 DB                     TEST        BX,BX 
0386    74 28                     JE          L$30 
0388                          L$29:
0388    8E DA                     MOV         DS,DX 
038A    C7 07 47 00               MOV         word ptr [BX],offset L$288 
038E    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0393    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0398    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
039D    C6 47 08 01               MOV         byte ptr 0x8[BX],0x01 
03A1    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
03A6    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
03AB    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
03B0                          L$30:
03B0    89 9E 38 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x38[BP],BX 
03B4    36 A3 3A 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x3a,AX 
03B8    B8 0C 00                  MOV         AX,0x000c 
03BB    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
03C0    89 C3                     MOV         BX,AX 
03C2    89 D0                     MOV         AX,DX 
03C4    85 D2                     TEST        DX,DX 
03C6    75 04                     JNE         L$31 
03C8    85 DB                     TEST        BX,BX 
03CA    74 28                     JE          L$32 
03CC                          L$31:
03CC    8E DA                     MOV         DS,DX 
03CE    C7 07 4F 00               MOV         word ptr [BX],offset L$289 
03D2    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
03D7    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
03DC    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
03E1    C6 47 08 01               MOV         byte ptr 0x8[BX],0x01 
03E5    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
03EA    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
03EF    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
03F4                          L$32:
03F4    89 9E 3C 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x3c[BP],BX 
03F8    36 A3 3E 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x3e,AX 
03FC    B8 0C 00                  MOV         AX,0x000c 
03FF    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0404    89 C3                     MOV         BX,AX 
0406    89 D0                     MOV         AX,DX 
0408    85 D2                     TEST        DX,DX 
040A    75 04                     JNE         L$33 
040C    85 DB                     TEST        BX,BX 
040E    74 28                     JE          L$34 
0410                          L$33:
0410    8E DA                     MOV         DS,DX 
0412    C7 07 51 00               MOV         word ptr [BX],offset L$290 
0416    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
041B    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0420    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0425    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
0429    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
042E    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0433    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0438                          L$34:
0438    89 9E 40 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x40[BP],BX 
043C    36 A3 42 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x42,AX 
0440    B8 0C 00                  MOV         AX,0x000c 
0443    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0448    89 C3                     MOV         BX,AX 
044A    89 D0                     MOV         AX,DX 
044C    85 D2                     TEST        DX,DX 
044E    75 04                     JNE         L$35 
0450    85 DB                     TEST        BX,BX 
0452    74 28                     JE          L$36 
0454                          L$35:
0454    8E DA                     MOV         DS,DX 
0456    C7 07 55 00               MOV         word ptr [BX],offset L$291 
045A    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
045F    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0464    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0469    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
046D    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
0472    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0477    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
047C                          L$36:
047C    89 9E 44 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x44[BP],BX 
0480    36 A3 46 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x46,AX 
0484    B8 0C 00                  MOV         AX,0x000c 
0487    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
048C    89 C3                     MOV         BX,AX 
048E    89 D0                     MOV         AX,DX 
0490    85 D2                     TEST        DX,DX 
0492    75 04                     JNE         L$37 
0494    85 DB                     TEST        BX,BX 
0496    74 28                     JE          L$38 
0498                          L$37:
0498    8E DA                     MOV         DS,DX 
049A    C7 07 58 00               MOV         word ptr [BX],offset L$292 
049E    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
04A3    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
04A8    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
04AD    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
04B1    C7 47 0A 10 00            MOV         word ptr 0xa[BX],0x0010 
04B6    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
04BB    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
04C0                          L$38:
04C0    89 9E 48 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x48[BP],BX 
04C4    36 A3 4A 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x4a,AX 
04C8    B8 08 00                  MOV         AX,0x0008 
04CB    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
04D0    89 C3                     MOV         BX,AX 
04D2    89 D0                     MOV         AX,DX 
04D4    85 D2                     TEST        DX,DX 
04D6    75 04                     JNE         L$39 
04D8    85 DB                     TEST        BX,BX 
04DA    74 15                     JE          L$40 
04DC                          L$39:
04DC    8E DA                     MOV         DS,DX 
04DE    C7 07 5B 00               MOV         word ptr [BX],offset L$293 
04E2    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
04E7    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
04EC    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
04F1                          L$40:
04F1    89 9E 4C 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x4c[BP],BX 
04F5    36 A3 4E 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x4e,AX 
04F9    B8 0A 00                  MOV         AX,0x000a 
04FC    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0501    89 C3                     MOV         BX,AX 
0503    89 D0                     MOV         AX,DX 
0505    85 D2                     TEST        DX,DX 
0507    75 04                     JNE         L$41 
0509    85 DB                     TEST        BX,BX 
050B    74 23                     JE          L$42 
050D                          L$41:
050D    8E DA                     MOV         DS,DX 
050F    C7 07 5E 00               MOV         word ptr [BX],offset L$294 
0513    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0518    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
051D    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0522    C6 47 08 01               MOV         byte ptr 0x8[BX],0x01 
0526    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
052B    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0530                          L$42:
0530    89 9E 50 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x50[BP],BX 
0534    36 A3 52 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x52,AX 
0538    B8 08 00                  MOV         AX,0x0008 
053B    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0540    89 C3                     MOV         BX,AX 
0542    89 D0                     MOV         AX,DX 
0544    85 D2                     TEST        DX,DX 
0546    75 04                     JNE         L$43 
0548    85 DB                     TEST        BX,BX 
054A    74 15                     JE          L$44 
054C                          L$43:
054C    8E DA                     MOV         DS,DX 
054E    C7 07 65 00               MOV         word ptr [BX],offset L$295 
0552    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0557    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
055C    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0561                          L$44:
0561    89 9E 54 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x54[BP],BX 
0565    36 A3 56 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x56,AX 
0569    B8 0A 00                  MOV         AX,0x000a 
056C    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0571    89 C3                     MOV         BX,AX 
0573    89 D0                     MOV         AX,DX 
0575    85 D2                     TEST        DX,DX 
0577    75 04                     JNE         L$45 
0579    85 DB                     TEST        BX,BX 
057B    74 23                     JE          L$46 
057D                          L$45:
057D    8E DA                     MOV         DS,DX 
057F    C7 07 6A 00               MOV         word ptr [BX],offset L$296 
0583    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0588    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
058D    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0592    C6 47 08 01               MOV         byte ptr 0x8[BX],0x01 
0596    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
059B    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
05A0                          L$46:
05A0    89 9E 58 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x58[BP],BX 
05A4    36 A3 5A 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x5a,AX 
05A8    B8 0A 00                  MOV         AX,0x000a 
05AB    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
05B0    89 C3                     MOV         BX,AX 
05B2    89 D0                     MOV         AX,DX 
05B4    85 D2                     TEST        DX,DX 
05B6    75 04                     JNE         L$47 
05B8    85 DB                     TEST        BX,BX 
05BA    74 23                     JE          L$48 
05BC                          L$47:
05BC    8E DA                     MOV         DS,DX 
05BE    C7 07 6C 00               MOV         word ptr [BX],offset L$297 
05C2    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
05C7    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
05CC    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
05D1    C6 47 08 01               MOV         byte ptr 0x8[BX],0x01 
05D5    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
05DA    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
05DF                          L$48:
05DF    89 9E 5C 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x5c[BP],BX 
05E3    36 A3 5E 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x5e,AX 
05E7    B8 0A 00                  MOV         AX,0x000a 
05EA    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
05EF    89 C3                     MOV         BX,AX 
05F1    89 D0                     MOV         AX,DX 
05F3    85 D2                     TEST        DX,DX 
05F5    75 04                     JNE         L$49 
05F7    85 DB                     TEST        BX,BX 
05F9    74 23                     JE          L$50 
05FB                          L$49:
05FB    8E DA                     MOV         DS,DX 
05FD    C7 07 73 00               MOV         word ptr [BX],offset L$298 
0601    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0606    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
060B    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0610    C6 47 08 02               MOV         byte ptr 0x8[BX],0x02 
0614    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0619    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
061E                          L$50:
061E    89 9E 60 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x60[BP],BX 
0622    36 A3 62 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x62,AX 
0626    B8 0A 00                  MOV         AX,0x000a 
0629    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
062E    89 C3                     MOV         BX,AX 
0630    89 D0                     MOV         AX,DX 
0632    85 D2                     TEST        DX,DX 
0634    75 04                     JNE         L$51 
0636    85 DB                     TEST        BX,BX 
0638    74 23                     JE          L$52 
063A                          L$51:
063A    8E DA                     MOV         DS,DX 
063C    C7 07 75 00               MOV         word ptr [BX],offset L$299 
0640    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0645    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
064A    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
064F    C6 47 08 02               MOV         byte ptr 0x8[BX],0x02 
0653    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0658    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
065D                          L$52:
065D    89 9E 64 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x64[BP],BX 
0661    36 A3 66 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x66,AX 
0665    B8 0A 00                  MOV         AX,0x000a 
0668    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
066D    89 C3                     MOV         BX,AX 
066F    89 D0                     MOV         AX,DX 
0671    85 D2                     TEST        DX,DX 
0673    75 04                     JNE         L$53 
0675    85 DB                     TEST        BX,BX 
0677    74 23                     JE          L$54 
0679                          L$53:
0679    8E DA                     MOV         DS,DX 
067B    C7 07 78 00               MOV         word ptr [BX],offset L$300 
067F    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0684    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0689    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
068E    C6 47 08 02               MOV         byte ptr 0x8[BX],0x02 
0692    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0697    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
069C                          L$54:
069C    89 9E 68 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x68[BP],BX 
06A0    36 A3 6A 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x6a,AX 
06A4    B8 0A 00                  MOV         AX,0x000a 
06A7    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
06AC    89 C3                     MOV         BX,AX 
06AE    89 D0                     MOV         AX,DX 
06B0    85 D2                     TEST        DX,DX 
06B2    75 04                     JNE         L$55 
06B4    85 DB                     TEST        BX,BX 
06B6    74 23                     JE          L$56 
06B8                          L$55:
06B8    8E DA                     MOV         DS,DX 
06BA    C7 07 7D 00               MOV         word ptr [BX],offset L$301 
06BE    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
06C3    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
06C8    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
06CD    C6 47 08 02               MOV         byte ptr 0x8[BX],0x02 
06D1    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
06D6    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
06DB                          L$56:
06DB    89 9E 6C 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x6c[BP],BX 
06DF    36 A3 6E 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x6e,AX 
06E3    B8 0A 00                  MOV         AX,0x000a 
06E6    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
06EB    89 C3                     MOV         BX,AX 
06ED    89 D0                     MOV         AX,DX 
06EF    85 D2                     TEST        DX,DX 
06F1    75 04                     JNE         L$57 
06F3    85 DB                     TEST        BX,BX 
06F5    74 23                     JE          L$58 
06F7                          L$57:
06F7    8E DA                     MOV         DS,DX 
06F9    C7 07 81 00               MOV         word ptr [BX],offset L$302 
06FD    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0702    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0707    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
070C    C6 47 08 04               MOV         byte ptr 0x8[BX],0x04 
0710    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0715    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
071A                          L$58:
071A    89 9E 70 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x70[BP],BX 
071E    36 A3 72 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x72,AX 
0722    B8 0A 00                  MOV         AX,0x000a 
0725    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
072A    89 C3                     MOV         BX,AX 
072C    89 D0                     MOV         AX,DX 
072E    85 D2                     TEST        DX,DX 
0730    75 04                     JNE         L$59 
0732    85 DB                     TEST        BX,BX 
0734    74 23                     JE          L$60 
0736                          L$59:
0736    8E DA                     MOV         DS,DX 
0738    C7 07 83 00               MOV         word ptr [BX],offset L$303 
073C    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0741    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0746    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
074B    C6 47 08 08               MOV         byte ptr 0x8[BX],0x08 
074F    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0754    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0759                          L$60:
0759    89 9E 74 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x74[BP],BX 
075D    36 A3 76 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x76,AX 
0761    B8 08 00                  MOV         AX,0x0008 
0764    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0769    89 C3                     MOV         BX,AX 
076B    89 D0                     MOV         AX,DX 
076D    85 D2                     TEST        DX,DX 
076F    75 04                     JNE         L$61 
0771    85 DB                     TEST        BX,BX 
0773    74 15                     JE          L$62 
0775                          L$61:
0775    8E DA                     MOV         DS,DX 
0777    C7 07 88 00               MOV         word ptr [BX],offset L$304 
077B    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0780    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0785    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
078A                          L$62:
078A    89 9E 78 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x78[BP],BX 
078E    36 A3 7A 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x7a,AX 
0792    B8 08 00                  MOV         AX,0x0008 
0795    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
079A    89 C3                     MOV         BX,AX 
079C    89 D0                     MOV         AX,DX 
079E    85 D2                     TEST        DX,DX 
07A0    75 04                     JNE         L$63 
07A2    85 DB                     TEST        BX,BX 
07A4    74 15                     JE          L$64 
07A6                          L$63:
07A6    8E DA                     MOV         DS,DX 
07A8    C7 07 8A 00               MOV         word ptr [BX],offset L$305 
07AC    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
07B1    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
07B6    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
07BB                          L$64:
07BB    89 9E 7C 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x7c[BP],BX 
07BF    36 A3 7E 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x7e,AX 
07C3    B8 08 00                  MOV         AX,0x0008 
07C6    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
07CB    89 C3                     MOV         BX,AX 
07CD    89 D0                     MOV         AX,DX 
07CF    85 D2                     TEST        DX,DX 
07D1    75 04                     JNE         L$65 
07D3    85 DB                     TEST        BX,BX 
07D5    74 15                     JE          L$66 
07D7                          L$65:
07D7    8E DA                     MOV         DS,DX 
07D9    C7 07 8D 00               MOV         word ptr [BX],offset L$306 
07DD    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
07E2    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
07E7    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
07EC                          L$66:
07EC    89 9E 80 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x80[BP],BX 
07F0    36 A3 82 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x82,AX 
07F4    B8 08 00                  MOV         AX,0x0008 
07F7    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
07FC    89 C3                     MOV         BX,AX 
07FE    89 D0                     MOV         AX,DX 
0800    85 D2                     TEST        DX,DX 
0802    75 04                     JNE         L$67 
0804    85 DB                     TEST        BX,BX 
0806    74 15                     JE          L$68 
0808                          L$67:
0808    8E DA                     MOV         DS,DX 
080A    C7 07 90 00               MOV         word ptr [BX],offset L$307 
080E    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0813    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0818    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
081D                          L$68:
081D    89 9E 84 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x84[BP],BX 
0821    36 A3 86 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x86,AX 
0825    B8 08 00                  MOV         AX,0x0008 
0828    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
082D    89 C3                     MOV         BX,AX 
082F    89 D0                     MOV         AX,DX 
0831    85 D2                     TEST        DX,DX 
0833    75 04                     JNE         L$69 
0835    85 DB                     TEST        BX,BX 
0837    74 15                     JE          L$70 
0839                          L$69:
0839    8E DA                     MOV         DS,DX 
083B    C7 07 95 00               MOV         word ptr [BX],offset L$308 
083F    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0844    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0849    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
084E                          L$70:
084E    89 9E 88 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x88[BP],BX 
0852    36 A3 8A 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x8a,AX 
0856    B8 08 00                  MOV         AX,0x0008 
0859    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
085E    89 C3                     MOV         BX,AX 
0860    89 D0                     MOV         AX,DX 
0862    85 D2                     TEST        DX,DX 
0864    75 04                     JNE         L$71 
0866    85 DB                     TEST        BX,BX 
0868    74 15                     JE          L$72 
086A                          L$71:
086A    8E DA                     MOV         DS,DX 
086C    C7 07 98 00               MOV         word ptr [BX],offset L$309 
0870    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0875    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
087A    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
087F                          L$72:
087F    89 9E 8C 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x8c[BP],BX 
0883    36 A3 8E 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x8e,AX 
0887    B8 0A 00                  MOV         AX,0x000a 
088A    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
088F    89 C3                     MOV         BX,AX 
0891    89 D0                     MOV         AX,DX 
0893    85 D2                     TEST        DX,DX 
0895    75 04                     JNE         L$73 
0897    85 DB                     TEST        BX,BX 
0899    74 24                     JE          L$74 
089B                          L$73:
089B    8E DA                     MOV         DS,DX 
089D    C7 07 9B 00               MOV         word ptr [BX],offset L$310 
08A1    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
08A6    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
08AB    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
08B0    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
08B5    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
08BA    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
08BF                          L$74:
08BF    89 9E 90 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x90[BP],BX 
08C3    36 A3 92 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x92,AX 
08C7    B8 08 00                  MOV         AX,0x0008 
08CA    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
08CF    89 C3                     MOV         BX,AX 
08D1    89 D0                     MOV         AX,DX 
08D3    85 D2                     TEST        DX,DX 
08D5    75 04                     JNE         L$75 
08D7    85 DB                     TEST        BX,BX 
08D9    74 15                     JE          L$76 
08DB                          L$75:
08DB    8E DA                     MOV         DS,DX 
08DD    C7 07 A1 00               MOV         word ptr [BX],offset L$311 
08E1    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
08E6    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
08EB    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
08F0                          L$76:
08F0    89 9E 94 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x94[BP],BX 
08F4    36 A3 96 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x96,AX 
08F8    B8 08 00                  MOV         AX,0x0008 
08FB    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0900    89 C3                     MOV         BX,AX 
0902    89 D0                     MOV         AX,DX 
0904    85 D2                     TEST        DX,DX 
0906    75 04                     JNE         L$77 
0908    85 DB                     TEST        BX,BX 
090A    74 15                     JE          L$78 
090C                          L$77:
090C    8E DA                     MOV         DS,DX 
090E    C7 07 A7 00               MOV         word ptr [BX],offset L$312 
0912    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0917    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
091C    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0921                          L$78:
0921    89 9E 98 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x98[BP],BX 
0925    36 A3 9A 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x9a,AX 
0929    B8 08 00                  MOV         AX,0x0008 
092C    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0931    89 C3                     MOV         BX,AX 
0933    89 D0                     MOV         AX,DX 
0935    85 D2                     TEST        DX,DX 
0937    75 04                     JNE         L$79 
0939    85 DB                     TEST        BX,BX 
093B    74 15                     JE          L$80 
093D                          L$79:
093D    8E DA                     MOV         DS,DX 
093F    C7 07 B0 00               MOV         word ptr [BX],offset L$313 
0943    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0948    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
094D    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0952                          L$80:
0952    89 9E 9C 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0x9c[BP],BX 
0956    36 A3 9E 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x9e,AX 
095A    B8 08 00                  MOV         AX,0x0008 
095D    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0962    89 C3                     MOV         BX,AX 
0964    89 D0                     MOV         AX,DX 
0966    85 D2                     TEST        DX,DX 
0968    75 04                     JNE         L$81 
096A    85 DB                     TEST        BX,BX 
096C    74 15                     JE          L$82 
096E                          L$81:
096E    8E DA                     MOV         DS,DX 
0970    C7 07 B7 00               MOV         word ptr [BX],offset L$314 
0974    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0979    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
097E    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0983                          L$82:
0983    89 9E A0 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xa0[BP],BX 
0987    36 A3 A2 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xa2,AX 
098B    B8 08 00                  MOV         AX,0x0008 
098E    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0993    89 C3                     MOV         BX,AX 
0995    89 D0                     MOV         AX,DX 
0997    85 D2                     TEST        DX,DX 
0999    75 04                     JNE         L$83 
099B    85 DB                     TEST        BX,BX 
099D    74 15                     JE          L$84 
099F                          L$83:
099F    8E DA                     MOV         DS,DX 
09A1    C7 07 BC 00               MOV         word ptr [BX],offset L$315 
09A5    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
09AA    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
09AF    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
09B4                          L$84:
09B4    89 9E A4 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xa4[BP],BX 
09B8    36 A3 A6 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xa6,AX 
09BC    B8 08 00                  MOV         AX,0x0008 
09BF    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
09C4    89 C3                     MOV         BX,AX 
09C6    89 D0                     MOV         AX,DX 
09C8    85 D2                     TEST        DX,DX 
09CA    75 04                     JNE         L$85 
09CC    85 DB                     TEST        BX,BX 
09CE    74 15                     JE          L$86 
09D0                          L$85:
09D0    8E DA                     MOV         DS,DX 
09D2    C7 07 C0 00               MOV         word ptr [BX],offset L$316 
09D6    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
09DB    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
09E0    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
09E5                          L$86:
09E5    89 9E A8 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xa8[BP],BX 
09E9    36 A3 AA 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xaa,AX 
09ED    B8 08 00                  MOV         AX,0x0008 
09F0    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
09F5    89 C3                     MOV         BX,AX 
09F7    89 D0                     MOV         AX,DX 
09F9    85 D2                     TEST        DX,DX 
09FB    75 04                     JNE         L$87 
09FD    85 DB                     TEST        BX,BX 
09FF    74 15                     JE          L$88 
0A01                          L$87:
0A01    8E DA                     MOV         DS,DX 
0A03    C7 07 C5 00               MOV         word ptr [BX],offset L$317 
0A07    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0A0C    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0A11    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0A16                          L$88:
0A16    89 9E AC 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xac[BP],BX 
0A1A    36 A3 AE 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xae,AX 
0A1E    B8 08 00                  MOV         AX,0x0008 
0A21    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0A26    89 C3                     MOV         BX,AX 
0A28    89 D0                     MOV         AX,DX 
0A2A    85 D2                     TEST        DX,DX 
0A2C    75 04                     JNE         L$89 
0A2E    85 DB                     TEST        BX,BX 
0A30    74 15                     JE          L$90 
0A32                          L$89:
0A32    8E DA                     MOV         DS,DX 
0A34    C7 07 C9 00               MOV         word ptr [BX],offset L$318 
0A38    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0A3D    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0A42    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0A47                          L$90:
0A47    89 9E B0 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xb0[BP],BX 
0A4B    36 A3 B2 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xb2,AX 
0A4F    B8 08 00                  MOV         AX,0x0008 
0A52    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0A57    89 C3                     MOV         BX,AX 
0A59    89 D0                     MOV         AX,DX 
0A5B    85 D2                     TEST        DX,DX 
0A5D    75 04                     JNE         L$91 
0A5F    85 DB                     TEST        BX,BX 
0A61    74 15                     JE          L$92 
0A63                          L$91:
0A63    8E DA                     MOV         DS,DX 
0A65    C7 07 CF 00               MOV         word ptr [BX],offset L$319 
0A69    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0A6E    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0A73    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0A78                          L$92:
0A78    89 9E B4 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xb4[BP],BX 
0A7C    36 A3 B6 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xb6,AX 
0A80    B8 0A 00                  MOV         AX,0x000a 
0A83    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0A88    89 C3                     MOV         BX,AX 
0A8A    89 D0                     MOV         AX,DX 
0A8C    85 D2                     TEST        DX,DX 
0A8E    75 04                     JNE         L$93 
0A90    85 DB                     TEST        BX,BX 
0A92    74 23                     JE          L$94 
0A94                          L$93:
0A94    8E DA                     MOV         DS,DX 
0A96    C7 07 D2 00               MOV         word ptr [BX],offset L$320 
0A9A    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0A9F    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0AA4    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0AA9    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
0AAD    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0AB2    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0AB7                          L$94:
0AB7    89 9E B8 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xb8[BP],BX 
0ABB    36 A3 BA 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xba,AX 
0ABF    B8 0A 00                  MOV         AX,0x000a 
0AC2    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0AC7    89 C3                     MOV         BX,AX 
0AC9    89 D0                     MOV         AX,DX 
0ACB    85 D2                     TEST        DX,DX 
0ACD    75 04                     JNE         L$95 
0ACF    85 DB                     TEST        BX,BX 
0AD1    74 23                     JE          L$96 
0AD3                          L$95:
0AD3    8E DA                     MOV         DS,DX 
0AD5    C7 07 D5 00               MOV         word ptr [BX],offset L$321 
0AD9    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0ADE    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0AE3    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0AE8    C6 47 08 01               MOV         byte ptr 0x8[BX],0x01 
0AEC    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0AF1    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0AF6                          L$96:
0AF6    89 9E BC 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xbc[BP],BX 
0AFA    36 A3 BE 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xbe,AX 
0AFE    B8 08 00                  MOV         AX,0x0008 
0B01    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0B06    89 C3                     MOV         BX,AX 
0B08    89 D0                     MOV         AX,DX 
0B0A    85 D2                     TEST        DX,DX 
0B0C    75 04                     JNE         L$97 
0B0E    85 DB                     TEST        BX,BX 
0B10    74 15                     JE          L$98 
0B12                          L$97:
0B12    8E DA                     MOV         DS,DX 
0B14    C7 07 D8 00               MOV         word ptr [BX],offset L$322 
0B18    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0B1D    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0B22    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0B27                          L$98:
0B27    89 9E C0 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xc0[BP],BX 
0B2B    36 A3 C2 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xc2,AX 
0B2F    B8 08 00                  MOV         AX,0x0008 
0B32    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0B37    89 C3                     MOV         BX,AX 
0B39    89 D0                     MOV         AX,DX 
0B3B    85 D2                     TEST        DX,DX 
0B3D    75 04                     JNE         L$99 
0B3F    85 DB                     TEST        BX,BX 
0B41    74 15                     JE          L$100 
0B43                          L$99:
0B43    8E DA                     MOV         DS,DX 
0B45    C7 07 DF 00               MOV         word ptr [BX],offset L$323 
0B49    C7 47 02 00 00            MOV         word ptr 0x2[BX],Tags_DATA2 
0B4E    C7 47 04 04 00            MOV         word ptr 0x4[BX],offset void (far * const far __vftbl[])()+0x4 
0B53    C7 47 06 00 00            MOV         word ptr 0x6[BX],seg void (far * const far __vftbl[])() 
0B58                          L$100:
0B58    89 9E C4 00               MOV         word ptr HTMLTagHandler const far * far tagHandlers[]+0xc4[BP],BX 
0B5C    36 A3 C6 00               MOV         word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0xc6,AX 
0B60    5D                        POP         BP 
0B61    5A                        POP         DX 
0B62    5B                        POP         BX 
0B63    CB                        RETF        

Routine Size: 2916 bytes,    Routine Base: Tags_TEXT + 0000

0B64                          HTMLTagHandler const far * far DetermineTag( char const far * ):
0B64    53                        PUSH        BX 
0B65    51                        PUSH        CX 
0B66    56                        PUSH        SI 
0B67    57                        PUSH        DI 
0B68    55                        PUSH        BP 
0B69    89 E5                     MOV         BP,SP 
0B6B    83 EC 06                  SUB         SP,0x0006 
0B6E    89 C7                     MOV         DI,AX 
0B70    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0B73    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0B78    EB 03                     JMP         L$102 
0B7A                          L$101:
0B7A    FF 46 FC                  INC         word ptr -0x4[BP] 
0B7D                          L$102:
0B7D    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0B80    D1 E3                     SHL         BX,0x01 
0B82    D1 E3                     SHL         BX,0x01 
0B84    36 8B B7 00 00            MOV         SI,word ptr SS:HTMLTagHandler const far * far tagHandlers[][BX] 
0B89    36 8B 87 02 00            MOV         AX,word ptr SS:HTMLTagHandler const far * far tagHandlers[]+0x2[BX] 
0B8E    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0B91    85 C0                     TEST        AX,AX 
0B93    75 04                     JNE         L$103 
0B95    85 F6                     TEST        SI,SI 
0B97    74 1C                     JE          L$104 
0B99                          L$103:
0B99    8E D8                     MOV         DS,AX 
0B9B    8B 1C                     MOV         BX,word ptr [SI] 
0B9D    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0BA0    89 F8                     MOV         AX,DI 
0BA2    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0BA5    9A 00 00 00 00            CALL        stricmp_ 
0BAA    85 C0                     TEST        AX,AX 
0BAC    75 CC                     JNE         L$101 
0BAE    89 F0                     MOV         AX,SI 
0BB0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0BB3    EB 2F                     JMP         L$106 
0BB5                          L$104:
0BB5    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::__onceonly[],0x01 
0BBB    75 22                     JNE         L$105 
0BBD    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::__onceonly[],0x01 
0BC3    36 C7 06 00 00 E6 00      MOV         word ptr SS:DetermineTag const far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::genericTag,offset L$324 
0BCA    36 C7 06 02 00 00 00      MOV         word ptr SS:DetermineTag const far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::genericTag+0x2,Tags_DATA2 
0BD1    36 C7 06 04 00 04 00      MOV         word ptr SS:DetermineTag const far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::genericTag+0x4,offset void (far * const far __vftbl[])()+0x4 
0BD8    36 C7 06 06 00 00 00      MOV         word ptr SS:DetermineTag const far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::genericTag+0x6,seg void (far * const far __vftbl[])() 
0BDF                          L$105:
0BDF    B8 00 00                  MOV         AX,offset DetermineTag const far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::genericTag 
0BE2    8C D2                     MOV         DX,SS 
0BE4                          L$106:
0BE4    89 EC                     MOV         SP,BP 
0BE6    5D                        POP         BP 
0BE7    5F                        POP         DI 
0BE8    5E                        POP         SI 
0BE9    59                        POP         CX 
0BEA    5B                        POP         BX 
0BEB    CB                        RETF        
0BEC                          void far ApplyCharset( HTMLParser far &, char const far * ):
0BEC    56                        PUSH        SI 
0BED    57                        PUSH        DI 
0BEE    55                        PUSH        BP 
0BEF    89 E5                     MOV         BP,SP 
0BF1    50                        PUSH        AX 
0BF2    52                        PUSH        DX 
0BF3    89 DF                     MOV         DI,BX 
0BF5    89 CE                     MOV         SI,CX 
0BF7    BB EE 00                  MOV         BX,offset L$325 
0BFA    B9 00 00                  MOV         CX,Tags_DATA2 
0BFD    89 F8                     MOV         AX,DI 
0BFF    89 F2                     MOV         DX,SI 
0C01    9A 00 00 00 00            CALL        stricmp_ 
0C06    85 C0                     TEST        AX,AX 
0C08    74 13                     JE          L$107 
0C0A    BB F4 00                  MOV         BX,offset L$326 
0C0D    B9 00 00                  MOV         CX,Tags_DATA2 
0C10    89 F8                     MOV         AX,DI 
0C12    89 F2                     MOV         DX,SI 
0C14    9A 00 00 00 00            CALL        stricmp_ 
0C19    85 C0                     TEST        AX,AX 
0C1B    75 05                     JNE         L$108 
0C1D                          L$107:
0C1D    31 DB                     XOR         BX,BX 
0C1F    E9 E5 00                  JMP         L$116 
0C22                          L$108:
0C22    BB F9 00                  MOV         BX,offset L$327 
0C25    B9 00 00                  MOV         CX,Tags_DATA2 
0C28    89 F8                     MOV         AX,DI 
0C2A    89 F2                     MOV         DX,SI 
0C2C    9A 00 00 00 00            CALL        stricmp_ 
0C31    85 C0                     TEST        AX,AX 
0C33    74 13                     JE          L$109 
0C35    BB 04 01                  MOV         BX,offset L$328 
0C38    B9 00 00                  MOV         CX,Tags_DATA2 
0C3B    89 F8                     MOV         AX,DI 
0C3D    89 F2                     MOV         DX,SI 
0C3F    9A 00 00 00 00            CALL        stricmp_ 
0C44    85 C0                     TEST        AX,AX 
0C46    75 06                     JNE         L$110 
0C48                          L$109:
0C48    BB 01 00                  MOV         BX,0x0001 
0C4B    E9 B9 00                  JMP         L$116 
0C4E                          L$110:
0C4E    BB 11 01                  MOV         BX,offset L$329 
0C51    B9 00 00                  MOV         CX,Tags_DATA2 
0C54    89 F8                     MOV         AX,DI 
0C56    89 F2                     MOV         DX,SI 
0C58    9A 00 00 00 00            CALL        stricmp_ 
0C5D    85 C0                     TEST        AX,AX 
0C5F    74 13                     JE          L$111 
0C61    BB 1C 01                  MOV         BX,offset L$330 
0C64    B9 00 00                  MOV         CX,Tags_DATA2 
0C67    89 F8                     MOV         AX,DI 
0C69    89 F2                     MOV         DX,SI 
0C6B    9A 00 00 00 00            CALL        stricmp_ 
0C70    85 C0                     TEST        AX,AX 
0C72    75 06                     JNE         L$112 
0C74                          L$111:
0C74    BB 02 00                  MOV         BX,0x0002 
0C77    E9 8D 00                  JMP         L$116 
0C7A                          L$112:
0C7A    BB 29 01                  MOV         BX,offset L$331 
0C7D    B9 00 00                  MOV         CX,Tags_DATA2 
0C80    89 F8                     MOV         AX,DI 
0C82    89 F2                     MOV         DX,SI 
0C84    9A 00 00 00 00            CALL        stricmp_ 
0C89    85 C0                     TEST        AX,AX 
0C8B    74 26                     JE          L$113 
0C8D    BB 36 01                  MOV         BX,offset L$332 
0C90    B9 00 00                  MOV         CX,Tags_DATA2 
0C93    89 F8                     MOV         AX,DI 
0C95    89 F2                     MOV         DX,SI 
0C97    9A 00 00 00 00            CALL        stricmp_ 
0C9C    85 C0                     TEST        AX,AX 
0C9E    74 13                     JE          L$113 
0CA0    BB 3D 01                  MOV         BX,offset L$333 
0CA3    B9 00 00                  MOV         CX,Tags_DATA2 
0CA6    89 F8                     MOV         AX,DI 
0CA8    89 F2                     MOV         DX,SI 
0CAA    9A 00 00 00 00            CALL        stricmp_ 
0CAF    85 C0                     TEST        AX,AX 
0CB1    75 05                     JNE         L$114 
0CB3                          L$113:
0CB3    BB 03 00                  MOV         BX,0x0003 
0CB6    EB 4F                     JMP         L$116 
0CB8                          L$114:
0CB8    BB 45 01                  MOV         BX,offset L$334 
0CBB    B9 00 00                  MOV         CX,Tags_DATA2 
0CBE    89 F8                     MOV         AX,DI 
0CC0    89 F2                     MOV         DX,SI 
0CC2    9A 00 00 00 00            CALL        stricmp_ 
0CC7    85 C0                     TEST        AX,AX 
0CC9    74 39                     JE          L$115 
0CCB    BB 4B 01                  MOV         BX,offset L$335 
0CCE    B9 00 00                  MOV         CX,Tags_DATA2 
0CD1    89 F8                     MOV         AX,DI 
0CD3    89 F2                     MOV         DX,SI 
0CD5    9A 00 00 00 00            CALL        stricmp_ 
0CDA    85 C0                     TEST        AX,AX 
0CDC    74 26                     JE          L$115 
0CDE    BB 52 01                  MOV         BX,offset L$336 
0CE1    B9 00 00                  MOV         CX,Tags_DATA2 
0CE4    89 F8                     MOV         AX,DI 
0CE6    89 F2                     MOV         DX,SI 
0CE8    9A 00 00 00 00            CALL        stricmp_ 
0CED    85 C0                     TEST        AX,AX 
0CEF    74 13                     JE          L$115 
0CF1    BB 59 01                  MOV         BX,offset L$337 
0CF4    B9 00 00                  MOV         CX,Tags_DATA2 
0CF7    89 F8                     MOV         AX,DI 
0CF9    89 F2                     MOV         DX,SI 
0CFB    9A 00 00 00 00            CALL        stricmp_ 
0D00    85 C0                     TEST        AX,AX 
0D02    75 0E                     JNE         L$117 
0D04                          L$115:
0D04    BB 04 00                  MOV         BX,0x0004 
0D07                          L$116:
0D07    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0D0A    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0D0D    9A 00 00 00 00            CALL        void far HTMLParser::SetTextEncoding( TextEncoding::Type ) 
0D12                          L$117:
0D12    89 EC                     MOV         SP,BP 
0D14    5D                        POP         BP 
0D15    5F                        POP         DI 
0D16    5E                        POP         SI 
0D17    C3                        RET         

Routine Size: 436 bytes,    Routine Base: Tags_TEXT + 0B64

0D18                          void far HrTagHandler::Open( HTMLParser far &, char far * ) const:
0D18    56                        PUSH        SI 
0D19    57                        PUSH        DI 
0D1A    55                        PUSH        BP 
0D1B    89 E5                     MOV         BP,SP 
0D1D    89 DE                     MOV         SI,BX 
0D1F    89 CF                     MOV         DI,CX 
0D21    B9 01 00                  MOV         CX,0x0001 
0D24    89 CB                     MOV         BX,CX 
0D26    B8 00 00                  MOV         AX,offset DataPack far Assets 
0D29    8C D2                     MOV         DX,SS 
0D2B    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
0D30    89 C3                     MOV         BX,AX 
0D32    8E DA                     MOV         DS,DX 
0D34    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
0D38    30 E7                     XOR         BH,AH 
0D3A    31 D2                     XOR         DX,DX 
0D3C    52                        PUSH        DX 
0D3D    B9 01 00                  MOV         CX,0x0001 
0D40    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0D43    8C D2                     MOV         DX,SS 
0D45    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
0D4A    89 C3                     MOV         BX,AX 
0D4C    89 D1                     MOV         CX,DX 
0D4E    89 F0                     MOV         AX,SI 
0D50    89 FA                     MOV         DX,DI 
0D52    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
0D57    E9 BD 04                  JMP         L$152 

Routine Size: 66 bytes,    Routine Base: Tags_TEXT + 0D18

0D5A                          void far BrTagHandler::Open( HTMLParser far &, char far * ) const:
0D5A    56                        PUSH        SI 
0D5B    57                        PUSH        DI 
0D5C    55                        PUSH        BP 
0D5D    89 E5                     MOV         BP,SP 
0D5F    50                        PUSH        AX 
0D60    89 DF                     MOV         DI,BX 
0D62    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0D65    8E D9                     MOV         DS,CX 
0D67    81 C3 0A 0A               ADD         BX,0x0a0a 
0D6B    C5 37                     LDS         SI,dword ptr [BX] 
0D6D    8B 04                     MOV         AX,word ptr [SI] 
0D6F    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0D72    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0D77    89 C3                     MOV         BX,AX 
0D79    8E DA                     MOV         DS,DX 
0D7B    8B 5F 01                  MOV         BX,word ptr 0x1[BX] 
0D7E    30 FF                     XOR         BH,BH 
0D80    31 C9                     XOR         CX,CX 
0D82    B8 00 00                  MOV         AX,offset DataPack far Assets 
0D85    8C D2                     MOV         DX,SS 
0D87    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
0D8C    89 C3                     MOV         BX,AX 
0D8E    8E DA                     MOV         DS,DX 
0D90    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
0D94    30 E7                     XOR         BH,AH 
0D96    B8 01 00                  MOV         AX,0x0001 
0D99    50                        PUSH        AX 
0D9A    31 C9                     XOR         CX,CX 
0D9C    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0D9F    8C D2                     MOV         DX,SS 
0DA1    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
0DA6    89 C3                     MOV         BX,AX 
0DA8    89 D1                     MOV         CX,DX 
0DAA    89 F8                     MOV         AX,DI 
0DAC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0DAF    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
0DB4    E9 5E 04                  JMP         L$151 

Routine Size: 93 bytes,    Routine Base: Tags_TEXT + 0D5A

0DB7                          void far HTagHandler::Open( HTMLParser far &, char far * ) const:
0DB7    56                        PUSH        SI 
0DB8    57                        PUSH        DI 
0DB9    55                        PUSH        BP 
0DBA    89 E5                     MOV         BP,SP 
0DBC    83 EC 06                  SUB         SP,0x0006 
0DBF    89 C6                     MOV         SI,AX 
0DC1    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0DC4    89 DF                     MOV         DI,BX 
0DC6    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0DC9    8E DA                     MOV         DS,DX 
0DCB    83 7C 08 03               CMP         word ptr 0x8[SI],0x0003 
0DCF    7C 07                     JL          L$118 
0DD1    C7 46 FE 01 00            MOV         word ptr -0x2[BP],0x0001 
0DD6    EB 05                     JMP         L$119 
0DD8                          L$118:
0DD8    C7 46 FE 02 00            MOV         word ptr -0x2[BP],0x0002 
0DDD                          L$119:
0DDD    B9 01 00                  MOV         CX,0x0001 
0DE0    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0DE3    B8 00 00                  MOV         AX,offset DataPack far Assets 
0DE6    8C D2                     MOV         DX,SS 
0DE8    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
0DED    89 C3                     MOV         BX,AX 
0DEF    8E DA                     MOV         DS,DX 
0DF1    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0DF5    30 E4                     XOR         AH,AH 
0DF7    99                        CWD         
0DF8    2B C2                     SUB         AX,DX 
0DFA    D1 F8                     SAR         AX,0x01 
0DFC    89 C3                     MOV         BX,AX 
0DFE    31 C0                     XOR         AX,AX 
0E00    50                        PUSH        AX 
0E01    31 C9                     XOR         CX,CX 
0E03    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0E06    8C D2                     MOV         DX,SS 
0E08    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
0E0D    89 C3                     MOV         BX,AX 
0E0F    89 D1                     MOV         CX,DX 
0E11    89 F8                     MOV         AX,DI 
0E13    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0E16    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
0E1B    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0E1E    56                        PUSH        SI 
0E1F    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0E22    BB 01 00                  MOV         BX,0x0001 
0E25    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0E28    8C D2                     MOV         DX,SS 
0E2A    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int ) 
0E2F                          L$120:
0E2F    89 C3                     MOV         BX,AX 
0E31    89 D1                     MOV         CX,DX 
0E33                          L$121:
0E33    89 F8                     MOV         AX,DI 
0E35    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0E38    E9 D5 03                  JMP         L$150 

Routine Size: 132 bytes,    Routine Base: Tags_TEXT + 0DB7

0E3B                          void far HTagHandler::Close( HTMLParser far & ) const:
0E3B    56                        PUSH        SI 
0E3C    57                        PUSH        DI 
0E3D    55                        PUSH        BP 
0E3E    89 E5                     MOV         BP,SP 
0E40    83 EC 06                  SUB         SP,0x0006 
0E43    89 C6                     MOV         SI,AX 
0E45    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0E48    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0E4B    89 CF                     MOV         DI,CX 
0E4D    8E DA                     MOV         DS,DX 
0E4F    83 7C 08 03               CMP         word ptr 0x8[SI],0x0003 
0E53    7C 05                     JL          L$122 
0E55    BB 01 00                  MOV         BX,0x0001 
0E58    EB 03                     JMP         L$123 
0E5A                          L$122:
0E5A    BB 02 00                  MOV         BX,0x0002 
0E5D                          L$123:
0E5D    B9 01 00                  MOV         CX,0x0001 
0E60    B8 00 00                  MOV         AX,offset DataPack far Assets 
0E63    8C D2                     MOV         DX,SS 
0E65    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
0E6A    89 C3                     MOV         BX,AX 
0E6C    8E DA                     MOV         DS,DX 
0E6E    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0E72    30 E4                     XOR         AH,AH 
0E74    99                        CWD         
0E75    2B C2                     SUB         AX,DX 
0E77    D1 F8                     SAR         AX,0x01 
0E79    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0E7C    89 F3                     MOV         BX,SI 
0E7E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0E81    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0E84    89 FA                     MOV         DX,DI 
0E86    9A 00 00 00 00            CALL        void far HTMLParser::PopContext( HTMLTagHandler const far * ) 
0E8B    31 C0                     XOR         AX,AX 
0E8D    50                        PUSH        AX 
0E8E    31 C9                     XOR         CX,CX 
0E90    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0E93    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0E96    8C D2                     MOV         DX,SS 
0E98    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
0E9D    89 C3                     MOV         BX,AX 
0E9F    89 D1                     MOV         CX,DX 
0EA1    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0EA4    89 FA                     MOV         DX,DI 
0EA6    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
0EAB                          L$124:
0EAB    89 EC                     MOV         SP,BP 
0EAD    5D                        POP         BP 
0EAE    5F                        POP         DI 
0EAF    5E                        POP         SI 
0EB0    CB                        RETF        

Routine Size: 118 bytes,    Routine Base: Tags_TEXT + 0E3B

0EB1                          void far SizeTagHandler::Open( HTMLParser far &, char far * ) const:
0EB1    56                        PUSH        SI 
0EB2    57                        PUSH        DI 
0EB3    55                        PUSH        BP 
0EB4    89 E5                     MOV         BP,SP 
0EB6    50                        PUSH        AX 
0EB7    89 C6                     MOV         SI,AX 
0EB9    8E DA                     MOV         DS,DX 
0EBB    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0EBE    89 CF                     MOV         DI,CX 
0EC0    52                        PUSH        DX 
0EC1    50                        PUSH        AX 
0EC2    8B 5C 08                  MOV         BX,word ptr 0x8[SI] 
0EC5    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0EC8    8C D2                     MOV         DX,SS 
0ECA    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::ConstructFontSize( Allocator far &, int ) 
0ECF    89 C3                     MOV         BX,AX 
0ED1    89 D1                     MOV         CX,DX 
0ED3    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0ED6                          L$125:
0ED6    89 FA                     MOV         DX,DI 
0ED8    E9 35 03                  JMP         L$150 

Routine Size: 42 bytes,    Routine Base: Tags_TEXT + 0EB1

0EDB                          void far OptionTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far SelectTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far TableCellTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far TableRowTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far TableTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far ButtonTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far ListTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far FontTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far StyleTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far SectionTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far BlockTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far ATagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far LiTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 0EDB

0EDB                          void far SizeTagHandler::Close( HTMLParser far & ) const:
0EDB    56                        PUSH        SI 
0EDC    57                        PUSH        DI 
0EDD    89 DE                     MOV         SI,BX 
0EDF    89 CF                     MOV         DI,CX 
0EE1    89 C3                     MOV         BX,AX 
0EE3    89 D1                     MOV         CX,DX 
0EE5    89 F0                     MOV         AX,SI 
0EE7    89 FA                     MOV         DX,DI 
0EE9    9A 00 00 00 00            CALL        void far HTMLParser::PopContext( HTMLTagHandler const far * ) 
0EEE    5F                        POP         DI 
0EEF    5E                        POP         SI 
0EF0    CB                        RETF        

Routine Size: 22 bytes,    Routine Base: Tags_TEXT + 0EDB

0EF1                          void far LiTagHandler::Open( HTMLParser far &, char far * ) const:
0EF1    56                        PUSH        SI 
0EF2    57                        PUSH        DI 
0EF3    55                        PUSH        BP 
0EF4    89 E5                     MOV         BP,SP 
0EF6    50                        PUSH        AX 
0EF7    50                        PUSH        AX 
0EF8    52                        PUSH        DX 
0EF9    89 DE                     MOV         SI,BX 
0EFB    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0EFE    8E D9                     MOV         DS,CX 
0F00    8D BF 0A 0A               LEA         DI,0xa0a[BX] 
0F04    C5 1D                     LDS         BX,dword ptr [DI] 
0F06    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0F09    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0F0C    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
0F0F    75 15                     JNE         L$126 
0F11    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0F14    75 10                     JNE         L$126 
0F16    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0F19    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0F1C    89 F0                     MOV         AX,SI 
0F1E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0F21    9A 00 00 00 00            CALL        void far HTMLParser::PopContext( HTMLTagHandler const far * ) 
0F26                          L$126:
0F26    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0F29    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0F2C    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0F2F    8C D2                     MOV         DX,SS 
0F31    9A 00 00 00 00            CALL        ListItemNode::Data far * far ListItemNode::Construct( Allocator far & ) 
0F36    89 C3                     MOV         BX,AX 
0F38    89 D1                     MOV         CX,DX 
0F3A    89 F0                     MOV         AX,SI 
0F3C    E9 CE 02                  JMP         L$149 

Routine Size: 78 bytes,    Routine Base: Tags_TEXT + 0EF1

0F3F                          void far ATagHandler::Open( HTMLParser far &, char far * ) const:
0F3F    56                        PUSH        SI 
0F40    57                        PUSH        DI 
0F41    55                        PUSH        BP 
0F42    89 E5                     MOV         BP,SP 
0F44    83 EC 12                  SUB         SP,0x0012 
0F47    50                        PUSH        AX 
0F48    52                        PUSH        DX 
0F49    53                        PUSH        BX 
0F4A    51                        PUSH        CX 
0F4B    31 C0                     XOR         AX,AX 
0F4D    50                        PUSH        AX 
0F4E    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0F51    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0F54    8C D2                     MOV         DX,SS 
0F56    8D 46 EE                  LEA         AX,-0x12[BP] 
0F59    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
0F5E    31 FF                     XOR         DI,DI 
0F60    31 F6                     XOR         SI,SI 
0F62                          L$127:
0F62    8C D2                     MOV         DX,SS 
0F64    8D 46 EE                  LEA         AX,-0x12[BP] 
0F67    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
0F6C    84 C0                     TEST        AL,AL 
0F6E    74 58                     JE          L$130 
0F70    BB 5D 01                  MOV         BX,offset L$338 
0F73    B9 00 00                  MOV         CX,Tags_DATA2 
0F76    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
0F79    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0F7C    9A 00 00 00 00            CALL        stricmp_ 
0F81    85 C0                     TEST        AX,AX 
0F83    75 DD                     JNE         L$127 
0F85    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
0F88    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
0F8B    36 8B 36 00 00            MOV         SI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
0F90    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
0F94    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0F97    89 F8                     MOV         AX,DI 
0F99    89 CA                     MOV         DX,CX 
0F9B    9A 00 00 00 00            CALL        strlen_ 
0FA0    89 C3                     MOV         BX,AX 
0FA2    43                        INC         BX 
0FA3    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0FA6    8C D2                     MOV         DX,SS 
0FA8    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0FAB    FF 1C                     CALL        dword ptr [SI] 
0FAD    89 C6                     MOV         SI,AX 
0FAF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0FB2    85 D2                     TEST        DX,DX 
0FB4    75 04                     JNE         L$128 
0FB6    85 C0                     TEST        AX,AX 
0FB8    74 07                     JE          L$129 
0FBA                          L$128:
0FBA    89 FB                     MOV         BX,DI 
0FBC    9A 00 00 00 00            CALL        strcpy_ 
0FC1                          L$129:
0FC1    89 F7                     MOV         DI,SI 
0FC3    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
0FC6    EB 9A                     JMP         L$127 
0FC8                          L$130:
0FC8    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0FCB    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0FCE    85 F6                     TEST        SI,SI 
0FD0    75 04                     JNE         L$131 
0FD2    85 FF                     TEST        DI,DI 
0FD4    74 06                     JE          L$132 
0FD6                          L$131:
0FD6    89 FA                     MOV         DX,DI 
0FD8    89 F0                     MOV         AX,SI 
0FDA    EB 06                     JMP         L$133 
0FDC                          L$132:
0FDC    BA 62 01                  MOV         DX,offset L$339 
0FDF    B8 00 00                  MOV         AX,Tags_DATA2 
0FE2                          L$133:
0FE2    89 D3                     MOV         BX,DX 
0FE4    89 C1                     MOV         CX,AX 
0FE6    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0FE9    8C D2                     MOV         DX,SS 
0FEB    9A 00 00 00 00            CALL        LinkNode::Data far * far LinkNode::Construct( Allocator far &, char const far * ) 
0FF0    89 C3                     MOV         BX,AX 
0FF2    89 D1                     MOV         CX,DX 
0FF4                          L$134:
0FF4    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0FF7    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
0FFA    E9 13 02                  JMP         L$150 

Routine Size: 190 bytes,    Routine Base: Tags_TEXT + 0F3F

0FFD                          void far BlockTagHandler::Open( HTMLParser far &, char far * ) const:
0FFD    56                        PUSH        SI 
0FFE    57                        PUSH        DI 
0FFF    55                        PUSH        BP 
1000    89 E5                     MOV         BP,SP 
1002    50                        PUSH        AX 
1003    50                        PUSH        AX 
1004    89 C6                     MOV         SI,AX 
1006    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1009    89 5E FC                  MOV         word ptr -0x4[BP],BX 
100C    89 CF                     MOV         DI,CX 
100E    31 C9                     XOR         CX,CX 
1010    BB 01 00                  MOV         BX,0x0001 
1013    B8 00 00                  MOV         AX,offset DataPack far Assets 
1016    8C D2                     MOV         DX,SS 
1018    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
101D    89 C3                     MOV         BX,AX 
101F    8E DA                     MOV         DS,DX 
1021    8A 8F 60 04               MOV         CL,byte ptr 0x460[BX] 
1025    30 ED                     XOR         CH,CH 
1027    FF 76 FE                  PUSH        word ptr -0x2[BP] 
102A    56                        PUSH        SI 
102B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
102E    80 7C 08 00               CMP         byte ptr 0x8[SI],0x00 
1032    74 04                     JE          L$135 
1034    D1 F9                     SAR         CX,0x01 
1036    EB 02                     JMP         L$136 
1038                          L$135:
1038    30 C9                     XOR         CL,CL 
103A                          L$136:
103A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
103D    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
1040    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1043    8C D2                     MOV         DX,SS 
1045    9A 00 00 00 00            CALL        BlockNode::Data far * far BlockNode::Construct( Allocator far &, int, int ) 
104A    89 C3                     MOV         BX,AX 
104C    89 D1                     MOV         CX,DX 
104E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1051    E9 82 FE                  JMP         L$125 

Routine Size: 87 bytes,    Routine Base: Tags_TEXT + 0FFD

1054                          void far SectionTagHandler::Open( HTMLParser far &, char far * ) const:
1054    56                        PUSH        SI 
1055    57                        PUSH        DI 
1056    55                        PUSH        BP 
1057    89 E5                     MOV         BP,SP 
1059    83 EC 1C                  SUB         SP,0x001c 
105C    89 C6                     MOV         SI,AX 
105E    89 D7                     MOV         DI,DX 
1060    89 5E FE                  MOV         word ptr -0x2[BP],BX 
1063    89 4E F8                  MOV         word ptr -0x8[BP],CX 
1066    8E DA                     MOV         DS,DX 
1068    8A 44 08                  MOV         AL,byte ptr 0x8[SI] 
106B    98                        CBW         
106C    89 C3                     MOV         BX,AX 
106E    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1071    8C D2                     MOV         DX,SS 
1073    9A 00 00 00 00            CALL        SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type ) 
1078    89 46 FA                  MOV         word ptr -0x6[BP],AX 
107B    89 56 FC                  MOV         word ptr -0x4[BP],DX 
107E    57                        PUSH        DI 
107F    56                        PUSH        SI 
1080    89 C3                     MOV         BX,AX 
1082    89 D1                     MOV         CX,DX 
1084    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
1087    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
108A    9A 00 00 00 00            CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
108F    8E DF                     MOV         DS,DI 
1091    80 7C 08 03               CMP         byte ptr 0x8[SI],0x03 
1095    74 03                     JE          L$138 
1097                          L$137:
1097    E9 CD 00                  JMP         L$144 
109A                          L$138:
109A    31 C0                     XOR         AX,AX 
109C    50                        PUSH        AX 
109D    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
10A0    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
10A3    8C D2                     MOV         DX,SS 
10A5    8D 46 E4                  LEA         AX,-0x1c[BP] 
10A8    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
10AD                          L$139:
10AD    8C D2                     MOV         DX,SS 
10AF    8D 46 E4                  LEA         AX,-0x1c[BP] 
10B2    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
10B7    84 C0                     TEST        AL,AL 
10B9    74 DC                     JE          L$137 
10BB    BB 63 01                  MOV         BX,offset L$340 
10BE    B9 00 00                  MOV         CX,Tags_DATA2 
10C1    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
10C4    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
10C7    9A 00 00 00 00            CALL        stricmp_ 
10CC    85 C0                     TEST        AX,AX 
10CE    75 1D                     JNE         L$140 
10D0    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
10D3    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
10D6    9A 00 00 00 00            CALL        char unsigned far HTMLParser::ParseColourCode( char const far * ) 
10DB    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
10DE    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
10E1    8B 1F                     MOV         BX,word ptr [BX] 
10E3    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
10E6    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
10E9    88 87 44 02               MOV         byte ptr 0x244[BX],AL 
10ED                          L$140:
10ED    BB 68 01                  MOV         BX,offset L$341 
10F0    B9 00 00                  MOV         CX,Tags_DATA2 
10F3    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
10F6    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
10F9    9A 00 00 00 00            CALL        stricmp_ 
10FE    85 C0                     TEST        AX,AX 
1100    75 1D                     JNE         L$141 
1102    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1105    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
1108    9A 00 00 00 00            CALL        char unsigned far HTMLParser::ParseColourCode( char const far * ) 
110D    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1110    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
1113    8B 1F                     MOV         BX,word ptr [BX] 
1115    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
1118    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
111B    88 87 43 02               MOV         byte ptr 0x243[BX],AL 
111F                          L$141:
111F    BB 6D 01                  MOV         BX,offset L$342 
1122    B9 00 00                  MOV         CX,Tags_DATA2 
1125    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1128    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
112B    9A 00 00 00 00            CALL        stricmp_ 
1130    85 C0                     TEST        AX,AX 
1132    74 03                     JE          L$143 
1134                          L$142:
1134    E9 76 FF                  JMP         L$139 
1137                          L$143:
1137    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
113A    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
113D    9A 00 00 00 00            CALL        char unsigned far HTMLParser::ParseColourCode( char const far * ) 
1142    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1145    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
1148    8B 1F                     MOV         BX,word ptr [BX] 
114A    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
114D    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
1150    88 87 42 02               MOV         byte ptr 0x242[BX],AL 
1154    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1158    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
115D    05 E0 02                  ADD         AX,0x02e0 
1160    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
1165    EB CD                     JMP         L$142 
1167                          L$144:
1167    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
116B    75 06                     JNE         L$145 
116D    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1171    74 3C                     JE          L$146 
1173                          L$145:
1173    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1176    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1179    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
117E    16                        PUSH        SS 
117F    07                        POP         ES 
1180    8D 7E F2                  LEA         DI,-0xe[BP] 
1183    8E DA                     MOV         DS,DX 
1185    89 C6                     MOV         SI,AX 
1187    A5                        MOVSW       
1188    A5                        MOVSW       
1189    A4                        MOVSB       
118A    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
118D    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
1190    8B 1F                     MOV         BX,word ptr [BX] 
1192    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
1195    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
1198    8A 87 43 02               MOV         AL,byte ptr 0x243[BX] 
119C    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
119F    8C D1                     MOV         CX,SS 
11A1    8D 5E F2                  LEA         BX,-0xe[BP] 
11A4    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
11A7    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
11AA    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
11AF                          L$146:
11AF    EB 64                     JMP         L$151 

Routine Size: 349 bytes,    Routine Base: Tags_TEXT + 1054

11B1                          void far StyleTagHandler::Open( HTMLParser far &, char far * ) const:
11B1    56                        PUSH        SI 
11B2    57                        PUSH        DI 
11B3    55                        PUSH        BP 
11B4    89 E5                     MOV         BP,SP 
11B6    50                        PUSH        AX 
11B7    50                        PUSH        AX 
11B8    89 C6                     MOV         SI,AX 
11BA    89 56 FE                  MOV         word ptr -0x2[BP],DX 
11BD    89 DF                     MOV         DI,BX 
11BF    89 4E FC                  MOV         word ptr -0x4[BP],CX 
11C2    8E DA                     MOV         DS,DX 
11C4    8A 44 08                  MOV         AL,byte ptr 0x8[SI] 
11C7    98                        CBW         
11C8    B9 FF FF                  MOV         CX,0xffff 
11CB    89 C3                     MOV         BX,AX 
11CD    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
11D0    8C D2                     MOV         DX,SS 
11D2    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int ) 
11D7    85 D2                     TEST        DX,DX 
11D9    75 04                     JNE         L$147 
11DB    85 C0                     TEST        AX,AX 
11DD    74 36                     JE          L$151 
11DF                          L$147:
11DF    FF 76 FE                  PUSH        word ptr -0x2[BP] 
11E2    56                        PUSH        SI 
11E3    E9 49 FC                  JMP         L$120 

Routine Size: 53 bytes,    Routine Base: Tags_TEXT + 11B1

11E6                          void far AlignmentTagHandler::Open( HTMLParser far &, char far * ) const:
11E6    56                        PUSH        SI 
11E7    57                        PUSH        DI 
11E8    55                        PUSH        BP 
11E9    89 E5                     MOV         BP,SP 
11EB    50                        PUSH        AX 
11EC    89 C6                     MOV         SI,AX 
11EE    8E DA                     MOV         DS,DX 
11F0    89 DF                     MOV         DI,BX 
11F2    89 4E FE                  MOV         word ptr -0x2[BP],CX 
11F5    52                        PUSH        DX 
11F6    50                        PUSH        AX 
11F7    8A 44 08                  MOV         AL,byte ptr 0x8[SI] 
11FA    98                        CBW         
11FB    89 C3                     MOV         BX,AX 
11FD    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1200    8C D2                     MOV         DX,SS 
1202    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::ConstructAlignment( Allocator far &, ElementAlignment::Type ) 
1207                          L$148:
1207    89 C3                     MOV         BX,AX 
1209    89 D1                     MOV         CX,DX 
120B    89 F8                     MOV         AX,DI 
120D                          L$149:
120D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1210                          L$150:
1210    9A 00 00 00 00            CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
1215                          L$151:
1215    89 EC                     MOV         SP,BP 
1217                          L$152:
1217    5D                        POP         BP 
1218    5F                        POP         DI 
1219    5E                        POP         SI 
121A    CA 04 00                  RETF        0x0004 

Routine Size: 55 bytes,    Routine Base: Tags_TEXT + 11E6

121D                          void far FormTagHandler::Close( HTMLParser far & ) const:

Routine Size: 0 bytes,    Routine Base: Tags_TEXT + 121D

121D                          void far AlignmentTagHandler::Close( HTMLParser far & ) const:
121D    56                        PUSH        SI 
121E    57                        PUSH        DI 
121F    89 DF                     MOV         DI,BX 
1221    89 CE                     MOV         SI,CX 
1223    89 C3                     MOV         BX,AX 
1225    89 D1                     MOV         CX,DX 
1227    89 F8                     MOV         AX,DI 
1229    89 F2                     MOV         DX,SI 
122B    9A 00 00 00 00            CALL        void far HTMLParser::PopContext( HTMLTagHandler const far * ) 
1230    31 C0                     XOR         AX,AX 
1232    50                        PUSH        AX 
1233    31 C9                     XOR         CX,CX 
1235    31 DB                     XOR         BX,BX 
1237    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
123A    8C D2                     MOV         DX,SS 
123C    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
1241    89 C3                     MOV         BX,AX 
1243    89 D1                     MOV         CX,DX 
1245    89 F8                     MOV         AX,DI 
1247    89 F2                     MOV         DX,SI 
1249    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
124E    5F                        POP         DI 
124F    5E                        POP         SI 
1250    CB                        RETF        
1251                          L$153:
1251    F5 12                                           DW	offset L$158
1253    E6 12                                           DW	offset L$157
1255    E6 12                                           DW	offset L$157
1257    F5 12                                           DW	offset L$158
1259    F5 12                                           DW	offset L$158

Routine Size: 62 bytes,    Routine Base: Tags_TEXT + 121D

125B                          void far FontTagHandler::Open( HTMLParser far &, char far * ) const:
125B    56                        PUSH        SI 
125C    57                        PUSH        DI 
125D    55                        PUSH        BP 
125E    89 E5                     MOV         BP,SP 
1260    83 EC 12                  SUB         SP,0x0012 
1263    50                        PUSH        AX 
1264    52                        PUSH        DX 
1265    53                        PUSH        BX 
1266    51                        PUSH        CX 
1267    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
126A    8C D2                     MOV         DX,SS 
126C    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::Construct( Allocator far & ) 
1271    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1274    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1277    85 D2                     TEST        DX,DX 
1279    75 04                     JNE         L$154 
127B    85 C0                     TEST        AX,AX 
127D    74 96                     JE          L$151 
127F                          L$154:
127F    89 C6                     MOV         SI,AX 
1281    89 D7                     MOV         DI,DX 
1283    31 C0                     XOR         AX,AX 
1285    50                        PUSH        AX 
1286    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1289    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
128C    8C D2                     MOV         DX,SS 
128E    8D 46 EE                  LEA         AX,-0x12[BP] 
1291    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1296                          L$155:
1296    8C D2                     MOV         DX,SS 
1298    8D 46 EE                  LEA         AX,-0x12[BP] 
129B    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
12A0    84 C0                     TEST        AL,AL 
12A2    74 64                     JE          L$159 
12A4    BB 75 01                  MOV         BX,offset L$343 
12A7    B9 00 00                  MOV         CX,Tags_DATA2 
12AA    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
12AD    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
12B0    9A 00 00 00 00            CALL        stricmp_ 
12B5    85 C0                     TEST        AX,AX 
12B7    75 65                     JNE         L$161 
12B9    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
12BC    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
12BF    9A 00 00 00 00            CALL        atoi_ 
12C4    89 C2                     MOV         DX,AX 
12C6    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
12C9    80 3F 2B                  CMP         byte ptr [BX],0x2b 
12CC    74 05                     JE          L$156 
12CE    80 3F 2D                  CMP         byte ptr [BX],0x2d 
12D1    75 4D                     JNE         L$162 
12D3                          L$156:
12D3    8E DF                     MOV         DS,DI 
12D5    8D 5C 14                  LEA         BX,0x14[SI] 
12D8    80 4F 01 02               OR          byte ptr 0x1[BX],0x02 
12DC    30 F6                     XOR         DH,DH 
12DE    88 77 03                  MOV         byte ptr 0x3[BX],DH 
12E1    09 57 03                  OR          word ptr 0x3[BX],DX 
12E4    EB B0                     JMP         L$155 
12E6                          L$157:
12E6    8E DF                     MOV         DS,DI 
12E8    8D 5C 14                  LEA         BX,0x14[SI] 
12EB    80 4F 01 01               OR          byte ptr 0x1[BX],0x01 
12EF    C6 47 03 00               MOV         byte ptr 0x3[BX],0x00 
12F3    EB A1                     JMP         L$155 
12F5                          L$158:
12F5    8E DF                     MOV         DS,DI 
12F7    8D 5C 14                  LEA         BX,0x14[SI] 
12FA    80 4F 01 01               OR          byte ptr 0x1[BX],0x01 
12FE    C6 47 03 00               MOV         byte ptr 0x3[BX],0x00 
1302    80 4F 03 01               OR          byte ptr 0x3[BX],0x01 
1306    EB 8E                     JMP         L$155 
1308                          L$159:
1308    EB 68                     JMP         L$167 
130A                          L$160:
130A    8E DF                     MOV         DS,DI 
130C    8D 5C 14                  LEA         BX,0x14[SI] 
130F    80 4F 01 01               OR          byte ptr 0x1[BX],0x01 
1313    C6 47 03 00               MOV         byte ptr 0x3[BX],0x00 
1317    80 4F 03 02               OR          byte ptr 0x3[BX],0x02 
131B    E9 78 FF                  JMP         L$155 
131E                          L$161:
131E    EB 0E                     JMP         L$163 
1320                          L$162:
1320    3D 04 00                  CMP         AX,0x0004 
1323    77 E5                     JA          L$160 
1325    89 C3                     MOV         BX,AX 
1327    D1 E3                     SHL         BX,0x01 
1329    2E FF A7 51 12            JMP         word ptr CS:L$153[BX] 
132E                          L$163:
132E    BB 7A 01                  MOV         BX,offset L$344 
1331    B9 00 00                  MOV         CX,Tags_DATA2 
1334    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1337    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
133A    9A 00 00 00 00            CALL        stricmp_ 
133F    85 C0                     TEST        AX,AX 
1341    74 03                     JE          L$165 
1343                          L$164:
1343    E9 50 FF                  JMP         L$155 
1346                          L$165:
1346    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
134B    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
134E    8B 57 0E                  MOV         DX,word ptr 0xe[BX] 
1351    85 D2                     TEST        DX,DX 
1353    75 04                     JNE         L$166 
1355    85 C0                     TEST        AX,AX 
1357    74 EA                     JE          L$164 
1359                          L$166:
1359    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
135C    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
135F    9A 00 00 00 00            CALL        char unsigned far HTMLParser::ParseColourCode( char const far * ) 
1364    8E DF                     MOV         DS,DI 
1366    8D 5C 14                  LEA         BX,0x14[SI] 
1369    80 4F 01 08               OR          byte ptr 0x1[BX],0x08 
136D    88 47 06                  MOV         byte ptr 0x6[BX],AL 
1370    EB D1                     JMP         L$164 
1372                          L$167:
1372    FF 76 EA                  PUSH        word ptr -0x16[BP] 
1375    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1378    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
137B    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
137E    E9 73 FC                  JMP         L$134 

Routine Size: 294 bytes,    Routine Base: Tags_TEXT + 125B

1381                          void far ListTagHandler::Open( HTMLParser far &, char far * ) const:
1381    56                        PUSH        SI 
1382    57                        PUSH        DI 
1383    55                        PUSH        BP 
1384    89 E5                     MOV         BP,SP 
1386    89 DF                     MOV         DI,BX 
1388    89 CE                     MOV         SI,CX 
138A    52                        PUSH        DX 
138B    50                        PUSH        AX 
138C    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
138F    8C D2                     MOV         DX,SS 
1391    9A 00 00 00 00            CALL        ListNode::Data far * far ListNode::Construct( Allocator far & ) 
1396                          L$168:
1396    89 C3                     MOV         BX,AX 
1398    89 D1                     MOV         CX,DX 
139A    89 F8                     MOV         AX,DI 
139C    89 F2                     MOV         DX,SI 
139E    9A 00 00 00 00            CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
13A3    E9 71 FE                  JMP         L$152 

Routine Size: 37 bytes,    Routine Base: Tags_TEXT + 1381

13A6                          void far ButtonTagHandler::Open( HTMLParser far &, char far * ) const:
13A6    56                        PUSH        SI 
13A7    57                        PUSH        DI 
13A8    55                        PUSH        BP 
13A9    89 E5                     MOV         BP,SP 
13AB    83 EC 0E                  SUB         SP,0x000e 
13AE    50                        PUSH        AX 
13AF    52                        PUSH        DX 
13B0    89 DF                     MOV         DI,BX 
13B2    89 CE                     MOV         SI,CX 
13B4    31 C0                     XOR         AX,AX 
13B6    50                        PUSH        AX 
13B7    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
13BA    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
13BD    8C D2                     MOV         DX,SS 
13BF    8D 46 F2                  LEA         AX,-0xe[BP] 
13C2    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
13C7                          L$169:
13C7    8C D2                     MOV         DX,SS 
13C9    8D 46 F2                  LEA         AX,-0xe[BP] 
13CC    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
13D1    84 C0                     TEST        AL,AL 
13D3    75 F2                     JNE         L$169 
13D5    FF 76 EE                  PUSH        word ptr -0x12[BP] 
13D8    FF 76 F0                  PUSH        word ptr -0x10[BP] 
13DB    B8 00 00                  MOV         AX,seg void far FormNode::OnSubmitButtonPressed( Node far * ) 
13DE    50                        PUSH        AX 
13DF    B8 00 00                  MOV         AX,offset void far FormNode::OnSubmitButtonPressed( Node far * ) 
13E2    50                        PUSH        AX 
13E3    31 DB                     XOR         BX,BX 
13E5    31 C9                     XOR         CX,CX 
13E7    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
13EA    8C D2                     MOV         DX,SS 
13EC    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
13F1                          L$170:
13F1    89 C3                     MOV         BX,AX 
13F3    89 D1                     MOV         CX,DX 
13F5    89 F8                     MOV         AX,DI 
13F7    89 F2                     MOV         DX,SI 
13F9    E9 14 FE                  JMP         L$150 

Routine Size: 86 bytes,    Routine Base: Tags_TEXT + 13A6

13FC                          void far InputTagHandler::Open( HTMLParser far &, char far * ) const:
13FC    56                        PUSH        SI 
13FD    57                        PUSH        DI 
13FE    55                        PUSH        BP 
13FF    89 E5                     MOV         BP,SP 
1401    83 EC 22                  SUB         SP,0x0022 
1404    53                        PUSH        BX 
1405    51                        PUSH        CX 
1406    31 F6                     XOR         SI,SI 
1408    31 C0                     XOR         AX,AX 
140A    89 76 FA                  MOV         word ptr -0x6[BP],SI 
140D    89 76 F6                  MOV         word ptr -0xa[BP],SI 
1410    89 76 F8                  MOV         word ptr -0x8[BP],SI 
1413    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1416    C6 46 FE 02               MOV         byte ptr -0x2[BP],0x02 
141A    89 76 F4                  MOV         word ptr -0xc[BP],SI 
141D    56                        PUSH        SI 
141E    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1421    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1424    8C D2                     MOV         DX,SS 
1426    8D 46 DE                  LEA         AX,-0x22[BP] 
1429    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
142E                          L$171:
142E    8C D2                     MOV         DX,SS 
1430    8D 46 DE                  LEA         AX,-0x22[BP] 
1433    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1438    84 C0                     TEST        AL,AL 
143A    74 45                     JE          L$173 
143C    BB 80 01                  MOV         BX,offset L$345 
143F    B9 00 00                  MOV         CX,Tags_DATA2 
1442    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1445    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1448    9A 00 00 00 00            CALL        stricmp_ 
144D    85 C0                     TEST        AX,AX 
144F    75 61                     JNE         L$176 
1451    BB 85 01                  MOV         BX,offset L$346 
1454    B9 00 00                  MOV         CX,Tags_DATA2 
1457    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
145A    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
145D    9A 00 00 00 00            CALL        stricmp_ 
1462    85 C0                     TEST        AX,AX 
1464    74 15                     JE          L$172 
1466    BB 8C 01                  MOV         BX,offset L$347 
1469    B9 00 00                  MOV         CX,Tags_DATA2 
146C    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
146F    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1472    9A 00 00 00 00            CALL        stricmp_ 
1477    85 C0                     TEST        AX,AX 
1479    75 09                     JNE         L$174 
147B                          L$172:
147B    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
147F    EB 31                     JMP         L$176 
1481                          L$173:
1481    E9 CD 02                  JMP         L$215 
1484                          L$174:
1484    BB 93 01                  MOV         BX,offset L$348 
1487    B9 00 00                  MOV         CX,Tags_DATA2 
148A    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
148D    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1490    9A 00 00 00 00            CALL        stricmp_ 
1495    85 C0                     TEST        AX,AX 
1497    74 15                     JE          L$175 
1499    BB 98 01                  MOV         BX,offset L$349 
149C    B9 00 00                  MOV         CX,Tags_DATA2 
149F    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
14A2    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
14A5    9A 00 00 00 00            CALL        stricmp_ 
14AA    85 C0                     TEST        AX,AX 
14AC    75 07                     JNE         L$177 
14AE                          L$175:
14AE    C6 46 FE 02               MOV         byte ptr -0x2[BP],0x02 
14B2                          L$176:
14B2    E9 70 00                  JMP         L$182 
14B5                          L$177:
14B5    BB 9F 01                  MOV         BX,offset L$350 
14B8    B9 00 00                  MOV         CX,Tags_DATA2 
14BB    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
14BE    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
14C1    9A 00 00 00 00            CALL        stricmp_ 
14C6    85 C0                     TEST        AX,AX 
14C8    75 06                     JNE         L$178 
14CA    C6 46 FE 05               MOV         byte ptr -0x2[BP],0x05 
14CE    EB 55                     JMP         L$182 
14D0                          L$178:
14D0    BB A8 01                  MOV         BX,offset L$351 
14D3    B9 00 00                  MOV         CX,Tags_DATA2 
14D6    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
14D9    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
14DC    9A 00 00 00 00            CALL        stricmp_ 
14E1    85 C0                     TEST        AX,AX 
14E3    75 06                     JNE         L$179 
14E5    C6 46 FE 06               MOV         byte ptr -0x2[BP],0x06 
14E9    EB 3A                     JMP         L$182 
14EB                          L$179:
14EB    BB AF 01                  MOV         BX,offset L$352 
14EE    B9 00 00                  MOV         CX,Tags_DATA2 
14F1    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
14F4    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
14F7    9A 00 00 00 00            CALL        stricmp_ 
14FC    85 C0                     TEST        AX,AX 
14FE    75 06                     JNE         L$180 
1500    C6 46 FE 03               MOV         byte ptr -0x2[BP],0x03 
1504    EB 1F                     JMP         L$182 
1506                          L$180:
1506    BB B8 01                  MOV         BX,offset L$353 
1509    B9 00 00                  MOV         CX,Tags_DATA2 
150C    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
150F    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1512    9A 00 00 00 00            CALL        stricmp_ 
1517    85 C0                     TEST        AX,AX 
1519    75 06                     JNE         L$181 
151B    C6 46 FE 04               MOV         byte ptr -0x2[BP],0x04 
151F    EB 04                     JMP         L$182 
1521                          L$181:
1521    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1525                          L$182:
1525    BB BE 01                  MOV         BX,offset L$354 
1528    B9 00 00                  MOV         CX,Tags_DATA2 
152B    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
152E    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1531    9A 00 00 00 00            CALL        stricmp_ 
1536    85 C0                     TEST        AX,AX 
1538    75 42                     JNE         L$185 
153A    8B 7E E2                  MOV         DI,word ptr -0x1e[BP] 
153D    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
1540    36 8B 36 00 00            MOV         SI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
1545    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
1549    89 46 EC                  MOV         word ptr -0x14[BP],AX 
154C    89 F8                     MOV         AX,DI 
154E    89 CA                     MOV         DX,CX 
1550    9A 00 00 00 00            CALL        strlen_ 
1555    89 C3                     MOV         BX,AX 
1557    43                        INC         BX 
1558    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
155B    8C D2                     MOV         DX,SS 
155D    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1560    FF 1C                     CALL        dword ptr [SI] 
1562    89 C6                     MOV         SI,AX 
1564    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1567    85 D2                     TEST        DX,DX 
1569    75 04                     JNE         L$183 
156B    85 C0                     TEST        AX,AX 
156D    74 07                     JE          L$184 
156F                          L$183:
156F    89 FB                     MOV         BX,DI 
1571    9A 00 00 00 00            CALL        strcpy_ 
1576                          L$184:
1576    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1579    89 46 FA                  MOV         word ptr -0x6[BP],AX 
157C                          L$185:
157C    BB C4 01                  MOV         BX,offset L$355 
157F    B9 00 00                  MOV         CX,Tags_DATA2 
1582    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1585    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1588    9A 00 00 00 00            CALL        stricmp_ 
158D    85 C0                     TEST        AX,AX 
158F    75 4A                     JNE         L$188 
1591    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1594    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1597    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
159A    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
159F    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
15A3    89 46 EC                  MOV         word ptr -0x14[BP],AX 
15A6    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
15A9    89 CA                     MOV         DX,CX 
15AB    9A 00 00 00 00            CALL        strlen_ 
15B0    89 C3                     MOV         BX,AX 
15B2    43                        INC         BX 
15B3    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
15B6    8C D2                     MOV         DX,SS 
15B8    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
15BB    FF 1D                     CALL        dword ptr [DI] 
15BD    89 C7                     MOV         DI,AX 
15BF    89 56 EE                  MOV         word ptr -0x12[BP],DX 
15C2    85 D2                     TEST        DX,DX 
15C4    75 04                     JNE         L$186 
15C6    85 C0                     TEST        AX,AX 
15C8    74 08                     JE          L$187 
15CA                          L$186:
15CA    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
15CD    9A 00 00 00 00            CALL        strcpy_ 
15D2                          L$187:
15D2    89 7E F6                  MOV         word ptr -0xa[BP],DI 
15D5    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
15D8    89 46 F8                  MOV         word ptr -0x8[BP],AX 
15DB                          L$188:
15DB    BB C9 01                  MOV         BX,offset L$356 
15DE    B9 00 00                  MOV         CX,Tags_DATA2 
15E1    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
15E4    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
15E7    9A 00 00 00 00            CALL        stricmp_ 
15EC    85 C0                     TEST        AX,AX 
15EE    75 0E                     JNE         L$189 
15F0    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
15F3    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
15F6    9A 00 00 00 00            CALL        ExplicitDimension far ExplicitDimension::Parse( char const far * ) 
15FB    89 46 F4                  MOV         word ptr -0xc[BP],AX 
15FE                          L$189:
15FE    BB CF 01                  MOV         BX,offset L$357 
1601    B9 00 00                  MOV         CX,Tags_DATA2 
1604    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1607    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
160A    9A 00 00 00 00            CALL        stricmp_ 
160F    85 C0                     TEST        AX,AX 
1611    74 03                     JE          L$191 
1613                          L$190:
1613    E9 18 FE                  JMP         L$171 
1616                          L$191:
1616    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
161A    EB F7                     JMP         L$190 
161C                          L$192:
161C    BB 0A 00                  MOV         BX,0x000a 
161F    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1622    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
1625    9A 00 00 00 00            CALL        HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type ) 
162A    89 C3                     MOV         BX,AX 
162C    85 D2                     TEST        DX,DX 
162E    75 07                     JNE         L$194 
1630    85 C0                     TEST        AX,AX 
1632    75 03                     JNE         L$194 
1634                          L$193:
1634    E9 DE FB                  JMP         L$151 
1637                          L$194:
1637    FF 76 FA                  PUSH        word ptr -0x6[BP] 
163A    56                        PUSH        SI 
163B    8E DA                     MOV         DS,DX 
163D    8B 07                     MOV         AX,word ptr [BX] 
163F    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
1642    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1645    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1648    9A 00 00 00 00            CALL        void far FormNode::AddHiddenInput( Node far *, char far *, char far * ) 
164D    EB E5                     JMP         L$193 
164F                          L$195:
164F    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1653    75 04                     JNE         L$196 
1655    85 F6                     TEST        SI,SI 
1657    74 DB                     JE          L$193 
1659                          L$196:
1659    B8 00 00                  MOV         AX,seg void far FormNode::OnSubmitButtonPressed( Node far * ) 
165C    50                        PUSH        AX 
165D    B8 00 00                  MOV         AX,offset void far FormNode::OnSubmitButtonPressed( Node far * ) 
1660    50                        PUSH        AX 
1661    89 F3                     MOV         BX,SI 
1663    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1666    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1669    8C D2                     MOV         DX,SS 
166B    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
1670                          L$197:
1670    89 C3                     MOV         BX,AX 
1672    89 D1                     MOV         CX,DX 
1674                          L$198:
1674    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1677    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
167A                          L$199:
167A    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
167F    EB B3                     JMP         L$193 
1681                          L$200:
1681    B8 00 00                  MOV         AX,seg void far FormNode::OnSubmitButtonPressed( Node far * ) 
1684    50                        PUSH        AX 
1685    B8 00 00                  MOV         AX,offset void far FormNode::OnSubmitButtonPressed( Node far * ) 
1688    50                        PUSH        AX 
1689    89 F3                     MOV         BX,SI 
168B    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
168E    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1691    8C D2                     MOV         DX,SS 
1693    9A 00 00 00 00            CALL        TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char const far *, void (far *)( )) 
1698    89 C3                     MOV         BX,AX 
169A    89 C6                     MOV         SI,AX 
169C    8E DA                     MOV         DS,DX 
169E    85 D2                     TEST        DX,DX 
16A0    75 04                     JNE         L$201 
16A2    85 C0                     TEST        AX,AX 
16A4    74 8E                     JE          L$193 
16A6                          L$201:
16A6    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
16A9    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
16AC    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
16AF    89 47 1C                  MOV         word ptr 0x1c[BX],AX 
16B2    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
16B5    89 47 24                  MOV         word ptr 0x24[BX],AX 
16B8    80 7E FE 05               CMP         byte ptr -0x2[BP],0x05 
16BC    75 04                     JNE         L$202 
16BE    B0 01                     MOV         AL,0x01 
16C0    EB 02                     JMP         L$203 
16C2                          L$202:
16C2    30 C0                     XOR         AL,AL 
16C4                          L$203:
16C4    88 44 1E                  MOV         byte ptr 0x1e[SI],AL 
16C7    89 F3                     MOV         BX,SI 
16C9    8C D9                     MOV         CX,DS 
16CB    EB A7                     JMP         L$198 
16CD                          L$204:
16CD    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
16D1    75 3F                     JNE         L$207 
16D3    85 F6                     TEST        SI,SI 
16D5    75 3B                     JNE         L$207 
16D7    36 8B 36 00 00            MOV         SI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
16DC    36 8B 0E 02 00            MOV         CX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
16E1    B8 D7 01                  MOV         AX,offset L$358 
16E4    BA 00 00                  MOV         DX,Tags_DATA2 
16E7    9A 00 00 00 00            CALL        strlen_ 
16EC    89 C3                     MOV         BX,AX 
16EE    43                        INC         BX 
16EF    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
16F2    8C D2                     MOV         DX,SS 
16F4    8E D9                     MOV         DS,CX 
16F6    FF 1C                     CALL        dword ptr [SI] 
16F8    89 C6                     MOV         SI,AX 
16FA    89 D7                     MOV         DI,DX 
16FC    85 D2                     TEST        DX,DX 
16FE    75 04                     JNE         L$205 
1700    85 C0                     TEST        AX,AX 
1702    74 0B                     JE          L$206 
1704                          L$205:
1704    BB D7 01                  MOV         BX,offset L$358 
1707    B9 00 00                  MOV         CX,Tags_DATA2 
170A    9A 00 00 00 00            CALL        strcpy_ 
170F                          L$206:
170F    89 7E FA                  MOV         word ptr -0x6[BP],DI 
1712                          L$207:
1712    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1715    84 C0                     TEST        AL,AL 
1717    74 02                     JE          L$208 
1719    B0 01                     MOV         AL,0x01 
171B                          L$208:
171B    30 E4                     XOR         AH,AH 
171D    50                        PUSH        AX 
171E    80 7E FE 04               CMP         byte ptr -0x2[BP],0x04 
1722    75 04                     JNE         L$209 
1724    B0 01                     MOV         AL,0x01 
1726    EB 02                     JMP         L$210 
1728                          L$209:
1728    30 C0                     XOR         AL,AL 
172A                          L$210:
172A    30 E4                     XOR         AH,AH 
172C    50                        PUSH        AX 
172D    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1730    56                        PUSH        SI 
1731    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1734    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1737    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
173A    8C D2                     MOV         DX,SS 
173C    9A 00 00 00 00            CALL        CheckBoxNode::Data far * far CheckBoxNode::Construct( Allocator far &, char const far *, char const far *, bool, bool ) 
1741    85 D2                     TEST        DX,DX 
1743    74 03                     JE          L$212 
1745                          L$211:
1745    E9 28 FF                  JMP         L$197 
1748                          L$212:
1748    85 C0                     TEST        AX,AX 
174A    75 03                     JNE         L$214 
174C                          L$213:
174C    E9 C6 FA                  JMP         L$151 
174F                          L$214:
174F    EB F4                     JMP         L$211 
1751                          L$215:
1751    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1754    3C 03                     CMP         AL,0x03 
1756    72 19                     JB          L$221 
1758    77 03                     JA          L$217 
175A                          L$216:
175A    E9 70 FF                  JMP         L$204 
175D                          L$217:
175D    3C 06                     CMP         AL,0x06 
175F    75 03                     JNE         L$218 
1761    E9 B8 FE                  JMP         L$192 
1764                          L$218:
1764    3C 05                     CMP         AL,0x05 
1766    75 03                     JNE         L$220 
1768                          L$219:
1768    E9 16 FF                  JMP         L$200 
176B                          L$220:
176B    3C 04                     CMP         AL,0x04 
176D    74 EB                     JE          L$216 
176F    EB DB                     JMP         L$213 
1771                          L$221:
1771    3C 02                     CMP         AL,0x02 
1773    74 F3                     JE          L$219 
1775    3C 01                     CMP         AL,0x01 
1777    75 03                     JNE         L$222 
1779    E9 D3 FE                  JMP         L$195 
177C                          L$222:
177C    EB CE                     JMP         L$213 

Routine Size: 898 bytes,    Routine Base: Tags_TEXT + 13FC

177E                          void far FormTagHandler::Open( HTMLParser far &, char far * ) const:
177E    56                        PUSH        SI 
177F    57                        PUSH        DI 
1780    55                        PUSH        BP 
1781    89 E5                     MOV         BP,SP 
1783    83 EC 18                  SUB         SP,0x0018 
1786    50                        PUSH        AX 
1787    52                        PUSH        DX 
1788    89 DF                     MOV         DI,BX 
178A    89 4E FC                  MOV         word ptr -0x4[BP],CX 
178D    31 C0                     XOR         AX,AX 
178F    50                        PUSH        AX 
1790    31 C9                     XOR         CX,CX 
1792    31 DB                     XOR         BX,BX 
1794    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1797    8C D2                     MOV         DX,SS 
1799    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
179E    89 C3                     MOV         BX,AX 
17A0    89 D1                     MOV         CX,DX 
17A2    89 F8                     MOV         AX,DI 
17A4    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
17A7    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
17AC    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
17AF    8C D2                     MOV         DX,SS 
17B1    9A 00 00 00 00            CALL        FormNode::Data far * far FormNode::Construct( Allocator far & ) 
17B6    89 C6                     MOV         SI,AX 
17B8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
17BB    85 D2                     TEST        DX,DX 
17BD    75 04                     JNE         L$223 
17BF    85 C0                     TEST        AX,AX 
17C1    74 89                     JE          L$213 
17C3                          L$223:
17C3    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
17C6    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
17C9    89 C3                     MOV         BX,AX 
17CB    89 D1                     MOV         CX,DX 
17CD    89 F8                     MOV         AX,DI 
17CF    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
17D2    9A 00 00 00 00            CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
17D7    31 C0                     XOR         AX,AX 
17D9    50                        PUSH        AX 
17DA    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
17DD    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
17E0    8C D2                     MOV         DX,SS 
17E2    8D 46 E8                  LEA         AX,-0x18[BP] 
17E5    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
17EA                          L$224:
17EA    8C D2                     MOV         DX,SS 
17EC    8D 46 E8                  LEA         AX,-0x18[BP] 
17EF    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
17F4    84 C0                     TEST        AL,AL 
17F6    75 03                     JNE         L$225 
17F8    E9 1A FA                  JMP         L$151 
17FB                          L$225:
17FB    BB DA 01                  MOV         BX,offset L$359 
17FE    B9 00 00                  MOV         CX,Tags_DATA2 
1801    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1804    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
1807    9A 00 00 00 00            CALL        stricmp_ 
180C    85 C0                     TEST        AX,AX 
180E    75 4F                     JNE         L$228 
1810    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
1813    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1816    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1819    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
181E    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
1822    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1825    89 C8                     MOV         AX,CX 
1827    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
182A    9A 00 00 00 00            CALL        strlen_ 
182F    89 C3                     MOV         BX,AX 
1831    43                        INC         BX 
1832    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1835    8C D2                     MOV         DX,SS 
1837    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
183A    FF 1D                     CALL        dword ptr [DI] 
183C    89 C7                     MOV         DI,AX 
183E    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1841    85 D2                     TEST        DX,DX 
1843    75 04                     JNE         L$226 
1845    85 C0                     TEST        AX,AX 
1847    74 0A                     JE          L$227 
1849                          L$226:
1849    89 CB                     MOV         BX,CX 
184B    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
184E    9A 00 00 00 00            CALL        strcpy_ 
1853                          L$227:
1853    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1856    89 7C 14                  MOV         word ptr 0x14[SI],DI 
1859    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
185C    89 44 16                  MOV         word ptr 0x16[SI],AX 
185F                          L$228:
185F    BB E1 01                  MOV         BX,offset L$360 
1862    B9 00 00                  MOV         CX,Tags_DATA2 
1865    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1868    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
186B    9A 00 00 00 00            CALL        stricmp_ 
1870    85 C0                     TEST        AX,AX 
1872    74 03                     JE          L$230 
1874                          L$229:
1874    E9 73 FF                  JMP         L$224 
1877                          L$230:
1877    BB E8 01                  MOV         BX,offset L$361 
187A    B9 00 00                  MOV         CX,Tags_DATA2 
187D    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1880    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1883    9A 00 00 00 00            CALL        stricmp_ 
1888    85 C0                     TEST        AX,AX 
188A    75 09                     JNE         L$231 
188C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
188F    C6 44 18 01               MOV         byte ptr 0x18[SI],0x01 
1893    EB DF                     JMP         L$229 
1895                          L$231:
1895    BB ED 01                  MOV         BX,offset L$362 
1898    B9 00 00                  MOV         CX,Tags_DATA2 
189B    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
189E    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
18A1    9A 00 00 00 00            CALL        stricmp_ 
18A6    85 C0                     TEST        AX,AX 
18A8    75 CA                     JNE         L$229 
18AA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
18AD    88 44 18                  MOV         byte ptr 0x18[SI],AL 
18B0    EB C2                     JMP         L$229 

Routine Size: 308 bytes,    Routine Base: Tags_TEXT + 177E

18B2                          void far ImgTagHandler::Open( HTMLParser far &, char far * ) const:
18B2    56                        PUSH        SI 
18B3    57                        PUSH        DI 
18B4    55                        PUSH        BP 
18B5    89 E5                     MOV         BP,SP 
18B7    83 EC 1A                  SUB         SP,0x001a 
18BA    53                        PUSH        BX 
18BB    51                        PUSH        CX 
18BC    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
18BF    8C D2                     MOV         DX,SS 
18C1    9A 00 00 00 00            CALL        ImageNode::Data far * far ImageNode::Construct( Allocator far & ) 
18C6    89 C6                     MOV         SI,AX 
18C8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
18CB    85 D2                     TEST        DX,DX 
18CD    75 07                     JNE         L$232 
18CF    85 C0                     TEST        AX,AX 
18D1    75 03                     JNE         L$232 
18D3    E9 3F F9                  JMP         L$151 
18D6                          L$232:
18D6    31 C0                     XOR         AX,AX 
18D8    50                        PUSH        AX 
18D9    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
18DC    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
18DF    8C D2                     MOV         DX,SS 
18E1    8D 46 E6                  LEA         AX,-0x1a[BP] 
18E4    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
18E9                          L$233:
18E9    8C D2                     MOV         DX,SS 
18EB    8D 46 E6                  LEA         AX,-0x1a[BP] 
18EE    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
18F3    84 C0                     TEST        AL,AL 
18F5    75 03                     JNE         L$234 
18F7    E9 59 01                  JMP         L$246 
18FA                          L$234:
18FA    BB F1 01                  MOV         BX,offset L$363 
18FD    B9 00 00                  MOV         CX,Tags_DATA2 
1900    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1903    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1906    9A 00 00 00 00            CALL        stricmp_ 
190B    85 C0                     TEST        AX,AX 
190D    75 6A                     JNE         L$238 
190F    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
1912    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1915    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1918    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
191D    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
1921    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1924    89 C8                     MOV         AX,CX 
1926    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1929    9A 00 00 00 00            CALL        strlen_ 
192E    89 C3                     MOV         BX,AX 
1930    43                        INC         BX 
1931    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1934    8C D2                     MOV         DX,SS 
1936    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1939    FF 1D                     CALL        dword ptr [DI] 
193B    89 C7                     MOV         DI,AX 
193D    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1940    85 D2                     TEST        DX,DX 
1942    75 04                     JNE         L$235 
1944    85 C0                     TEST        AX,AX 
1946    74 0A                     JE          L$236 
1948                          L$235:
1948    89 CB                     MOV         BX,CX 
194A    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
194D    9A 00 00 00 00            CALL        strcpy_ 
1952                          L$236:
1952    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1955    89 7C 2E                  MOV         word ptr 0x2e[SI],DI 
1958    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
195B    89 44 30                  MOV         word ptr 0x30[SI],AX 
195E    8B 54 2E                  MOV         DX,word ptr 0x2e[SI] 
1961    85 C0                     TEST        AX,AX 
1963    75 04                     JNE         L$237 
1965    85 D2                     TEST        DX,DX 
1967    74 80                     JE          L$233 
1969                          L$237:
1969    89 D0                     MOV         AX,DX 
196B    8B 54 30                  MOV         DX,word ptr 0x30[SI] 
196E    BB 01 00                  MOV         BX,0x0001 
1971    9A 00 00 00 00            CALL        void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool ) 
1976    E9 70 FF                  JMP         L$233 
1979                          L$238:
1979    BB F5 01                  MOV         BX,offset L$364 
197C    B9 00 00                  MOV         CX,Tags_DATA2 
197F    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1982    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1985    9A 00 00 00 00            CALL        stricmp_ 
198A    85 C0                     TEST        AX,AX 
198C    75 52                     JNE         L$241 
198E    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
1991    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1994    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1997    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
199C    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
19A0    89 46 F4                  MOV         word ptr -0xc[BP],AX 
19A3    89 C8                     MOV         AX,CX 
19A5    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
19A8    9A 00 00 00 00            CALL        strlen_ 
19AD    89 C3                     MOV         BX,AX 
19AF    43                        INC         BX 
19B0    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
19B3    8C D2                     MOV         DX,SS 
19B5    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
19B8    FF 1D                     CALL        dword ptr [DI] 
19BA    89 C7                     MOV         DI,AX 
19BC    89 56 FC                  MOV         word ptr -0x4[BP],DX 
19BF    85 D2                     TEST        DX,DX 
19C1    75 04                     JNE         L$239 
19C3    85 C0                     TEST        AX,AX 
19C5    74 0A                     JE          L$240 
19C7                          L$239:
19C7    89 CB                     MOV         BX,CX 
19C9    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
19CC    9A 00 00 00 00            CALL        strcpy_ 
19D1                          L$240:
19D1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19D4    89 7C 2A                  MOV         word ptr 0x2a[SI],DI 
19D7    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
19DA    89 44 2C                  MOV         word ptr 0x2c[SI],AX 
19DD    E9 09 FF                  JMP         L$233 
19E0                          L$241:
19E0    BB F9 01                  MOV         BX,offset L$365 
19E3    B9 00 00                  MOV         CX,Tags_DATA2 
19E6    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
19E9    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
19EC    9A 00 00 00 00            CALL        stricmp_ 
19F1    85 C0                     TEST        AX,AX 
19F3    75 14                     JNE         L$242 
19F5    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
19F8    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
19FB    9A 00 00 00 00            CALL        ExplicitDimension far ExplicitDimension::Parse( char const far * ) 
1A00    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A03    89 44 34                  MOV         word ptr 0x34[SI],AX 
1A06    E9 E0 FE                  JMP         L$233 
1A09                          L$242:
1A09    BB FF 01                  MOV         BX,offset L$366 
1A0C    B9 00 00                  MOV         CX,Tags_DATA2 
1A0F    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1A12    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1A15    9A 00 00 00 00            CALL        stricmp_ 
1A1A    85 C0                     TEST        AX,AX 
1A1C    75 14                     JNE         L$243 
1A1E    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1A21    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1A24    9A 00 00 00 00            CALL        ExplicitDimension far ExplicitDimension::Parse( char const far * ) 
1A29    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A2C    89 44 36                  MOV         word ptr 0x36[SI],AX 
1A2F    E9 B7 FE                  JMP         L$233 
1A32                          L$243:
1A32    BB 06 02                  MOV         BX,offset L$367 
1A35    B9 00 00                  MOV         CX,Tags_DATA2 
1A38    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1A3B    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1A3E    9A 00 00 00 00            CALL        stricmp_ 
1A43    85 C0                     TEST        AX,AX 
1A45    74 03                     JE          L$245 
1A47                          L$244:
1A47    E9 9F FE                  JMP         L$233 
1A4A                          L$245:
1A4A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A4D    C6 44 33 01               MOV         byte ptr 0x33[SI],0x01 
1A51    EB F4                     JMP         L$244 
1A53                          L$246:
1A53    89 F3                     MOV         BX,SI 
1A55    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
1A58    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1A5B    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
1A5E    E9 19 FC                  JMP         L$199 

Routine Size: 431 bytes,    Routine Base: Tags_TEXT + 18B2

1A61                          void far MetaTagHandler::Open( HTMLParser far &, char far * ) const:
1A61    56                        PUSH        SI 
1A62    57                        PUSH        DI 
1A63    55                        PUSH        BP 
1A64    89 E5                     MOV         BP,SP 
1A66    83 EC 0E                  SUB         SP,0x000e 
1A69    89 DE                     MOV         SI,BX 
1A6B    89 CF                     MOV         DI,CX 
1A6D    31 C0                     XOR         AX,AX 
1A6F    50                        PUSH        AX 
1A70    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1A73    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1A76    8C D2                     MOV         DX,SS 
1A78    8D 46 F2                  LEA         AX,-0xe[BP] 
1A7B    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1A80                          L$247:
1A80    8C D2                     MOV         DX,SS 
1A82    8D 46 F2                  LEA         AX,-0xe[BP] 
1A85    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1A8A    84 C0                     TEST        AL,AL 
1A8C    75 03                     JNE         L$248 
1A8E    E9 84 F7                  JMP         L$151 
1A91                          L$248:
1A91    BB 0C 02                  MOV         BX,offset L$368 
1A94    B9 00 00                  MOV         CX,Tags_DATA2 
1A97    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1A9A    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1A9D    9A 00 00 00 00            CALL        stricmp_ 
1AA2    85 C0                     TEST        AX,AX 
1AA4    75 0F                     JNE         L$249 
1AA6    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1AA9    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1AAC    89 F0                     MOV         AX,SI 
1AAE    89 FA                     MOV         DX,DI 
1AB0    E8 00 00                  CALL        void far ApplyCharset( HTMLParser far &, char const far * ) 
1AB3    EB CB                     JMP         L$247 
1AB5                          L$249:
1AB5    BB 14 02                  MOV         BX,offset L$369 
1AB8    B9 00 00                  MOV         CX,Tags_DATA2 
1ABB    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1ABE    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1AC1    9A 00 00 00 00            CALL        stricmp_ 
1AC6    85 C0                     TEST        AX,AX 
1AC8    75 B6                     JNE         L$247 
1ACA    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1ACD    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1AD0    89 F0                     MOV         AX,SI 
1AD2    89 FA                     MOV         DX,DI 
1AD4    9A 00 00 00 00            CALL        bool far HTMLParser::SetContentType( char const far * ) 
1AD9    EB A5                     JMP         L$247 

Routine Size: 122 bytes,    Routine Base: Tags_TEXT + 1A61

1ADB                          void far PreformattedTagHandler::Open( HTMLParser far &, char far * ) const:
1ADB    56                        PUSH        SI 
1ADC    57                        PUSH        DI 
1ADD    55                        PUSH        BP 
1ADE    89 E5                     MOV         BP,SP 
1AE0    50                        PUSH        AX 
1AE1    52                        PUSH        DX 
1AE2    89 DF                     MOV         DI,BX 
1AE4    89 CE                     MOV         SI,CX 
1AE6    89 D8                     MOV         AX,BX 
1AE8    89 CA                     MOV         DX,CX 
1AEA    9A 00 00 00 00            CALL        void far HTMLParser::PushPreFormatted() 
1AEF    31 D2                     XOR         DX,DX 
1AF1    52                        PUSH        DX 
1AF2    31 C9                     XOR         CX,CX 
1AF4    31 DB                     XOR         BX,BX 
1AF6    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1AF9    8C D2                     MOV         DX,SS 
1AFB    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
1B00    89 C3                     MOV         BX,AX 
1B02    89 D1                     MOV         CX,DX 
1B04    89 F8                     MOV         AX,DI 
1B06    89 F2                     MOV         DX,SI 
1B08    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
1B0D    31 C9                     XOR         CX,CX 
1B0F    BB 01 00                  MOV         BX,0x0001 
1B12    B8 00 00                  MOV         AX,offset DataPack far Assets 
1B15    8C D2                     MOV         DX,SS 
1B17    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1B1C    89 C3                     MOV         BX,AX 
1B1E    8E DA                     MOV         DS,DX 
1B20    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1B24    30 E7                     XOR         BH,AH 
1B26    D1 FB                     SAR         BX,0x01 
1B28    FF 76 FC                  PUSH        word ptr -0x4[BP] 
1B2B    FF 76 FE                  PUSH        word ptr -0x2[BP] 
1B2E    89 D9                     MOV         CX,BX 
1B30    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1B33    8C D2                     MOV         DX,SS 
1B35    9A 00 00 00 00            CALL        BlockNode::Data far * far BlockNode::Construct( Allocator far &, int, int ) 
1B3A    89 C3                     MOV         BX,AX 
1B3C    89 D1                     MOV         CX,DX 
1B3E    89 F8                     MOV         AX,DI 
1B40    89 F2                     MOV         DX,SI 
1B42    9A 00 00 00 00            CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
1B47    FF 76 FC                  PUSH        word ptr -0x4[BP] 
1B4A    FF 76 FE                  PUSH        word ptr -0x2[BP] 
1B4D    B9 FF FF                  MOV         CX,0xffff 
1B50    BB 08 00                  MOV         BX,0x0008 
1B53    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1B56    8C D2                     MOV         DX,SS 
1B58    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int ) 
1B5D    E9 91 F8                  JMP         L$170 

Routine Size: 133 bytes,    Routine Base: Tags_TEXT + 1ADB

1B60                          void far PreformattedTagHandler::Close( HTMLParser far & ) const:
1B60    56                        PUSH        SI 
1B61    57                        PUSH        DI 
1B62    55                        PUSH        BP 
1B63    89 E5                     MOV         BP,SP 
1B65    50                        PUSH        AX 
1B66    52                        PUSH        DX 
1B67    89 DE                     MOV         SI,BX 
1B69    89 CF                     MOV         DI,CX 
1B6B    89 D8                     MOV         AX,BX 
1B6D    89 CA                     MOV         DX,CX 
1B6F    9A 00 00 00 00            CALL        void far HTMLParser::PopPreFormatted() 
1B74    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
1B77    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1B7A    89 F0                     MOV         AX,SI 
1B7C    89 FA                     MOV         DX,DI 
1B7E    9A 00 00 00 00            CALL        void far HTMLParser::PopContext( HTMLTagHandler const far * ) 
1B83    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
1B86    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1B89    89 F0                     MOV         AX,SI 
1B8B    89 FA                     MOV         DX,DI 
1B8D    9A 00 00 00 00            CALL        void far HTMLParser::PopContext( HTMLTagHandler const far * ) 
1B92    E9 16 F3                  JMP         L$124 

Routine Size: 53 bytes,    Routine Base: Tags_TEXT + 1B60

1B95                          void far TableTagHandler::Open( HTMLParser far &, char far * ) const:
1B95    56                        PUSH        SI 
1B96    57                        PUSH        DI 
1B97    55                        PUSH        BP 
1B98    89 E5                     MOV         BP,SP 
1B9A    83 EC 12                  SUB         SP,0x0012 
1B9D    50                        PUSH        AX 
1B9E    52                        PUSH        DX 
1B9F    89 DF                     MOV         DI,BX 
1BA1    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1BA4    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1BA7    8C D2                     MOV         DX,SS 
1BA9    9A 00 00 00 00            CALL        TableNode::Data far * far TableNode::Construct( Allocator far & ) 
1BAE    89 C6                     MOV         SI,AX 
1BB0    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1BB3    85 D2                     TEST        DX,DX 
1BB5    75 07                     JNE         L$250 
1BB7    85 C0                     TEST        AX,AX 
1BB9    75 03                     JNE         L$250 
1BBB    E9 57 F6                  JMP         L$151 
1BBE                          L$250:
1BBE    31 C0                     XOR         AX,AX 
1BC0    50                        PUSH        AX 
1BC1    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1BC4    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1BC7    8C D2                     MOV         DX,SS 
1BC9    8D 46 EE                  LEA         AX,-0x12[BP] 
1BCC    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1BD1                          L$251:
1BD1    8C D2                     MOV         DX,SS 
1BD3    8D 46 EE                  LEA         AX,-0x12[BP] 
1BD6    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1BDB    84 C0                     TEST        AL,AL 
1BDD    74 50                     JE          L$253 
1BDF    BB 1C 02                  MOV         BX,offset L$370 
1BE2    B9 00 00                  MOV         CX,Tags_DATA2 
1BE5    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1BE8    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1BEB    9A 00 00 00 00            CALL        stricmp_ 
1BF0    85 C0                     TEST        AX,AX 
1BF2    75 13                     JNE         L$252 
1BF4    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1BF7    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1BFA    9A 00 00 00 00            CALL        atoi_ 
1BFF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1C02    88 44 1E                  MOV         byte ptr 0x1e[SI],AL 
1C05    EB CA                     JMP         L$251 
1C07                          L$252:
1C07    BB 23 02                  MOV         BX,offset L$371 
1C0A    B9 00 00                  MOV         CX,Tags_DATA2 
1C0D    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1C10    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1C13    9A 00 00 00 00            CALL        stricmp_ 
1C18    85 C0                     TEST        AX,AX 
1C1A    75 16                     JNE         L$254 
1C1C    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1C1F    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1C22    9A 00 00 00 00            CALL        atoi_ 
1C27    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1C2A    89 44 1C                  MOV         word ptr 0x1c[SI],AX 
1C2D    EB A2                     JMP         L$251 
1C2F                          L$253:
1C2F    E9 7D 00                  JMP         L$259 
1C32                          L$254:
1C32    BB 2F 02                  MOV         BX,offset L$372 
1C35    B9 00 00                  MOV         CX,Tags_DATA2 
1C38    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1C3B    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1C3E    9A 00 00 00 00            CALL        stricmp_ 
1C43    85 C0                     TEST        AX,AX 
1C45    75 14                     JNE         L$255 
1C47    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1C4A    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1C4D    9A 00 00 00 00            CALL        atoi_ 
1C52    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1C55    89 44 1A                  MOV         word ptr 0x1a[SI],AX 
1C58    E9 76 FF                  JMP         L$251 
1C5B                          L$255:
1C5B    BB 3B 02                  MOV         BX,offset L$373 
1C5E    B9 00 00                  MOV         CX,Tags_DATA2 
1C61    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1C64    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1C67    9A 00 00 00 00            CALL        stricmp_ 
1C6C    85 C0                     TEST        AX,AX 
1C6E    75 14                     JNE         L$256 
1C70    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1C73    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1C76    9A 00 00 00 00            CALL        char unsigned far HTMLParser::ParseColourCode( char const far * ) 
1C7B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1C7E    88 44 2E                  MOV         byte ptr 0x2e[SI],AL 
1C81    E9 4D FF                  JMP         L$251 
1C84                          L$256:
1C84    BB 43 02                  MOV         BX,offset L$374 
1C87    B9 00 00                  MOV         CX,Tags_DATA2 
1C8A    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1C8D    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1C90    9A 00 00 00 00            CALL        stricmp_ 
1C95    85 C0                     TEST        AX,AX 
1C97    74 03                     JE          L$258 
1C99                          L$257:
1C99    E9 35 FF                  JMP         L$251 
1C9C                          L$258:
1C9C    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1C9F    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1CA2    9A 00 00 00 00            CALL        ExplicitDimension far ExplicitDimension::Parse( char const far * ) 
1CA7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1CAA    89 44 32                  MOV         word ptr 0x32[SI],AX 
1CAD    EB EA                     JMP         L$257 
1CAF                          L$259:
1CAF    FF 76 EA                  PUSH        word ptr -0x16[BP] 
1CB2    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1CB5    89 F3                     MOV         BX,SI 
1CB7    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
1CBA    E9 76 F1                  JMP         L$121 

Routine Size: 296 bytes,    Routine Base: Tags_TEXT + 1B95

1CBD                          void far TableRowTagHandler::Open( HTMLParser far &, char far * ) const:
1CBD    56                        PUSH        SI 
1CBE    57                        PUSH        DI 
1CBF    55                        PUSH        BP 
1CC0    89 E5                     MOV         BP,SP 
1CC2    89 DF                     MOV         DI,BX 
1CC4    89 CE                     MOV         SI,CX 
1CC6    52                        PUSH        DX 
1CC7    50                        PUSH        AX 
1CC8    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1CCB    8C D2                     MOV         DX,SS 
1CCD    9A 00 00 00 00            CALL        TableRowNode::Data far * far TableRowNode::Construct( Allocator far & ) 
1CD2    E9 C1 F6                  JMP         L$168 

Routine Size: 24 bytes,    Routine Base: Tags_TEXT + 1CBD

1CD5                          void far TableCellTagHandler::Open( HTMLParser far &, char far * ) const:
1CD5    56                        PUSH        SI 
1CD6    57                        PUSH        DI 
1CD7    55                        PUSH        BP 
1CD8    89 E5                     MOV         BP,SP 
1CDA    83 EC 16                  SUB         SP,0x0016 
1CDD    89 C7                     MOV         DI,AX 
1CDF    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1CE2    89 5E FC                  MOV         word ptr -0x4[BP],BX 
1CE5    89 4E FE                  MOV         word ptr -0x2[BP],CX 
1CE8    8E DA                     MOV         DS,DX 
1CEA    80 7D 08 00               CMP         byte ptr 0x8[DI],0x00 
1CEE    74 04                     JE          L$260 
1CF0    B3 01                     MOV         BL,0x01 
1CF2    EB 02                     JMP         L$261 
1CF4                          L$260:
1CF4    30 DB                     XOR         BL,BL 
1CF6                          L$261:
1CF6    30 FF                     XOR         BH,BH 
1CF8    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1CFB    8C D2                     MOV         DX,SS 
1CFD    9A 00 00 00 00            CALL        TableCellNode::Data far * far TableCellNode::Construct( Allocator far &, bool ) 
1D02    89 C6                     MOV         SI,AX 
1D04    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1D07    85 D2                     TEST        DX,DX 
1D09    75 07                     JNE         L$262 
1D0B    85 C0                     TEST        AX,AX 
1D0D    75 03                     JNE         L$262 
1D0F    E9 03 F5                  JMP         L$151 
1D12                          L$262:
1D12    31 C0                     XOR         AX,AX 
1D14    50                        PUSH        AX 
1D15    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1D18    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1D1B    8C D2                     MOV         DX,SS 
1D1D    8D 46 EA                  LEA         AX,-0x16[BP] 
1D20    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1D25                          L$263:
1D25    8C D2                     MOV         DX,SS 
1D27    8D 46 EA                  LEA         AX,-0x16[BP] 
1D2A    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1D2F    84 C0                     TEST        AL,AL 
1D31    74 59                     JE          L$265 
1D33    BB 49 02                  MOV         BX,offset L$375 
1D36    B9 00 00                  MOV         CX,Tags_DATA2 
1D39    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1D3C    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1D3F    9A 00 00 00 00            CALL        stricmp_ 
1D44    85 C0                     TEST        AX,AX 
1D46    75 13                     JNE         L$264 
1D48    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1D4B    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1D4E    9A 00 00 00 00            CALL        char unsigned far HTMLParser::ParseColourCode( char const far * ) 
1D53    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1D56    88 44 1E                  MOV         byte ptr 0x1e[SI],AL 
1D59    EB CA                     JMP         L$263 
1D5B                          L$264:
1D5B    BB 51 02                  MOV         BX,offset L$376 
1D5E    B9 00 00                  MOV         CX,Tags_DATA2 
1D61    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1D64    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1D67    9A 00 00 00 00            CALL        stricmp_ 
1D6C    85 C0                     TEST        AX,AX 
1D6E    75 1E                     JNE         L$266 
1D70    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1D73    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1D76    9A 00 00 00 00            CALL        atoi_ 
1D7B    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1D7E    89 44 1A                  MOV         word ptr 0x1a[SI],AX 
1D81    85 C0                     TEST        AX,AX 
1D83    7F A0                     JG          L$263 
1D85    C7 44 1A 01 00            MOV         word ptr 0x1a[SI],0x0001 
1D8A    EB 99                     JMP         L$263 
1D8C                          L$265:
1D8C    EB 29                     JMP         L$267 
1D8E                          L$266:
1D8E    BB 59 02                  MOV         BX,offset L$377 
1D91    B9 00 00                  MOV         CX,Tags_DATA2 
1D94    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1D97    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1D9A    9A 00 00 00 00            CALL        stricmp_ 
1D9F    85 C0                     TEST        AX,AX 
1DA1    75 82                     JNE         L$263 
1DA3    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1DA6    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1DA9    9A 00 00 00 00            CALL        ExplicitDimension far ExplicitDimension::Parse( char const far * ) 
1DAE    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1DB1    89 44 24                  MOV         word ptr 0x24[SI],AX 
1DB4    E9 6E FF                  JMP         L$263 
1DB7                          L$267:
1DB7    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1DBA    57                        PUSH        DI 
1DBB    89 F3                     MOV         BX,SI 
1DBD    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1DC0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1DC3    E9 47 F4                  JMP         L$149 

Routine Size: 241 bytes,    Routine Base: Tags_TEXT + 1CD5

1DC6                          void far SelectTagHandler::Open( HTMLParser far &, char far * ) const:
1DC6    56                        PUSH        SI 
1DC7    57                        PUSH        DI 
1DC8    55                        PUSH        BP 
1DC9    89 E5                     MOV         BP,SP 
1DCB    83 EC 12                  SUB         SP,0x0012 
1DCE    50                        PUSH        AX 
1DCF    52                        PUSH        DX 
1DD0    89 DF                     MOV         DI,BX 
1DD2    89 4E FE                  MOV         word ptr -0x2[BP],CX 
1DD5    31 F6                     XOR         SI,SI 
1DD7    89 76 FC                  MOV         word ptr -0x4[BP],SI 
1DDA    56                        PUSH        SI 
1DDB    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1DDE    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1DE1    8C D2                     MOV         DX,SS 
1DE3    8D 46 EE                  LEA         AX,-0x12[BP] 
1DE6    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1DEB                          L$268:
1DEB    8C D2                     MOV         DX,SS 
1DED    8D 46 EE                  LEA         AX,-0x12[BP] 
1DF0    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1DF5    84 C0                     TEST        AL,AL 
1DF7    74 20                     JE          L$269 
1DF9    BB 5F 02                  MOV         BX,offset L$378 
1DFC    B9 00 00                  MOV         CX,Tags_DATA2 
1DFF    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1E02    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1E05    9A 00 00 00 00            CALL        stricmp_ 
1E0A    85 C0                     TEST        AX,AX 
1E0C    75 DD                     JNE         L$268 
1E0E    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
1E11    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1E14    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1E17    EB D2                     JMP         L$268 
1E19                          L$269:
1E19    FF 76 EA                  PUSH        word ptr -0x16[BP] 
1E1C    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1E1F    89 F3                     MOV         BX,SI 
1E21    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1E24    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1E27    8C D2                     MOV         DX,SS 
1E29    9A 00 00 00 00            CALL        SelectNode::Data far * far SelectNode::Construct( Allocator far &, char const far * ) 
1E2E    E9 D6 F3                  JMP         L$148 

Routine Size: 107 bytes,    Routine Base: Tags_TEXT + 1DC6

1E31                          void far OptionTagHandler::Open( HTMLParser far &, char far * ) const:
1E31    56                        PUSH        SI 
1E32    57                        PUSH        DI 
1E33    55                        PUSH        BP 
1E34    89 E5                     MOV         BP,SP 
1E36    83 EC 0E                  SUB         SP,0x000e 
1E39    50                        PUSH        AX 
1E3A    52                        PUSH        DX 
1E3B    53                        PUSH        BX 
1E3C    51                        PUSH        CX 
1E3D    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1E40    8C D2                     MOV         DX,SS 
1E42    9A 00 00 00 00            CALL        OptionNode::Data far * far OptionNode::Construct( Allocator far & ) 
1E47    89 C3                     MOV         BX,AX 
1E49    89 C7                     MOV         DI,AX 
1E4B    89 D6                     MOV         SI,DX 
1E4D    85 D2                     TEST        DX,DX 
1E4F    75 07                     JNE         L$271 
1E51    85 C0                     TEST        AX,AX 
1E53    75 03                     JNE         L$271 
1E55                          L$270:
1E55    E9 BD F3                  JMP         L$151 
1E58                          L$271:
1E58    FF 76 EE                  PUSH        word ptr -0x12[BP] 
1E5B    FF 76 F0                  PUSH        word ptr -0x10[BP] 
1E5E    89 D1                     MOV         CX,DX 
1E60    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1E63    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
1E66    9A 00 00 00 00            CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
1E6B    31 C0                     XOR         AX,AX 
1E6D    50                        PUSH        AX 
1E6E    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1E71    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1E74    8C D2                     MOV         DX,SS 
1E76    8D 46 F2                  LEA         AX,-0xe[BP] 
1E79    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1E7E                          L$272:
1E7E    8C D2                     MOV         DX,SS 
1E80    8D 46 F2                  LEA         AX,-0xe[BP] 
1E83    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1E88    84 C0                     TEST        AL,AL 
1E8A    74 C9                     JE          L$270 
1E8C    BB 64 02                  MOV         BX,offset L$379 
1E8F    B9 00 00                  MOV         CX,Tags_DATA2 
1E92    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1E95    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1E98    9A 00 00 00 00            CALL        stricmp_ 
1E9D    85 C0                     TEST        AX,AX 
1E9F    75 DD                     JNE         L$272 
1EA1    BB 10 00                  MOV         BX,0x0010 
1EA4    89 F8                     MOV         AX,DI 
1EA6    89 F2                     MOV         DX,SI 
1EA8    9A 00 00 00 00            CALL        SelectNode::Data far * far Node::FindParentDataOfType<SelectNode::Data far >( Node::Type ) 
1EAD    89 C3                     MOV         BX,AX 
1EAF    85 D2                     TEST        DX,DX 
1EB1    75 04                     JNE         L$273 
1EB3    85 C0                     TEST        AX,AX 
1EB5    74 C7                     JE          L$272 
1EB7                          L$273:
1EB7    8E DA                     MOV         DS,DX 
1EB9    89 7F 1C                  MOV         word ptr 0x1c[BX],DI 
1EBC    89 77 1E                  MOV         word ptr 0x1e[BX],SI 
1EBF    EB BD                     JMP         L$272 

Routine Size: 144 bytes,    Routine Base: Tags_TEXT + 1E31

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	1156 115B 
atoi_			12C0 1BFB 1C23 1C4E 1D77 
BlockNode::Data far * far BlockNode::Construct( Allocator far &, int, int )
			1046 1B36 
bool far AttributeParser::Parse()
			0F68 10B3 129C 13CD 1434 17F0 18EF 1A86 1BD7 1D2B 1DF1 1E84 
bool far HTMLParser::SetContentType( char const far * )
			1AD5 
BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool )
			0D46 0DA2 0E09 0E99 123D 179A 1AFC 
ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( ))
			13ED 166C 
char unsigned far HTMLParser::ParseColourCode( char const far * )
			10D7 1109 113E 1360 1C77 1D4F 
char unsigned far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::__onceonly[]
			0BB8 0BC0 
CheckBoxNode::Data far * far CheckBoxNode::Construct( Allocator far &, char const far *, char const far *, bool, bool )
			173D 
DataPack far Assets	0D27 0D83 0DE4 0E61 1014 1B13 
DetermineTag const far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::genericTag
			0BC6 0BCD 0BD4 0BDB 0BE0 
ElementStyle const far & far Node::GetStyle()
			0D73 117A 
ExplicitDimension far ExplicitDimension::Parse( char const far * )
			15F7 19FC 1A25 1CA3 1DAA 
far AttributeParser::AttributeParser( char const far *, bool )
			0F5A 10A9 1292 13C3 142A 17E6 18E5 1A7C 1BCD 1D21 1DE7 1E7A 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			0D2C 0D88 0DE9 0E66 1019 1B18 
FormNode::Data far * far FormNode::Construct( Allocator far & )
			17B2 
HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type )
			1626 
HTMLTagHandler const far * far tagHandlers[]
			0030 0034 006F 0073 00AE 00B2 00ED 00F1 012C 0130 016B 016F 01AA 01AE 01EA 01EE 022A 022E 026A 026E 02AA 02AE 02EA 02EE 032A 032E 036E 0372 03B2 03B6 03F6 03FA 043A 043E 047E 0482 04C2 04C6 04F3 04F7 0532 0536 0563 0567 05A2 05A6 05E1 05E5 0620 0624 065F 0663 069E 06A2 06DD 06E1 071C 0720 075B 075F 078C 0790 07BD 07C1 07EE 07F2 081F 0823 0850 0854 0881 0885 08C1 08C5 08F2 08F6 0923 0927 0954 0958 0985 0989 09B6 09BA 09E7 09EB 0A18 0A1C 0A49 0A4D 0A7A 0A7E 0AB9 0ABD 0AF8 0AFC 0B29 0B2D 0B5A 0B5E 0B87 0B8C 
ImageNode::Data far * far ImageNode::Construct( Allocator far & )
			18C2 
LinearAllocator far MemoryManager::pageAllocator
			0D41 0D9D 0E04 0E26 0E94 0EC6 0F2D 0F8E 0F92 0FA4 0FE7 1041 106F 11CE 11FE 1238 1268 138D 13E8 1543 1547 1559 159D 15A1 15B4 1667 168F 16DA 16DF 16F0 1738 1795 17AD 181C 1820 1833 18BD 191B 191F 1932 199A 199E 19B1 1AF7 1B31 1B54 1BA5 1CC9 1CF9 1E25 1E3E 
LinkNode::Data far * far LinkNode::Construct( Allocator far &, char const far * )
			0FEC 
ListItemNode::Data far * far ListItemNode::Construct( Allocator far & )
			0F32 
ListNode::Data far * far ListNode::Construct( Allocator far & )
			1392 
OptionNode::Data far * far OptionNode::Construct( Allocator far & )
			1E43 
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			1074 
SelectNode::Data far * far Node::FindParentDataOfType<SelectNode::Data far >( Node::Type )
			1EA9 
SelectNode::Data far * far SelectNode::Construct( Allocator far &, char const far * )
			1E2A 
strcpy_			0FBD 1572 15CE 170B 184F 194E 19CD 
stricmp_		0BA6 0C02 0C15 0C2D 0C40 0C59 0C6C 0C85 0C98 0CAB 0CC3 0CD6 0CE9 0CFC 0F7D 10C8 10FA 112C 12B1 133B 1449 145E 1473 1491 14A6 14C2 14DD 14F8 1513 1532 1589 15E8 160B 1808 186C 1884 18A2 1907 1986 19ED 1A16 1A3F 1A9E 1AC2 1BEC 1C14 1C3F 1C68 1C91 1D40 1D68 1D9B 1E06 1E99 
strlen_			0F9C 1551 15AC 16E8 182B 192A 19A9 
StyleNode::Data far * far StyleNode::Construct( Allocator far & )
			126D 
StyleNode::Data far * far StyleNode::ConstructAlignment( Allocator far &, ElementAlignment::Type )
			1203 
StyleNode::Data far * far StyleNode::ConstructFontSize( Allocator far &, int )
			0ECB 
StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int )
			0E2B 11D3 1B59 
TableCellNode::Data far * far TableCellNode::Construct( Allocator far &, bool )
			1CFE 
TableNode::Data far * far TableNode::Construct( Allocator far & )
			1BAA 
TableRowNode::Data far * far TableRowNode::Construct( Allocator far & )
			1CCE 
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char const far *, void (far *)( ))
			1694 
VideoDriver far * far Platform::video
			1349 
void (far * const far __vftbl[])()
			0027 002C 0058 005D 
void (far * const far __vftbl[])()
			0066 006B 
void (far * const far __vftbl[])()
			0097 009C 
void (far * const far __vftbl[])()
			00A5 00AA 
void (far * const far __vftbl[])()
			00D6 00DB 
void (far * const far __vftbl[])()
			00E4 00E9 
void (far * const far __vftbl[])()
			0115 011A 
void (far * const far __vftbl[])()
			0123 0128 
void (far * const far __vftbl[])()
			0154 0159 
void (far * const far __vftbl[])()
			0162 0167 
void (far * const far __vftbl[])()
			0193 0198 
void (far * const far __vftbl[])()
			01A1 01A6 
void (far * const far __vftbl[])()
			01D2 01D7 
void (far * const far __vftbl[])()
			01E1 01E6 
void (far * const far __vftbl[])()
			0212 0217 
void (far * const far __vftbl[])()
			0221 0226 
void (far * const far __vftbl[])()
			0252 0257 
void (far * const far __vftbl[])()
			0261 0266 
void (far * const far __vftbl[])()
			0292 0297 
void (far * const far __vftbl[])()
			02A1 02A6 
void (far * const far __vftbl[])()
			02D2 02D7 
void (far * const far __vftbl[])()
			02E1 02E6 
void (far * const far __vftbl[])()
			0312 0317 
void (far * const far __vftbl[])()
			0321 0326 
void (far * const far __vftbl[])()
			0352 0357 
void (far * const far __vftbl[])()
			0365 036A 
void (far * const far __vftbl[])()
			0396 039B 
void (far * const far __vftbl[])()
			03A9 03AE 
void (far * const far __vftbl[])()
			03DA 03DF 
void (far * const far __vftbl[])()
			03ED 03F2 
void (far * const far __vftbl[])()
			041E 0423 
void (far * const far __vftbl[])()
			0431 0436 
void (far * const far __vftbl[])()
			0462 0467 
void (far * const far __vftbl[])()
			0475 047A 
void (far * const far __vftbl[])()
			04A6 04AB 
void (far * const far __vftbl[])()
			04B9 04BE 
void (far * const far __vftbl[])()
			04EA 04EF 
void (far * const far __vftbl[])()
			051B 0520 
void (far * const far __vftbl[])()
			0529 052E 
void (far * const far __vftbl[])()
			055A 055F 
void (far * const far __vftbl[])()
			058B 0590 
void (far * const far __vftbl[])()
			0599 059E 
void (far * const far __vftbl[])()
			05CA 05CF 
void (far * const far __vftbl[])()
			05D8 05DD 
void (far * const far __vftbl[])()
			0609 060E 
void (far * const far __vftbl[])()
			0617 061C 
void (far * const far __vftbl[])()
			0648 064D 
void (far * const far __vftbl[])()
			0656 065B 
void (far * const far __vftbl[])()
			0687 068C 
void (far * const far __vftbl[])()
			0695 069A 
void (far * const far __vftbl[])()
			06C6 06CB 
void (far * const far __vftbl[])()
			06D4 06D9 
void (far * const far __vftbl[])()
			0705 070A 
void (far * const far __vftbl[])()
			0713 0718 
void (far * const far __vftbl[])()
			0744 0749 
void (far * const far __vftbl[])()
			0752 0757 
void (far * const far __vftbl[])()
			0783 0788 
void (far * const far __vftbl[])()
			07B4 07B9 07E5 07EA 0816 081B 
void (far * const far __vftbl[])()
			0847 084C 
void (far * const far __vftbl[])()
			0878 087D 
void (far * const far __vftbl[])()
			08A9 08AE 
void (far * const far __vftbl[])()
			08B8 08BD 
void (far * const far __vftbl[])()
			08E9 08EE 091A 091F 
void (far * const far __vftbl[])()
			094B 0950 
void (far * const far __vftbl[])()
			097C 0981 
void (far * const far __vftbl[])()
			09AD 09B2 
void (far * const far __vftbl[])()
			09DE 09E3 
void (far * const far __vftbl[])()
			0A0F 0A14 
void (far * const far __vftbl[])()
			0A40 0A45 
void (far * const far __vftbl[])()
			0A71 0A76 
void (far * const far __vftbl[])()
			0AA2 0AA7 
void (far * const far __vftbl[])()
			0AB0 0AB5 
void (far * const far __vftbl[])()
			0AE1 0AE6 
void (far * const far __vftbl[])()
			0AEF 0AF4 
void (far * const far __vftbl[])()
			0B20 0B25 
void (far * const far __vftbl[])()
			0B51 0B56 
void (far * const far __vftbl[])()
			0BD6 0BDD 
void far * far operator new( int unsigned )
			0009 003A 0079 00B8 00F7 0136 0175 01B4 01F4 0234 0274 02B4 02F4 0334 0378 03BC 0400 0444 0488 04CC 04FD 053C 056D 05AC 05EB 062A 0669 06A8 06E7 0726 0765 0796 07C7 07F8 0829 085A 088B 08CB 08FC 092D 095E 098F 09C0 09F1 0A22 0A53 0A84 0AC3 0B02 0B33 
void far ApplyCharset( HTMLParser far &, char const far * )
			1AB1 
void far FormNode::AddHiddenInput( Node far *, char far *, char far * )
			1649 
void far FormNode::OnSubmitButtonPressed( Node far * )
			13DC 13E0 165A 165E 1682 1686 
void far HTMLParser::EmitNode( Node far * )
			0D53 0DB0 0E17 0EA7 124A 167B 17A8 1B09 
void far HTMLParser::PopContext( HTMLTagHandler const far * )
			0E87 0EEA 0F22 122C 1B7F 1B8E 
void far HTMLParser::PopPreFormatted()
			1B70 
void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * )
			108B 1211 139F 17D3 1B43 1E67 
void far HTMLParser::PushPreFormatted()
			1AEB 
void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool )
			1972 
void far HTMLParser::SetTextEncoding( TextEncoding::Type )
			0D0E 
void far Node::SetStyle( ElementStyle const far & )
			11AB 
void far PageRenderer::RefreshAll()
			1161 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 000000D6 bytes
0000                          DetermineTag const far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::genericTag:
0008                          char unsigned far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::__onceonly[]:
000A                          HTMLTagHandler const far * far tagHandlers[]:

BSS Size: 214 bytes

Segment: XIB WORD USE16 00000000 bytes

Segment: XI WORD USE16 00000006 bytes
0000                          void (far * far .mod_init)():
0000    01 40                                           .@
0002    00 00 00 00                                     DD	void far .fn_init()

Segment: XIE WORD USE16 00000000 bytes

Segment: Tags_DATA1 PARA USE16 00000000 bytes

Segment: Tags_DATA2 BYTE USE16 0000026D bytes
0000                          L$274:
0000    67 65 6E 65 72 69 63 00                         generic.
0008                          L$275:
0008    68 74 6D 6C 00                                  html.
000D                          L$276:
000D    68 65 61 64 00                                  head.
0012                          L$277:
0012    62 6F 64 79 00                                  body.
0017                          L$278:
0017    73 63 72 69 70 74 00                            script.
001E                          L$279:
001E    73 74 79 6C 65 00                               style.
0024                          L$280:
0024    74 69 74 6C 65 00                               title.
002A                          L$281:
002A    68 31 00                                        h1.
002D                          L$282:
002D    68 32 00                                        h2.
0030                          L$283:
0030    68 33 00                                        h3.
0033                          L$284:
0033    68 34 00                                        h4.
0036                          L$285:
0036    68 35 00                                        h5.
0039                          L$286:
0039    68 36 00                                        h6.
003C                          L$287:
003C    62 6C 6F 63 6B 71 75 6F 74 65 00                blockquote.
0047                          L$288:
0047    73 65 63 74 69 6F 6E 00                         section.
004F                          L$289:
004F    70 00                                           p.
0051                          L$290:
0051    64 69 76 00                                     div.
0055                          L$291:
0055    64 74 00                                        dt.
0058                          L$292:
0058    64 64 00                                        dd.
005B                          L$293:
005B    62 72 00                                        br.
005E                          L$294:
005E    63 65 6E 74 65 72 00                            center.
0065                          L$295:
0065    66 6F 6E 74 00                                  font.
006A                          L$296:
006A    62 00                                           b.
006C                          L$297:
006C    73 74 72 6F 6E 67 00                            strong.
0073                          L$298:
0073    69 00                                           i.
0075                          L$299:
0075    65 6D 00                                        em.
0078                          L$300:
0078    63 69 74 65 00                                  cite.
007D                          L$301:
007D    76 61 72 00                                     var.
0081                          L$302:
0081    75 00                                           u.
0083                          L$303:
0083    63 6F 64 65 00                                  code.
0088                          L$304:
0088    61 00                                           a.
008A                          L$305:
008A    75 6C 00                                        ul.
008D                          L$306:
008D    6F 6C 00                                        ol.
0090                          L$307:
0090    6D 65 6E 75 00                                  menu.
0095                          L$308:
0095    6C 69 00                                        li.
0098                          L$309:
0098    68 72 00                                        hr.
009B                          L$310:
009B    73 6D 61 6C 6C 00                               small.
00A1                          L$311:
00A1    69 6E 70 75 74 00                               input.
00A7                          L$312:
00A7    74 65 78 74 61 72 65 61 00                      textarea.
00B0                          L$313:
00B0    62 75 74 74 6F 6E 00                            button.
00B7                          L$314:
00B7    66 6F 72 6D 00                                  form.
00BC                          L$315:
00BC    69 6D 67 00                                     img.
00C0                          L$316:
00C0    6D 65 74 61 00                                  meta.
00C5                          L$317:
00C5    70 72 65 00                                     pre.
00C9                          L$318:
00C9    74 61 62 6C 65 00                               table.
00CF                          L$319:
00CF    74 72 00                                        tr.
00D2                          L$320:
00D2    74 64 00                                        td.
00D5                          L$321:
00D5    74 68 00                                        th.
00D8                          L$322:
00D8    73 65 6C 65 63 74 00                            select.
00DF                          L$323:
00DF    6F 70 74 69 6F 6E 00                            option.
00E6                          L$324:
00E6    67 65 6E 65 72 69 63 00                         generic.
00EE                          L$325:
00EE    75 74 66 2D 38 00                               utf-8.
00F4                          L$326:
00F4    75 74 66 38 00                                  utf8.
00F9                          L$327:
00F9    49 53 4F 2D 38 38 35 39 2D 31 00                ISO-8859-1.
0104                          L$328:
0104    77 69 6E 64 6F 77 73 2D 31 32 35 32 00          windows-1252.
0111                          L$329:
0111    49 53 4F 2D 38 38 35 39 2D 32 00                ISO-8859-2.
011C                          L$330:
011C    77 69 6E 64 6F 77 73 2D 31 32 35 30 00          windows-1250.
0129                          L$331:
0129    77 69 6E 64 6F 77 73 2D 31 32 35 31 00          windows-1251.
0136                          L$332:
0136    63 70 31 32 35 31 00                            cp1251.
013D                          L$333:
013D    63 70 2D 31 32 35 31 00                         cp-1251.
0145                          L$334:
0145    63 70 38 36 36 00                               cp866.
014B                          L$335:
014B    63 70 2D 38 36 36 00                            cp-866.
0152                          L$336:
0152    69 62 6D 38 36 36 00                            ibm866.
0159                          L$337:
0159    38 36 36 00                                     866.
015D                          L$338:
015D    68 72 65 66 00                                  href.
0162                          L$339:
0162    00                                              .
0163                          L$340:
0163    6C 69 6E 6B 00                                  link.
0168                          L$341:
0168    74 65 78 74 00                                  text.
016D                          L$342:
016D    62 67 63 6F 6C 6F 72 00                         bgcolor.
0175                          L$343:
0175    73 69 7A 65 00                                  size.
017A                          L$344:
017A    63 6F 6C 6F 72 00                               color.
0180                          L$345:
0180    74 79 70 65 00                                  type.
0185                          L$346:
0185    73 75 62 6D 69 74 00                            submit.
018C                          L$347:
018C    62 75 74 74 6F 6E 00                            button.
0193                          L$348:
0193    74 65 78 74 00                                  text.
0198                          L$349:
0198    73 65 61 72 63 68 00                            search.
019F                          L$350:
019F    70 61 73 73 77 6F 72 64 00                      password.
01A8                          L$351:
01A8    68 69 64 64 65 6E 00                            hidden.
01AF                          L$352:
01AF    63 68 65 63 6B 62 6F 78 00                      checkbox.
01B8                          L$353:
01B8    72 61 64 69 6F 00                               radio.
01BE                          L$354:
01BE    76 61 6C 75 65 00                               value.
01C4                          L$355:
01C4    6E 61 6D 65 00                                  name.
01C9                          L$356:
01C9    77 69 64 74 68 00                               width.
01CF                          L$357:
01CF    63 68 65 63 6B 65 64 00                         checked.
01D7                          L$358:
01D7    6F 6E 00                                        on.
01DA                          L$359:
01DA    61 63 74 69 6F 6E 00                            action.
01E1                          L$360:
01E1    6D 65 74 68 6F 64 00                            method.
01E8                          L$361:
01E8    70 6F 73 74 00                                  post.
01ED                          L$362:
01ED    67 65 74 00                                     get.
01F1                          L$363:
01F1    61 6C 74 00                                     alt.
01F5                          L$364:
01F5    73 72 63 00                                     src.
01F9                          L$365:
01F9    77 69 64 74 68 00                               width.
01FF                          L$366:
01FF    68 65 69 67 68 74 00                            height.
0206                          L$367:
0206    69 73 6D 61 70 00                               ismap.
020C                          L$368:
020C    63 68 61 72 73 65 74 00                         charset.
0214                          L$369:
0214    63 6F 6E 74 65 6E 74 00                         content.
021C                          L$370:
021C    62 6F 72 64 65 72 00                            border.
0223                          L$371:
0223    63 65 6C 6C 70 61 64 64 69 6E 67 00             cellpadding.
022F                          L$372:
022F    63 65 6C 6C 53 70 61 63 69 6E 67 00             cellSpacing.
023B                          L$373:
023B    62 67 63 6F 6C 6F 72 00                         bgcolor.
0243                          L$374:
0243    77 69 64 74 68 00                               width.
0249                          L$375:
0249    62 67 63 6F 6C 6F 72 00                         bgcolor.
0251                          L$376:
0251    63 6F 6C 73 70 61 6E 00                         colspan.
0259                          L$377:
0259    77 69 64 74 68 00                               width.
025F                          L$378:
025F    6E 61 6D 65 00                                  name.
0264                          L$379:
0264    73 65 6C 65 63 74 65 64 00                      selected.

File contains no line numbers.
Comdat: void far HTMLTagHandler::Open( HTMLParser far &, char far * ) const SEGMENT ANY 'Tags_TEXT' 00000007 bytes
0000                          L$380:
0000                          void far HTMLTagHandler::Open( HTMLParser far &, char far * ) const:
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    5D                        POP         BP 
0004    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: W?Open$:HTMLTagHandler$f.x(rf$HTMLParser$$pfa)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far HTMLTagHandler::Close( HTMLParser far & ) const SEGMENT ANY 'Tags_TEXT' 00000001 bytes
0000                          L$381:
0000                          void far HTMLTagHandler::Close( HTMLParser far & ) const:
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?Close$:HTMLTagHandler$f.x(rf$HTMLParser$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Tags_TEXT' 00000018 bytes
0000                          far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E C2                     MOV         ES,DX 
0005    8E D9                     MOV         DS,CX 
0007    8A 07                     MOV         AL,byte ptr [BX] 
0009    26 88 04                  MOV         byte ptr ES:[SI],AL 
000C    43                        INC         BX 
000D    8D 44 01                  LEA         AX,0x1[SI] 
0010    9A 00 00 00 00            CALL        far MemBlockHandle::__ehpa2::__ehpa2( MemBlockHandle::__ehpa2 const far & ) 
0015    48                        DEC         AX 
0016    5E                        POP         SI 
0017    CB                        RETF        

Routine Size: 24 bytes,    Routine Base: W?$ct:MemBlockHandle$f(rfx$0$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far MemBlockHandle::__ehpa2::__ehpa2( MemBlockHandle::__ehpa2 const far & )
			0011 

File contains no line numbers.
Comdat: far MemBlockHandle::__ehpa2::__ehpa2( MemBlockHandle::__ehpa2 const far & ) SEGMENT ANY 'Tags_TEXT' 00000010 bytes
0000                          far MemBlockHandle::__ehpa2::__ehpa2( MemBlockHandle::__ehpa2 const far & ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    8E C2                     MOV         ES,DX 
0004    89 C7                     MOV         DI,AX 
0006    8E D9                     MOV         DS,CX 
0008    89 DE                     MOV         SI,BX 
000A    A5                        MOVSW       
000B    A5                        MOVSW       
000C    A5                        MOVSW       
000D    5F                        POP         DI 
000E    5E                        POP         SI 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:__ehpa2$:MemBlockHandle$f(rfx$0:1$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: SelectNode::Data far * far Node::FindParentDataOfType<SelectNode::Data far >( Node::Type ) SEGMENT ANY 'Tags_TEXT' 0000001D bytes
0000                          SelectNode::Data far * far Node::FindParentDataOfType<SelectNode::Data far >( Node::Type ):
0000    51                        PUSH        CX 
0001    89 C1                     MOV         CX,AX 
0003    88 D8                     MOV         AL,BL 
0005    98                        CBW         
0006    89 C3                     MOV         BX,AX 
0008    89 C8                     MOV         AX,CX 
000A    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
000F    85 D2                     TEST        DX,DX 
0011    75 08                     JNE         L$382 
0013    85 C0                     TEST        AX,AX 
0015    75 04                     JNE         L$382 
0017    31 C0                     XOR         AX,AX 
0019    31 D2                     XOR         DX,DX 
001B                          L$382:
001B    59                        POP         CX 
001C    CB                        RETF        

Routine Size: 29 bytes,    Routine Base: W?FindParentDataOfType$::1f$Data$:SelectNode$$:Node$f($Type$:3$)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
Node far * far Node::FindParentOfType( Node::Type )
			000B 

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$380
0008    00 00 00 00                                     DD	L$381

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far SectionTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far SectionTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far AlignmentTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far AlignmentTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far PreformattedTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far PreformattedTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far FontTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far FontTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far BrTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	L$381

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far HrTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	L$381

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far HTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far HTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far SizeTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far SizeTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far StyleTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far StyleTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ListTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far ListTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far LiTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far LiTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ATagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far ATagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far BlockTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far BlockTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far InputTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	L$381

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far FormTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far FormTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ImgTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	L$381

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far MetaTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	L$381

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ButtonTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far ButtonTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far TableTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far TableTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far TableRowTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far TableRowTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far TableCellTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far TableCellTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far SelectTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far SelectTagHandler::Close( HTMLParser far & ) const

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Tags_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$383 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$384 
0018                          L$383:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$385 
0026                          L$384:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$385:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Tags_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$386 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$387 
0018                          L$386:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$388 
0026                          L$387:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$388:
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

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far OptionTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far OptionTagHandler::Close( HTMLParser far & ) const

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
HTMLTagHandler const far * far DetermineTag( char const far * )
			Tags_TEXT		00000B64
void far AlignmentTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		0000121D
void far AlignmentTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		000011E6
void far ATagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far ATagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00000F3F
void far BlockTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far BlockTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00000FFD
void far BrTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00000D5A
void far ButtonTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far ButtonTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		000013A6
void far FontTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far FontTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		0000125B
void far FormTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		0000121D
void far FormTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		0000177E
void far HrTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00000D18
void far HTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000E3B
void far HTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00000DB7
void far ImgTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		000018B2
void far InputTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		000013FC
void far ListTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far ListTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001381
void far LiTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far LiTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00000EF1
void far MetaTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001A61
void far OptionTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far OptionTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001E31
void far PreformattedTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00001B60
void far PreformattedTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001ADB
void far SectionTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far SectionTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001054
void far SelectTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far SelectTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001DC6
void far SizeTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far SizeTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00000EB1
void far StyleTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far StyleTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		000011B1
void far TableCellTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far TableCellTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001CD5
void far TableRowTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far TableRowTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001CBD
void far TableTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far TableTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001B95
