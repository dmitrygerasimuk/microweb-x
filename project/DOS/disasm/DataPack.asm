Module: F:\DOS\MICROWEB\dev\src\DataPack.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: DataPack_TEXT BYTE USE16 000005F3 bytes
0000                          bool far DataPack::LoadPreset( DataPack::Preset ):
0000    51                        PUSH        CX 
0001    56                        PUSH        SI 
0002    89 C6                     MOV         SI,AX 
0004    88 D8                     MOV         AL,BL 
0006    98                        CBW         
0007    89 C3                     MOV         BX,AX 
0009    D1 E3                     SHL         BX,0x01 
000B    D1 E3                     SHL         BX,0x01 
000D    36 8B 87 00 00            MOV         AX,word ptr SS:char const far * far DataPack::datapackFilenames[][BX] 
0012    36 8B 8F 02 00            MOV         CX,word ptr SS:char const far * far DataPack::datapackFilenames[]+0x2[BX] 
0017    89 C3                     MOV         BX,AX 
0019    89 F0                     MOV         AX,SI 
001B    0E                        PUSH        CS 
001C    E8 00 00                  CALL        bool far DataPack::Load( char const far * ) 
001F    84 C0                     TEST        AL,AL 
0021    74 02                     JE          L$1 
0023    B0 01                     MOV         AL,0x01 
0025                          L$1:
0025    5E                        POP         SI 
0026    59                        POP         CX 
0027    CB                        RETF        

Routine Size: 40 bytes,    Routine Base: DataPack_TEXT + 0000

