Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\eth.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: eth_TEXT PARA USE16 00000000 bytes

Routine Size: 0 bytes,    Routine Base: eth_TEXT + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 PARA USE16 00000006 bytes
0000                          char unsigned const far Eth::Eth_Broadcast[]:
0000    FF FF FF FF FF FF                               ......

Segment: _DATA WORD USE16 00000002 bytes
0000                          short unsigned far MyMTU:
0000    40 02                                           @.

Segment: _BSS PARA USE16 00000006 bytes
0000                          char unsigned far MyEthAddr[]:

BSS Size: 6 bytes

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
char unsigned const far Eth::Eth_Broadcast[]
			CONST2			00000000
char unsigned far MyEthAddr[]
			_BSS			00000000
short unsigned far MyMTU_DATA			00000000
