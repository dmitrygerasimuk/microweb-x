bin = MicroWeb.exe
SRC_PATH = ..\..\src
OBJDIR=obj
objects = MicroWeb.obj App.obj Parser.obj Tags.obj Platform.obj Colour.obj Hercules.obj BIOSVid.obj VidModes.obj Font.obj Style.obj Interface.obj DOSInput.obj DOSNet.obj Page.obj URL.obj Layout.obj Node.obj Text.obj Table.obj ListItem.obj Section.obj ImgNode.obj Block.obj StyNode.obj LinkNode.obj Break.obj Render.obj Button.obj CheckBox.obj Select.obj Field.obj DataPack.obj Surf1bpp.obj Surf2bpp.obj Surf4bpp.obj Surf8bpp.obj Surf1512.obj SurfVESA.obj Form.obj Status.obj Scroll.obj HTTP.obj Decoder.obj Gif.obj Jpeg.obj Tjpgd.obj Png.obj Inflate.obj MemBlock.obj Memory.obj EMS.obj XMS.obj
memory_model = -ml
CC = wpp
CFLAGS = -zq -0 -os -oh -ok -ol+ -oi+ -ob -of -s -fpc -D__NO_87  -bt=DOS -w2 $(memory_model) -fi=$(SRC_PATH)\Defines.h

CFLAGS = -zq -0 -os -oh -ok -ol+ -oi+ -ob -s -fpc -D__NO_87 -DMW_DEBUG_MEMORY_LOG -DENABLE_NETWORK_STATS -bt=DOS -w2 $(memory_model) -fi=$(SRC_PATH)\Defines.h


# CFLAGS = -zq -0 -oh -ok -ot -oa -s -ei -ol+ -oi+  -bt=DOS -w2 $(memory_model) -fi=$(SRC_PATH)\Defines.h
LD = wlink
LNK_SCRIPT = MicroWeb.lnk
WDIS = wdis
DISASM_DIR = disasm
WDISFLAGS = /e /p /fu
COPY = copy /y

# begin mTCP stuff
tcp_h_dir = ..\..\lib\mTCP\TCPINC\
tcp_c_dir = ..\..\lib\mTCP\TCPLIB\

tcpobjs = packet.obj arp.obj eth.obj ip.obj tcp.obj tcpsockm.obj udp.obj utils.obj dns.obj timer.obj ipasm.obj trace.obj

tcp_compile_options = -0 $(memory_model) -DCFG_H="tcp.cfg" -oh -ok -ot -s -oa -ei -zp2 -zpw -we -ob -ol+ -oi+
tcp_compile_options += -i=$(tcp_h_dir)

.cpp : $(tcp_c_dir)

.asm : $(tcp_c_dir)

