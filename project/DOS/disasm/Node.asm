Module: F:\DOS\MICROWEB\dev\src\Node.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS,XIB,XI,XIE

File contains no line numbers.
Segment: Node_TEXT BYTE USE16 00000AEA bytes
0000                          void far .fn_init():
0000    53                        PUSH        BX 
0001    52                        PUSH        DX 
0002    55                        PUSH        BP 
0003    31 ED                     XOR         BP,BP 
0005    B8 04 00                  MOV         AX,0x0004 
0008    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
000D    85 D2                     TEST        DX,DX 
000F    75 04                     JNE         L$1 
0011    85 C0                     TEST        AX,AX 
0013    74 05                     JE          L$2 
0015                          L$1:
0015    9A 00 00 00 00            CALL        far SectionElement::SectionElement() 
001A                          L$2:
001A    89 C3                     MOV         BX,AX 
001C    89 D0                     MOV         AX,DX 
001E    89 9E 00 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[][BP],BX 
0022    36 A3 02 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x2,AX 
0026    B8 04 00                  MOV         AX,0x0004 
0029    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
002E    85 D2                     TEST        DX,DX 
0030    75 04                     JNE         L$3 
0032    85 C0                     TEST        AX,AX 
0034    74 05                     JE          L$4 
0036                          L$3:
0036    9A 00 00 00 00            CALL        far TextElement::TextElement() 
003B                          L$4:
003B    36 A3 04 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x4,AX 
003F    89 96 06 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x6[BP],DX 
0043    B8 04 00                  MOV         AX,0x0004 
0046    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
004B    85 D2                     TEST        DX,DX 
004D    75 04                     JNE         L$5 
004F    85 C0                     TEST        AX,AX 
0051    74 05                     JE          L$6 
0053                          L$5:
0053    9A 00 00 00 00            CALL        far SubTextElement::SubTextElement() 
0058                          L$6:
0058    36 A3 08 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x8,AX 
005C    89 96 0A 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0xa[BP],DX 
0060    B8 06 00                  MOV         AX,0x0006 
0063    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0068    85 D2                     TEST        DX,DX 
006A    75 04                     JNE         L$7 
006C    85 C0                     TEST        AX,AX 
006E    74 05                     JE          L$8 
0070                          L$7:
0070    9A 00 00 00 00            CALL        far ImageNode::ImageNode() 
0075                          L$8:
0075    36 A3 0C 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0xc,AX 
0079    89 96 0E 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0xe[BP],DX 
007D    B8 04 00                  MOV         AX,0x0004 
0080    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0085    85 D2                     TEST        DX,DX 
0087    75 04                     JNE         L$9 
0089    85 C0                     TEST        AX,AX 
008B    74 05                     JE          L$10 
008D                          L$9:
008D    9A 00 00 00 00            CALL        far BreakNode::BreakNode() 
0092                          L$10:
0092    36 A3 10 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x10,AX 
0096    89 96 12 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x12[BP],DX 
009A    B8 04 00                  MOV         AX,0x0004 
009D    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
00A2    85 D2                     TEST        DX,DX 
00A4    75 04                     JNE         L$11 
00A6    85 C0                     TEST        AX,AX 
00A8    74 05                     JE          L$12 
00AA                          L$11:
00AA    9A 00 00 00 00            CALL        far StyleNode::StyleNode() 
00AF                          L$12:
00AF    36 A3 14 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x14,AX 
00B3    89 96 16 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x16[BP],DX 
00B7    B8 04 00                  MOV         AX,0x0004 
00BA    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
00BF    85 D2                     TEST        DX,DX 
00C1    75 04                     JNE         L$13 
00C3    85 C0                     TEST        AX,AX 
00C5    74 05                     JE          L$14 
00C7                          L$13:
00C7    9A 00 00 00 00            CALL        far LinkNode::LinkNode() 
00CC                          L$14:
00CC    36 A3 18 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x18,AX 
00D0    89 96 1A 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x1a[BP],DX 
00D4    B8 04 00                  MOV         AX,0x0004 
00D7    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
00DC    85 D2                     TEST        DX,DX 
00DE    75 04                     JNE         L$15 
00E0    85 C0                     TEST        AX,AX 
00E2    74 05                     JE          L$16 
00E4                          L$15:
00E4    9A 00 00 00 00            CALL        far BlockNode::BlockNode() 
00E9                          L$16:
00E9    36 A3 1C 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x1c,AX 
00ED    89 96 1E 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x1e[BP],DX 
00F1    B8 06 00                  MOV         AX,0x0006 
00F4    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
00F9    89 C3                     MOV         BX,AX 
00FB    89 D0                     MOV         AX,DX 
00FD    85 D2                     TEST        DX,DX 
00FF    75 04                     JNE         L$17 
0101    85 DB                     TEST        BX,BX 
0103    74 0F                     JE          L$18 
0105                          L$17:
0105    8E DA                     MOV         DS,DX 
0107    C6 47 04 00               MOV         byte ptr 0x4[BX],0x00 
010B    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
010F    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
0114                          L$18:
0114    89 9E 20 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x20[BP],BX 
0118    36 A3 22 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x22,AX 
011C    B8 0E 00                  MOV         AX,0x000e 
011F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0124    89 C3                     MOV         BX,AX 
0126    89 D0                     MOV         AX,DX 
0128    85 D2                     TEST        DX,DX 
012A    75 04                     JNE         L$19 
012C    85 DB                     TEST        BX,BX 
012E    74 24                     JE          L$20 
0130                          L$19:
0130    8E DA                     MOV         DS,DX 
0132    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0137    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
013C    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
0141    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
0146    C7 47 0C 00 00            MOV         word ptr 0xc[BX],0x0000 
014B    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
014F    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
0154                          L$20:
0154    89 9E 24 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x24[BP],BX 
0158    36 A3 26 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x26,AX 
015C    B8 04 00                  MOV         AX,0x0004 
015F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0164    85 D2                     TEST        DX,DX 
0166    75 04                     JNE         L$21 
0168    85 C0                     TEST        AX,AX 
016A    74 05                     JE          L$22 
016C                          L$21:
016C    9A 00 00 00 00            CALL        far FormNode::FormNode() 
0171                          L$22:
0171    36 A3 28 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x28,AX 
0175    89 96 2A 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x2a[BP],DX 
0179    B8 04 00                  MOV         AX,0x0004 
017C    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0181    85 D2                     TEST        DX,DX 
0183    75 04                     JNE         L$23 
0185    85 C0                     TEST        AX,AX 
0187    74 05                     JE          L$24 
0189                          L$23:
0189    9A 00 00 00 00            CALL        far StatusBarNode::StatusBarNode() 
018E                          L$24:
018E    36 A3 2C 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x2c,AX 
0192    89 96 2E 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x2e[BP],DX 
0196    B8 08 00                  MOV         AX,0x0008 
0199    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
019E    85 D2                     TEST        DX,DX 
01A0    75 04                     JNE         L$25 
01A2    85 C0                     TEST        AX,AX 
01A4    74 05                     JE          L$26 
01A6                          L$25:
01A6    9A 00 00 00 00            CALL        far ScrollBarNode::ScrollBarNode() 
01AB                          L$26:
01AB    36 A3 30 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x30,AX 
01AF    89 96 32 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x32[BP],DX 
01B3    B8 04 00                  MOV         AX,0x0004 
01B6    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
01BB    85 D2                     TEST        DX,DX 
01BD    75 04                     JNE         L$27 
01BF    85 C0                     TEST        AX,AX 
01C1    74 05                     JE          L$28 
01C3                          L$27:
01C3    9A 00 00 00 00            CALL        far TableNode::TableNode() 
01C8                          L$28:
01C8    89 C3                     MOV         BX,AX 
01CA    89 D0                     MOV         AX,DX 
01CC    89 9E 34 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x34[BP],BX 
01D0    36 A3 36 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x36,AX 
01D4    B8 04 00                  MOV         AX,0x0004 
01D7    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
01DC    85 D2                     TEST        DX,DX 
01DE    75 04                     JNE         L$29 
01E0    85 C0                     TEST        AX,AX 
01E2    74 05                     JE          L$30 
01E4                          L$29:
01E4    9A 00 00 00 00            CALL        far TableRowNode::TableRowNode() 
01E9                          L$30:
01E9    36 A3 38 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x38,AX 
01ED    89 96 3A 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x3a[BP],DX 
01F1    B8 04 00                  MOV         AX,0x0004 
01F4    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
01F9    85 D2                     TEST        DX,DX 
01FB    75 04                     JNE         L$31 
01FD    85 C0                     TEST        AX,AX 
01FF    74 05                     JE          L$32 
0201                          L$31:
0201    9A 00 00 00 00            CALL        far TableCellNode::TableCellNode() 
0206                          L$32:
0206    36 A3 3C 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x3c,AX 
020A    89 96 3E 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x3e[BP],DX 
020E    B8 12 00                  MOV         AX,0x0012 
0211    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0216    85 D2                     TEST        DX,DX 
0218    75 04                     JNE         L$33 
021A    85 C0                     TEST        AX,AX 
021C    74 05                     JE          L$34 
021E                          L$33:
021E    9A 00 00 00 00            CALL        far SelectNode::SelectNode() 
0223                          L$34:
0223    36 A3 40 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x40,AX 
0227    89 96 42 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x42[BP],DX 
022B    B8 04 00                  MOV         AX,0x0004 
022E    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0233    85 D2                     TEST        DX,DX 
0235    75 04                     JNE         L$35 
0237    85 C0                     TEST        AX,AX 
0239    74 05                     JE          L$36 
023B                          L$35:
023B    9A 00 00 00 00            CALL        far OptionNode::OptionNode() 
0240                          L$36:
0240    36 A3 44 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x44,AX 
0244    89 96 46 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x46[BP],DX 
0248    B8 04 00                  MOV         AX,0x0004 
024B    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0250    85 D2                     TEST        DX,DX 
0252    75 04                     JNE         L$37 
0254    85 C0                     TEST        AX,AX 
0256    74 05                     JE          L$38 
0258                          L$37:
0258    9A 00 00 00 00            CALL        far ListNode::ListNode() 
025D                          L$38:
025D    36 A3 48 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x48,AX 
0261    89 96 4A 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x4a[BP],DX 
0265    B8 04 00                  MOV         AX,0x0004 
0268    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
026D    85 D2                     TEST        DX,DX 
026F    75 04                     JNE         L$39 
0271    85 C0                     TEST        AX,AX 
0273    74 05                     JE          L$40 
0275                          L$39:
0275    9A 00 00 00 00            CALL        far ListItemNode::ListItemNode() 
027A                          L$40:
027A    89 C3                     MOV         BX,AX 
027C    89 D0                     MOV         AX,DX 
027E    89 9E 4C 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x4c[BP],BX 
0282    36 A3 4E 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x4e,AX 
0286    B8 04 00                  MOV         AX,0x0004 
0289    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
028E    85 D2                     TEST        DX,DX 
0290    75 04                     JNE         L$41 
0292    85 C0                     TEST        AX,AX 
0294    74 05                     JE          L$42 
0296                          L$41:
0296    9A 00 00 00 00            CALL        far CheckBoxNode::CheckBoxNode() 
029B                          L$42:
029B    36 A3 50 00               MOV         word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x50,AX 
029F    89 96 52 00               MOV         word ptr NodeHandler far * far Node::nodeHandlers[]+0x52[BP],DX 
02A3    5D                        POP         BP 
02A4    5A                        POP         DX 
02A5    5B                        POP         BX 
02A6    CB                        RETF        