0028                          bool far DataPack::Load( char const far * ):
0028    56                        PUSH        SI 
0029    57                        PUSH        DI 
002A    55                        PUSH        BP 
002B    89 E5                     MOV         BP,SP 
002D    83 EC 0E                  SUB         SP,0x000e 
0030    89 C6                     MOV         SI,AX 
0032    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0035    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0038    89 4E FA                  MOV         word ptr -0x6[BP],CX 
003B    BB 00 00                  MOV         BX,offset L$33 
003E    B9 00 00                  MOV         CX,DataPack_DATA2 
0041    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0044    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0047    9A 00 00 00 00            CALL        fopen_ 
004C    89 C7                     MOV         DI,AX 
004E    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0051    85 D2                     TEST        DX,DX 
0053    75 1F                     JNE         L$3 
0055    85 C0                     TEST        AX,AX 
0057    75 1B                     JNE         L$3 
0059    FF 76 FA                  PUSH        word ptr -0x6[BP] 
005C    FF 76 F8                  PUSH        word ptr -0x8[BP] 
005F    B8 00 00                  MOV         AX,DataPack_DATA2 
0062    50                        PUSH        AX 
0063    B8 03 00                  MOV         AX,offset L$34 
0066                          L$2:
0066    50                        PUSH        AX 
0067    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
006C    83 C4 08                  ADD         SP,0x0008 
006F    30 C0                     XOR         AL,AL 
0071    E9 B6 02                  JMP         L$5 
0074                          L$3:
0074    52                        PUSH        DX 
0075    50                        PUSH        AX 
0076    B9 01 00                  MOV         CX,0x0001 
0079    BB 02 00                  MOV         BX,0x0002 
007C    8C D2                     MOV         DX,SS 
007E    8D 46 F2                  LEA         AX,-0xe[BP] 
0081    9A 00 00 00 00            CALL        fread_ 
0086    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0089    BA 0C 00                  MOV         DX,0x000c 
008C    F7 E2                     MUL         DX 
008E    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0093    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0096    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0099    85 D2                     TEST        DX,DX 
009B    75 13                     JNE         L$4 
009D    85 C0                     TEST        AX,AX 
009F    75 0F                     JNE         L$4 
00A1    FF 76 FA                  PUSH        word ptr -0x6[BP] 
00A4    FF 76 F8                  PUSH        word ptr -0x8[BP] 
00A7    B8 00 00                  MOV         AX,DataPack_DATA2 
00AA    50                        PUSH        AX 
00AB    B8 15 00                  MOV         AX,offset L$35 
00AE    EB B6                     JMP         L$2 
00B0                          L$4:
00B0    FF 76 FC                  PUSH        word ptr -0x4[BP] 
00B3    57                        PUSH        DI 
00B4    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
00B7    BB 0C 00                  MOV         BX,0x000c 
00BA    9A 00 00 00 00            CALL        fread_ 
00BF    31 C0                     XOR         AX,AX 
00C1    50                        PUSH        AX 
00C2    50                        PUSH        AX 
00C3    B8 00 00                  MOV         AX,DataPack_DATA2 
00C6    50                        PUSH        AX 
00C7    B8 4C 00                  MOV         AX,offset L$36 
00CA    50                        PUSH        AX 
00CB    8D 56 F2                  LEA         DX,-0xe[BP] 
00CE    16                        PUSH        SS 
00CF    52                        PUSH        DX 
00D0    89 FB                     MOV         BX,DI 
00D2    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
00D5    89 F0                     MOV         AX,SI 
00D7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
00DA    0E                        PUSH        CS 
00DB    E8 00 00                  CALL        void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ) 
00DE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
00E1    89 04                     MOV         word ptr [SI],AX 
00E3    89 54 02                  MOV         word ptr 0x2[SI],DX 
00E6    31 C0                     XOR         AX,AX 
00E8    50                        PUSH        AX 
00E9    50                        PUSH        AX 
00EA    B8 00 00                  MOV         AX,DataPack_DATA2 
00ED    50                        PUSH        AX 
00EE    B8 53 00                  MOV         AX,offset L$37 
00F1    50                        PUSH        AX 
00F2    8D 56 F2                  LEA         DX,-0xe[BP] 
00F5    16                        PUSH        SS 
00F6    52                        PUSH        DX 
00F7    89 FB                     MOV         BX,DI 
00F9    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
00FC    89 F0                     MOV         AX,SI 
00FE    8C DA                     MOV         DX,DS 
0100    0E                        PUSH        CS 
0101    E8 00 00                  CALL        void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ) 
0104    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0107    89 44 04                  MOV         word ptr 0x4[SI],AX 
010A    89 54 06                  MOV         word ptr 0x6[SI],DX 
010D    31 C0                     XOR         AX,AX 
010F    50                        PUSH        AX 
0110    50                        PUSH        AX 
0111    B8 00 00                  MOV         AX,DataPack_DATA2 
0114    50                        PUSH        AX 
0115    B8 59 00                  MOV         AX,offset L$38 
0118    50                        PUSH        AX 
0119    8D 56 F2                  LEA         DX,-0xe[BP] 
011C    16                        PUSH        SS 
011D    52                        PUSH        DX 
011E    89 FB                     MOV         BX,DI 
0120    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0123    89 F0                     MOV         AX,SI 
0125    8C DA                     MOV         DX,DS 
0127    0E                        PUSH        CS 
0128    E8 00 00                  CALL        void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ) 
012B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
012E    89 44 08                  MOV         word ptr 0x8[SI],AX 
0131    89 54 0A                  MOV         word ptr 0xa[SI],DX 
0134    B8 00 00                  MOV         AX,DataPack_DATA2 
0137    50                        PUSH        AX 
0138    B8 5F 00                  MOV         AX,offset L$39 
013B    50                        PUSH        AX 
013C    8D 56 F2                  LEA         DX,-0xe[BP] 
013F    16                        PUSH        SS 
0140    52                        PUSH        DX 
0141    89 FB                     MOV         BX,DI 
0143    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0146    89 F0                     MOV         AX,SI 
0148    8C DA                     MOV         DX,DS 
014A    0E                        PUSH        CS 
014B    E8 00 00                  CALL        Image far * far DataPack::LoadImageAsset( __iobuf far *, DataPackHeader far &, char const far * ) 
014E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0151    89 44 0C                  MOV         word ptr 0xc[SI],AX 
0154    89 54 0E                  MOV         word ptr 0xe[SI],DX 
0157    B8 00 00                  MOV         AX,DataPack_DATA2 
015A    50                        PUSH        AX 
015B    B8 64 00                  MOV         AX,offset L$40 
015E    50                        PUSH        AX 
015F    8D 56 F2                  LEA         DX,-0xe[BP] 
0162    16                        PUSH        SS 
0163    52                        PUSH        DX 
0164    89 FB                     MOV         BX,DI 
0166    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0169    89 F0                     MOV         AX,SI 
016B    8C DA                     MOV         DX,DS 
016D    0E                        PUSH        CS 
016E    E8 00 00                  CALL        Image far * far DataPack::LoadImageAsset( __iobuf far *, DataPackHeader far &, char const far * ) 
0171    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0174    89 44 10                  MOV         word ptr 0x10[SI],AX 
0177    89 54 12                  MOV         word ptr 0x12[SI],DX 
017A    B8 00 00                  MOV         AX,DataPack_DATA2 
017D    50                        PUSH        AX 
017E    B8 6C 00                  MOV         AX,offset L$41 
0181    50                        PUSH        AX 
0182    8D 56 F2                  LEA         DX,-0xe[BP] 
0185    16                        PUSH        SS 
0186    52                        PUSH        DX 
0187    89 FB                     MOV         BX,DI 
0189    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
018C    89 F0                     MOV         AX,SI 
018E    8C DA                     MOV         DX,DS 
0190    0E                        PUSH        CS 
0191    E8 00 00                  CALL        Image far * far DataPack::LoadImageAsset( __iobuf far *, DataPackHeader far &, char const far * ) 
0194    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0197    89 44 14                  MOV         word ptr 0x14[SI],AX 
019A    89 54 16                  MOV         word ptr 0x16[SI],DX 
019D    B8 00 00                  MOV         AX,DataPack_DATA2 
01A0    50                        PUSH        AX 
01A1    B8 74 00                  MOV         AX,offset L$42 
01A4    50                        PUSH        AX 
01A5    8D 56 F2                  LEA         DX,-0xe[BP] 
01A8    16                        PUSH        SS 
01A9    52                        PUSH        DX 
01AA    89 FB                     MOV         BX,DI 
01AC    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
01AF    89 F0                     MOV         AX,SI 
01B1    8C DA                     MOV         DX,DS 
01B3    0E                        PUSH        CS 
01B4    E8 00 00                  CALL        Image far * far DataPack::LoadImageAsset( __iobuf far *, DataPackHeader far &, char const far * ) 
01B7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01BA    89 44 18                  MOV         word ptr 0x18[SI],AX 
01BD    89 54 1A                  MOV         word ptr 0x1a[SI],DX 
01C0    B8 00 00                  MOV         AX,DataPack_DATA2 
01C3    50                        PUSH        AX 
01C4    B8 7C 00                  MOV         AX,offset L$43 
01C7    50                        PUSH        AX 
01C8    8D 56 F2                  LEA         DX,-0xe[BP] 
01CB    16                        PUSH        SS 
01CC    52                        PUSH        DX 
01CD    89 FB                     MOV         BX,DI 
01CF    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
01D2    89 F0                     MOV         AX,SI 
01D4    8C DA                     MOV         DX,DS 
01D6    0E                        PUSH        CS 
01D7    E8 00 00                  CALL        Image far * far DataPack::LoadImageAsset( __iobuf far *, DataPackHeader far &, char const far * ) 
01DA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01DD    89 44 1C                  MOV         word ptr 0x1c[SI],AX 
01E0    89 54 1E                  MOV         word ptr 0x1e[SI],DX 
01E3    B8 00 00                  MOV         AX,DataPack_DATA2 
01E6    50                        PUSH        AX 
01E7    B8 84 00                  MOV         AX,offset L$44 
01EA    50                        PUSH        AX 
01EB    8D 56 F2                  LEA         DX,-0xe[BP] 
01EE    16                        PUSH        SS 
01EF    52                        PUSH        DX 
01F0    89 FB                     MOV         BX,DI 
01F2    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
01F5    89 F0                     MOV         AX,SI 
01F7    8C DA                     MOV         DX,DS 
01F9    0E                        PUSH        CS 
01FA    E8 00 00                  CALL        Image far * far DataPack::LoadImageAsset( __iobuf far *, DataPackHeader far &, char const far * ) 
01FD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0200    89 44 20                  MOV         word ptr 0x20[SI],AX 
0203    89 54 22                  MOV         word ptr 0x22[SI],DX 
0206    B8 00 00                  MOV         AX,DataPack_DATA2 
0209    50                        PUSH        AX 
020A    B8 8C 00                  MOV         AX,offset L$45 
020D    50                        PUSH        AX 
020E    8D 56 F2                  LEA         DX,-0xe[BP] 
0211    16                        PUSH        SS 
0212    52                        PUSH        DX 
0213    89 FB                     MOV         BX,DI 
0215    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0218    89 F0                     MOV         AX,SI 
021A    8C DA                     MOV         DX,DS 
021C    0E                        PUSH        CS 
021D    E8 00 00                  CALL        Image far * far DataPack::LoadImageAsset( __iobuf far *, DataPackHeader far &, char const far * ) 
0220    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0223    89 44 24                  MOV         word ptr 0x24[SI],AX 
0226    89 54 26                  MOV         word ptr 0x26[SI],DX 
0229    31 C0                     XOR         AX,AX 
022B    50                        PUSH        AX 
022C    50                        PUSH        AX 
022D    B8 00 00                  MOV         AX,DataPack_DATA2 
0230    50                        PUSH        AX 
0231    B8 92 00                  MOV         AX,offset L$46 
0234    50                        PUSH        AX 
0235    8D 56 F2                  LEA         DX,-0xe[BP] 
0238    16                        PUSH        SS 
0239    52                        PUSH        DX 
023A    89 FB                     MOV         BX,DI 
023C    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
023F    89 F0                     MOV         AX,SI 
0241    8C DA                     MOV         DX,DS 
0243    0E                        PUSH        CS 
0244    E8 00 00                  CALL        void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ) 
0247    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
024A    89 44 28                  MOV         word ptr 0x28[SI],AX 
024D    89 54 2A                  MOV         word ptr 0x2a[SI],DX 
0250    31 C0                     XOR         AX,AX 
0252    50                        PUSH        AX 
0253    50                        PUSH        AX 
0254    B8 00 00                  MOV         AX,DataPack_DATA2 
0257    50                        PUSH        AX 
0258    B8 99 00                  MOV         AX,offset L$47 
025B    50                        PUSH        AX 
025C    8D 56 F2                  LEA         DX,-0xe[BP] 
025F    16                        PUSH        SS 
0260    52                        PUSH        DX 
0261    89 FB                     MOV         BX,DI 
0263    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0266    89 F0                     MOV         AX,SI 
0268    8C DA                     MOV         DX,DS 
026A    0E                        PUSH        CS 
026B    E8 00 00                  CALL        void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ) 
026E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0271    89 44 2C                  MOV         word ptr 0x2c[SI],AX 
0274    89 54 2E                  MOV         word ptr 0x2e[SI],DX 
0277    31 C0                     XOR         AX,AX 
0279    50                        PUSH        AX 
027A    50                        PUSH        AX 
027B    B8 00 00                  MOV         AX,DataPack_DATA2 
027E    50                        PUSH        AX 
027F    B8 A0 00                  MOV         AX,offset L$48 
0282    50                        PUSH        AX 
0283    8D 56 F2                  LEA         DX,-0xe[BP] 
0286    16                        PUSH        SS 
0287    52                        PUSH        DX 
0288    89 FB                     MOV         BX,DI 
028A    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
028D    89 F0                     MOV         AX,SI 
028F    8C DA                     MOV         DX,DS 
0291    0E                        PUSH        CS 
0292    E8 00 00                  CALL        void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ) 
0295    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0298    89 44 30                  MOV         word ptr 0x30[SI],AX 
029B    89 54 32                  MOV         word ptr 0x32[SI],DX 
029E    31 C0                     XOR         AX,AX 
02A0    50                        PUSH        AX 
02A1    50                        PUSH        AX 
02A2    B8 00 00                  MOV         AX,DataPack_DATA2 
02A5    50                        PUSH        AX 
02A6    B8 A7 00                  MOV         AX,offset L$49 
02A9    50                        PUSH        AX 
02AA    8D 56 F2                  LEA         DX,-0xe[BP] 
02AD    16                        PUSH        SS 
02AE    52                        PUSH        DX 
02AF    89 FB                     MOV         BX,DI 
02B1    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
02B4    89 F0                     MOV         AX,SI 
02B6    8C DA                     MOV         DX,DS 
02B8    0E                        PUSH        CS 
02B9    E8 00 00                  CALL        void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ) 
02BC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02BF    89 44 34                  MOV         word ptr 0x34[SI],AX 
02C2    89 54 36                  MOV         word ptr 0x36[SI],DX 
02C5    31 C0                     XOR         AX,AX 
02C7    50                        PUSH        AX 
02C8    50                        PUSH        AX 
02C9    B8 00 00                  MOV         AX,DataPack_DATA2 
02CC    50                        PUSH        AX 
02CD    B8 AE 00                  MOV         AX,offset L$50 
02D0    50                        PUSH        AX 
02D1    8D 56 F2                  LEA         DX,-0xe[BP] 
02D4    16                        PUSH        SS 
02D5    52                        PUSH        DX 
02D6    89 FB                     MOV         BX,DI 
02D8    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
02DB    89 F0                     MOV         AX,SI 
02DD    8C DA                     MOV         DX,DS 
02DF    0E                        PUSH        CS 
02E0    E8 00 00                  CALL        void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ) 
02E3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02E6    89 44 38                  MOV         word ptr 0x38[SI],AX 
02E9    89 54 3A                  MOV         word ptr 0x3a[SI],DX 
02EC    31 C0                     XOR         AX,AX 
02EE    50                        PUSH        AX 
02EF    50                        PUSH        AX 
02F0    B8 00 00                  MOV         AX,DataPack_DATA2 
02F3    50                        PUSH        AX 
02F4    B8 B5 00                  MOV         AX,offset L$51 
02F7    50                        PUSH        AX 
02F8    8D 56 F2                  LEA         DX,-0xe[BP] 
02FB    16                        PUSH        SS 
02FC    52                        PUSH        DX 
02FD    89 FB                     MOV         BX,DI 
02FF    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0302    89 F0                     MOV         AX,SI 
0304    8C DA                     MOV         DX,DS 
0306    0E                        PUSH        CS 
0307    E8 00 00                  CALL        void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ) 
030A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
030D    89 44 3C                  MOV         word ptr 0x3c[SI],AX 
0310    89 54 3E                  MOV         word ptr 0x3e[SI],DX 
0313    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0316    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0319    9A 00 00 00 00            CALL        void far operator delete []( void far * ) 
031E    89 F8                     MOV         AX,DI 
0320    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0323    9A 00 00 00 00            CALL        fclose_ 
0328    B0 01                     MOV         AL,0x01 
032A                          L$5:
032A    89 EC                     MOV         SP,BP 
032C    5D                        POP         BP 
032D    5F                        POP         DI 
032E    5E                        POP         SI 
032F    CB                        RETF        
0330                          L$6:
0330    31 C0                     XOR         AX,AX 
0332    CB                        RETF        
0333                          L$7:
0333    B8 02 00                  MOV         AX,0x0002 
0336    CB                        RETF        

