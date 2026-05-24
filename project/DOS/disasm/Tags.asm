Module: F:\DOS\MICROWEB\dev\src\Tags.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS,XIB,XI,XIE

File contains no line numbers.
Segment: Tags_TEXT BYTE USE16 00001E89 bytes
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
001B    C7 07 00 00               MOV         word ptr [BX],offset L$269 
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
004C    C7 07 08 00               MOV         word ptr [BX],offset L$270 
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
008B    C7 07 0D 00               MOV         word ptr [BX],offset L$271 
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
00CA    C7 07 12 00               MOV         word ptr [BX],offset L$272 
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
0109    C7 07 17 00               MOV         word ptr [BX],offset L$273 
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
0148    C7 07 1E 00               MOV         word ptr [BX],offset L$274 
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
0187    C7 07 24 00               MOV         word ptr [BX],offset L$275 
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
01C6    C7 07 2A 00               MOV         word ptr [BX],offset L$276 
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
0206    C7 07 2D 00               MOV         word ptr [BX],offset L$277 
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
0246    C7 07 30 00               MOV         word ptr [BX],offset L$278 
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
0286    C7 07 33 00               MOV         word ptr [BX],offset L$279 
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
02C6    C7 07 36 00               MOV         word ptr [BX],offset L$280 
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
0306    C7 07 39 00               MOV         word ptr [BX],offset L$281 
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
0346    C7 07 3C 00               MOV         word ptr [BX],offset L$282 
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
038A    C7 07 47 00               MOV         word ptr [BX],offset L$283 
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
03CE    C7 07 4F 00               MOV         word ptr [BX],offset L$284 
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
0412    C7 07 51 00               MOV         word ptr [BX],offset L$285 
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
0456    C7 07 55 00               MOV         word ptr [BX],offset L$286 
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
049A    C7 07 58 00               MOV         word ptr [BX],offset L$287 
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
04DE    C7 07 5B 00               MOV         word ptr [BX],offset L$288 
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
050F    C7 07 5E 00               MOV         word ptr [BX],offset L$289 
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
054E    C7 07 65 00               MOV         word ptr [BX],offset L$290 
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
057F    C7 07 6A 00               MOV         word ptr [BX],offset L$291 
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
05BE    C7 07 6C 00               MOV         word ptr [BX],offset L$292 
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
05FD    C7 07 73 00               MOV         word ptr [BX],offset L$293 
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
063C    C7 07 75 00               MOV         word ptr [BX],offset L$294 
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
067B    C7 07 78 00               MOV         word ptr [BX],offset L$295 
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
06BA    C7 07 7D 00               MOV         word ptr [BX],offset L$296 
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
06F9    C7 07 81 00               MOV         word ptr [BX],offset L$297 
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
0738    C7 07 83 00               MOV         word ptr [BX],offset L$298 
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
0777    C7 07 88 00               MOV         word ptr [BX],offset L$299 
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
07A8    C7 07 8A 00               MOV         word ptr [BX],offset L$300 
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
07D9    C7 07 8D 00               MOV         word ptr [BX],offset L$301 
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
080A    C7 07 90 00               MOV         word ptr [BX],offset L$302 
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
083B    C7 07 95 00               MOV         word ptr [BX],offset L$303 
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
086C    C7 07 98 00               MOV         word ptr [BX],offset L$304 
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
089D    C7 07 9B 00               MOV         word ptr [BX],offset L$305 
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
08DD    C7 07 A1 00               MOV         word ptr [BX],offset L$306 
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
090E    C7 07 A7 00               MOV         word ptr [BX],offset L$307 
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
093F    C7 07 B0 00               MOV         word ptr [BX],offset L$308 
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
0970    C7 07 B7 00               MOV         word ptr [BX],offset L$309 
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
09A1    C7 07 BC 00               MOV         word ptr [BX],offset L$310 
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
09D2    C7 07 C0 00               MOV         word ptr [BX],offset L$311 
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
0A03    C7 07 C5 00               MOV         word ptr [BX],offset L$312 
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
0A34    C7 07 C9 00               MOV         word ptr [BX],offset L$313 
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
0A65    C7 07 CF 00               MOV         word ptr [BX],offset L$314 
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
0A96    C7 07 D2 00               MOV         word ptr [BX],offset L$315 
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
0AD5    C7 07 D5 00               MOV         word ptr [BX],offset L$316 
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
0B14    C7 07 D8 00               MOV         word ptr [BX],offset L$317 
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
0B45    C7 07 DF 00               MOV         word ptr [BX],offset L$318 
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
0BC3    36 C7 06 00 00 E6 00      MOV         word ptr SS:DetermineTag const far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::genericTag,offset L$319 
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
0BF7    BB EE 00                  MOV         BX,offset L$320 
0BFA    B9 00 00                  MOV         CX,Tags_DATA2 
0BFD    89 F8                     MOV         AX,DI 
0BFF    89 F2                     MOV         DX,SI 
0C01    9A 00 00 00 00            CALL        stricmp_ 
0C06    85 C0                     TEST        AX,AX 
0C08    74 13                     JE          L$107 
0C0A    BB F4 00                  MOV         BX,offset L$321 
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
0C22    BB F9 00                  MOV         BX,offset L$322 
0C25    B9 00 00                  MOV         CX,Tags_DATA2 
0C28    89 F8                     MOV         AX,DI 
0C2A    89 F2                     MOV         DX,SI 
0C2C    9A 00 00 00 00            CALL        stricmp_ 
0C31    85 C0                     TEST        AX,AX 
0C33    74 13                     JE          L$109 
0C35    BB 04 01                  MOV         BX,offset L$323 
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
0C4E    BB 11 01                  MOV         BX,offset L$324 
0C51    B9 00 00                  MOV         CX,Tags_DATA2 
0C54    89 F8                     MOV         AX,DI 
0C56    89 F2                     MOV         DX,SI 
0C58    9A 00 00 00 00            CALL        stricmp_ 
0C5D    85 C0                     TEST        AX,AX 
0C5F    74 13                     JE          L$111 
0C61    BB 1C 01                  MOV         BX,offset L$325 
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
0C7A    BB 29 01                  MOV         BX,offset L$326 
0C7D    B9 00 00                  MOV         CX,Tags_DATA2 
0C80    89 F8                     MOV         AX,DI 
0C82    89 F2                     MOV         DX,SI 
0C84    9A 00 00 00 00            CALL        stricmp_ 
0C89    85 C0                     TEST        AX,AX 
0C8B    74 26                     JE          L$113 
0C8D    BB 36 01                  MOV         BX,offset L$327 
0C90    B9 00 00                  MOV         CX,Tags_DATA2 
0C93    89 F8                     MOV         AX,DI 
0C95    89 F2                     MOV         DX,SI 
0C97    9A 00 00 00 00            CALL        stricmp_ 
0C9C    85 C0                     TEST        AX,AX 
0C9E    74 13                     JE          L$113 
0CA0    BB 3D 01                  MOV         BX,offset L$328 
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
0CB8    BB 45 01                  MOV         BX,offset L$329 
0CBB    B9 00 00                  MOV         CX,Tags_DATA2 
0CBE    89 F8                     MOV         AX,DI 
0CC0    89 F2                     MOV         DX,SI 
0CC2    9A 00 00 00 00            CALL        stricmp_ 
0CC7    85 C0                     TEST        AX,AX 
0CC9    74 39                     JE          L$115 
0CCB    BB 4B 01                  MOV         BX,offset L$330 
0CCE    B9 00 00                  MOV         CX,Tags_DATA2 
0CD1    89 F8                     MOV         AX,DI 
0CD3    89 F2                     MOV         DX,SI 
0CD5    9A 00 00 00 00            CALL        stricmp_ 
0CDA    85 C0                     TEST        AX,AX 
0CDC    74 26                     JE          L$115 
0CDE    BB 52 01                  MOV         BX,offset L$331 
0CE1    B9 00 00                  MOV         CX,Tags_DATA2 
0CE4    89 F8                     MOV         AX,DI 
0CE6    89 F2                     MOV         DX,SI 
0CE8    9A 00 00 00 00            CALL        stricmp_ 
0CED    85 C0                     TEST        AX,AX 
0CEF    74 13                     JE          L$115 
0CF1    BB 59 01                  MOV         BX,offset L$332 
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
0F70    BB 5D 01                  MOV         BX,offset L$333 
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
0FDC    BA 62 01                  MOV         DX,offset L$334 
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
10BB    BB 63 01                  MOV         BX,offset L$335 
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
10ED    BB 68 01                  MOV         BX,offset L$336 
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
111F    BB 6D 01                  MOV         BX,offset L$337 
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
12A4    BB 75 01                  MOV         BX,offset L$338 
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
132E    BB 7A 01                  MOV         BX,offset L$339 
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
1401    83 EC 26                  SUB         SP,0x0026 
1404    53                        PUSH        BX 
1405    89 CE                     MOV         SI,CX 
1407    31 C0                     XOR         AX,AX 
1409    89 46 F8                  MOV         word ptr -0x8[BP],AX 
140C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
140F    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1412    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1415    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1418    C6 46 FE 02               MOV         byte ptr -0x2[BP],0x02 
141C    89 46 F2                  MOV         word ptr -0xe[BP],AX 
141F    50                        PUSH        AX 
1420    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1423    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1426    8C D2                     MOV         DX,SS 
1428    8D 46 DA                  LEA         AX,-0x26[BP] 
142B    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1430                          L$171:
1430    8C D2                     MOV         DX,SS 
1432    8D 46 DA                  LEA         AX,-0x26[BP] 
1435    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
143A    84 C0                     TEST        AL,AL 
143C    74 45                     JE          L$173 
143E    BB 80 01                  MOV         BX,offset L$340 
1441    B9 00 00                  MOV         CX,Tags_DATA2 
1444    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1447    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
144A    9A 00 00 00 00            CALL        stricmp_ 
144F    85 C0                     TEST        AX,AX 
1451    75 61                     JNE         L$176 
1453    BB 85 01                  MOV         BX,offset L$341 
1456    B9 00 00                  MOV         CX,Tags_DATA2 
1459    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
145C    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
145F    9A 00 00 00 00            CALL        stricmp_ 
1464    85 C0                     TEST        AX,AX 
1466    74 15                     JE          L$172 
1468    BB 8C 01                  MOV         BX,offset L$342 
146B    B9 00 00                  MOV         CX,Tags_DATA2 
146E    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1471    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1474    9A 00 00 00 00            CALL        stricmp_ 
1479    85 C0                     TEST        AX,AX 
147B    75 09                     JNE         L$174 
147D                          L$172:
147D    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1481    EB 31                     JMP         L$176 
1483                          L$173:
1483    E9 96 02                  JMP         L$212 
1486                          L$174:
1486    BB 93 01                  MOV         BX,offset L$343 
1489    B9 00 00                  MOV         CX,Tags_DATA2 
148C    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
148F    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1492    9A 00 00 00 00            CALL        stricmp_ 
1497    85 C0                     TEST        AX,AX 
1499    74 15                     JE          L$175 
149B    BB 98 01                  MOV         BX,offset L$344 
149E    B9 00 00                  MOV         CX,Tags_DATA2 
14A1    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
14A4    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
14A7    9A 00 00 00 00            CALL        stricmp_ 
14AC    85 C0                     TEST        AX,AX 
14AE    75 07                     JNE         L$177 
14B0                          L$175:
14B0    C6 46 FE 02               MOV         byte ptr -0x2[BP],0x02 
14B4                          L$176:
14B4    E9 70 00                  JMP         L$182 
14B7                          L$177:
14B7    BB 9F 01                  MOV         BX,offset L$345 
14BA    B9 00 00                  MOV         CX,Tags_DATA2 
14BD    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
14C0    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
14C3    9A 00 00 00 00            CALL        stricmp_ 
14C8    85 C0                     TEST        AX,AX 
14CA    75 06                     JNE         L$178 
14CC    C6 46 FE 05               MOV         byte ptr -0x2[BP],0x05 
14D0    EB 55                     JMP         L$182 
14D2                          L$178:
14D2    BB A8 01                  MOV         BX,offset L$346 
14D5    B9 00 00                  MOV         CX,Tags_DATA2 
14D8    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
14DB    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
14DE    9A 00 00 00 00            CALL        stricmp_ 
14E3    85 C0                     TEST        AX,AX 
14E5    75 06                     JNE         L$179 
14E7    C6 46 FE 06               MOV         byte ptr -0x2[BP],0x06 
14EB    EB 3A                     JMP         L$182 
14ED                          L$179:
14ED    BB AF 01                  MOV         BX,offset L$347 
14F0    B9 00 00                  MOV         CX,Tags_DATA2 
14F3    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
14F6    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
14F9    9A 00 00 00 00            CALL        stricmp_ 
14FE    85 C0                     TEST        AX,AX 
1500    75 06                     JNE         L$180 
1502    C6 46 FE 03               MOV         byte ptr -0x2[BP],0x03 
1506    EB 1F                     JMP         L$182 
1508                          L$180:
1508    BB B8 01                  MOV         BX,offset L$348 
150B    B9 00 00                  MOV         CX,Tags_DATA2 
150E    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1511    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1514    9A 00 00 00 00            CALL        stricmp_ 
1519    85 C0                     TEST        AX,AX 
151B    75 06                     JNE         L$181 
151D    C6 46 FE 04               MOV         byte ptr -0x2[BP],0x04 
1521    EB 04                     JMP         L$182 
1523                          L$181:
1523    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1527                          L$182:
1527    BB BE 01                  MOV         BX,offset L$349 
152A    B9 00 00                  MOV         CX,Tags_DATA2 
152D    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1530    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1533    9A 00 00 00 00            CALL        stricmp_ 
1538    85 C0                     TEST        AX,AX 
153A    75 4A                     JNE         L$185 
153C    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
153F    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1542    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
1545    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
154A    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
154E    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1551    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1554    89 CA                     MOV         DX,CX 
1556    9A 00 00 00 00            CALL        strlen_ 
155B    89 C3                     MOV         BX,AX 
155D    43                        INC         BX 
155E    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1561    8C D2                     MOV         DX,SS 
1563    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
1566    FF 1D                     CALL        dword ptr [DI] 
1568    89 46 EA                  MOV         word ptr -0x16[BP],AX 
156B    89 D7                     MOV         DI,DX 
156D    85 D2                     TEST        DX,DX 
156F    75 04                     JNE         L$183 
1571    85 C0                     TEST        AX,AX 
1573    74 08                     JE          L$184 
1575                          L$183:
1575    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1578    9A 00 00 00 00            CALL        strcpy_ 
157D                          L$184:
157D    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1580    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1583    89 7E FA                  MOV         word ptr -0x6[BP],DI 
1586                          L$185:
1586    BB C4 01                  MOV         BX,offset L$350 
1589    B9 00 00                  MOV         CX,Tags_DATA2 
158C    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
158F    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1592    9A 00 00 00 00            CALL        stricmp_ 
1597    85 C0                     TEST        AX,AX 
1599    75 4A                     JNE         L$188 
159B    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
159E    89 46 EC                  MOV         word ptr -0x14[BP],AX 
15A1    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
15A4    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
15A9    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
15AD    89 46 E8                  MOV         word ptr -0x18[BP],AX 
15B0    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
15B3    89 CA                     MOV         DX,CX 
15B5    9A 00 00 00 00            CALL        strlen_ 
15BA    89 C3                     MOV         BX,AX 
15BC    43                        INC         BX 
15BD    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
15C0    8C D2                     MOV         DX,SS 
15C2    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
15C5    FF 1D                     CALL        dword ptr [DI] 
15C7    89 46 EE                  MOV         word ptr -0x12[BP],AX 
15CA    89 D7                     MOV         DI,DX 
15CC    85 D2                     TEST        DX,DX 
15CE    75 04                     JNE         L$186 
15D0    85 C0                     TEST        AX,AX 
15D2    74 08                     JE          L$187 
15D4                          L$186:
15D4    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
15D7    9A 00 00 00 00            CALL        strcpy_ 
15DC                          L$187:
15DC    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
15DF    89 46 F4                  MOV         word ptr -0xc[BP],AX 
15E2    89 7E F6                  MOV         word ptr -0xa[BP],DI 
15E5                          L$188:
15E5    BB C9 01                  MOV         BX,offset L$351 
15E8    B9 00 00                  MOV         CX,Tags_DATA2 
15EB    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
15EE    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
15F1    9A 00 00 00 00            CALL        stricmp_ 
15F6    85 C0                     TEST        AX,AX 
15F8    75 0E                     JNE         L$189 
15FA    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
15FD    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1600    9A 00 00 00 00            CALL        ExplicitDimension far ExplicitDimension::Parse( char const far * ) 
1605    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1608                          L$189:
1608    BB CF 01                  MOV         BX,offset L$352 
160B    B9 00 00                  MOV         CX,Tags_DATA2 
160E    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1611    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1614    9A 00 00 00 00            CALL        stricmp_ 
1619    85 C0                     TEST        AX,AX 
161B    74 03                     JE          L$191 
161D                          L$190:
161D    E9 10 FE                  JMP         L$171 
1620                          L$191:
1620    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
1624    EB F7                     JMP         L$190 
1626                          L$192:
1626    BB 0A 00                  MOV         BX,0x000a 
1629    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
162C    89 F2                     MOV         DX,SI 
162E    9A 00 00 00 00            CALL        HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type ) 
1633    89 C3                     MOV         BX,AX 
1635    85 D2                     TEST        DX,DX 
1637    75 07                     JNE         L$194 
1639    85 C0                     TEST        AX,AX 
163B    75 03                     JNE         L$194 
163D                          L$193:
163D    E9 D5 FB                  JMP         L$151 
1640                          L$194:
1640    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1643    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1646    8E DA                     MOV         DS,DX 
1648    8B 07                     MOV         AX,word ptr [BX] 
164A    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
164D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1650    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
1653    9A 00 00 00 00            CALL        void far FormNode::AddHiddenInput( Node far *, char far *, char far * ) 
1658    EB E3                     JMP         L$193 
165A                          L$195:
165A    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
165E    75 06                     JNE         L$196 
1660    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1664    74 D7                     JE          L$193 
1666                          L$196:
1666    B8 00 00                  MOV         AX,seg void far FormNode::OnSubmitButtonPressed( Node far * ) 
1669    50                        PUSH        AX 
166A    B8 00 00                  MOV         AX,offset void far FormNode::OnSubmitButtonPressed( Node far * ) 
166D    50                        PUSH        AX 
166E    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1671    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1674    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1677    8C D2                     MOV         DX,SS 
1679    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
167E                          L$197:
167E    89 C3                     MOV         BX,AX 
1680    89 D1                     MOV         CX,DX 
1682                          L$198:
1682    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
1685    89 F2                     MOV         DX,SI 
1687                          L$199:
1687    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
168C    EB AF                     JMP         L$193 
168E                          L$200:
168E    B8 00 00                  MOV         AX,seg void far FormNode::OnSubmitButtonPressed( Node far * ) 
1691    50                        PUSH        AX 
1692    B8 00 00                  MOV         AX,offset void far FormNode::OnSubmitButtonPressed( Node far * ) 
1695    50                        PUSH        AX 
1696    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1699    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
169C    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
169F    8C D2                     MOV         DX,SS 
16A1    9A 00 00 00 00            CALL        TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char const far *, void (far *)( )) 
16A6    89 C3                     MOV         BX,AX 
16A8    89 C7                     MOV         DI,AX 
16AA    8E DA                     MOV         DS,DX 
16AC    85 D2                     TEST        DX,DX 
16AE    75 04                     JNE         L$201 
16B0    85 C0                     TEST        AX,AX 
16B2    74 89                     JE          L$193 
16B4                          L$201:
16B4    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
16B7    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
16BA    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
16BD    89 47 1C                  MOV         word ptr 0x1c[BX],AX 
16C0    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
16C3    89 47 24                  MOV         word ptr 0x24[BX],AX 
16C6    80 7E FE 05               CMP         byte ptr -0x2[BP],0x05 
16CA    75 04                     JNE         L$202 
16CC    B0 01                     MOV         AL,0x01 
16CE    EB 02                     JMP         L$203 
16D0                          L$202:
16D0    30 C0                     XOR         AL,AL 
16D2                          L$203:
16D2    88 45 1E                  MOV         byte ptr 0x1e[DI],AL 
16D5    89 FB                     MOV         BX,DI 
16D7    8C D9                     MOV         CX,DS 
16D9    EB A7                     JMP         L$198 
16DB                          L$204:
16DB    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
16DE    84 C0                     TEST        AL,AL 
16E0    74 02                     JE          L$205 
16E2    B0 01                     MOV         AL,0x01 
16E4                          L$205:
16E4    30 E4                     XOR         AH,AH 
16E6    50                        PUSH        AX 
16E7    80 7E FE 04               CMP         byte ptr -0x2[BP],0x04 
16EB    75 04                     JNE         L$206 
16ED    B0 01                     MOV         AL,0x01 
16EF    EB 02                     JMP         L$207 
16F1                          L$206:
16F1    30 C0                     XOR         AL,AL 
16F3                          L$207:
16F3    30 E4                     XOR         AH,AH 
16F5    50                        PUSH        AX 
16F6    FF 76 FA                  PUSH        word ptr -0x6[BP] 
16F9    FF 76 F8                  PUSH        word ptr -0x8[BP] 
16FC    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
16FF    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
1702    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1705    8C D2                     MOV         DX,SS 
1707    9A 00 00 00 00            CALL        CheckBoxNode::Data far * far CheckBoxNode::Construct( Allocator far &, char const far *, char const far *, bool, bool ) 
170C    85 D2                     TEST        DX,DX 
170E    74 03                     JE          L$209 
1710                          L$208:
1710    E9 6B FF                  JMP         L$197 
1713                          L$209:
1713    85 C0                     TEST        AX,AX 
1715    75 03                     JNE         L$211 
1717                          L$210:
1717    E9 FB FA                  JMP         L$151 
171A                          L$211:
171A    EB F4                     JMP         L$208 
171C                          L$212:
171C    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
171F    3C 03                     CMP         AL,0x03 
1721    72 16                     JB          L$216 
1723    76 B6                     JBE         L$204 
1725    3C 06                     CMP         AL,0x06 
1727    75 03                     JNE         L$213 
1729    E9 FA FE                  JMP         L$192 
172C                          L$213:
172C    3C 05                     CMP         AL,0x05 
172E    75 03                     JNE         L$215 
1730                          L$214:
1730    E9 5B FF                  JMP         L$200 
1733                          L$215:
1733    3C 04                     CMP         AL,0x04 
1735    74 A4                     JE          L$204 
1737    EB DE                     JMP         L$210 
1739                          L$216:
1739    3C 02                     CMP         AL,0x02 
173B    74 F3                     JE          L$214 
173D    3C 01                     CMP         AL,0x01 
173F    75 03                     JNE         L$217 
1741    E9 16 FF                  JMP         L$195 
1744                          L$217:
1744    EB D1                     JMP         L$210 