.asm.obj :
  wasm -0 $(memory_model) $[*

.cpp.obj :
  wpp $[* $(tcp_compile_options)
# end mTCP stuff

$(bin): $(objects) $(tcpobjs)
    $(LD) name $@ @$(LNK_SCRIPT) 
#    $(LD) system dos name $@ file { $(objects) $(tcpobjs) } option map=map.map option verbose

# Refresh the stamp even when only HEAD or the working tree changed.
gitinfo =
MicroWeb.obj: $(SRC_PATH)\MicroWeb.cpp .symbolic
	 $(CC) -fo=$@ $(CFLAGS) $(gitinfo) $<

App.obj: $(SRC_PATH)\App.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Parser.obj: $(SRC_PATH)\Parser.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Render.obj: $(SRC_PATH)\Render.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Tags.obj: $(SRC_PATH)\Tags.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Page.obj: $(SRC_PATH)\Page.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

URL.obj: $(SRC_PATH)\URL.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Platform.obj: $(SRC_PATH)\DOS\Platform.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

HTTP.obj: $(SRC_PATH)\HTTP.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Font.obj: $(SRC_PATH)\Font.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Style.obj: $(SRC_PATH)\Style.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Interface.obj: $(SRC_PATH)\Interface.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Layout.obj: $(SRC_PATH)\Layout.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Node.obj: $(SRC_PATH)\Node.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

ImgNode.obj: $(SRC_PATH)\Nodes\ImgNode.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

StyNode.obj: $(SRC_PATH)\Nodes\StyNode.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

LinkNode.obj: $(SRC_PATH)\Nodes\LinkNode.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Block.obj: $(SRC_PATH)\Nodes\Block.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Break.obj: $(SRC_PATH)\Nodes\Break.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

CheckBox.obj: $(SRC_PATH)\Nodes\CheckBox.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

ListItem.obj: $(SRC_PATH)\Nodes\ListItem.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Section.obj: $(SRC_PATH)\Nodes\Section.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Text.obj: $(SRC_PATH)\Nodes\Text.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Form.obj: $(SRC_PATH)\Nodes\Form.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Status.obj: $(SRC_PATH)\Nodes\Status.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Scroll.obj: $(SRC_PATH)\Nodes\Scroll.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Field.obj: $(SRC_PATH)\Nodes\Field.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Table.obj: $(SRC_PATH)\Nodes\Table.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Button.obj: $(SRC_PATH)\Nodes\Button.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Select.obj: $(SRC_PATH)\Nodes\Select.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

DataPack.obj: $(SRC_PATH)\DataPack.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Decoder.obj: $(SRC_PATH)\Image\Decoder.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Gif.obj: $(SRC_PATH)\Image\Gif.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Png.obj: $(SRC_PATH)\Image\Png.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Inflate.obj: ..\..\lib\inflate\inflate.c
	 wcc -fo=$@ -zq -0 -os -oh -ok -ol -oi -s -fpc -D__NO_87 -bt=DOS $(memory_model) $<

Jpeg.obj: $(SRC_PATH)\Image\Jpeg.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Tjpgd.obj: ..\..\lib\tjpgdec\src\tjpgd.c
	 wcc -fo=$@ -zq -0 -os -oh -ok -ol -oi -s -fpc -D__NO_87 -bt=DOS $(memory_model) -i=..\..\lib\tjpgdec\src $<

MemBlock.obj: $(SRC_PATH)\Memory\MemBlock.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Memory.obj: $(SRC_PATH)\Memory\Memory.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

EMS.obj: $(SRC_PATH)\DOS\EMS.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

XMS.obj: $(SRC_PATH)\DOS\XMS.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

VidModes.obj: $(SRC_PATH)\VidModes.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Colour.obj: $(SRC_PATH)\Colour.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

BIOSVid.obj: $(SRC_PATH)\DOS\BIOSVid.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Hercules.obj: $(SRC_PATH)\DOS\Hercules.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

DOSInput.obj: $(SRC_PATH)\DOS\DOSInput.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

DOSNet.obj: $(SRC_PATH)\DOS\DOSNet.cpp
	 $(CC) -fo=$@ $(CFLAGS) -i=$(tcp_h_dir) -DCFG_H="tcp.cfg" $<

Surf1bpp.obj: $(SRC_PATH)\Draw\Surf1bpp.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Surf2bpp.obj: $(SRC_PATH)\Draw\Surf2bpp.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Surf4bpp.obj: $(SRC_PATH)\DOS\Surf4bpp.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Surf8bpp.obj: $(SRC_PATH)\Draw\Surf8bpp.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

Surf1512.obj: $(SRC_PATH)\DOS\Surf1512.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

SurfVESA.obj: $(SRC_PATH)\DOS\SurfVESA.cpp
	 $(CC) -fo=$@ $(CFLAGS) $<

clean: .symbolic
    del *.obj
    del $(bin)

clean_disasm: .symbolic
    if exist $(DISASM_DIR) rmdir /s /q $(DISASM_DIR)

disasm: $(objects) $(tcpobjs) .symbolic
    if not exist $(DISASM_DIR) mkdir $(DISASM_DIR)
    $(WDIS) /l=$(DISASM_DIR)\MicroWeb.asm $(WDISFLAGS) /s=$(SRC_PATH)\MicroWeb.cpp MicroWeb.obj
    $(WDIS) /l=$(DISASM_DIR)\App.asm $(WDISFLAGS) /s=$(SRC_PATH)\App.cpp App.obj
    $(WDIS) /l=$(DISASM_DIR)\Parser.asm $(WDISFLAGS) /s=$(SRC_PATH)\Parser.cpp Parser.obj
    $(WDIS) /l=$(DISASM_DIR)\Tags.asm $(WDISFLAGS) /s=$(SRC_PATH)\Tags.cpp Tags.obj
    $(WDIS) /l=$(DISASM_DIR)\Platform.asm $(WDISFLAGS) /s=$(SRC_PATH)\DOS\Platform.cpp Platform.obj
    $(WDIS) /l=$(DISASM_DIR)\Colour.asm $(WDISFLAGS) /s=$(SRC_PATH)\Colour.cpp Colour.obj
    $(WDIS) /l=$(DISASM_DIR)\Hercules.asm $(WDISFLAGS) /s=$(SRC_PATH)\DOS\Hercules.cpp Hercules.obj
    $(WDIS) /l=$(DISASM_DIR)\BIOSVid.asm $(WDISFLAGS) /s=$(SRC_PATH)\DOS\BIOSVid.cpp BIOSVid.obj
    $(WDIS) /l=$(DISASM_DIR)\VidModes.asm $(WDISFLAGS) /s=$(SRC_PATH)\VidModes.cpp VidModes.obj
    $(WDIS) /l=$(DISASM_DIR)\Font.asm $(WDISFLAGS) /s=$(SRC_PATH)\Font.cpp Font.obj
    $(WDIS) /l=$(DISASM_DIR)\Style.asm $(WDISFLAGS) /s=$(SRC_PATH)\Style.cpp Style.obj
    $(WDIS) /l=$(DISASM_DIR)\Interface.asm $(WDISFLAGS) /s=$(SRC_PATH)\Interface.cpp Interface.obj
    $(WDIS) /l=$(DISASM_DIR)\DOSInput.asm $(WDISFLAGS) /s=$(SRC_PATH)\DOS\DOSInput.cpp DOSInput.obj
    $(WDIS) /l=$(DISASM_DIR)\DOSNet.asm $(WDISFLAGS) /s=$(SRC_PATH)\DOS\DOSNet.cpp DOSNet.obj
    $(WDIS) /l=$(DISASM_DIR)\Page.asm $(WDISFLAGS) /s=$(SRC_PATH)\Page.cpp Page.obj
    $(WDIS) /l=$(DISASM_DIR)\URL.asm $(WDISFLAGS) /s=$(SRC_PATH)\URL.cpp URL.obj
    $(WDIS) /l=$(DISASM_DIR)\Layout.asm $(WDISFLAGS) /s=$(SRC_PATH)\Layout.cpp Layout.obj
    $(WDIS) /l=$(DISASM_DIR)\Node.asm $(WDISFLAGS) /s=$(SRC_PATH)\Node.cpp Node.obj
    $(WDIS) /l=$(DISASM_DIR)\Text.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Text.cpp Text.obj
    $(WDIS) /l=$(DISASM_DIR)\Table.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Table.cpp Table.obj
    $(WDIS) /l=$(DISASM_DIR)\ListItem.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\ListItem.cpp ListItem.obj
    $(WDIS) /l=$(DISASM_DIR)\Section.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Section.cpp Section.obj
    $(WDIS) /l=$(DISASM_DIR)\ImgNode.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\ImgNode.cpp ImgNode.obj
    $(WDIS) /l=$(DISASM_DIR)\Block.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Block.cpp Block.obj
    $(WDIS) /l=$(DISASM_DIR)\StyNode.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\StyNode.cpp StyNode.obj
    $(WDIS) /l=$(DISASM_DIR)\LinkNode.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\LinkNode.cpp LinkNode.obj
    $(WDIS) /l=$(DISASM_DIR)\Break.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Break.cpp Break.obj
    $(WDIS) /l=$(DISASM_DIR)\Render.asm $(WDISFLAGS) /s=$(SRC_PATH)\Render.cpp Render.obj
    $(WDIS) /l=$(DISASM_DIR)\Button.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Button.cpp Button.obj
    $(WDIS) /l=$(DISASM_DIR)\CheckBox.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\CheckBox.cpp CheckBox.obj
    $(WDIS) /l=$(DISASM_DIR)\Select.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Select.cpp Select.obj
    $(WDIS) /l=$(DISASM_DIR)\Field.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Field.cpp Field.obj
    $(WDIS) /l=$(DISASM_DIR)\DataPack.asm $(WDISFLAGS) /s=$(SRC_PATH)\DataPack.cpp DataPack.obj
    $(WDIS) /l=$(DISASM_DIR)\Surf1bpp.asm $(WDISFLAGS) /s=$(SRC_PATH)\Draw\Surf1bpp.cpp Surf1bpp.obj
    $(WDIS) /l=$(DISASM_DIR)\Surf2bpp.asm $(WDISFLAGS) /s=$(SRC_PATH)\Draw\Surf2bpp.cpp Surf2bpp.obj
    $(WDIS) /l=$(DISASM_DIR)\Surf4bpp.asm $(WDISFLAGS) /s=$(SRC_PATH)\DOS\Surf4bpp.cpp Surf4bpp.obj
    $(WDIS) /l=$(DISASM_DIR)\Surf8bpp.asm $(WDISFLAGS) /s=$(SRC_PATH)\Draw\Surf8bpp.cpp Surf8bpp.obj
    $(WDIS) /l=$(DISASM_DIR)\Surf1512.asm $(WDISFLAGS) /s=$(SRC_PATH)\DOS\Surf1512.cpp Surf1512.obj
    $(WDIS) /l=$(DISASM_DIR)\SurfVESA.asm $(WDISFLAGS) /s=$(SRC_PATH)\DOS\SurfVESA.cpp SurfVESA.obj
    $(WDIS) /l=$(DISASM_DIR)\Form.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Form.cpp Form.obj
    $(WDIS) /l=$(DISASM_DIR)\Status.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Status.cpp Status.obj
    $(WDIS) /l=$(DISASM_DIR)\Scroll.asm $(WDISFLAGS) /s=$(SRC_PATH)\Nodes\Scroll.cpp Scroll.obj
    $(WDIS) /l=$(DISASM_DIR)\HTTP.asm $(WDISFLAGS) /s=$(SRC_PATH)\HTTP.cpp HTTP.obj
    $(WDIS) /l=$(DISASM_DIR)\Decoder.asm $(WDISFLAGS) /s=$(SRC_PATH)\Image\Decoder.cpp Decoder.obj
    $(WDIS) /l=$(DISASM_DIR)\Gif.asm $(WDISFLAGS) /s=$(SRC_PATH)\Image\Gif.cpp Gif.obj
    $(WDIS) /l=$(DISASM_DIR)\Jpeg.asm $(WDISFLAGS) /s=$(SRC_PATH)\Image\Jpeg.cpp Jpeg.obj
    $(WDIS) /l=$(DISASM_DIR)\Tjpgd.asm $(WDISFLAGS) /s=..\..\lib\tjpgdec\src\tjpgd.c Tjpgd.obj
    $(WDIS) /l=$(DISASM_DIR)\Png.asm $(WDISFLAGS) /s=$(SRC_PATH)\Image\Png.cpp Png.obj
    $(WDIS) /l=$(DISASM_DIR)\Inflate.asm $(WDISFLAGS) /s=..\..\lib\inflate\inflate.c Inflate.obj
    $(WDIS) /l=$(DISASM_DIR)\MemBlock.asm $(WDISFLAGS) /s=$(SRC_PATH)\Memory\MemBlock.cpp MemBlock.obj
    $(WDIS) /l=$(DISASM_DIR)\Memory.asm $(WDISFLAGS) /s=$(SRC_PATH)\Memory\Memory.cpp Memory.obj
    $(WDIS) /l=$(DISASM_DIR)\EMS.asm $(WDISFLAGS) /s=$(SRC_PATH)\DOS\EMS.cpp EMS.obj
    $(WDIS) /l=$(DISASM_DIR)\XMS.asm $(WDISFLAGS) /s=$(SRC_PATH)\DOS\XMS.cpp XMS.obj
    $(WDIS) /l=$(DISASM_DIR)\packet.asm $(WDISFLAGS) /s=$(tcp_c_dir)packet.cpp packet.obj
    $(WDIS) /l=$(DISASM_DIR)\arp.asm $(WDISFLAGS) /s=$(tcp_c_dir)arp.cpp arp.obj
    $(WDIS) /l=$(DISASM_DIR)\eth.asm $(WDISFLAGS) /s=$(tcp_c_dir)eth.cpp eth.obj
    $(WDIS) /l=$(DISASM_DIR)\ip.asm $(WDISFLAGS) /s=$(tcp_c_dir)ip.cpp ip.obj
    $(WDIS) /l=$(DISASM_DIR)\tcp.asm $(WDISFLAGS) /s=$(tcp_c_dir)tcp.cpp tcp.obj
    $(WDIS) /l=$(DISASM_DIR)\tcpsockm.asm $(WDISFLAGS) /s=$(tcp_c_dir)tcpsockm.cpp tcpsockm.obj
    $(WDIS) /l=$(DISASM_DIR)\udp.asm $(WDISFLAGS) /s=$(tcp_c_dir)udp.cpp udp.obj
    $(WDIS) /l=$(DISASM_DIR)\utils.asm $(WDISFLAGS) /s=$(tcp_c_dir)utils.cpp utils.obj
    $(WDIS) /l=$(DISASM_DIR)\dns.asm $(WDISFLAGS) /s=$(tcp_c_dir)dns.cpp dns.obj
    $(WDIS) /l=$(DISASM_DIR)\timer.asm $(WDISFLAGS) /s=$(tcp_c_dir)timer.cpp timer.obj
    $(WDIS) /l=$(DISASM_DIR)\ipasm.asm $(WDISFLAGS) /s=$(tcp_c_dir)ipasm.asm ipasm.obj
    $(WDIS) /l=$(DISASM_DIR)\trace.asm $(WDISFLAGS) /s=$(tcp_c_dir)trace.cpp trace.obj
    $(COPY) $(SRC_PATH)\MicroWeb.cpp $(DISASM_DIR)\MicroWeb.cpp >nul
    $(COPY) $(SRC_PATH)\App.cpp $(DISASM_DIR)\App.cpp >nul
    $(COPY) $(SRC_PATH)\Parser.cpp $(DISASM_DIR)\Parser.cpp >nul
    $(COPY) $(SRC_PATH)\Tags.cpp $(DISASM_DIR)\Tags.cpp >nul
    $(COPY) $(SRC_PATH)\DOS\Platform.cpp $(DISASM_DIR)\Platform.cpp >nul
    $(COPY) $(SRC_PATH)\Colour.cpp $(DISASM_DIR)\Colour.cpp >nul
    $(COPY) $(SRC_PATH)\DOS\Hercules.cpp $(DISASM_DIR)\Hercules.cpp >nul
    $(COPY) $(SRC_PATH)\DOS\BIOSVid.cpp $(DISASM_DIR)\BIOSVid.cpp >nul
    $(COPY) $(SRC_PATH)\VidModes.cpp $(DISASM_DIR)\VidModes.cpp >nul
    $(COPY) $(SRC_PATH)\Font.cpp $(DISASM_DIR)\Font.cpp >nul
    $(COPY) $(SRC_PATH)\Style.cpp $(DISASM_DIR)\Style.cpp >nul
    $(COPY) $(SRC_PATH)\Interface.cpp $(DISASM_DIR)\Interface.cpp >nul
    $(COPY) $(SRC_PATH)\DOS\DOSInput.cpp $(DISASM_DIR)\DOSInput.cpp >nul
    $(COPY) $(SRC_PATH)\DOS\DOSNet.cpp $(DISASM_DIR)\DOSNet.cpp >nul
    $(COPY) $(SRC_PATH)\Page.cpp $(DISASM_DIR)\Page.cpp >nul
    $(COPY) $(SRC_PATH)\URL.cpp $(DISASM_DIR)\URL.cpp >nul
    $(COPY) $(SRC_PATH)\Layout.cpp $(DISASM_DIR)\Layout.cpp >nul
    $(COPY) $(SRC_PATH)\Node.cpp $(DISASM_DIR)\Node.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Text.cpp $(DISASM_DIR)\Text.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Table.cpp $(DISASM_DIR)\Table.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\ListItem.cpp $(DISASM_DIR)\ListItem.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Section.cpp $(DISASM_DIR)\Section.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\ImgNode.cpp $(DISASM_DIR)\ImgNode.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Block.cpp $(DISASM_DIR)\Block.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\StyNode.cpp $(DISASM_DIR)\StyNode.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\LinkNode.cpp $(DISASM_DIR)\LinkNode.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Break.cpp $(DISASM_DIR)\Break.cpp >nul
    $(COPY) $(SRC_PATH)\Render.cpp $(DISASM_DIR)\Render.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Button.cpp $(DISASM_DIR)\Button.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\CheckBox.cpp $(DISASM_DIR)\CheckBox.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Select.cpp $(DISASM_DIR)\Select.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Field.cpp $(DISASM_DIR)\Field.cpp >nul
    $(COPY) $(SRC_PATH)\DataPack.cpp $(DISASM_DIR)\DataPack.cpp >nul
    $(COPY) $(SRC_PATH)\Draw\Surf1bpp.cpp $(DISASM_DIR)\Surf1bpp.cpp >nul
    $(COPY) $(SRC_PATH)\Draw\Surf2bpp.cpp $(DISASM_DIR)\Surf2bpp.cpp >nul
    $(COPY) $(SRC_PATH)\DOS\Surf4bpp.cpp $(DISASM_DIR)\Surf4bpp.cpp >nul
    $(COPY) $(SRC_PATH)\Draw\Surf8bpp.cpp $(DISASM_DIR)\Surf8bpp.cpp >nul
    $(COPY) $(SRC_PATH)\DOS\Surf1512.cpp $(DISASM_DIR)\Surf1512.cpp >nul
    $(COPY) $(SRC_PATH)\DOS\SurfVESA.cpp $(DISASM_DIR)\SurfVESA.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Form.cpp $(DISASM_DIR)\Form.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Status.cpp $(DISASM_DIR)\Status.cpp >nul
    $(COPY) $(SRC_PATH)\Nodes\Scroll.cpp $(DISASM_DIR)\Scroll.cpp >nul
    $(COPY) $(SRC_PATH)\HTTP.cpp $(DISASM_DIR)\HTTP.cpp >nul
    $(COPY) $(SRC_PATH)\Image\Decoder.cpp $(DISASM_DIR)\Decoder.cpp >nul
    $(COPY) $(SRC_PATH)\Image\Gif.cpp $(DISASM_DIR)\Gif.cpp >nul
    $(COPY) $(SRC_PATH)\Image\Jpeg.cpp $(DISASM_DIR)\Jpeg.cpp >nul
    $(COPY) ..\..\lib\tjpgdec\src\tjpgd.c $(DISASM_DIR)\Tjpgd.c >nul
    $(COPY) $(SRC_PATH)\Image\Png.cpp $(DISASM_DIR)\Png.cpp >nul
    $(COPY) ..\..\lib\inflate\inflate.c $(DISASM_DIR)\Inflate.c >nul
    $(COPY) $(SRC_PATH)\Memory\MemBlock.cpp $(DISASM_DIR)\MemBlock.cpp >nul
    $(COPY) $(SRC_PATH)\Memory\Memory.cpp $(DISASM_DIR)\Memory.cpp >nul
    $(COPY) $(SRC_PATH)\DOS\EMS.cpp $(DISASM_DIR)\EMS.cpp >nul
    $(COPY) $(SRC_PATH)\DOS\XMS.cpp $(DISASM_DIR)\XMS.cpp >nul
    $(COPY) $(tcp_c_dir)packet.cpp $(DISASM_DIR)\packet.cpp >nul
    $(COPY) $(tcp_c_dir)arp.cpp $(DISASM_DIR)\arp.cpp >nul
    $(COPY) $(tcp_c_dir)eth.cpp $(DISASM_DIR)\eth.cpp >nul
    $(COPY) $(tcp_c_dir)ip.cpp $(DISASM_DIR)\ip.cpp >nul
    $(COPY) $(tcp_c_dir)tcp.cpp $(DISASM_DIR)\tcp.cpp >nul
    $(COPY) $(tcp_c_dir)tcpsockm.cpp $(DISASM_DIR)\tcpsockm.cpp >nul
    $(COPY) $(tcp_c_dir)udp.cpp $(DISASM_DIR)\udp.cpp >nul
    $(COPY) $(tcp_c_dir)utils.cpp $(DISASM_DIR)\utils.cpp >nul
    $(COPY) $(tcp_c_dir)dns.cpp $(DISASM_DIR)\dns.cpp >nul
    $(COPY) $(tcp_c_dir)timer.cpp $(DISASM_DIR)\timer.cpp >nul
    $(COPY) $(tcp_c_dir)ipasm.asm $(DISASM_DIR)\ipasm.src.asm >nul
    $(COPY) $(tcp_c_dir)trace.cpp $(DISASM_DIR)\trace.cpp >nul