Routine Size: 679 bytes,    Routine Base: Node_TEXT + 0000

02A7                          far Node::Node( Node::Type ):
02A7    56                        PUSH        SI 
02A8    57                        PUSH        DI 
02A9    89 C6                     MOV         SI,AX 
02AB    8E DA                     MOV         DS,DX 
02AD    C7 04 00 00               MOV         word ptr [SI],0x0000 
02B1    88 D8                     MOV         AL,BL 
02B3    24 7F                     AND         AL,0x7f 
02B5    80 64 02 80               AND         byte ptr 0x2[SI],0x80 
02B9    08 44 02                  OR          byte ptr 0x2[SI],AL 
02BC    80 64 02 7F               AND         byte ptr 0x2[SI],0x7f 
02C0    8D 5C 0B                  LEA         BX,0xb[SI] 
02C3    C7 07 00 00               MOV         word ptr [BX],0x0000 
02C7    C6 47 02 00               MOV         byte ptr 0x2[BX],0x00 
02CB    83 C3 03                  ADD         BX,0x0003 
02CE    C7 07 00 00               MOV         word ptr [BX],0x0000 
02D2    C6 47 02 00               MOV         byte ptr 0x2[BX],0x00 
02D6    8D 7F 03                  LEA         DI,0x3[BX] 
02D9    C7 05 00 00               MOV         word ptr [DI],0x0000 
02DD    C6 45 02 00               MOV         byte ptr 0x2[DI],0x00 
02E1    8D 75 EF                  LEA         SI,-0x11[DI] 
02E4    8D 5D F2                  LEA         BX,-0xe[DI] 
02E7    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
02EC    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
02EF    89 07                     MOV         word ptr [BX],AX 
02F1    8D 5D F6                  LEA         BX,-0xa[DI] 
02F4    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
02F9    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
02FC    89 07                     MOV         word ptr [BX],AX 
02FE    89 F0                     MOV         AX,SI 
0300    5F                        POP         DI 
0301    5E                        POP         SI 
0302    CB                        RETF        

Routine Size: 92 bytes,    Routine Base: Node_TEXT + 02A7

0303                          void far Node::AddChild( Node far * ):
0303    56                        PUSH        SI 
0304    57                        PUSH        DI 
0305    55                        PUSH        BP 
0306    89 E5                     MOV         BP,SP 
0308    83 EC 12                  SUB         SP,0x0012 
030B    89 C6                     MOV         SI,AX 
030D    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0310    89 DF                     MOV         DI,BX 
0312    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0315    85 C9                     TEST        CX,CX 
0317    75 04                     JNE         L$43 
0319    85 DB                     TEST        BX,BX 
031B    74 54                     JE          L$45 
031D                          L$43:
031D    89 56 F2                  MOV         word ptr -0xe[BP],DX 
0320    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
0323    8D 47 0B                  LEA         AX,0xb[BX] 
0326    8C D1                     MOV         CX,SS 
0328    8D 5E F2                  LEA         BX,-0xe[BP] 
032B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
032E    9A 00 00 00 00            CALL        NodePtr far & far NodePtr::operator =( NodePtr const far & ) 
0333    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0336    8B 04                     MOV         AX,word ptr [SI] 
0338    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
033B    89 05                     MOV         word ptr [DI],AX 
033D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0340    8D 5C 11                  LEA         BX,0x11[SI] 
0343    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0346    30 E4                     XOR         AH,AH 
0348    8B 17                     MOV         DX,word ptr [BX] 
034A    85 D2                     TEST        DX,DX 
034C    75 1B                     JNE         L$44 
034E    85 C0                     TEST        AX,AX 
0350    75 17                     JNE         L$44 
0352    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0355    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0358    89 F8                     MOV         AX,DI 
035A    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
035D    8D 44 11                  LEA         AX,0x11[SI] 
0360    8C D1                     MOV         CX,SS 
0362    8D 5E F6                  LEA         BX,-0xa[BP] 
0365    8C DA                     MOV         DX,DS 
0367    EB 46                     JMP         L$48 
0369                          L$44:
0369    8D 5C 11                  LEA         BX,0x11[SI] 
036C    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
036F    EB 0C                     JMP         L$47 
0371                          L$45:
0371    EB 41                     JMP         L$49 
0373                          L$46:
0373    89 C3                     MOV         BX,AX 
0375    83 C3 0E                  ADD         BX,0x000e 
0378    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
037B    30 E4                     XOR         AH,AH 
037D                          L$47:
037D    8B 17                     MOV         DX,word ptr [BX] 
037F    8E DA                     MOV         DS,DX 
0381    89 C3                     MOV         BX,AX 
0383    83 C3 0E                  ADD         BX,0x000e 
0386    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
0389    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
038C    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0390    8B 1F                     MOV         BX,word ptr [BX] 
0392    85 DB                     TEST        BX,BX 
0394    75 DD                     JNE         L$46 
0396    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
039A    75 D7                     JNE         L$46 
039C    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
039F    89 5E EE                  MOV         word ptr -0x12[BP],BX 
03A2    89 FB                     MOV         BX,DI 
03A4    88 5E F0                  MOV         byte ptr -0x10[BP],BL 
03A7    05 0E 00                  ADD         AX,0x000e 
03AA    8C D1                     MOV         CX,SS 
03AC    8D 5E EE                  LEA         BX,-0x12[BP] 
03AF                          L$48:
03AF    9A 00 00 00 00            CALL        NodePtr far & far NodePtr::operator =( NodePtr const far & ) 
03B4                          L$49:
03B4    89 EC                     MOV         SP,BP 
03B6    5D                        POP         BP 
03B7    5F                        POP         DI 
03B8    5E                        POP         SI 
03B9    CB                        RETF        

Routine Size: 183 bytes,    Routine Base: Node_TEXT + 0303

03BA                          void far Node::InsertSibling( Node far * ):
03BA    56                        PUSH        SI 
03BB    57                        PUSH        DI 
03BC    55                        PUSH        BP 
03BD    89 E5                     MOV         BP,SP 
03BF    50                        PUSH        AX 
03C0    50                        PUSH        AX 
03C1    50                        PUSH        AX 
03C2    8E DA                     MOV         DS,DX 
03C4    89 C6                     MOV         SI,AX 
03C6    8B 04                     MOV         AX,word ptr [SI] 
03C8    8E D9                     MOV         DS,CX 
03CA    89 07                     MOV         word ptr [BX],AX 
03CC    8E C1                     MOV         ES,CX 
03CE    8D 7F 0B                  LEA         DI,0xb[BX] 
03D1    8E DA                     MOV         DS,DX 
03D3    8D 74 0B                  LEA         SI,0xb[SI] 
03D6    A5                        MOVSW       
03D7    A4                        MOVSB       
03D8    8D 7F 0E                  LEA         DI,0xe[BX] 
03DB    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
03DE    8D 74 0E                  LEA         SI,0xe[SI] 
03E1    A5                        MOVSW       
03E2    A4                        MOVSB       
03E3    89 4E FC                  MOV         word ptr -0x4[BP],CX 
03E6    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
03E9    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
03EC    05 0E 00                  ADD         AX,0x000e 
03EF    8C D1                     MOV         CX,SS 
03F1    8D 5E FC                  LEA         BX,-0x4[BP] 
03F4    EB B9                     JMP         L$48 