Routine Size: 842 bytes,    Routine Base: Tags_TEXT + 13FC

1746                          void far FormTagHandler::Open( HTMLParser far &, char far * ) const:
1746    56                        PUSH        SI 
1747    57                        PUSH        DI 
1748    55                        PUSH        BP 
1749    89 E5                     MOV         BP,SP 
174B    83 EC 18                  SUB         SP,0x0018 
174E    50                        PUSH        AX 
174F    52                        PUSH        DX 
1750    89 DF                     MOV         DI,BX 
1752    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1755    31 C0                     XOR         AX,AX 
1757    50                        PUSH        AX 
1758    31 C9                     XOR         CX,CX 
175A    31 DB                     XOR         BX,BX 
175C    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
175F    8C D2                     MOV         DX,SS 
1761    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
1766    89 C3                     MOV         BX,AX 
1768    89 D1                     MOV         CX,DX 
176A    89 F8                     MOV         AX,DI 
176C    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
176F    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
1774    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1777    8C D2                     MOV         DX,SS 
1779    9A 00 00 00 00            CALL        FormNode::Data far * far FormNode::Construct( Allocator far & ) 
177E    89 C6                     MOV         SI,AX 
1780    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1783    85 D2                     TEST        DX,DX 
1785    75 04                     JNE         L$218 
1787    85 C0                     TEST        AX,AX 
1789    74 8C                     JE          L$210 
178B                          L$218:
178B    FF 76 E4                  PUSH        word ptr -0x1c[BP] 
178E    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
1791    89 C3                     MOV         BX,AX 
1793    89 D1                     MOV         CX,DX 
1795    89 F8                     MOV         AX,DI 
1797    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
179A    9A 00 00 00 00            CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
179F    31 C0                     XOR         AX,AX 
17A1    50                        PUSH        AX 
17A2    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
17A5    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
17A8    8C D2                     MOV         DX,SS 
17AA    8D 46 E8                  LEA         AX,-0x18[BP] 
17AD    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
17B2                          L$219:
17B2    8C D2                     MOV         DX,SS 
17B4    8D 46 E8                  LEA         AX,-0x18[BP] 
17B7    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
17BC    84 C0                     TEST        AL,AL 
17BE    75 03                     JNE         L$220 
17C0    E9 52 FA                  JMP         L$151 
17C3                          L$220:
17C3    BB D7 01                  MOV         BX,offset L$353 
17C6    B9 00 00                  MOV         CX,Tags_DATA2 
17C9    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
17CC    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
17CF    9A 00 00 00 00            CALL        stricmp_ 
17D4    85 C0                     TEST        AX,AX 
17D6    75 4F                     JNE         L$223 
17D8    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
17DB    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
17DE    89 46 F8                  MOV         word ptr -0x8[BP],AX 
17E1    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
17E6    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
17EA    89 46 F6                  MOV         word ptr -0xa[BP],AX 
17ED    89 C8                     MOV         AX,CX 
17EF    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
17F2    9A 00 00 00 00            CALL        strlen_ 
17F7    89 C3                     MOV         BX,AX 
17F9    43                        INC         BX 
17FA    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
17FD    8C D2                     MOV         DX,SS 
17FF    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1802    FF 1D                     CALL        dword ptr [DI] 
1804    89 C7                     MOV         DI,AX 
1806    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1809    85 D2                     TEST        DX,DX 
180B    75 04                     JNE         L$221 
180D    85 C0                     TEST        AX,AX 
180F    74 0A                     JE          L$222 
1811                          L$221:
1811    89 CB                     MOV         BX,CX 
1813    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1816    9A 00 00 00 00            CALL        strcpy_ 
181B                          L$222:
181B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
181E    89 7C 14                  MOV         word ptr 0x14[SI],DI 
1821    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1824    89 44 16                  MOV         word ptr 0x16[SI],AX 
1827                          L$223:
1827    BB DE 01                  MOV         BX,offset L$354 
182A    B9 00 00                  MOV         CX,Tags_DATA2 
182D    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1830    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
1833    9A 00 00 00 00            CALL        stricmp_ 
1838    85 C0                     TEST        AX,AX 
183A    74 03                     JE          L$225 
183C                          L$224:
183C    E9 73 FF                  JMP         L$219 
183F                          L$225:
183F    BB E5 01                  MOV         BX,offset L$355 
1842    B9 00 00                  MOV         CX,Tags_DATA2 
1845    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1848    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
184B    9A 00 00 00 00            CALL        stricmp_ 
1850    85 C0                     TEST        AX,AX 
1852    75 09                     JNE         L$226 
1854    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1857    C6 44 18 01               MOV         byte ptr 0x18[SI],0x01 
185B    EB DF                     JMP         L$224 
185D                          L$226:
185D    BB EA 01                  MOV         BX,offset L$356 
1860    B9 00 00                  MOV         CX,Tags_DATA2 
1863    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1866    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1869    9A 00 00 00 00            CALL        stricmp_ 
186E    85 C0                     TEST        AX,AX 
1870    75 CA                     JNE         L$224 
1872    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1875    88 44 18                  MOV         byte ptr 0x18[SI],AL 
1878    EB C2                     JMP         L$224 