Routine Size: 783 bytes,    Routine Base: DataPack_TEXT + 0028

0337                          int far DataPack::FontSizeToIndex( int ):
0337    83 FB 02                  CMP         BX,0x0002 
033A    72 0E                     JB          L$8 
033C    76 F5                     JBE         L$7 
033E    83 FB 04                  CMP         BX,0x0004 
0341    74 F0                     JE          L$7 
0343    83 FB 03                  CMP         BX,0x0003 
0346    74 EB                     JE          L$7 
0348    EB 04                     JMP         L$9 
034A                          L$8:
034A    85 DB                     TEST        BX,BX 
034C    74 E2                     JE          L$6 
034E                          L$9:
034E    B8 01 00                  MOV         AX,0x0001 
0351    CB                        RETF        

Routine Size: 27 bytes,    Routine Base: DataPack_TEXT + 0337

0352                          Font far * far DataPack::GetFont( int, FontStyle::Type ):
0352    56                        PUSH        SI 
0353    57                        PUSH        DI 
0354    89 C7                     MOV         DI,AX 
0356    89 D6                     MOV         SI,DX 
0358    F6 C1 08                  TEST        CL,0x08 
035B    74 17                     JE          L$10 
035D    0E                        PUSH        CS 
035E    E8 D6 FF                  CALL        int far DataPack::FontSizeToIndex( int ) 
0361    D1 E0                     SHL         AX,0x01 
0363    D1 E0                     SHL         AX,0x01 
0365    8E DE                     MOV         DS,SI 
0367    89 FB                     MOV         BX,DI 
0369    01 C3                     ADD         BX,AX 
036B    8B 47 34                  MOV         AX,word ptr 0x34[BX] 
036E    8B 57 36                  MOV         DX,word ptr 0x36[BX] 
0371    5F                        POP         DI 
0372    5E                        POP         SI 
0373    CB                        RETF        
0374                          L$10:
0374    0E                        PUSH        CS 
0375    E8 BF FF                  CALL        int far DataPack::FontSizeToIndex( int ) 
0378    D1 E0                     SHL         AX,0x01 
037A    D1 E0                     SHL         AX,0x01 
037C    8E DE                     MOV         DS,SI 
037E    89 FB                     MOV         BX,DI 
0380    01 C3                     ADD         BX,AX 
0382    8B 47 28                  MOV         AX,word ptr 0x28[BX] 
0385    8B 57 2A                  MOV         DX,word ptr 0x2a[BX] 
0388    5F                        POP         DI 
0389    5E                        POP         SI 
038A    CB                        RETF        