Routine Size: 60 bytes,    Routine Base: Node_TEXT + 03BA

03F6                          void far Node::CalculateEncapsulatingRect( Rect far & ):
03F6    56                        PUSH        SI 
03F7    57                        PUSH        DI 
03F8    55                        PUSH        BP 
03F9    89 E5                     MOV         BP,SP 
03FB    50                        PUSH        AX 
03FC    50                        PUSH        AX 
03FD    52                        PUSH        DX 
03FE    8E D9                     MOV         DS,CX 
0400    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0405    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0408    89 47 04                  MOV         word ptr 0x4[BX],AX 
040B    89 47 02                  MOV         word ptr 0x2[BX],AX 
040E    89 07                     MOV         word ptr [BX],AX 
0410    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
0413    89 D0                     MOV         AX,DX 
0415    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0418    B2 01                     MOV         DL,0x01 
041A    8E C0                     MOV         ES,AX 
041C    8D 7C 11                  LEA         DI,0x11[SI] 
041F    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
0423    30 F4                     XOR         AH,DH 
0425    26 8B 0D                  MOV         CX,word ptr ES:[DI] 
0428    85 C9                     TEST        CX,CX 
042A    75 22                     JNE         L$50 
042C    85 C0                     TEST        AX,AX 
042E    75 1E                     JNE         L$50 
0430    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
0434    89 07                     MOV         word ptr [BX],AX 
0436    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
043A    89 47 02                  MOV         word ptr 0x2[BX],AX 
043D    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
0441    89 47 04                  MOV         word ptr 0x4[BX],AX 
0444    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
0448    89 47 06                  MOV         word ptr 0x6[BX],AX 
044B    E9 66 FF                  JMP         L$49 
044E                          L$50:
044E    E9 80 00                  JMP         L$58 
0451                          L$51:
0451    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0454    8D 7C 0E                  LEA         DI,0xe[SI] 
0457    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
045B    30 E4                     XOR         AH,AH 
045D    26 8B 0D                  MOV         CX,word ptr ES:[DI] 
0460    85 C9                     TEST        CX,CX 
0462    75 04                     JNE         L$52 
0464    85 C0                     TEST        AX,AX 
0466    74 13                     JE          L$53 
0468                          L$52:
0468    83 C6 0E                  ADD         SI,0x000e 
046B    26 8A 44 02               MOV         AL,byte ptr ES:0x2[SI] 
046F    26 8B 0C                  MOV         CX,word ptr ES:[SI] 
0472    89 C6                     MOV         SI,AX 
0474    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0477    B2 01                     MOV         DL,0x01 
0479    EB 1E                     JMP         L$56 
047B                          L$53:
047B    83 C6 0B                  ADD         SI,0x000b 
047E    26 8A 44 02               MOV         AL,byte ptr ES:0x2[SI] 
0482    26 8B 0C                  MOV         CX,word ptr ES:[SI] 
0485    89 C6                     MOV         SI,AX 
0487    89 4E FE                  MOV         word ptr -0x2[BP],CX 
048A    3B 4E FA                  CMP         CX,word ptr -0x6[BP] 
048D    75 08                     JNE         L$55 
048F    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0492    75 03                     JNE         L$55 
0494                          L$54:
0494    E9 1D FF                  JMP         L$49 
0497                          L$55:
0497    30 D2                     XOR         DL,DL 
0499                          L$56:
0499    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
049C    26 83 7C 07 00            CMP         word ptr ES:0x7[SI],0x0000 
04A1    74 2E                     JE          L$58 
04A3    26 83 7C 09 00            CMP         word ptr ES:0x9[SI],0x0000 
04A8    74 27                     JE          L$58 
04AA    83 7F 04 00               CMP         word ptr 0x4[BX],0x0000 
04AE    75 5A                     JNE         L$63 
04B0    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
04B4    75 54                     JNE         L$63 
04B6    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
04BA    89 07                     MOV         word ptr [BX],AX 
04BC    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
04C0    89 47 02                  MOV         word ptr 0x2[BX],AX 
04C3    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
04C7    89 47 04                  MOV         word ptr 0x4[BX],AX 
04CA    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
04CE                          L$57:
04CE    89 47 06                  MOV         word ptr 0x6[BX],AX 
04D1                          L$58:
04D1    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
04D4    85 C0                     TEST        AX,AX 
04D6    75 04                     JNE         L$59 
04D8    85 F6                     TEST        SI,SI 
04DA    74 B8                     JE          L$54 
04DC                          L$59:
04DC    84 D2                     TEST        DL,DL 
04DE    75 03                     JNE         L$61 
04E0                          L$60:
04E0    E9 6E FF                  JMP         L$51 
04E3                          L$61:
04E3    8E C0                     MOV         ES,AX 
04E5    8D 7C 11                  LEA         DI,0x11[SI] 
04E8    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
04EC    30 E4                     XOR         AH,AH 
04EE    26 8B 0D                  MOV         CX,word ptr ES:[DI] 
04F1    85 C9                     TEST        CX,CX 
04F3    75 04                     JNE         L$62 
04F5    85 C0                     TEST        AX,AX 
04F7    74 E7                     JE          L$60 
04F9                          L$62:
04F9    83 C6 11                  ADD         SI,0x0011 
04FC    26 8A 44 02               MOV         AL,byte ptr ES:0x2[SI] 
0500    26 8B 0C                  MOV         CX,word ptr ES:[SI] 
0503    89 C6                     MOV         SI,AX 
0505    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0508    EB 8F                     JMP         L$56 
050A                          L$63:
050A    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
050D    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
0511    3B 07                     CMP         AX,word ptr [BX] 
0513    7D 02                     JGE         L$64 
0515    89 07                     MOV         word ptr [BX],AX 
0517                          L$64:
0517    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
051A    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
051E    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0521    7D 03                     JGE         L$65 
0523    89 47 02                  MOV         word ptr 0x2[BX],AX 
0526                          L$65:
0526    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0529    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
052D    26 03 44 07               ADD         AX,word ptr ES:0x7[SI] 
0531    8B 0F                     MOV         CX,word ptr [BX] 
0533    03 4F 04                  ADD         CX,word ptr 0x4[BX] 
0536    39 C8                     CMP         AX,CX 
0538    7E 07                     JLE         L$66 
053A    8B 0F                     MOV         CX,word ptr [BX] 
053C    29 C8                     SUB         AX,CX 
053E    89 47 04                  MOV         word ptr 0x4[BX],AX 
0541                          L$66:
0541    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0544    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
0548    26 03 44 09               ADD         AX,word ptr ES:0x9[SI] 
054C    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
054F    03 4F 06                  ADD         CX,word ptr 0x6[BX] 
0552    39 C8                     CMP         AX,CX 
0554    7F 03                     JG          L$67 
0556    E9 78 FF                  JMP         L$58 
0559                          L$67:
0559    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
055C    29 C8                     SUB         AX,CX 
055E    E9 6D FF                  JMP         L$57 

Routine Size: 363 bytes,    Routine Base: Node_TEXT + 03F6

0561                          bool far Node::IsPointInsideNode( int, int ):
0561    56                        PUSH        SI 
0562    89 C6                     MOV         SI,AX 
0564    8E DA                     MOV         DS,DX 
0566    3B 5C 03                  CMP         BX,word ptr 0x3[SI] 
0569    7C 1D                     JL          L$68 
056B    3B 4C 05                  CMP         CX,word ptr 0x5[SI] 
056E    7C 18                     JL          L$68 
0570    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
0573    03 44 07                  ADD         AX,word ptr 0x7[SI] 
0576    39 C3                     CMP         BX,AX 
0578    7D 0E                     JGE         L$68 
057A    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
057D    03 44 09                  ADD         AX,word ptr 0x9[SI] 
0580    39 C1                     CMP         CX,AX 
0582    7D 04                     JGE         L$68 
0584    B0 01                     MOV         AL,0x01 
0586    5E                        POP         SI 
0587    CB                        RETF        
0588                          L$68:
0588    30 C0                     XOR         AL,AL 
058A    5E                        POP         SI 
058B    CB                        RETF        

Routine Size: 43 bytes,    Routine Base: Node_TEXT + 0561