Routine Size: 308 bytes,    Routine Base: Tags_TEXT + 1746

187A                          void far ImgTagHandler::Open( HTMLParser far &, char far * ) const:
187A    56                        PUSH        SI 
187B    57                        PUSH        DI 
187C    55                        PUSH        BP 
187D    89 E5                     MOV         BP,SP 
187F    83 EC 1A                  SUB         SP,0x001a 
1882    53                        PUSH        BX 
1883    51                        PUSH        CX 
1884    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1887    8C D2                     MOV         DX,SS 
1889    9A 00 00 00 00            CALL        ImageNode::Data far * far ImageNode::Construct( Allocator far & ) 
188E    89 C6                     MOV         SI,AX 
1890    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1893    85 D2                     TEST        DX,DX 
1895    75 07                     JNE         L$227 
1897    85 C0                     TEST        AX,AX 
1899    75 03                     JNE         L$227 
189B    E9 77 F9                  JMP         L$151 
189E                          L$227:
189E    31 C0                     XOR         AX,AX 
18A0    50                        PUSH        AX 
18A1    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
18A4    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
18A7    8C D2                     MOV         DX,SS 
18A9    8D 46 E6                  LEA         AX,-0x1a[BP] 
18AC    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
18B1                          L$228:
18B1    8C D2                     MOV         DX,SS 
18B3    8D 46 E6                  LEA         AX,-0x1a[BP] 
18B6    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
18BB    84 C0                     TEST        AL,AL 
18BD    75 03                     JNE         L$229 
18BF    E9 59 01                  JMP         L$241 
18C2                          L$229:
18C2    BB EE 01                  MOV         BX,offset L$357 
18C5    B9 00 00                  MOV         CX,Tags_DATA2 
18C8    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
18CB    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
18CE    9A 00 00 00 00            CALL        stricmp_ 
18D3    85 C0                     TEST        AX,AX 
18D5    75 6A                     JNE         L$233 
18D7    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
18DA    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
18DD    89 46 F6                  MOV         word ptr -0xa[BP],AX 
18E0    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
18E5    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
18E9    89 46 F4                  MOV         word ptr -0xc[BP],AX 
18EC    89 C8                     MOV         AX,CX 
18EE    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
18F1    9A 00 00 00 00            CALL        strlen_ 
18F6    89 C3                     MOV         BX,AX 
18F8    43                        INC         BX 
18F9    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
18FC    8C D2                     MOV         DX,SS 
18FE    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1901    FF 1D                     CALL        dword ptr [DI] 
1903    89 C7                     MOV         DI,AX 
1905    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1908    85 D2                     TEST        DX,DX 
190A    75 04                     JNE         L$230 
190C    85 C0                     TEST        AX,AX 
190E    74 0A                     JE          L$231 
1910                          L$230:
1910    89 CB                     MOV         BX,CX 
1912    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
1915    9A 00 00 00 00            CALL        strcpy_ 
191A                          L$231:
191A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
191D    89 7C 2E                  MOV         word ptr 0x2e[SI],DI 
1920    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1923    89 44 30                  MOV         word ptr 0x30[SI],AX 
1926    8B 54 2E                  MOV         DX,word ptr 0x2e[SI] 
1929    85 C0                     TEST        AX,AX 
192B    75 04                     JNE         L$232 
192D    85 D2                     TEST        DX,DX 
192F    74 80                     JE          L$228 
1931                          L$232:
1931    89 D0                     MOV         AX,DX 
1933    8B 54 30                  MOV         DX,word ptr 0x30[SI] 
1936    BB 01 00                  MOV         BX,0x0001 
1939    9A 00 00 00 00            CALL        void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool ) 
193E    E9 70 FF                  JMP         L$228 
1941                          L$233:
1941    BB F2 01                  MOV         BX,offset L$358 
1944    B9 00 00                  MOV         CX,Tags_DATA2 
1947    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
194A    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
194D    9A 00 00 00 00            CALL        stricmp_ 
1952    85 C0                     TEST        AX,AX 
1954    75 52                     JNE         L$236 
1956    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
1959    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
195C    89 46 F8                  MOV         word ptr -0x8[BP],AX 
195F    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
1964    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
1968    89 46 F4                  MOV         word ptr -0xc[BP],AX 
196B    89 C8                     MOV         AX,CX 
196D    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1970    9A 00 00 00 00            CALL        strlen_ 
1975    89 C3                     MOV         BX,AX 
1977    43                        INC         BX 
1978    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
197B    8C D2                     MOV         DX,SS 
197D    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1980    FF 1D                     CALL        dword ptr [DI] 
1982    89 C7                     MOV         DI,AX 
1984    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1987    85 D2                     TEST        DX,DX 
1989    75 04                     JNE         L$234 
198B    85 C0                     TEST        AX,AX 
198D    74 0A                     JE          L$235 
198F                          L$234:
198F    89 CB                     MOV         BX,CX 
1991    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1994    9A 00 00 00 00            CALL        strcpy_ 
1999                          L$235:
1999    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
199C    89 7C 2A                  MOV         word ptr 0x2a[SI],DI 
199F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
19A2    89 44 2C                  MOV         word ptr 0x2c[SI],AX 
19A5    E9 09 FF                  JMP         L$228 
19A8                          L$236:
19A8    BB F6 01                  MOV         BX,offset L$359 
19AB    B9 00 00                  MOV         CX,Tags_DATA2 
19AE    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
19B1    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
19B4    9A 00 00 00 00            CALL        stricmp_ 
19B9    85 C0                     TEST        AX,AX 
19BB    75 14                     JNE         L$237 
19BD    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
19C0    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
19C3    9A 00 00 00 00            CALL        ExplicitDimension far ExplicitDimension::Parse( char const far * ) 
19C8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19CB    89 44 34                  MOV         word ptr 0x34[SI],AX 
19CE    E9 E0 FE                  JMP         L$228 
19D1                          L$237:
19D1    BB FC 01                  MOV         BX,offset L$360 
19D4    B9 00 00                  MOV         CX,Tags_DATA2 
19D7    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
19DA    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
19DD    9A 00 00 00 00            CALL        stricmp_ 
19E2    85 C0                     TEST        AX,AX 
19E4    75 14                     JNE         L$238 
19E6    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
19E9    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
19EC    9A 00 00 00 00            CALL        ExplicitDimension far ExplicitDimension::Parse( char const far * ) 
19F1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
19F4    89 44 36                  MOV         word ptr 0x36[SI],AX 
19F7    E9 B7 FE                  JMP         L$228 
19FA                          L$238:
19FA    BB 03 02                  MOV         BX,offset L$361 
19FD    B9 00 00                  MOV         CX,Tags_DATA2 
1A00    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1A03    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1A06    9A 00 00 00 00            CALL        stricmp_ 
1A0B    85 C0                     TEST        AX,AX 
1A0D    74 03                     JE          L$240 
1A0F                          L$239:
1A0F    E9 9F FE                  JMP         L$228 
1A12                          L$240:
1A12    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1A15    C6 44 33 01               MOV         byte ptr 0x33[SI],0x01 
1A19    EB F4                     JMP         L$239 
1A1B                          L$241:
1A1B    89 F3                     MOV         BX,SI 
1A1D    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
1A20    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1A23    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
1A26    E9 5E FC                  JMP         L$199 