Routine Size: 57 bytes,    Routine Base: DataPack_TEXT + 0352

038B                          MouseCursorData far * far DataPack::GetMouseCursorData( MouseCursor::Type ):
038B    56                        PUSH        SI 
038C    89 C6                     MOV         SI,AX 
038E    8E DA                     MOV         DS,DX 
0390    80 FB 02                  CMP         BL,0x02 
0393    74 1E                     JE          L$13 
0395    80 FB 01                  CMP         BL,0x01 
0398    74 0A                     JE          L$11 
039A    84 DB                     TEST        BL,BL 
039C    74 0E                     JE          L$12 
039E    31 C0                     XOR         AX,AX 
03A0    31 D2                     XOR         DX,DX 
03A2    5E                        POP         SI 
03A3    CB                        RETF        
03A4                          L$11:
03A4    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
03A7    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
03AA    5E                        POP         SI 
03AB    CB                        RETF        
03AC                          L$12:
03AC    8B 04                     MOV         AX,word ptr [SI] 
03AE    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
03B1    5E                        POP         SI 
03B2    CB                        RETF        
03B3                          L$13:
03B3    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
03B6    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
03B9    5E                        POP         SI 
03BA    CB                        RETF        

Routine Size: 48 bytes,    Routine Base: DataPack_TEXT + 038B