058C                          bool far Node::IsPointInsideChildren( int, int ):
058C    56                        PUSH        SI 
058D    57                        PUSH        DI 
058E    55                        PUSH        BP 
058F    89 E5                     MOV         BP,SP 
0591    50                        PUSH        AX 
0592    50                        PUSH        AX 
0593    89 C6                     MOV         SI,AX 
0595    89 D7                     MOV         DI,DX 
0597    89 5E FC                  MOV         word ptr -0x4[BP],BX 
059A    89 4E FE                  MOV         word ptr -0x2[BP],CX 
059D    8E DA                     MOV         DS,DX 
059F    8D 5C 07                  LEA         BX,0x7[SI] 
05A2    83 3F 00                  CMP         word ptr [BX],0x0000 
05A5    75 06                     JNE         L$69 
05A7    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
05AB    74 15                     JE          L$71 
05AD                          L$69:
05AD    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
05B0    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
05B3    89 F0                     MOV         AX,SI 
05B5    89 FA                     MOV         DX,DI 
05B7    0E                        PUSH        CS 
05B8    E8 00 00                  CALL        bool far Node::IsPointInsideNode( int, int ) 
05BB    84 C0                     TEST        AL,AL 
05BD    75 03                     JNE         L$71 
05BF                          L$70:
05BF    E9 F2 FD                  JMP         L$49 
05C2                          L$71:
05C2    8E DF                     MOV         DS,DI 
05C4    8D 5C 11                  LEA         BX,0x11[SI] 
05C7    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
05CA    30 E4                     XOR         AH,AH 
05CC    8B 1F                     MOV         BX,word ptr [BX] 
05CE    85 DB                     TEST        BX,BX 
05D0    75 26                     JNE         L$74 
05D2    85 C0                     TEST        AX,AX 
05D4    75 22                     JNE         L$74 
05D6    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
05D9    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
05DC    89 F0                     MOV         AX,SI 
05DE    89 FA                     MOV         DX,DI 
05E0    0E                        PUSH        CS 
05E1    E8 00 00                  CALL        bool far Node::IsPointInsideNode( int, int ) 
05E4    84 C0                     TEST        AL,AL 
05E6    74 D7                     JE          L$70 
05E8                          L$72:
05E8    B0 01                     MOV         AL,0x01 
05EA    EB D3                     JMP         L$70 
05EC                          L$73:
05EC    8E DE                     MOV         DS,SI 
05EE    8D 5D 0E                  LEA         BX,0xe[DI] 
05F1    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
05F4    30 E4                     XOR         AH,AH 
05F6    8B 1F                     MOV         BX,word ptr [BX] 
05F8                          L$74:
05F8    89 C7                     MOV         DI,AX 
05FA    89 DE                     MOV         SI,BX 
05FC    85 F6                     TEST        SI,SI 
05FE    75 04                     JNE         L$75 
0600    85 FF                     TEST        DI,DI 
0602    74 14                     JE          L$76 
0604                          L$75:
0604    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0607    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
060A    89 F8                     MOV         AX,DI 
060C    89 F2                     MOV         DX,SI 
060E    0E                        PUSH        CS 
060F    E8 00 00                  CALL        bool far Node::IsPointInsideChildren( int, int ) 
0612    84 C0                     TEST        AL,AL 
0614    74 D6                     JE          L$73 
0616    EB D0                     JMP         L$72 
0618                          L$76:
0618    30 C0                     XOR         AL,AL 
061A    EB A3                     JMP         L$70 

Routine Size: 144 bytes,    Routine Base: Node_TEXT + 058C

061C                          Node far * far NodeHandler::Pick( Node far *, int, int ):
061C    56                        PUSH        SI 
061D    57                        PUSH        DI 
061E    55                        PUSH        BP 
061F    89 E5                     MOV         BP,SP 
0621    83 EC 08                  SUB         SP,0x0008 
0624    89 C7                     MOV         DI,AX 
0626    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0629    89 DE                     MOV         SI,BX 
062B    89 4E FA                  MOV         word ptr -0x6[BP],CX 
062E    85 C9                     TEST        CX,CX 
0630    75 04                     JNE         L$77 
0632    85 DB                     TEST        BX,BX 
0634    74 23                     JE          L$79 
0636                          L$77:
0636    8E D9                     MOV         DS,CX 
0638    83 C3 07                  ADD         BX,0x0007 
063B    83 3F 00                  CMP         word ptr [BX],0x0000 
063E    75 06                     JNE         L$78 
0640    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
0644    74 18                     JE          L$80 
0646                          L$78:
0646    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0649    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
064C    89 F0                     MOV         AX,SI 
064E    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0651    0E                        PUSH        CS 
0652    E8 00 00                  CALL        bool far Node::IsPointInsideNode( int, int ) 
0655    84 C0                     TEST        AL,AL 
0657    75 05                     JNE         L$80 
0659                          L$79:
0659    31 C0                     XOR         AX,AX 
065B    E9 B0 00                  JMP         L$87 
065E                          L$80:
065E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0661    8B 1D                     MOV         BX,word ptr [DI] 
0663    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0666    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
0669    89 F3                     MOV         BX,SI 
066B    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
066E    89 F8                     MOV         AX,DI 
0670    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0673    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0676    FF 5D 18                  CALL        dword ptr 0x18[DI] 
0679    84 C0                     TEST        AL,AL 
067B    74 2B                     JE          L$82 
067D    B1 07                     MOV         CL,0x07 
067F    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0682    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0685    D2 E8                     SHR         AL,CL 
0687    84 C0                     TEST        AL,AL 
0689    74 1D                     JE          L$82 
068B    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
068E    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0691    89 F0                     MOV         AX,SI 
0693    8C DA                     MOV         DX,DS 
0695    0E                        PUSH        CS 
0696    E8 00 00                  CALL        bool far Node::IsPointInsideChildren( int, int ) 
0699    84 C0                     TEST        AL,AL 
069B    74 07                     JE          L$81 
069D    89 F0                     MOV         AX,SI 
069F    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
06A2    EB 6C                     JMP         L$88 
06A4                          L$81:
06A4    30 E4                     XOR         AH,AH 
06A6    EB 66                     JMP         L$87 
06A8                          L$82:
06A8    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
06AB    8D 5C 11                  LEA         BX,0x11[SI] 
06AE    EB 06                     JMP         L$84 
06B0                          L$83:
06B0    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
06B3    8D 5D 0E                  LEA         BX,0xe[DI] 
06B6                          L$84:
06B6    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
06B9    30 E4                     XOR         AH,AH 
06BB    8B 17                     MOV         DX,word ptr [BX] 
06BD    89 C7                     MOV         DI,AX 
06BF    89 56 F8                  MOV         word ptr -0x8[BP],DX 
06C2    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
06C5    85 C0                     TEST        AX,AX 
06C7    75 04                     JNE         L$85 
06C9    85 FF                     TEST        DI,DI 
06CB    74 3F                     JE          L$86 
06CD                          L$85:
06CD    8E D8                     MOV         DS,AX 
06CF    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
06D2    24 7F                     AND         AL,0x7f 
06D4    34 C0                     XOR         AL,0xc0 
06D6    04 40                     ADD         AL,0x40 
06D8    98                        CBW         
06D9    89 C3                     MOV         BX,AX 
06DB    D1 E3                     SHL         BX,0x01 
06DD    D1 E3                     SHL         BX,0x01 
06DF    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
06E4    8B 1C                     MOV         BX,word ptr [SI] 
06E6    89 5E FC                  MOV         word ptr -0x4[BP],BX 
06E9    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
06EC    FF 76 0C                  PUSH        word ptr 0xc[BP] 
06EF    FF 76 0A                  PUSH        word ptr 0xa[BP] 
06F2    89 FB                     MOV         BX,DI 
06F4    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
06F7    89 F0                     MOV         AX,SI 
06F9    8C DA                     MOV         DX,DS 
06FB    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
06FE    26 FF 5C 14               CALL        dword ptr ES:0x14[SI] 
0702    85 D2                     TEST        DX,DX 
0704    75 0A                     JNE         L$88 
0706    85 C0                     TEST        AX,AX 
0708    74 A6                     JE          L$83 
070A    EB 04                     JMP         L$88 
070C                          L$86:
070C    31 C0                     XOR         AX,AX 
070E                          L$87:
070E    31 D2                     XOR         DX,DX 
0710                          L$88:
0710    89 EC                     MOV         SP,BP 
0712    5D                        POP         BP 
0713    5F                        POP         DI 
0714    5E                        POP         SI 
0715    CA 04 00                  RETF        0x0004 

Routine Size: 252 bytes,    Routine Base: Node_TEXT + 061C