Routine Size: 431 bytes,    Routine Base: Tags_TEXT + 187A

1A29                          void far MetaTagHandler::Open( HTMLParser far &, char far * ) const:
1A29    56                        PUSH        SI 
1A2A    57                        PUSH        DI 
1A2B    55                        PUSH        BP 
1A2C    89 E5                     MOV         BP,SP 
1A2E    83 EC 0E                  SUB         SP,0x000e 
1A31    89 DE                     MOV         SI,BX 
1A33    89 CF                     MOV         DI,CX 
1A35    31 C0                     XOR         AX,AX 
1A37    50                        PUSH        AX 
1A38    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1A3B    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1A3E    8C D2                     MOV         DX,SS 
1A40    8D 46 F2                  LEA         AX,-0xe[BP] 
1A43    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1A48                          L$242:
1A48    8C D2                     MOV         DX,SS 
1A4A    8D 46 F2                  LEA         AX,-0xe[BP] 
1A4D    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1A52    84 C0                     TEST        AL,AL 
1A54    75 03                     JNE         L$243 
1A56    E9 BC F7                  JMP         L$151 
1A59                          L$243:
1A59    BB 09 02                  MOV         BX,offset L$362 
1A5C    B9 00 00                  MOV         CX,Tags_DATA2 
1A5F    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1A62    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1A65    9A 00 00 00 00            CALL        stricmp_ 
1A6A    85 C0                     TEST        AX,AX 
1A6C    75 0F                     JNE         L$244 
1A6E    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1A71    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1A74    89 F0                     MOV         AX,SI 
1A76    89 FA                     MOV         DX,DI 
1A78    E8 00 00                  CALL        void far ApplyCharset( HTMLParser far &, char const far * ) 
1A7B    EB CB                     JMP         L$242 
1A7D                          L$244:
1A7D    BB 11 02                  MOV         BX,offset L$363 
1A80    B9 00 00                  MOV         CX,Tags_DATA2 
1A83    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1A86    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1A89    9A 00 00 00 00            CALL        stricmp_ 
1A8E    85 C0                     TEST        AX,AX 
1A90    75 B6                     JNE         L$242 
1A92    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1A95    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1A98    89 F0                     MOV         AX,SI 
1A9A    89 FA                     MOV         DX,DI 
1A9C    9A 00 00 00 00            CALL        bool far HTMLParser::SetContentType( char const far * ) 
1AA1    EB A5                     JMP         L$242 