03BB                          Image far * far DataPack::LoadImageAsset( __iobuf far *, DataPackHeader far &, char const far * ):
03BB    56                        PUSH        SI 
03BC    57                        PUSH        DI 
03BD    55                        PUSH        BP 
03BE    89 E5                     MOV         BP,SP 
03C0    83 EC 1A                  SUB         SP,0x001a 
03C3    31 F6                     XOR         SI,SI 
03C5    56                        PUSH        SI 
03C6    56                        PUSH        SI 
03C7    FF 76 10                  PUSH        word ptr 0x10[BP] 
03CA    FF 76 0E                  PUSH        word ptr 0xe[BP] 
03CD    FF 76 0C                  PUSH        word ptr 0xc[BP] 
03D0    FF 76 0A                  PUSH        word ptr 0xa[BP] 
03D3    0E                        PUSH        CS 
03D4    E8 00 00                  CALL        void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ) 
03D7    89 C7                     MOV         DI,AX 
03D9    89 D6                     MOV         SI,DX 
03DB    85 D2                     TEST        DX,DX 
03DD    75 04                     JNE         L$14 
03DF    85 C0                     TEST        AX,AX 
03E1    74 3A                     JE          L$16 
03E3                          L$14:
03E3    B8 16 00                  MOV         AX,0x0016 
03E6    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
03EB    85 D2                     TEST        DX,DX 
03ED    75 04                     JNE         L$15 
03EF    85 C0                     TEST        AX,AX 
03F1    74 2D                     JE          L$17 
03F3                          L$15:
03F3    8E DA                     MOV         DS,DX 
03F5    89 C3                     MOV         BX,AX 
03F7    83 C3 08                  ADD         BX,0x0008 
03FA    C6 07 00                  MOV         byte ptr [BX],0x00 
03FD    83 EB 08                  SUB         BX,0x0008 
0400    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
0405    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
0408    89 47 10                  MOV         word ptr 0x10[BX],AX 
040B    89 47 04                  MOV         word ptr 0x4[BX],AX 
040E    89 47 02                  MOV         word ptr 0x2[BX],AX 
0411    89 07                     MOV         word ptr [BX],AX 
0413    C6 47 06 00               MOV         byte ptr 0x6[BX],0x00 
0417    C6 47 14 00               MOV         byte ptr 0x14[BX],0x00 
041B    EB 05                     JMP         L$18 
041D                          L$16:
041D    E9 E4 00                  JMP         L$23 
0420                          L$17:
0420    89 C3                     MOV         BX,AX 
0422                          L$18:
0422    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0425    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0428    85 D2                     TEST        DX,DX 
042A    75 1A                     JNE         L$19 
042C    85 DB                     TEST        BX,BX 
042E    75 16                     JNE         L$19 
0430    FF 76 10                  PUSH        word ptr 0x10[BP] 
0433    FF 76 0E                  PUSH        word ptr 0xe[BP] 
0436    B8 00 00                  MOV         AX,DataPack_DATA2 
0439    50                        PUSH        AX 
043A    B8 BC 00                  MOV         AX,offset L$52 
043D    50                        PUSH        AX 
043E    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0443    83 C4 08                  ADD         SP,0x0008 
0446                          L$19:
0446    B8 08 00                  MOV         AX,0x0008 
0449    50                        PUSH        AX 
044A    89 FB                     MOV         BX,DI 
044C    89 F1                     MOV         CX,SI 
044E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0451    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0454    9A 00 00 00 00            CALL        memcpy_ 
0459    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
045C    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
0460    89 76 F8                  MOV         word ptr -0x8[BP],SI 
0463    83 C7 08                  ADD         DI,0x0008 
0466    89 7E F6                  MOV         word ptr -0xa[BP],DI 
0469    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
046C    B8 00 00                  MOV         AX,seg char unsigned const far __typesig[] 
046F    50                        PUSH        AX 
0470    B8 00 00                  MOV         AX,offset char unsigned const far __typesig[] 
0473    50                        PUSH        AX 
0474    89 D8                     MOV         AX,BX 
0476    BA 07 00                  MOV         DX,0x0007 
0479    F7 E2                     MUL         DX 
047B    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0480    9A 00 00 00 00            CALL        __wcpp_4_ctor_array_storage_gm__ 
0485    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0488    89 D1                     MOV         CX,DX 
048A    85 D2                     TEST        DX,DX 
048C    75 1A                     JNE         L$20 
048E    85 C0                     TEST        AX,AX 
0490    75 16                     JNE         L$20 
0492    FF 76 10                  PUSH        word ptr 0x10[BP] 
0495    FF 76 0E                  PUSH        word ptr 0xe[BP] 
0498    B8 00 00                  MOV         AX,DataPack_DATA2 
049B    50                        PUSH        AX 
049C    B8 ED 00                  MOV         AX,offset L$53 
049F    50                        PUSH        AX 
04A0    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
04A5    83 C4 08                  ADD         SP,0x0008 
04A8                          L$20:
04A8    31 DB                     XOR         BX,BX 
04AA    8E C1                     MOV         ES,CX 
04AC    EB 2B                     JMP         L$22 
04AE                          L$21:
04AE    89 D8                     MOV         AX,BX 
04B0    F7 64 04                  MUL         word ptr 0x4[SI] 
04B3    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
04B6    C6 46 E6 01               MOV         byte ptr -0x1a[BP],0x01 
04BA    89 46 E7                  MOV         word ptr -0x19[BP],AX 
04BD    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
04C0    89 46 E9                  MOV         word ptr -0x17[BP],AX 
04C3    89 D8                     MOV         AX,BX 
04C5    BA 07 00                  MOV         DX,0x0007 
04C8    F7 EA                     IMUL        DX 
04CA    89 C7                     MOV         DI,AX 
04CC    03 7E FA                  ADD         DI,word ptr -0x6[BP] 
04CF    16                        PUSH        SS 
04D0    1F                        POP         DS 
04D1    8D 76 E6                  LEA         SI,-0x1a[BP] 
04D4    A5                        MOVSW       
04D5    A5                        MOVSW       
04D6    A5                        MOVSW       
04D7    A4                        MOVSB       
04D8    43                        INC         BX 
04D9                          L$22:
04D9    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
04DC    3B 5C 02                  CMP         BX,word ptr 0x2[SI] 
04DF    72 CD                     JB          L$21 
04E1    C6 46 EE 01               MOV         byte ptr -0x12[BP],0x01 
04E5    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
04E8    89 46 EF                  MOV         word ptr -0x11[BP],AX 
04EB    89 4E F1                  MOV         word ptr -0xf[BP],CX 
04EE    1E                        PUSH        DS 
04EF    07                        POP         ES 
04F0    89 F3                     MOV         BX,SI 
04F2    8D 7F 08                  LEA         DI,0x8[BX] 
04F5    16                        PUSH        SS 
04F6    1F                        POP         DS 
04F7    8D 76 EE                  LEA         SI,-0x12[BP] 
04FA    A5                        MOVSW       
04FB    A5                        MOVSW       
04FC    A5                        MOVSW       
04FD    A4                        MOVSB       
04FE    89 D8                     MOV         AX,BX 
0500    8C C2                     MOV         DX,ES 
0502    EB 04                     JMP         L$24 
0504                          L$23:
0504    31 C0                     XOR         AX,AX 
0506    31 D2                     XOR         DX,DX 
0508                          L$24:
0508    89 EC                     MOV         SP,BP 
050A    5D                        POP         BP 
050B    5F                        POP         DI 
050C    5E                        POP         SI 
050D    CA 08 00                  RETF        0x0008 