0718                          Node far * far NodeHandler::PickLeafChild( Node far *, int, int ):
0718    56                        PUSH        SI 
0719    57                        PUSH        DI 
071A    55                        PUSH        BP 
071B    89 E5                     MOV         BP,SP 
071D    50                        PUSH        AX 
071E    50                        PUSH        AX 
071F    89 DE                     MOV         SI,BX 
0721    89 CF                     MOV         DI,CX 
0723    85 C9                     TEST        CX,CX 
0725    75 04                     JNE         L$89 
0727    85 DB                     TEST        BX,BX 
0729    74 E1                     JE          L$86 
072B                          L$89:
072B    8E D9                     MOV         DS,CX 
072D    83 C3 07                  ADD         BX,0x0007 
0730    83 3F 00                  CMP         word ptr [BX],0x0000 
0733    75 06                     JNE         L$90 
0735    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
0739    74 12                     JE          L$91 
073B                          L$90:
073B    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
073E    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0741    89 F0                     MOV         AX,SI 
0743    89 FA                     MOV         DX,DI 
0745    0E                        PUSH        CS 
0746    E8 00 00                  CALL        bool far Node::IsPointInsideNode( int, int ) 
0749    84 C0                     TEST        AL,AL 
074B    74 BF                     JE          L$86 
074D                          L$91:
074D    8E DF                     MOV         DS,DI 
074F    8D 5C 11                  LEA         BX,0x11[SI] 
0752    EB 09                     JMP         L$93 
0754                          L$92:
0754    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0757    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
075A    83 C3 0E                  ADD         BX,0x000e 
075D                          L$93:
075D    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0760    30 E4                     XOR         AH,AH 
0762    8B 17                     MOV         DX,word ptr [BX] 
0764    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0767    89 56 FC                  MOV         word ptr -0x4[BP],DX 
076A    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
076E    75 06                     JNE         L$94 
0770    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0774    74 3C                     JE          L$97 
0776                          L$94:
0776    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0779    FF 76 0A                  PUSH        word ptr 0xa[BP] 
077C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
077F    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0782    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0785    24 7F                     AND         AL,0x7f 
0787    34 C0                     XOR         AL,0xc0 
0789    04 40                     ADD         AL,0x40 
078B    98                        CBW         
078C    89 C3                     MOV         BX,AX 
078E    D1 E3                     SHL         BX,0x01 
0790    D1 E3                     SHL         BX,0x01 
0792    36 8B 87 00 00            MOV         AX,word ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
0797    36 8B 97 02 00            MOV         DX,word ptr SS:NodeHandler far * far Node::nodeHandlers[]+0x2[BX] 
079C    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
079F    8C D9                     MOV         CX,DS 
07A1    0E                        PUSH        CS 
07A2    E8 00 00                  CALL        Node far * far NodeHandler::PickLeafChild( Node far *, int, int ) 
07A5    85 D2                     TEST        DX,DX 
07A7    74 03                     JE          L$96 
07A9                          L$95:
07A9    E9 64 FF                  JMP         L$88 
07AC                          L$96:
07AC    85 C0                     TEST        AX,AX 
07AE    74 A4                     JE          L$92 
07B0    EB F7                     JMP         L$95 
07B2                          L$97:
07B2    8E DF                     MOV         DS,DI 
07B4    8D 5C 07                  LEA         BX,0x7[SI] 
07B7    83 3F 00                  CMP         word ptr [BX],0x0000 
07BA    75 09                     JNE         L$99 
07BC    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
07C0    75 03                     JNE         L$99 
07C2                          L$98:
07C2    E9 47 FF                  JMP         L$86 
07C5                          L$99:
07C5    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
07C8    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
07CB    89 F0                     MOV         AX,SI 
07CD    89 FA                     MOV         DX,DI 
07CF    0E                        PUSH        CS 
07D0    E8 00 00                  CALL        bool far Node::IsPointInsideNode( int, int ) 
07D3    84 C0                     TEST        AL,AL 
07D5    74 EB                     JE          L$98 
07D7    89 F0                     MOV         AX,SI 
07D9    89 FA                     MOV         DX,DI 
07DB    EB CC                     JMP         L$95 

Routine Size: 197 bytes,    Routine Base: Node_TEXT + 0718

07DD                          void far NodeHandler::EndLayoutContext( Layout far &, Node far * ):
07DD    55                        PUSH        BP 
07DE    89 E5                     MOV         BP,SP 
07E0    5D                        POP         BP 
07E1    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: Node_TEXT + 07DD

07E4                          Node far * far Node::FindParentOfType( Node::Type ):
07E4    51                        PUSH        CX 
07E5    88 D9                     MOV         CL,BL 
07E7    8E DA                     MOV         DS,DX 
07E9    89 C3                     MOV         BX,AX 
07EB                          L$100:
07EB    83 C3 0B                  ADD         BX,0x000b 
07EE    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
07F1    30 E4                     XOR         AH,AH 
07F3    8B 17                     MOV         DX,word ptr [BX] 
07F5    89 C3                     MOV         BX,AX 
07F7    85 D2                     TEST        DX,DX 
07F9    75 04                     JNE         L$101 
07FB    85 DB                     TEST        BX,BX 
07FD    74 11                     JE          L$102 
07FF                          L$101:
07FF    8E DA                     MOV         DS,DX 
0801    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0804    24 7F                     AND         AL,0x7f 
0806    34 C0                     XOR         AL,0xc0 
0808    04 40                     ADD         AL,0x40 
080A    38 C8                     CMP         AL,CL 
080C    75 DD                     JNE         L$100 
080E    EB 04                     JMP         L$103 
0810                          L$102:
0810    31 DB                     XOR         BX,BX 
0812    31 D2                     XOR         DX,DX 
0814                          L$103:
0814    89 D8                     MOV         AX,BX 
0816    59                        POP         CX 
0817    CB                        RETF        

Routine Size: 52 bytes,    Routine Base: Node_TEXT + 07E4

0818                          void far Node::Redraw():
0818    53                        PUSH        BX 
0819    51                        PUSH        CX 
081A    56                        PUSH        SI 
081B    57                        PUSH        DI 
081C    55                        PUSH        BP 
081D    89 E5                     MOV         BP,SP 
081F    83 EC 14                  SUB         SP,0x0014 
0822    89 C7                     MOV         DI,AX 
0824    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0827    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
082C    C4 37                     LES         SI,dword ptr [BX] 
082E    89 D8                     MOV         AX,BX 
0830    8C DA                     MOV         DX,DS 
0832    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0836    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0839    57                        PUSH        DI 
083A    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
083E    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0843    05 E0 02                  ADD         AX,0x02e0 
0846    8C D1                     MOV         CX,SS 
0848    8D 5E EC                  LEA         BX,-0x14[BP] 
084B    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
0850    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0853    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
0856    24 7F                     AND         AL,0x7f 
0858    34 C0                     XOR         AL,0xc0 
085A    04 40                     ADD         AL,0x40 
085C    98                        CBW         
085D    89 C3                     MOV         BX,AX 
085F    D1 E3                     SHL         BX,0x01 
0861    D1 E3                     SHL         BX,0x01 
0863    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
0868    8B 04                     MOV         AX,word ptr [SI] 
086A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
086D    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0870    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0873    57                        PUSH        DI 
0874    8C D1                     MOV         CX,SS 
0876    8D 5E EC                  LEA         BX,-0x14[BP] 
0879    89 F0                     MOV         AX,SI 
087B    8C DA                     MOV         DX,DS 
087D    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
0880    26 FF 1C                  CALL        dword ptr ES:[SI] 
0883    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0888    C4 37                     LES         SI,dword ptr [BX] 
088A    89 D8                     MOV         AX,BX 
088C    8C DA                     MOV         DX,DS 
088E    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0892                          L$104:
0892    89 EC                     MOV         SP,BP 
0894    5D                        POP         BP 
0895    5F                        POP         DI 
0896    5E                        POP         SI 
0897    59                        POP         CX 
0898    5B                        POP         BX 
0899    CB                        RETF        

Routine Size: 130 bytes,    Routine Base: Node_TEXT + 0818

089A                          Node far * far Node::GetPreviousInTree():
089A    53                        PUSH        BX 
089B    51                        PUSH        CX 
089C    56                        PUSH        SI 
089D    57                        PUSH        DI 
089E    55                        PUSH        BP 
089F    89 E5                     MOV         BP,SP 
08A1    50                        PUSH        AX 
08A2    8E DA                     MOV         DS,DX 
08A4    89 C3                     MOV         BX,AX 
08A6    83 C3 0B                  ADD         BX,0x000b 
08A9    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
08AC    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
08AF    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
08B3    8B 1F                     MOV         BX,word ptr [BX] 
08B5    85 DB                     TEST        BX,BX 
08B7    75 06                     JNE         L$105 
08B9    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
08BD    74 57                     JE          L$107 
08BF                          L$105:
08BF    89 C3                     MOV         BX,AX 
08C1    83 C3 0B                  ADD         BX,0x000b 
08C4    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
08C7    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
08CA    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
08CE    8E 1F                     MOV         DS,word ptr [BX] 
08D0    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
08D3    83 C3 11                  ADD         BX,0x0011 
08D6    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
08D9    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
08DC    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
08E0    8B 1F                     MOV         BX,word ptr [BX] 
08E2    39 D3                     CMP         BX,DX 
08E4    75 15                     JNE         L$106 
08E6    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
08E9    75 10                     JNE         L$106 
08EB    8E DA                     MOV         DS,DX 
08ED    89 C3                     MOV         BX,AX 
08EF    83 C3 0B                  ADD         BX,0x000b 
08F2    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
08F5    30 E4                     XOR         AH,AH 
08F7    8B 17                     MOV         DX,word ptr [BX] 
08F9    EB 97                     JMP         L$104 
08FB                          L$106:
08FB    8E DA                     MOV         DS,DX 
08FD    89 C3                     MOV         BX,AX 
08FF    83 C3 0B                  ADD         BX,0x000b 
0902    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
0905    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
0908    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
090C    8E 1F                     MOV         DS,word ptr [BX] 
090E    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0911    83 C3 11                  ADD         BX,0x0011 
0914    EB 06                     JMP         L$109 
0916                          L$107:
0916    E9 88 00                  JMP         L$116 
0919                          L$108:
0919    8D 5C 0E                  LEA         BX,0xe[SI] 
091C                          L$109:
091C    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
091F    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
0922    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
0926    8B 3F                     MOV         DI,word ptr [BX] 
0928    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
092B    85 FF                     TEST        DI,DI 
092D    75 04                     JNE         L$110 
092F    85 F6                     TEST        SI,SI 
0931    74 E3                     JE          L$107 
0933                          L$110:
0933    8E DF                     MOV         DS,DI 
0935    8D 5C 0E                  LEA         BX,0xe[SI] 
0938    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
093B    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
093E    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
0942    8B 1F                     MOV         BX,word ptr [BX] 
0944    39 D3                     CMP         BX,DX 
0946    75 D1                     JNE         L$108 
0948    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
094B    75 CC                     JNE         L$108 
094D    89 F0                     MOV         AX,SI 
094F    89 FA                     MOV         DX,DI 
0951                          L$111:
0951    8E DA                     MOV         DS,DX 
0953    89 C3                     MOV         BX,AX 
0955    83 C3 11                  ADD         BX,0x0011 
0958    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
095B    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
095E    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
0962    8B 1F                     MOV         BX,word ptr [BX] 
0964    85 DB                     TEST        BX,BX 
0966    75 09                     JNE         L$113 
0968    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
096C    75 03                     JNE         L$113 
096E                          L$112:
096E    E9 21 FF                  JMP         L$104 
0971                          L$113:
0971    89 C3                     MOV         BX,AX 
0973    83 C3 11                  ADD         BX,0x0011 
0976                          L$114:
0976    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0979    30 E4                     XOR         AH,AH 
097B    8B 17                     MOV         DX,word ptr [BX] 
097D    8E DA                     MOV         DS,DX 
097F    89 C3                     MOV         BX,AX 
0981    83 C3 0E                  ADD         BX,0x000e 
0984    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
0987    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
098A    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
098E    8B 1F                     MOV         BX,word ptr [BX] 
0990    85 DB                     TEST        BX,BX 
0992    75 06                     JNE         L$115 
0994    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0998    74 B7                     JE          L$111 
099A                          L$115:
099A    89 C3                     MOV         BX,AX 
099C    83 C3 0E                  ADD         BX,0x000e 
099F    EB D5                     JMP         L$114 
09A1                          L$116:
09A1    31 C0                     XOR         AX,AX 
09A3    31 D2                     XOR         DX,DX 
09A5    EB C7                     JMP         L$112 