Routine Size: 122 bytes,    Routine Base: Tags_TEXT + 1A29

1AA3                          void far PreformattedTagHandler::Open( HTMLParser far &, char far * ) const:
1AA3    56                        PUSH        SI 
1AA4    57                        PUSH        DI 
1AA5    55                        PUSH        BP 
1AA6    89 E5                     MOV         BP,SP 
1AA8    50                        PUSH        AX 
1AA9    52                        PUSH        DX 
1AAA    89 DF                     MOV         DI,BX 
1AAC    89 CE                     MOV         SI,CX 
1AAE    89 D8                     MOV         AX,BX 
1AB0    89 CA                     MOV         DX,CX 
1AB2    9A 00 00 00 00            CALL        void far HTMLParser::PushPreFormatted() 
1AB7    31 D2                     XOR         DX,DX 
1AB9    52                        PUSH        DX 
1ABA    31 C9                     XOR         CX,CX 
1ABC    31 DB                     XOR         BX,BX 
1ABE    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1AC1    8C D2                     MOV         DX,SS 
1AC3    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
1AC8    89 C3                     MOV         BX,AX 
1ACA    89 D1                     MOV         CX,DX 
1ACC    89 F8                     MOV         AX,DI 
1ACE    89 F2                     MOV         DX,SI 
1AD0    9A 00 00 00 00            CALL        void far HTMLParser::EmitNode( Node far * ) 
1AD5    31 C9                     XOR         CX,CX 
1AD7    BB 01 00                  MOV         BX,0x0001 
1ADA    B8 00 00                  MOV         AX,offset DataPack far Assets 
1ADD    8C D2                     MOV         DX,SS 
1ADF    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1AE4    89 C3                     MOV         BX,AX 
1AE6    8E DA                     MOV         DS,DX 
1AE8    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1AEC    30 E7                     XOR         BH,AH 
1AEE    D1 FB                     SAR         BX,0x01 
1AF0    FF 76 FC                  PUSH        word ptr -0x4[BP] 
1AF3    FF 76 FE                  PUSH        word ptr -0x2[BP] 
1AF6    89 D9                     MOV         CX,BX 
1AF8    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1AFB    8C D2                     MOV         DX,SS 
1AFD    9A 00 00 00 00            CALL        BlockNode::Data far * far BlockNode::Construct( Allocator far &, int, int ) 
1B02    89 C3                     MOV         BX,AX 
1B04    89 D1                     MOV         CX,DX 
1B06    89 F8                     MOV         AX,DI 
1B08    89 F2                     MOV         DX,SI 
1B0A    9A 00 00 00 00            CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
1B0F    FF 76 FC                  PUSH        word ptr -0x4[BP] 
1B12    FF 76 FE                  PUSH        word ptr -0x2[BP] 
1B15    B9 FF FF                  MOV         CX,0xffff 
1B18    BB 08 00                  MOV         BX,0x0008 
1B1B    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1B1E    8C D2                     MOV         DX,SS 
1B20    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int ) 
1B25    E9 C9 F8                  JMP         L$170 

Routine Size: 133 bytes,    Routine Base: Tags_TEXT + 1AA3

1B28                          void far PreformattedTagHandler::Close( HTMLParser far & ) const:
1B28    56                        PUSH        SI 
1B29    57                        PUSH        DI 
1B2A    55                        PUSH        BP 
1B2B    89 E5                     MOV         BP,SP 
1B2D    50                        PUSH        AX 
1B2E    52                        PUSH        DX 
1B2F    89 DE                     MOV         SI,BX 
1B31    89 CF                     MOV         DI,CX 
1B33    89 D8                     MOV         AX,BX 
1B35    89 CA                     MOV         DX,CX 
1B37    9A 00 00 00 00            CALL        void far HTMLParser::PopPreFormatted() 
1B3C    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
1B3F    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1B42    89 F0                     MOV         AX,SI 
1B44    89 FA                     MOV         DX,DI 
1B46    9A 00 00 00 00            CALL        void far HTMLParser::PopContext( HTMLTagHandler const far * ) 
1B4B    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
1B4E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1B51    89 F0                     MOV         AX,SI 
1B53    89 FA                     MOV         DX,DI 
1B55    9A 00 00 00 00            CALL        void far HTMLParser::PopContext( HTMLTagHandler const far * ) 
1B5A    E9 4E F3                  JMP         L$124 

Routine Size: 53 bytes,    Routine Base: Tags_TEXT + 1B28

1B5D                          void far TableTagHandler::Open( HTMLParser far &, char far * ) const:
1B5D    56                        PUSH        SI 
1B5E    57                        PUSH        DI 
1B5F    55                        PUSH        BP 
1B60    89 E5                     MOV         BP,SP 
1B62    83 EC 12                  SUB         SP,0x0012 
1B65    50                        PUSH        AX 
1B66    52                        PUSH        DX 
1B67    89 DF                     MOV         DI,BX 
1B69    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1B6C    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1B6F    8C D2                     MOV         DX,SS 
1B71    9A 00 00 00 00            CALL        TableNode::Data far * far TableNode::Construct( Allocator far & ) 
1B76    89 C6                     MOV         SI,AX 
1B78    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1B7B    85 D2                     TEST        DX,DX 
1B7D    75 07                     JNE         L$245 
1B7F    85 C0                     TEST        AX,AX 
1B81    75 03                     JNE         L$245 
1B83    E9 8F F6                  JMP         L$151 
1B86                          L$245:
1B86    31 C0                     XOR         AX,AX 
1B88    50                        PUSH        AX 
1B89    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1B8C    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1B8F    8C D2                     MOV         DX,SS 
1B91    8D 46 EE                  LEA         AX,-0x12[BP] 
1B94    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1B99                          L$246:
1B99    8C D2                     MOV         DX,SS 
1B9B    8D 46 EE                  LEA         AX,-0x12[BP] 
1B9E    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1BA3    84 C0                     TEST        AL,AL 
1BA5    74 50                     JE          L$248 
1BA7    BB 19 02                  MOV         BX,offset L$364 
1BAA    B9 00 00                  MOV         CX,Tags_DATA2 
1BAD    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1BB0    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1BB3    9A 00 00 00 00            CALL        stricmp_ 
1BB8    85 C0                     TEST        AX,AX 
1BBA    75 13                     JNE         L$247 
1BBC    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1BBF    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1BC2    9A 00 00 00 00            CALL        atoi_ 
1BC7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1BCA    88 44 1E                  MOV         byte ptr 0x1e[SI],AL 
1BCD    EB CA                     JMP         L$246 
1BCF                          L$247:
1BCF    BB 20 02                  MOV         BX,offset L$365 
1BD2    B9 00 00                  MOV         CX,Tags_DATA2 
1BD5    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1BD8    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1BDB    9A 00 00 00 00            CALL        stricmp_ 
1BE0    85 C0                     TEST        AX,AX 
1BE2    75 16                     JNE         L$249 
1BE4    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1BE7    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1BEA    9A 00 00 00 00            CALL        atoi_ 
1BEF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1BF2    89 44 1C                  MOV         word ptr 0x1c[SI],AX 
1BF5    EB A2                     JMP         L$246 
1BF7                          L$248:
1BF7    E9 7D 00                  JMP         L$254 
1BFA                          L$249:
1BFA    BB 2C 02                  MOV         BX,offset L$366 
1BFD    B9 00 00                  MOV         CX,Tags_DATA2 
1C00    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1C03    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1C06    9A 00 00 00 00            CALL        stricmp_ 
1C0B    85 C0                     TEST        AX,AX 
1C0D    75 14                     JNE         L$250 
1C0F    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1C12    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1C15    9A 00 00 00 00            CALL        atoi_ 
1C1A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1C1D    89 44 1A                  MOV         word ptr 0x1a[SI],AX 
1C20    E9 76 FF                  JMP         L$246 
1C23                          L$250:
1C23    BB 38 02                  MOV         BX,offset L$367 
1C26    B9 00 00                  MOV         CX,Tags_DATA2 
1C29    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1C2C    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1C2F    9A 00 00 00 00            CALL        stricmp_ 
1C34    85 C0                     TEST        AX,AX 
1C36    75 14                     JNE         L$251 
1C38    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1C3B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1C3E    9A 00 00 00 00            CALL        char unsigned far HTMLParser::ParseColourCode( char const far * ) 
1C43    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1C46    88 44 2E                  MOV         byte ptr 0x2e[SI],AL 
1C49    E9 4D FF                  JMP         L$246 
1C4C                          L$251:
1C4C    BB 40 02                  MOV         BX,offset L$368 
1C4F    B9 00 00                  MOV         CX,Tags_DATA2 
1C52    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1C55    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1C58    9A 00 00 00 00            CALL        stricmp_ 
1C5D    85 C0                     TEST        AX,AX 
1C5F    74 03                     JE          L$253 
1C61                          L$252:
1C61    E9 35 FF                  JMP         L$246 
1C64                          L$253:
1C64    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1C67    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1C6A    9A 00 00 00 00            CALL        ExplicitDimension far ExplicitDimension::Parse( char const far * ) 
1C6F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1C72    89 44 32                  MOV         word ptr 0x32[SI],AX 
1C75    EB EA                     JMP         L$252 
1C77                          L$254:
1C77    FF 76 EA                  PUSH        word ptr -0x16[BP] 
1C7A    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1C7D    89 F3                     MOV         BX,SI 
1C7F    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
1C82    E9 AE F1                  JMP         L$121 