Routine Size: 341 bytes,    Routine Base: DataPack_TEXT + 03BB

0510                          void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * ):
0510    56                        PUSH        SI 
0511    57                        PUSH        DI 
0512    55                        PUSH        BP 
0513    89 E5                     MOV         BP,SP 
0515    83 EC 06                  SUB         SP,0x0006 
0518    53                        PUSH        BX 
0519    51                        PUSH        CX 
051A    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
051D    31 F6                     XOR         SI,SI 
051F    89 76 FE                  MOV         word ptr -0x2[BP],SI 
0522    89 76 FC                  MOV         word ptr -0x4[BP],SI 
0525    EB 03                     JMP         L$26 
0527                          L$25:
0527    FF 46 FC                  INC         word ptr -0x4[BP] 
052A                          L$26:
052A    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
052D    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0530    3B 05                     CMP         AX,word ptr [DI] 
0532    73 31                     JAE         L$27 
0534    BA 0C 00                  MOV         DX,0x000c 
0537    F7 EA                     IMUL        DX 
0539    89 46 FA                  MOV         word ptr -0x6[BP],AX 
053C    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
053F    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
0542    03 46 FA                  ADD         AX,word ptr -0x6[BP] 
0545    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
0548    8B 4E 10                  MOV         CX,word ptr 0x10[BP] 
054B    9A 00 00 00 00            CALL        stricmp_ 
0550    85 C0                     TEST        AX,AX 
0552    75 D3                     JNE         L$25 
0554    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0557    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
055A    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
055D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0560    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0563    01 C6                     ADD         SI,AX 
0565                          L$27:
0565    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0569    75 0B                     JNE         L$28 
056B    85 F6                     TEST        SI,SI 
056D    75 07                     JNE         L$28 
056F    31 C0                     XOR         AX,AX 
0571    31 D2                     XOR         DX,DX 
0573    E9 75 00                  JMP         L$31 
0576                          L$28:
0576    31 C0                     XOR         AX,AX 
0578    50                        PUSH        AX 
0579    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
057C    8B 5C 08                  MOV         BX,word ptr 0x8[SI] 
057F    8B 4C 0A                  MOV         CX,word ptr 0xa[SI] 
0582    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0585    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0588    9A 00 00 00 00            CALL        fseek_ 
058D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0590    8B 44 14                  MOV         AX,word ptr 0x14[SI] 
0593    2B 44 08                  SUB         AX,word ptr 0x8[SI] 
0596    89 C3                     MOV         BX,AX 
0598    83 7E 14 00               CMP         word ptr 0x14[BP],0x0000 
059C    75 11                     JNE         L$29 
059E    83 7E 12 00               CMP         word ptr 0x12[BP],0x0000 
05A2    75 0B                     JNE         L$29 
05A4    9A 00 00 00 00            CALL        malloc_ 
05A9    89 46 12                  MOV         word ptr 0x12[BP],AX 
05AC    89 56 14                  MOV         word ptr 0x14[BP],DX 
05AF                          L$29:
05AF    83 7E 14 00               CMP         word ptr 0x14[BP],0x0000 
05B3    75 1C                     JNE         L$30 
05B5    83 7E 12 00               CMP         word ptr 0x12[BP],0x0000 
05B9    75 16                     JNE         L$30 
05BB    FF 76 10                  PUSH        word ptr 0x10[BP] 
05BE    FF 76 0E                  PUSH        word ptr 0xe[BP] 
05C1    B8 00 00                  MOV         AX,DataPack_DATA2 
05C4    50                        PUSH        AX 
05C5    B8 1E 01                  MOV         AX,offset L$54 
05C8    50                        PUSH        AX 
05C9    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
05CE    83 C4 08                  ADD         SP,0x0008 
05D1                          L$30:
05D1    FF 76 F6                  PUSH        word ptr -0xa[BP] 
05D4    FF 76 F8                  PUSH        word ptr -0x8[BP] 
05D7    B9 01 00                  MOV         CX,0x0001 
05DA    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
05DD    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
05E0    9A 00 00 00 00            CALL        fread_ 
05E5    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
05E8    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
05EB                          L$31:
05EB    89 EC                     MOV         SP,BP 
05ED    5D                        POP         BP 
05EE    5F                        POP         DI 
05EF    5E                        POP         SI 
05F0    CA 0C 00                  RETF        0x000c 