Routine Size: 269 bytes,    Routine Base: Node_TEXT + 089A

09A7                          Node far * far Node::GetNextInTree():
09A7    53                        PUSH        BX 
09A8    51                        PUSH        CX 
09A9    55                        PUSH        BP 
09AA    89 E5                     MOV         BP,SP 
09AC    50                        PUSH        AX 
09AD    B3 01                     MOV         BL,0x01 
09AF                          L$117:
09AF    85 D2                     TEST        DX,DX 
09B1    75 04                     JNE         L$118 
09B3    85 C0                     TEST        AX,AX 
09B5    74 63                     JE          L$124 
09B7                          L$118:
09B7    84 DB                     TEST        BL,BL 
09B9    74 2B                     JE          L$121 
09BB    8E DA                     MOV         DS,DX 
09BD    89 C3                     MOV         BX,AX 
09BF    83 C3 11                  ADD         BX,0x0011 
09C2    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
09C5    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
09C8    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
09CC    8B 1F                     MOV         BX,word ptr [BX] 
09CE    85 DB                     TEST        BX,BX 
09D0    75 06                     JNE         L$119 
09D2    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
09D6    74 0E                     JE          L$121 
09D8                          L$119:
09D8    89 C3                     MOV         BX,AX 
09DA    83 C3 11                  ADD         BX,0x0011 
09DD                          L$120:
09DD    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
09E0    30 E4                     XOR         AH,AH 
09E2    8B 17                     MOV         DX,word ptr [BX] 
09E4    EB 38                     JMP         L$125 
09E6                          L$121:
09E6    8E DA                     MOV         DS,DX 
09E8    89 C3                     MOV         BX,AX 
09EA    83 C3 0E                  ADD         BX,0x000e 
09ED    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
09F0    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
09F3    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
09F7    8B 1F                     MOV         BX,word ptr [BX] 
09F9    85 DB                     TEST        BX,BX 
09FB    75 06                     JNE         L$122 
09FD    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0A01    74 07                     JE          L$123 
0A03                          L$122:
0A03    89 C3                     MOV         BX,AX 
0A05    83 C3 0E                  ADD         BX,0x000e 
0A08    EB D3                     JMP         L$120 
0A0A                          L$123:
0A0A    89 C3                     MOV         BX,AX 
0A0C    83 C3 0B                  ADD         BX,0x000b 
0A0F    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0A12    30 E4                     XOR         AH,AH 
0A14    8B 17                     MOV         DX,word ptr [BX] 
0A16    30 DB                     XOR         BL,BL 
0A18    EB 95                     JMP         L$117 
0A1A                          L$124:
0A1A    31 C0                     XOR         AX,AX 
0A1C    31 D2                     XOR         DX,DX 
0A1E                          L$125:
0A1E    89 EC                     MOV         SP,BP 
0A20    5D                        POP         BP 
0A21    59                        POP         CX 
0A22    5B                        POP         BX 
0A23    CB                        RETF        

Routine Size: 125 bytes,    Routine Base: Node_TEXT + 09A7

0A24                          bool far Node::IsChildOf( Node far * ):
0A24    56                        PUSH        SI 
0A25    89 DE                     MOV         SI,BX 
0A27    8E DA                     MOV         DS,DX 
0A29    89 C3                     MOV         BX,AX 
0A2B    EB 02                     JMP         L$127 
0A2D                          L$126:
0A2D    8E D8                     MOV         DS,AX 
0A2F                          L$127:
0A2F    83 C3 0B                  ADD         BX,0x000b 
0A32    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0A35    30 E4                     XOR         AH,AH 
0A37    8B 17                     MOV         DX,word ptr [BX] 
0A39    89 C3                     MOV         BX,AX 
0A3B    89 D0                     MOV         AX,DX 
0A3D    85 C0                     TEST        AX,AX 
0A3F    75 04                     JNE         L$128 
0A41    85 DB                     TEST        BX,BX 
0A43    74 0C                     JE          L$129 
0A45                          L$128:
0A45    39 C8                     CMP         AX,CX 
0A47    75 E4                     JNE         L$126 
0A49    39 F3                     CMP         BX,SI 
0A4B    75 E0                     JNE         L$126 
0A4D    B0 01                     MOV         AL,0x01 
0A4F    5E                        POP         SI 
0A50    CB                        RETF        
0A51                          L$129:
0A51    30 C0                     XOR         AL,AL 
0A53    5E                        POP         SI 
0A54    CB                        RETF        

Routine Size: 49 bytes,    Routine Base: Node_TEXT + 0A24

0A55                          ExplicitDimension far ExplicitDimension::Parse( char const far * ):
0A55    53                        PUSH        BX 
0A56    51                        PUSH        CX 
0A57    56                        PUSH        SI 
0A58    57                        PUSH        DI 
0A59    55                        PUSH        BP 
0A5A    89 E5                     MOV         BP,SP 
0A5C    50                        PUSH        AX 
0A5D    50                        PUSH        AX 
0A5E    89 C7                     MOV         DI,AX 
0A60    31 F6                     XOR         SI,SI 
0A62    B8 0A 00                  MOV         AX,0x000a 
0A65    50                        PUSH        AX 
0A66    8C D1                     MOV         CX,SS 
0A68    8D 5E FC                  LEA         BX,-0x4[BP] 
0A6B    89 F8                     MOV         AX,DI 
0A6D    9A 00 00 00 00            CALL        strtol_ 
0A72    89 C3                     MOV         BX,AX 
0A74    09 C2                     OR          DX,AX 
0A76    74 1C                     JE          L$132 
0A78    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0A7C    75 06                     JNE         L$130 
0A7E    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0A82    74 0E                     JE          L$131 
0A84                          L$130:
0A84    C5 76 FC                  LDS         SI,dword ptr -0x4[BP] 
0A87    80 3C 25                  CMP         byte ptr [SI],0x25 
0A8A    75 06                     JNE         L$131 
0A8C    89 C6                     MOV         SI,AX 
0A8E    F7 DE                     NEG         SI 
0A90    EB 02                     JMP         L$132 
0A92                          L$131:
0A92    89 DE                     MOV         SI,BX 
0A94                          L$132:
0A94    89 F0                     MOV         AX,SI 
0A96    E9 F9 FD                  JMP         L$104 

Routine Size: 68 bytes,    Routine Base: Node_TEXT + 0A55

0A99                          ElementStyle const far & far Node::GetStyle():
0A99    53                        PUSH        BX 
0A9A    89 C3                     MOV         BX,AX 
0A9C    8E DA                     MOV         DS,DX 
0A9E    8B 1F                     MOV         BX,word ptr [BX] 
0AA0    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
0AA5    9A 00 00 00 00            CALL        ElementStyle const far & far StylePool::GetStyle( short unsigned ) 
0AAA    5B                        POP         BX 
0AAB    CB                        RETF        

Routine Size: 19 bytes,    Routine Base: Node_TEXT + 0A99

0AAC                          void far Node::SetStyle( ElementStyle const far & ):
0AAC    56                        PUSH        SI 
0AAD    57                        PUSH        DI 
0AAE    89 C6                     MOV         SI,AX 
0AB0    89 D7                     MOV         DI,DX 
0AB2    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
0AB7    9A 00 00 00 00            CALL        short unsigned far StylePool::AddStyle( ElementStyle const far & ) 
0ABC    8E DF                     MOV         DS,DI 
0ABE    89 04                     MOV         word ptr [SI],AX 
0AC0    5F                        POP         DI 
0AC1    5E                        POP         SI 
0AC2    CB                        RETF        