Routine Size: 296 bytes,    Routine Base: Tags_TEXT + 1B5D

1C85                          void far TableRowTagHandler::Open( HTMLParser far &, char far * ) const:
1C85    56                        PUSH        SI 
1C86    57                        PUSH        DI 
1C87    55                        PUSH        BP 
1C88    89 E5                     MOV         BP,SP 
1C8A    89 DF                     MOV         DI,BX 
1C8C    89 CE                     MOV         SI,CX 
1C8E    52                        PUSH        DX 
1C8F    50                        PUSH        AX 
1C90    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1C93    8C D2                     MOV         DX,SS 
1C95    9A 00 00 00 00            CALL        TableRowNode::Data far * far TableRowNode::Construct( Allocator far & ) 
1C9A    E9 F9 F6                  JMP         L$168 

Routine Size: 24 bytes,    Routine Base: Tags_TEXT + 1C85

1C9D                          void far TableCellTagHandler::Open( HTMLParser far &, char far * ) const:
1C9D    56                        PUSH        SI 
1C9E    57                        PUSH        DI 
1C9F    55                        PUSH        BP 
1CA0    89 E5                     MOV         BP,SP 
1CA2    83 EC 16                  SUB         SP,0x0016 
1CA5    89 C7                     MOV         DI,AX 
1CA7    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1CAA    89 5E FC                  MOV         word ptr -0x4[BP],BX 
1CAD    89 4E FE                  MOV         word ptr -0x2[BP],CX 
1CB0    8E DA                     MOV         DS,DX 
1CB2    80 7D 08 00               CMP         byte ptr 0x8[DI],0x00 
1CB6    74 04                     JE          L$255 
1CB8    B3 01                     MOV         BL,0x01 
1CBA    EB 02                     JMP         L$256 
1CBC                          L$255:
1CBC    30 DB                     XOR         BL,BL 
1CBE                          L$256:
1CBE    30 FF                     XOR         BH,BH 
1CC0    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1CC3    8C D2                     MOV         DX,SS 
1CC5    9A 00 00 00 00            CALL        TableCellNode::Data far * far TableCellNode::Construct( Allocator far &, bool ) 
1CCA    89 C6                     MOV         SI,AX 
1CCC    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1CCF    85 D2                     TEST        DX,DX 
1CD1    75 07                     JNE         L$257 
1CD3    85 C0                     TEST        AX,AX 
1CD5    75 03                     JNE         L$257 
1CD7    E9 3B F5                  JMP         L$151 
1CDA                          L$257:
1CDA    31 C0                     XOR         AX,AX 
1CDC    50                        PUSH        AX 
1CDD    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1CE0    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1CE3    8C D2                     MOV         DX,SS 
1CE5    8D 46 EA                  LEA         AX,-0x16[BP] 
1CE8    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1CED                          L$258:
1CED    8C D2                     MOV         DX,SS 
1CEF    8D 46 EA                  LEA         AX,-0x16[BP] 
1CF2    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1CF7    84 C0                     TEST        AL,AL 
1CF9    74 59                     JE          L$260 
1CFB    BB 46 02                  MOV         BX,offset L$369 
1CFE    B9 00 00                  MOV         CX,Tags_DATA2 
1D01    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1D04    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1D07    9A 00 00 00 00            CALL        stricmp_ 
1D0C    85 C0                     TEST        AX,AX 
1D0E    75 13                     JNE         L$259 
1D10    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1D13    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1D16    9A 00 00 00 00            CALL        char unsigned far HTMLParser::ParseColourCode( char const far * ) 
1D1B    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1D1E    88 44 1E                  MOV         byte ptr 0x1e[SI],AL 
1D21    EB CA                     JMP         L$258 
1D23                          L$259:
1D23    BB 4E 02                  MOV         BX,offset L$370 
1D26    B9 00 00                  MOV         CX,Tags_DATA2 
1D29    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1D2C    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1D2F    9A 00 00 00 00            CALL        stricmp_ 
1D34    85 C0                     TEST        AX,AX 
1D36    75 1E                     JNE         L$261 
1D38    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1D3B    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1D3E    9A 00 00 00 00            CALL        atoi_ 
1D43    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1D46    89 44 1A                  MOV         word ptr 0x1a[SI],AX 
1D49    85 C0                     TEST        AX,AX 
1D4B    7F A0                     JG          L$258 
1D4D    C7 44 1A 01 00            MOV         word ptr 0x1a[SI],0x0001 
1D52    EB 99                     JMP         L$258 
1D54                          L$260:
1D54    EB 29                     JMP         L$262 
1D56                          L$261:
1D56    BB 56 02                  MOV         BX,offset L$371 
1D59    B9 00 00                  MOV         CX,Tags_DATA2 
1D5C    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1D5F    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1D62    9A 00 00 00 00            CALL        stricmp_ 
1D67    85 C0                     TEST        AX,AX 
1D69    75 82                     JNE         L$258 
1D6B    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1D6E    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1D71    9A 00 00 00 00            CALL        ExplicitDimension far ExplicitDimension::Parse( char const far * ) 
1D76    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1D79    89 44 24                  MOV         word ptr 0x24[SI],AX 
1D7C    E9 6E FF                  JMP         L$258 
1D7F                          L$262:
1D7F    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1D82    57                        PUSH        DI 
1D83    89 F3                     MOV         BX,SI 
1D85    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1D88    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1D8B    E9 7F F4                  JMP         L$149 

Routine Size: 241 bytes,    Routine Base: Tags_TEXT + 1C9D

1D8E                          void far SelectTagHandler::Open( HTMLParser far &, char far * ) const:
1D8E    56                        PUSH        SI 
1D8F    57                        PUSH        DI 
1D90    55                        PUSH        BP 
1D91    89 E5                     MOV         BP,SP 
1D93    83 EC 12                  SUB         SP,0x0012 
1D96    50                        PUSH        AX 
1D97    52                        PUSH        DX 
1D98    89 DF                     MOV         DI,BX 
1D9A    89 4E FE                  MOV         word ptr -0x2[BP],CX 
1D9D    31 F6                     XOR         SI,SI 
1D9F    89 76 FC                  MOV         word ptr -0x4[BP],SI 
1DA2    56                        PUSH        SI 
1DA3    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1DA6    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1DA9    8C D2                     MOV         DX,SS 
1DAB    8D 46 EE                  LEA         AX,-0x12[BP] 
1DAE    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1DB3                          L$263:
1DB3    8C D2                     MOV         DX,SS 
1DB5    8D 46 EE                  LEA         AX,-0x12[BP] 
1DB8    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1DBD    84 C0                     TEST        AL,AL 
1DBF    74 20                     JE          L$264 
1DC1    BB 5C 02                  MOV         BX,offset L$372 
1DC4    B9 00 00                  MOV         CX,Tags_DATA2 
1DC7    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1DCA    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1DCD    9A 00 00 00 00            CALL        stricmp_ 
1DD2    85 C0                     TEST        AX,AX 
1DD4    75 DD                     JNE         L$263 
1DD6    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
1DD9    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1DDC    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1DDF    EB D2                     JMP         L$263 
1DE1                          L$264:
1DE1    FF 76 EA                  PUSH        word ptr -0x16[BP] 
1DE4    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1DE7    89 F3                     MOV         BX,SI 
1DE9    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1DEC    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1DEF    8C D2                     MOV         DX,SS 
1DF1    9A 00 00 00 00            CALL        SelectNode::Data far * far SelectNode::Construct( Allocator far &, char const far * ) 
1DF6    E9 0E F4                  JMP         L$148 

Routine Size: 107 bytes,    Routine Base: Tags_TEXT + 1D8E