Routine Size: 227 bytes,    Routine Base: DataPack_TEXT + 0510

No disassembly errors

List of external references

SYMBOL
-------
__wcpp_4_ctor_array_storage_gm__
			0481 
bool far DataPack::Load( char const far * )
			001D 
char const far * far DataPack::datapackFilenames[]
			0010 0015 
char unsigned const far __typesig[]
			046D 0471 
fclose_			0324 
fopen_			0048 
fread_			0082 00BB 05E1 
fseek_			0589 
Image far * far DataPack::LoadImageAsset( __iobuf far *, DataPackHeader far &, char const far * )
			014C 016F 0192 01B5 01D8 01FB 021E 
malloc_			05A5 
memcpy_			0455 
stricmp_		054C 
void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * )
			00DC 0102 0129 0245 026C 0293 02BA 02E1 0308 03D5 
void far * far operator new []( int unsigned )
			008F 047C 
void far * far operator new( int unsigned )
			03E7 
void far operator delete []( void far * )
			031A 
void far Platform::FatalError( char const far *, ... )
			0068 043F 04A1 05CA 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA WORD USE16 00000010 bytes
0000                          char const far * far DataPack::datapackFilenames[]:
0000    4F 01 00 00                                     DD	L$55
0004    57 01 00 00                                     DD	L$56
0008    5F 01 00 00                                     DD	L$57
000C    6B 01 00 00                                     DD	L$58

Segment: _BSS WORD USE16 00000040 bytes
0000                          DataPack far Assets:

BSS Size: 64 bytes