Routine Size: 23 bytes,    Routine Base: Node_TEXT + 0AAC

0AC3                          Font far * far Node::GetStyleFont():
0AC3    53                        PUSH        BX 
0AC4    51                        PUSH        CX 
0AC5    0E                        PUSH        CS 
0AC6    E8 00 00                  CALL        ElementStyle const far & far Node::GetStyle() 
0AC9    89 C3                     MOV         BX,AX 
0ACB    8E DA                     MOV         DS,DX 
0ACD    8A 07                     MOV         AL,byte ptr [BX] 
0ACF    34 80                     XOR         AL,0x80 
0AD1    04 80                     ADD         AL,0x80 
0AD3    98                        CBW         
0AD4    8B 57 01                  MOV         DX,word ptr 0x1[BX] 
0AD7    30 F6                     XOR         DH,DH 
0AD9    89 C1                     MOV         CX,AX 
0ADB    89 D3                     MOV         BX,DX 
0ADD    B8 00 00                  MOV         AX,offset DataPack far Assets 
0AE0    8C D2                     MOV         DX,SS 
0AE2    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
0AE7    59                        POP         CX 
0AE8    5B                        POP         BX 
0AE9    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Node_TEXT + 0AC3

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	083C 0841 
bool far Node::IsPointInsideChildren( int, int )
			0610 0697 
bool far Node::IsPointInsideNode( int, int )
			05B9 05E2 0653 0747 07D1 
DataPack far Assets	0ADE 
ElementStyle const far & far Node::GetStyle()
			0AC7 
ElementStyle const far & far StylePool::GetStyle( short unsigned )
			0AA6 
far BlockNode::BlockNode()
			00E5 
far BreakNode::BreakNode()
			008E 
far CheckBoxNode::CheckBoxNode()
			0297 
far FormNode::FormNode()016D 
far ImageNode::ImageNode()
			0071 
far LinkNode::LinkNode()00C8 
far ListItemNode::ListItemNode()
			0276 
far ListNode::ListNode()0259 
far OptionNode::OptionNode()
			023C 
far ScrollBarNode::ScrollBarNode()
			01A7 
far SectionElement::SectionElement()
			0016 
far SelectNode::SelectNode()
			021F 
far StatusBarNode::StatusBarNode()
			018A 
far StyleNode::StyleNode()
			00AB 
far SubTextElement::SubTextElement()
			0054 
far TableCellNode::TableCellNode()
			0202 
far TableNode::TableNode()
			01C4 
far TableRowNode::TableRowNode()
			01E5 
far TextElement::TextElement()
			0037 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			0AE3 
InputDriver far * far Platform::input
			082A 0886 
Node far * far NodeHandler::PickLeafChild( Node far *, int, int )
			07A3 
NodeHandler far * far Node::nodeHandlers[]
			0020 0024 003D 0041 005A 005E 0077 007B 0094 0098 00B1 00B5 00CE 00D2 00EB 00EF 0116 011A 0156 015A 0173 0177 0190 0194 01AD 01B1 01CE 01D2 01EB 01EF 0208 020C 0225 0229 0242 0246 025F 0263 0280 0284 029D 02A1 06E2 0795 079A 0866 
NodePtr far & far NodePtr::operator =( NodePtr const far & )
			032F 03B0 
short unsigned far StylePool::AddStyle( ElementStyle const far & )
			0AB8 
strtol_			0A6E 
StylePool far & far StylePool::Get()
			0AA1 0AB3 
void (far * const far __vftbl[])()
			010D 0112 
void (far * const far __vftbl[])()
			014D 0152 
void far * far operator new( int unsigned )
			0009 002A 0047 0064 0081 009E 00BB 00D8 00F5 0120 0160 017D 019A 01B7 01D8 01F5 0212 022F 024C 0269 028A 
void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * )
			084C 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000054 bytes
0000                          NodeHandler far * far Node::nodeHandlers[]:

BSS Size: 84 bytes

Segment: XIB WORD USE16 00000000 bytes

Segment: XI WORD USE16 00000006 bytes
0000                          void (far * far .mod_init)():
0000    01 40                                           .@
0002    00 00 00 00                                     DD	void far .fn_init()

Segment: XIE WORD USE16 00000000 bytes