1DF9                          void far OptionTagHandler::Open( HTMLParser far &, char far * ) const:
1DF9    56                        PUSH        SI 
1DFA    57                        PUSH        DI 
1DFB    55                        PUSH        BP 
1DFC    89 E5                     MOV         BP,SP 
1DFE    83 EC 0E                  SUB         SP,0x000e 
1E01    50                        PUSH        AX 
1E02    52                        PUSH        DX 
1E03    53                        PUSH        BX 
1E04    51                        PUSH        CX 
1E05    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1E08    8C D2                     MOV         DX,SS 
1E0A    9A 00 00 00 00            CALL        OptionNode::Data far * far OptionNode::Construct( Allocator far & ) 
1E0F    89 C3                     MOV         BX,AX 
1E11    89 C7                     MOV         DI,AX 
1E13    89 D6                     MOV         SI,DX 
1E15    85 D2                     TEST        DX,DX 
1E17    75 07                     JNE         L$266 
1E19    85 C0                     TEST        AX,AX 
1E1B    75 03                     JNE         L$266 
1E1D                          L$265:
1E1D    E9 F5 F3                  JMP         L$151 
1E20                          L$266:
1E20    FF 76 EE                  PUSH        word ptr -0x12[BP] 
1E23    FF 76 F0                  PUSH        word ptr -0x10[BP] 
1E26    89 D1                     MOV         CX,DX 
1E28    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1E2B    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
1E2E    9A 00 00 00 00            CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
1E33    31 C0                     XOR         AX,AX 
1E35    50                        PUSH        AX 
1E36    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1E39    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1E3C    8C D2                     MOV         DX,SS 
1E3E    8D 46 F2                  LEA         AX,-0xe[BP] 
1E41    9A 00 00 00 00            CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1E46                          L$267:
1E46    8C D2                     MOV         DX,SS 
1E48    8D 46 F2                  LEA         AX,-0xe[BP] 
1E4B    9A 00 00 00 00            CALL        bool far AttributeParser::Parse() 
1E50    84 C0                     TEST        AL,AL 
1E52    74 C9                     JE          L$265 
1E54    BB 61 02                  MOV         BX,offset L$373 
1E57    B9 00 00                  MOV         CX,Tags_DATA2 
1E5A    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1E5D    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1E60    9A 00 00 00 00            CALL        stricmp_ 
1E65    85 C0                     TEST        AX,AX 
1E67    75 DD                     JNE         L$267 
1E69    BB 10 00                  MOV         BX,0x0010 
1E6C    89 F8                     MOV         AX,DI 
1E6E    89 F2                     MOV         DX,SI 
1E70    9A 00 00 00 00            CALL        SelectNode::Data far * far Node::FindParentDataOfType<SelectNode::Data far >( Node::Type ) 
1E75    89 C3                     MOV         BX,AX 
1E77    85 D2                     TEST        DX,DX 
1E79    75 04                     JNE         L$268 
1E7B    85 C0                     TEST        AX,AX 
1E7D    74 C7                     JE          L$267 
1E7F                          L$268:
1E7F    8E DA                     MOV         DS,DX 
1E81    89 7F 1C                  MOV         word ptr 0x1c[BX],DI 
1E84    89 77 1E                  MOV         word ptr 0x1e[BX],SI 
1E87    EB BD                     JMP         L$267 

Routine Size: 144 bytes,    Routine Base: Tags_TEXT + 1DF9

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	1156 115B 
atoi_			12C0 1BC3 1BEB 1C16 1D3F 
BlockNode::Data far * far BlockNode::Construct( Allocator far &, int, int )
			1046 1AFE 
bool far AttributeParser::Parse()
			0F68 10B3 129C 13CD 1436 17B8 18B7 1A4E 1B9F 1CF3 1DB9 1E4C 
bool far HTMLParser::SetContentType( char const far * )
			1A9D 
BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool )
			0D46 0DA2 0E09 0E99 123D 1762 1AC4 
ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( ))
			13ED 167A 
char unsigned far HTMLParser::ParseColourCode( char const far * )
			10D7 1109 113E 1360 1C3F 1D17 
char unsigned far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::__onceonly[]
			0BB8 0BC0 
CheckBoxNode::Data far * far CheckBoxNode::Construct( Allocator far &, char const far *, char const far *, bool, bool )
			1708 
DataPack far Assets	0D27 0D83 0DE4 0E61 1014 1ADB 
DetermineTag const far HTMLTagHandler const far * far DetermineTag( char const far * )::.0::genericTag
			0BC6 0BCD 0BD4 0BDB 0BE0 
ElementStyle const far & far Node::GetStyle()
			0D73 117A 
ExplicitDimension far ExplicitDimension::Parse( char const far * )
			1601 19C4 19ED 1C6B 1D72 
far AttributeParser::AttributeParser( char const far *, bool )
			0F5A 10A9 1292 13C3 142C 17AE 18AD 1A44 1B95 1CE9 1DAF 1E42 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			0D2C 0D88 0DE9 0E66 1019 1AE0 
FormNode::Data far * far FormNode::Construct( Allocator far & )
			177A 
HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type )
			162F 
HTMLTagHandler const far * far tagHandlers[]
			0030 0034 006F 0073 00AE 00B2 00ED 00F1 012C 0130 016B 016F 01AA 01AE 01EA 01EE 022A 022E 026A 026E 02AA 02AE 02EA 02EE 032A 032E 036E 0372 03B2 03B6 03F6 03FA 043A 043E 047E 0482 04C2 04C6 04F3 04F7 0532 0536 0563 0567 05A2 05A6 05E1 05E5 0620 0624 065F 0663 069E 06A2 06DD 06E1 071C 0720 075B 075F 078C 0790 07BD 07C1 07EE 07F2 081F 0823 0850 0854 0881 0885 08C1 08C5 08F2 08F6 0923 0927 0954 0958 0985 0989 09B6 09BA 09E7 09EB 0A18 0A1C 0A49 0A4D 0A7A 0A7E 0AB9 0ABD 0AF8 0AFC 0B29 0B2D 0B5A 0B5E 0B87 0B8C 
ImageNode::Data far * far ImageNode::Construct( Allocator far & )
			188A 
LinearAllocator far MemoryManager::pageAllocator
			0D41 0D9D 0E04 0E26 0E94 0EC6 0F2D 0F8E 0F92 0FA4 0FE7 1041 106F 11CE 11FE 1238 1268 138D 13E8 1548 154C 155F 15A7 15AB 15BE 1675 169D 1703 175D 1775 17E4 17E8 17FB 1885 18E3 18E7 18FA 1962 1966 1979 1ABF 1AF9 1B1C 1B6D 1C91 1CC1 1DED 1E06 
LinkNode::Data far * far LinkNode::Construct( Allocator far &, char const far * )
			0FEC 
ListItemNode::Data far * far ListItemNode::Construct( Allocator far & )
			0F32 
ListNode::Data far * far ListNode::Construct( Allocator far & )
			1392 
OptionNode::Data far * far OptionNode::Construct( Allocator far & )
			1E0B 
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			1074 
SelectNode::Data far * far Node::FindParentDataOfType<SelectNode::Data far >( Node::Type )
			1E71 
SelectNode::Data far * far SelectNode::Construct( Allocator far &, char const far * )
			1DF2 
strcpy_			0FBD 1579 15D8 1817 1916 1995 
stricmp_		0BA6 0C02 0C15 0C2D 0C40 0C59 0C6C 0C85 0C98 0CAB 0CC3 0CD6 0CE9 0CFC 0F7D 10C8 10FA 112C 12B1 133B 144B 1460 1475 1493 14A8 14C4 14DF 14FA 1515 1534 1593 15F2 1615 17D0 1834 184C 186A 18CF 194E 19B5 19DE 1A07 1A66 1A8A 1BB4 1BDC 1C07 1C30 1C59 1D08 1D30 1D63 1DCE 1E61 
strlen_			0F9C 1557 15B6 17F3 18F2 1971 
StyleNode::Data far * far StyleNode::Construct( Allocator far & )
			126D 
StyleNode::Data far * far StyleNode::ConstructAlignment( Allocator far &, ElementAlignment::Type )
			1203 
StyleNode::Data far * far StyleNode::ConstructFontSize( Allocator far &, int )
			0ECB 
StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int )
			0E2B 11D3 1B21 
TableCellNode::Data far * far TableCellNode::Construct( Allocator far &, bool )
			1CC6 
TableNode::Data far * far TableNode::Construct( Allocator far & )
			1B72 
TableRowNode::Data far * far TableRowNode::Construct( Allocator far & )
			1C96 
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char const far *, void (far *)( ))
			16A2 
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
			1A79 
void far FormNode::AddHiddenInput( Node far *, char far *, char far * )
			1654 
void far FormNode::OnSubmitButtonPressed( Node far * )
			13DC 13E0 1667 166B 168F 1693 
void far HTMLParser::EmitNode( Node far * )
			0D53 0DB0 0E17 0EA7 124A 1688 1770 1AD1 
void far HTMLParser::PopContext( HTMLTagHandler const far * )
			0E87 0EEA 0F22 122C 1B47 1B56 
void far HTMLParser::PopPreFormatted()
			1B38 
void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * )
			108B 1211 139F 179B 1B0B 1E2F 
void far HTMLParser::PushPreFormatted()
			1AB3 
void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool )
			193A 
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