Segment: DataPack_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle() SEGMENT ANY 'DataPack_TEXT' 0000000A bytes
0000                          L$32:
0000                          far MemBlockHandle::MemBlockHandle():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C6 07 00                  MOV         byte ptr [BX],0x00 
0008    5B                        POP         BX 
0009    CB                        RETF        

Routine Size: 10 bytes,    Routine Base: W?$ct:MemBlockHandle$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: DataPack_DATA2 BYTE USE16 00000176 bytes
0000                          L$33:
0000    72 62 00                                        rb.
0003                          L$34:
0003    43 6F 75 6C 64 20 6E 6F 74 20 6C 6F 61 64 20 25 Could not load %
0013    73 00                                           s.
0015                          L$35:
0015    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
0025    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 64 61 te memory for da
0035    74 61 20 70 61 63 6B 20 68 65 61 64 65 72 20 66 ta pack header f
0045    72 6F 6D 20 25 73 00                            rom %s.
004C                          L$36:
004C    43 4D 4F 55 53 45 00                            CMOUSE.
0053                          L$37:
0053    43 4C 49 4E 4B 00                               CLINK.
0059                          L$38:
0059    43 54 45 58 54 00                               CTEXT.
005F                          L$39:
005F    49 49 4D 47 00                                  IIMG.
0064                          L$40:
0064    49 42 52 4F 4B 45 4E 00                         IBROKEN.
006C                          L$41:
006C    49 43 48 45 43 4B 31 00                         ICHECK1.
0074                          L$42:
0074    49 43 48 45 43 4B 32 00                         ICHECK2.
007C                          L$43:
007C    49 52 41 44 49 4F 31 00                         IRADIO1.
0084                          L$44:
0084    49 52 41 44 49 4F 32 00                         IRADIO2.
008C                          L$45:
008C    49 44 4F 57 4E 00                               IDOWN.
0092                          L$46:
0092    46 48 45 4C 56 31 00                            FHELV1.
0099                          L$47:
0099    46 48 45 4C 56 32 00                            FHELV2.
00A0                          L$48:
00A0    46 48 45 4C 56 33 00                            FHELV3.
00A7                          L$49:
00A7    46 43 4F 55 52 31 00                            FCOUR1.
00AE                          L$50:
00AE    46 43 4F 55 52 32 00                            FCOUR2.
00B5                          L$51:
00B5    46 43 4F 55 52 33 00                            FCOUR3.
00BC                          L$52:
00BC    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
00CC    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 64 61 te memory for da
00DC    74 61 20 70 61 63 6B 20 69 6D 61 67 65 20 25 73 ta pack image %s
00EC    00                                              .
00ED                          L$53:
00ED    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
00FD    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 64 61 te memory for da
010D    74 61 20 70 61 63 6B 20 69 6D 61 67 65 20 25 73 ta pack image %s
011D    00                                              .
011E                          L$54:
011E    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
012E    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 64 61 te memory for da
013E    74 61 20 70 61 63 6B 20 61 73 73 65 74 20 25 73 ta pack asset %s
014E    00                                              .
014F                          L$55:
014F    43 47 41 2E 44 41 54 00                         CGA.DAT.
0157                          L$56:
0157    45 47 41 2E 44 41 54 00                         EGA.DAT.
015F                          L$57:
015F    44 45 46 41 55 4C 54 2E 44 41 54 00             DEFAULT.DAT.
016B                          L$58:
016B    4C 4F 57 52 45 53 2E 44 41 54 00                LOWRES.DAT.

Segment: DataPack_DATA3 BYTE USE16 00000000 bytes

Comdat: char unsigned const far __typesig[] SEGMENT ANY 'DataPack_DATA1' 00000016 bytes
0000                          char unsigned const far __typesig[]:
0000    00 01 02 00                                     ....
0004    00 00 00 00                                     DD	L$32
0008    00 00 00 00                                     DD	far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & )
000C    00 00 00 00                                     DD	far MemBlockHandle::~MemBlockHandle()
0010    07 00                                           ..
0012    04 00 00 00                                     DD	char unsigned far __typeid[]+0x4

Comdat: char unsigned far __typeid[] SEGMENT ANY 'DataPack_DATA3' 00000016 bytes
0000                          char unsigned far __typeid[]:
0000    00 00 00 00 24 4D 65 6D 42 6C 6F 63 6B 48 61 6E ....$MemBlockHan
0010    64 6C 65 24 24 00                               dle$$.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far DataPack::Load( char const far * )
			DataPack_TEXT		00000028
bool far DataPack::LoadPreset( DataPack::Preset )
			DataPack_TEXT		00000000
char const far * far DataPack::datapackFilenames[]
			_DATA			00000000
DataPack far Assets	_BSS			00000000
Font far * far DataPack::GetFont( int, FontStyle::Type )
			DataPack_TEXT		00000352
Image far * far DataPack::LoadImageAsset( __iobuf far *, DataPackHeader far &, char const far * )
			DataPack_TEXT		000003BB
int far DataPack::FontSizeToIndex( int )
			DataPack_TEXT		00000337
MouseCursorData far * far DataPack::GetMouseCursorData( MouseCursor::Type )
			DataPack_TEXT		0000038B
void far * far DataPack::LoadAsset( __iobuf far *, DataPackHeader far &, char const far *, void far * )
			DataPack_TEXT		00000510