Segment: Node_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: void far NodeHandler::Draw( DrawContext far &, Node far * ) SEGMENT ANY 'Node_TEXT' 00000007 bytes
0000                          L$133:
0000                          void far NodeHandler::Draw( DrawContext far &, Node far * ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    5D                        POP         BP 
0004    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: W?Draw$:NodeHandler$f(rf$DrawContext$$pf$Node$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NodeHandler::GenerateLayout( Layout far &, Node far * ) SEGMENT ANY 'Node_TEXT' 00000007 bytes
0000                          L$134:
0000                          void far NodeHandler::GenerateLayout( Layout far &, Node far * ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    5D                        POP         BP 
0004    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: W?GenerateLayout$:NodeHandler$f(rf$Layout$$pf$Node$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NodeHandler::BeginLayoutContext( Layout far &, Node far * ) SEGMENT ANY 'Node_TEXT' 00000007 bytes
0000                          L$135:
0000                          void far NodeHandler::BeginLayoutContext( Layout far &, Node far * ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    5D                        POP         BP 
0004    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: W?BeginLayoutContext$:NodeHandler$f(rf$Layout$$pf$Node$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NodeHandler::ApplyStyle( Node far * ) SEGMENT ANY 'Node_TEXT' 00000001 bytes
0000                          L$136:
0000                          void far NodeHandler::ApplyStyle( Node far * ):
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?ApplyStyle$:NodeHandler$f(pf$Node$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far NodeHandler::CanPick( Node far * ) SEGMENT ANY 'Node_TEXT' 00000003 bytes
0000                          L$137:
0000                          bool far NodeHandler::CanPick( Node far * ):
0000    30 C0                     XOR         AL,AL 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?CanPick$:NodeHandler$f(pf$Node$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far NodeHandler::HandleEvent( Node far *, Event const far & ) SEGMENT ANY 'Node_TEXT' 00000009 bytes
0000                          L$138:
0000                          bool far NodeHandler::HandleEvent( Node far *, Event const far & ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    30 C0                     XOR         AL,AL 
0005    5D                        POP         BP 
0006    CA 04 00                  RETF        0x0004 

Routine Size: 9 bytes,    Routine Base: W?HandleEvent$:NodeHandler$f(pf$Node$$rfx$Event$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NodeHandler::LoadContent( Node far *, LoadTask far & ) SEGMENT ANY 'Node_TEXT' 00000007 bytes
0000                          L$139:
0000                          void far NodeHandler::LoadContent( Node far *, LoadTask far & ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    5D                        POP         BP 
0004    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: W?LoadContent$:NodeHandler$f(pf$Node$$rf$LoadTask$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far NodeHandler::ParseContent( Node far *, char far *, int unsigned ) SEGMENT ANY 'Node_TEXT' 00000009 bytes
0000                          L$140:
0000                          bool far NodeHandler::ParseContent( Node far *, char far *, int unsigned ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    30 C0                     XOR         AL,AL 
0005    5D                        POP         BP 
0006    CA 06 00                  RETF        0x0006 

Routine Size: 9 bytes,    Routine Base: W?ParseContent$:NodeHandler$f(pf$Node$$pfaui)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NodeHandler::FinishContent( Node far *, LoadTask far & ) SEGMENT ANY 'Node_TEXT' 00000007 bytes
0000                          L$141:
0000                          void far NodeHandler::FinishContent( Node far *, LoadTask far & ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    5D                        POP         BP 
0004    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: W?FinishContent$:NodeHandler$f(pf$Node$$rf$LoadTask$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far ButtonNode::CanPick( Node far * ) SEGMENT ANY 'Node_TEXT' 00000003 bytes
0000                          L$142:
0000                          bool far ButtonNode::CanPick( Node far * ):
0000    B0 01                     MOV         AL,0x01 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?CanPick$:ButtonNode$f(pf$Node$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far ScrollBarNode::CanPick( Node far * ) SEGMENT ANY 'Node_TEXT' 00000003 bytes
0000                          L$143:
0000                          bool far ScrollBarNode::CanPick( Node far * ):
0000    B0 01                     MOV         AL,0x01 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?CanPick$:ScrollBarNode$f(pf$Node$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far ImageNode::CanPick( Node far * ) SEGMENT ANY 'Node_TEXT' 00000003 bytes
0000                          L$144:
0000                          bool far ImageNode::CanPick( Node far * ):
0000    B0 01                     MOV         AL,0x01 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?CanPick$:ImageNode$f(pf$Node$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far LinkNode::CanPick( Node far * ) SEGMENT ANY 'Node_TEXT' 00000003 bytes
0000                          L$145:
0000                          bool far LinkNode::CanPick( Node far * ):
0000    B0 01                     MOV         AL,0x01 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?CanPick$:LinkNode$f(pf$Node$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far TextFieldNode::CanPick( Node far * ) SEGMENT ANY 'Node_TEXT' 00000003 bytes
0000                          L$146:
0000                          bool far TextFieldNode::CanPick( Node far * ):
0000    B0 01                     MOV         AL,0x01 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?CanPick$:TextFieldNode$f(pf$Node$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far SelectNode::CanPick( Node far * ) SEGMENT ANY 'Node_TEXT' 00000003 bytes
0000                          L$147:
0000                          bool far SelectNode::CanPick( Node far * ):
0000    B0 01                     MOV         AL,0x01 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?CanPick$:SelectNode$f(pf$Node$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far CheckBoxNode::CanPick( Node far * ) SEGMENT ANY 'Node_TEXT' 00000003 bytes
0000                          L$148:
0000                          bool far CheckBoxNode::CanPick( Node far * ):
0000    B0 01                     MOV         AL,0x01 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?CanPick$:CheckBoxNode$f(pf$Node$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: far CheckBoxNode::CheckBoxNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far CheckBoxNode::CheckBoxNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:CheckBoxNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far ListNode::ListNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far ListNode::ListNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:ListNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far ListItemNode::ListItemNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far ListItemNode::ListItemNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:ListItemNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far SelectNode::SelectNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far SelectNode::SelectNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:SelectNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far OptionNode::OptionNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far OptionNode::OptionNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:OptionNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far TableNode::TableNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far TableNode::TableNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:TableNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far TableRowNode::TableRowNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far TableRowNode::TableRowNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:TableRowNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far TableCellNode::TableCellNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far TableCellNode::TableCellNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:TableCellNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far FormNode::FormNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far FormNode::FormNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:FormNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far BlockNode::BlockNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far BlockNode::BlockNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:BlockNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far LinkNode::LinkNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far LinkNode::LinkNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:LinkNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far StyleNode::StyleNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far StyleNode::StyleNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:StyleNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far BreakNode::BreakNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far BreakNode::BreakNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:BreakNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far ImageNode::ImageNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far ImageNode::ImageNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:ImageNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far SubTextElement::SubTextElement() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far SubTextElement::SubTextElement():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:SubTextElement$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far TextElement::TextElement() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far TextElement::TextElement():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:TextElement$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far ScrollBarNode::ScrollBarNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far ScrollBarNode::ScrollBarNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:ScrollBarNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far StatusBarNode::StatusBarNode() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far StatusBarNode::StatusBarNode():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:StatusBarNode$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far SectionElement::SectionElement() SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far SectionElement::SectionElement():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:SectionElement$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Node_TEXT' 00000018 bytes
0000                          far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E C2                     MOV         ES,DX 
0005    8E D9                     MOV         DS,CX 
0007    8A 07                     MOV         AL,byte ptr [BX] 
0009    26 88 04                  MOV         byte ptr ES:[SI],AL 
000C    43                        INC         BX 
000D    8D 44 01                  LEA         AX,0x1[SI] 
0010    9A 00 00 00 00            CALL        far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ) 
0015    48                        DEC         AX 
0016    5E                        POP         SI 
0017    CB                        RETF        

Routine Size: 24 bytes,    Routine Base: W?$ct:MemBlockHandle$f(rfx$0$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & )
			0011 

File contains no line numbers.
Comdat: far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ) SEGMENT ANY 'Node_TEXT' 00000010 bytes
0000                          far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ):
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

Routine Size: 16 bytes,    Routine Base: W?$ct:__fdhid$:MemBlockHandle$f(rfx$0:1$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: NodePtr far & far NodePtr::operator =( NodePtr const far & ) SEGMENT ANY 'Node_TEXT' 0000000F bytes
0000                          NodePtr far & far NodePtr::operator =( NodePtr const far & ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    8E C2                     MOV         ES,DX 
0004    89 C7                     MOV         DI,AX 
0006    8E D9                     MOV         DS,CX 
0008    89 DE                     MOV         SI,BX 
000A    A5                        MOVSW       
000B    A4                        MOVSB       
000C    5F                        POP         DI 
000D    5E                        POP         SI 
000E    CB                        RETF        

Routine Size: 15 bytes,    Routine Base: W?$aa:NodePtr$f(rfx$0$)rf$0$ + 0000

No disassembly errors

List of external references

SYMBOL
-------

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ButtonNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	void far ButtonNode::GenerateLayout( Layout far &, Node far * )
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$142
0020    00 00 00 00                                     DD	bool far ButtonNode::HandleEvent( Node far *, Event const far & )
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far TextFieldNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	void far TextFieldNode::GenerateLayout( Layout far &, Node far * )
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$146
0020    00 00 00 00                                     DD	bool far TextFieldNode::HandleEvent( Node far *, Event const far & )
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far CheckBoxNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	void far CheckBoxNode::GenerateLayout( Layout far &, Node far * )
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$148
0020    00 00 00 00                                     DD	bool far CheckBoxNode::HandleEvent( Node far *, Event const far & )
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$133
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	void far ListNode::BeginLayoutContext( Layout far &, Node far * )
0010    00 00 00 00                                     DD	void far ListNode::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ListItemNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	void far ListItemNode::BeginLayoutContext( Layout far &, Node far * )
0010    00 00 00 00                                     DD	void far ListItemNode::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far SelectNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far SelectNode::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	void far SelectNode::ApplyStyle( Node far * )
0018    00 00 00 00                                     DD	Node far * far SelectNode::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$147
0020    00 00 00 00                                     DD	bool far SelectNode::HandleEvent( Node far *, Event const far & )
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$133
0008    00 00 00 00                                     DD	void far OptionNode::GenerateLayout( Layout far &, Node far * )
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far TableNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	void far TableNode::BeginLayoutContext( Layout far &, Node far * )
0010    00 00 00 00                                     DD	void far TableNode::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$133
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	void far TableRowNode::BeginLayoutContext( Layout far &, Node far * )
0010    00 00 00 00                                     DD	void far TableRowNode::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	void far TableRowNode::ApplyStyle( Node far * )
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far TableCellNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	void far TableCellNode::BeginLayoutContext( Layout far &, Node far * )
0010    00 00 00 00                                     DD	void far TableCellNode::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	void far TableCellNode::ApplyStyle( Node far * )
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$133
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$133
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	void far BlockNode::BeginLayoutContext( Layout far &, Node far * )
0010    00 00 00 00                                     DD	void far BlockNode::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$133
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	void far LinkNode::ApplyStyle( Node far * )
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$145
0020    00 00 00 00                                     DD	bool far LinkNode::HandleEvent( Node far *, Event const far & )
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$133
0008    00 00 00 00                                     DD	void far StyleNode::GenerateLayout( Layout far &, Node far * )
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	void far StyleNode::ApplyStyle( Node far * )
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far BreakNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	void far BreakNode::GenerateLayout( Layout far &, Node far * )
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ImageNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	void far ImageNode::GenerateLayout( Layout far &, Node far * )
000C    00 00 00 00                                     DD	void far ImageNode::BeginLayoutContext( Layout far &, Node far * )
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$144
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	void far ImageNode::LoadContent( Node far *, LoadTask far & )
0028    00 00 00 00                                     DD	bool far ImageNode::ParseContent( Node far *, char far *, int unsigned )
002C    00 00 00 00                                     DD	void far ImageNode::FinishContent( Node far *, LoadTask far & )

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far SubTextElement::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	void far SubTextElement::GenerateLayout( Layout far &, Node far * )
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far TextElement::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	void far TextElement::GenerateLayout( Layout far &, Node far * )
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ScrollBarNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$143
0020    00 00 00 00                                     DD	bool far ScrollBarNode::HandleEvent( Node far *, Event const far & )
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far StatusBarNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Node_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$149 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$150 
0018                          L$149:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$151 
0026                          L$150:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$151:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Node_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$152 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$153 
0018                          L$152:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$154 
0026                          L$153:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$154:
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

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Node_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$133
0008    00 00 00 00                                     DD	L$134
000C    00 00 00 00                                     DD	L$135
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$136
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$137
0020    00 00 00 00                                     DD	L$138
0024    00 00 00 00                                     DD	L$139
0028    00 00 00 00                                     DD	L$140
002C    00 00 00 00                                     DD	L$141

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far Node::IsChildOf( Node far * )
			Node_TEXT		00000A24
bool far Node::IsPointInsideChildren( int, int )
			Node_TEXT		0000058C
bool far Node::IsPointInsideNode( int, int )
			Node_TEXT		00000561
ElementStyle const far & far Node::GetStyle()
			Node_TEXT		00000A99
ExplicitDimension far ExplicitDimension::Parse( char const far * )
			Node_TEXT		00000A55
far Node::Node( Node::Type )
			Node_TEXT		000002A7
Font far * far Node::GetStyleFont()
			Node_TEXT		00000AC3
Node far * far Node::FindParentOfType( Node::Type )
			Node_TEXT		000007E4
Node far * far Node::GetNextInTree()
			Node_TEXT		000009A7
Node far * far Node::GetPreviousInTree()
			Node_TEXT		0000089A
Node far * far NodeHandler::Pick( Node far *, int, int )
			Node_TEXT		0000061C
Node far * far NodeHandler::PickLeafChild( Node far *, int, int )
			Node_TEXT		00000718
NodeHandler far * far Node::nodeHandlers[]
			_BSS			00000000
void far Node::AddChild( Node far * )
			Node_TEXT		00000303
void far Node::CalculateEncapsulatingRect( Rect far & )
			Node_TEXT		000003F6
void far Node::InsertSibling( Node far * )
			Node_TEXT		000003BA
void far Node::Redraw()	Node_TEXT		00000818
void far Node::SetStyle( ElementStyle const far & )
			Node_TEXT		00000AAC
void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
			Node_TEXT		000007DD