Segment: Tags_DATA2 BYTE USE16 0000026A bytes
0000                          L$269:
0000    67 65 6E 65 72 69 63 00                         generic.
0008                          L$270:
0008    68 74 6D 6C 00                                  html.
000D                          L$271:
000D    68 65 61 64 00                                  head.
0012                          L$272:
0012    62 6F 64 79 00                                  body.
0017                          L$273:
0017    73 63 72 69 70 74 00                            script.
001E                          L$274:
001E    73 74 79 6C 65 00                               style.
0024                          L$275:
0024    74 69 74 6C 65 00                               title.
002A                          L$276:
002A    68 31 00                                        h1.
002D                          L$277:
002D    68 32 00                                        h2.
0030                          L$278:
0030    68 33 00                                        h3.
0033                          L$279:
0033    68 34 00                                        h4.
0036                          L$280:
0036    68 35 00                                        h5.
0039                          L$281:
0039    68 36 00                                        h6.
003C                          L$282:
003C    62 6C 6F 63 6B 71 75 6F 74 65 00                blockquote.
0047                          L$283:
0047    73 65 63 74 69 6F 6E 00                         section.
004F                          L$284:
004F    70 00                                           p.
0051                          L$285:
0051    64 69 76 00                                     div.
0055                          L$286:
0055    64 74 00                                        dt.
0058                          L$287:
0058    64 64 00                                        dd.
005B                          L$288:
005B    62 72 00                                        br.
005E                          L$289:
005E    63 65 6E 74 65 72 00                            center.
0065                          L$290:
0065    66 6F 6E 74 00                                  font.
006A                          L$291:
006A    62 00                                           b.
006C                          L$292:
006C    73 74 72 6F 6E 67 00                            strong.
0073                          L$293:
0073    69 00                                           i.
0075                          L$294:
0075    65 6D 00                                        em.
0078                          L$295:
0078    63 69 74 65 00                                  cite.
007D                          L$296:
007D    76 61 72 00                                     var.
0081                          L$297:
0081    75 00                                           u.
0083                          L$298:
0083    63 6F 64 65 00                                  code.
0088                          L$299:
0088    61 00                                           a.
008A                          L$300:
008A    75 6C 00                                        ul.
008D                          L$301:
008D    6F 6C 00                                        ol.
0090                          L$302:
0090    6D 65 6E 75 00                                  menu.
0095                          L$303:
0095    6C 69 00                                        li.
0098                          L$304:
0098    68 72 00                                        hr.
009B                          L$305:
009B    73 6D 61 6C 6C 00                               small.
00A1                          L$306:
00A1    69 6E 70 75 74 00                               input.
00A7                          L$307:
00A7    74 65 78 74 61 72 65 61 00                      textarea.
00B0                          L$308:
00B0    62 75 74 74 6F 6E 00                            button.
00B7                          L$309:
00B7    66 6F 72 6D 00                                  form.
00BC                          L$310:
00BC    69 6D 67 00                                     img.
00C0                          L$311:
00C0    6D 65 74 61 00                                  meta.
00C5                          L$312:
00C5    70 72 65 00                                     pre.
00C9                          L$313:
00C9    74 61 62 6C 65 00                               table.
00CF                          L$314:
00CF    74 72 00                                        tr.
00D2                          L$315:
00D2    74 64 00                                        td.
00D5                          L$316:
00D5    74 68 00                                        th.
00D8                          L$317:
00D8    73 65 6C 65 63 74 00                            select.
00DF                          L$318:
00DF    6F 70 74 69 6F 6E 00                            option.
00E6                          L$319:
00E6    67 65 6E 65 72 69 63 00                         generic.
00EE                          L$320:
00EE    75 74 66 2D 38 00                               utf-8.
00F4                          L$321:
00F4    75 74 66 38 00                                  utf8.
00F9                          L$322:
00F9    49 53 4F 2D 38 38 35 39 2D 31 00                ISO-8859-1.
0104                          L$323:
0104    77 69 6E 64 6F 77 73 2D 31 32 35 32 00          windows-1252.
0111                          L$324:
0111    49 53 4F 2D 38 38 35 39 2D 32 00                ISO-8859-2.
011C                          L$325:
011C    77 69 6E 64 6F 77 73 2D 31 32 35 30 00          windows-1250.
0129                          L$326:
0129    77 69 6E 64 6F 77 73 2D 31 32 35 31 00          windows-1251.
0136                          L$327:
0136    63 70 31 32 35 31 00                            cp1251.
013D                          L$328:
013D    63 70 2D 31 32 35 31 00                         cp-1251.
0145                          L$329:
0145    63 70 38 36 36 00                               cp866.
014B                          L$330:
014B    63 70 2D 38 36 36 00                            cp-866.
0152                          L$331:
0152    69 62 6D 38 36 36 00                            ibm866.
0159                          L$332:
0159    38 36 36 00                                     866.
015D                          L$333:
015D    68 72 65 66 00                                  href.
0162                          L$334:
0162    00                                              .
0163                          L$335:
0163    6C 69 6E 6B 00                                  link.
0168                          L$336:
0168    74 65 78 74 00                                  text.
016D                          L$337:
016D    62 67 63 6F 6C 6F 72 00                         bgcolor.
0175                          L$338:
0175    73 69 7A 65 00                                  size.
017A                          L$339:
017A    63 6F 6C 6F 72 00                               color.
0180                          L$340:
0180    74 79 70 65 00                                  type.
0185                          L$341:
0185    73 75 62 6D 69 74 00                            submit.
018C                          L$342:
018C    62 75 74 74 6F 6E 00                            button.
0193                          L$343:
0193    74 65 78 74 00                                  text.
0198                          L$344:
0198    73 65 61 72 63 68 00                            search.
019F                          L$345:
019F    70 61 73 73 77 6F 72 64 00                      password.
01A8                          L$346:
01A8    68 69 64 64 65 6E 00                            hidden.
01AF                          L$347:
01AF    63 68 65 63 6B 62 6F 78 00                      checkbox.
01B8                          L$348:
01B8    72 61 64 69 6F 00                               radio.
01BE                          L$349:
01BE    76 61 6C 75 65 00                               value.
01C4                          L$350:
01C4    6E 61 6D 65 00                                  name.
01C9                          L$351:
01C9    77 69 64 74 68 00                               width.
01CF                          L$352:
01CF    63 68 65 63 6B 65 64 00                         checked.
01D7                          L$353:
01D7    61 63 74 69 6F 6E 00                            action.
01DE                          L$354:
01DE    6D 65 74 68 6F 64 00                            method.
01E5                          L$355:
01E5    70 6F 73 74 00                                  post.
01EA                          L$356:
01EA    67 65 74 00                                     get.
01EE                          L$357:
01EE    61 6C 74 00                                     alt.
01F2                          L$358:
01F2    73 72 63 00                                     src.
01F6                          L$359:
01F6    77 69 64 74 68 00                               width.
01FC                          L$360:
01FC    68 65 69 67 68 74 00                            height.
0203                          L$361:
0203    69 73 6D 61 70 00                               ismap.
0209                          L$362:
0209    63 68 61 72 73 65 74 00                         charset.
0211                          L$363:
0211    63 6F 6E 74 65 6E 74 00                         content.
0219                          L$364:
0219    62 6F 72 64 65 72 00                            border.
0220                          L$365:
0220    63 65 6C 6C 70 61 64 64 69 6E 67 00             cellpadding.
022C                          L$366:
022C    63 65 6C 6C 53 70 61 63 69 6E 67 00             cellSpacing.
0238                          L$367:
0238    62 67 63 6F 6C 6F 72 00                         bgcolor.
0240                          L$368:
0240    77 69 64 74 68 00                               width.
0246                          L$369:
0246    62 67 63 6F 6C 6F 72 00                         bgcolor.
024E                          L$370:
024E    63 6F 6C 73 70 61 6E 00                         colspan.
0256                          L$371:
0256    77 69 64 74 68 00                               width.
025C                          L$372:
025C    6E 61 6D 65 00                                  name.
0261                          L$373:
0261    73 65 6C 65 63 74 65 64 00                      selected.

File contains no line numbers.
Comdat: void far HTMLTagHandler::Open( HTMLParser far &, char far * ) const SEGMENT ANY 'Tags_TEXT' 00000007 bytes
0000                          L$374:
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
0000                          L$375:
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
0011    75 08                     JNE         L$376 
0013    85 C0                     TEST        AX,AX 
0015    75 04                     JNE         L$376 
0017    31 C0                     XOR         AX,AX 
0019    31 D2                     XOR         DX,DX 
001B                          L$376:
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
0004    00 00 00 00                                     DD	L$374
0008    00 00 00 00                                     DD	L$375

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
0008    00 00 00 00                                     DD	L$375

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far HrTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	L$375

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
0008    00 00 00 00                                     DD	L$375

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far FormTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	void far FormTagHandler::Close( HTMLParser far & ) const

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ImgTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	L$375

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Tags_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far MetaTagHandler::Open( HTMLParser far &, char far * ) const
0008    00 00 00 00                                     DD	L$375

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
0012    75 04                     JNE         L$377 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$378 
0018                          L$377:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$379 
0026                          L$378:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$379:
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
0012    75 04                     JNE         L$380 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$381 
0018                          L$380:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$382 
0026                          L$381:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$382:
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
			Tags_TEXT		00001746
void far HrTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00000D18
void far HTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000E3B
void far HTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00000DB7
void far ImgTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		0000187A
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
			Tags_TEXT		00001A29
void far OptionTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far OptionTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001DF9
void far PreformattedTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00001B28
void far PreformattedTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001AA3
void far SectionTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far SectionTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001054
void far SelectTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far SelectTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001D8E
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
			Tags_TEXT		00001C9D
void far TableRowTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far TableRowTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001C85
void far TableTagHandler::Close( HTMLParser far & ) const
			Tags_TEXT		00000EDB
void far TableTagHandler::Open( HTMLParser far &, char far * ) const
			Tags_TEXT		00001B5D
