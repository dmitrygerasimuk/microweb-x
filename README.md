# MicroWeb-X DOS web browser


This is an experimental fork of MicroWeb 2.1 originally written by James Howard, and its main goal is exactly that: experimentation!
 
![Screenshot](oldavista800.png)

It started with my attempt to make GIF rendering faster. Then I found myself adding JPEG support, tuning image decoders, optimizing hot paths, and trying to make the browser behave better on real DOS hardware.

MicroWeb is an amazing project, with a clean code style and a very thoughtful structure. This fork is not meant to replace it. It is more of a fast, messy, practical playground for trying things out. Still, I hope that some of the ideas and fixes may eventually prove useful upstream.

So, let’s have fun.

## What's new in MicroWeb-X 0.2.12

- Right-click to download an image, a link target or the current page. The status bar previews the URL before you choose.
- Use **Show image** to load or retry a single image in place, even with images or JPEGs disabled. The status bar reports loading errors.
- Large pages can keep displaying images after a memory shortage. Layout reuses the HTML parser's buffer to finish placing content that was already parsed.
- JPEG and PNG decoding now runs in smaller steps to keep the browser responsive.
- Updated mTCP to the 2026-10-10 release. File downloads now send window updates sooner and service the network every 4 KB without calling DOS Idle INT between chunks. Use `-bulkpump=0` to disable the extra network polling.
- Included upstream fixes for network connection checks and VESA emulation in the Windows build.


## Downloads

Use **microweb-x-0.2.12-dos16.zip** for normal browsing. The **debug** archive includes DEBUG.BAT for memory and network diagnostics.

## 0.1.0 release

This version adds practical PNG and JPEG support, improves image rendering performance, reduces DOS conventional-memory pressure, expands VGA/VESA video mode support, improves networking and downloads, adds Cyrillic text support, and includes stronger diagnostics for testing on real hardware.

Because of the added features, it is best to run MicroWeb-X in a clean DOS environment with as much free conventional memory as possible.

Although the browser can use XMS and EMS, some important data still has to live in conventional memory. The page tree is currently stored there, and PNG decoding also needs a temporary conventional-memory buffer. For this reason, PNG images are currently limited to 64 KB after decompression.

See [CHANGELOG.md](CHANGELOG.md) for the full changelog.

## Debug and Release builds

MicroWeb-X is provided in two builds: Release and Debug.

For normal use, the Release build is recommended. It is smaller, uses less memory, and avoids the overhead of additional diagnostics.

If you encounter crashes, rendering glitches, networking problems, or other unexpected behaviour, please try reproducing the issue with the Debug build. When reporting a problem, debug logs are extremely helpful.

A useful diagnostic command line is:

```bat
MICROWEB.EXE -debug -netstats -bootlog -memlog
```
## mTCP MTU Setting

If page loading, image loading, or downloads are unusually slow or unreliable, try adjusting the `MTU` value in `MTCP.CFG`.

The best value depends on your packet driver, emulator, bridge, SLIRP/NAT setup, and real network hardware. A wrong or overly large MTU can cause fragmentation or packet loss, which is especially noticeable when loading images or larger pages.

For normal Ethernet-like setups, `1500` is usually a good starting point:

```ini
MTU 1500
```

For emulators, SLIRP/NAT, VPNs, bridges, Wi-Fi adapters, or problematic packet-driver setups, smaller values may be more reliable:

```ini
MTU 1400
```

or:

```ini
MTU 576
```

After changing `MTCP.CFG`, restart MicroWeb-X and test the same page again. If downloads or image loading become more stable, keep the lower MTU for that environment.


## Minimum requirements
To run you will need:
* Intel 8088 or compatible CPU
* CGA, EGA, VGA, MCGA, SVGA or Hercules compatible graphics card
* A network interface (it is possible to use your machine's serial port with the EtherSLIP driver)
* A mouse is desirable but not 100% required
* 640K RAM is desirable but can run with less
* Extra memory via XMS or EMS can be used if available and is recommended for loading heavier web pages and images

## Limitations
* HTTP only (See HTTPS limitations below)
* No CSS or Javascript
* Large or complex pages may be truncated if there is not enough RAM available
* Mouse cursor is currently not visible in Hercules mode

## Keyboard shortcuts
| Key				           | Shortcut                                                                    |
|-------------------|-----------------------------------------------------------------------------|
| Escape            | Abort JPEG decoding (can be freezy on 8086)                                 |
| Ctrl+Q / F10      | Exit                                                                        |
| Space             | Scroll down                                                                 |
| Shift+Space       | Scroll up                                                                   |
| Ctrl+Space        | Open the context menu (also right-click)                                    |
| F2                | Invert screen colours in monochrome modes (useful for old LCD displays)     |
| F3                | Toggle title bar / status bar visibility                                    |
| F5                | Reload page                                                                 |
| F6 / Ctrl+L       | Focus address bar                                                           |
| F7                | Pump the net (debug)                                                        |
| F10               | Exit                                                                        |
| Tab / Shift+Tab   | Cycle through selectable page elements                                      |
| Enter             | Follow link / press button                                                  |
| Cursor up/down    | Scroll page                                                                 |
| Page up/down      | Scroll page in large increments                                             |
| Home              | Jump to start of page                                                       |
| End               | Jump to end of page                                                         |

Right-click a linked image to choose **Download image** for the image itself, **Download link** for the linked file, or **Download page** for the current page. The status bar shows the URL before you confirm. Only remote URLs can be downloaded.

## Supported video modes

MicroWeb-X supports a wide range of different video modes. You will be asked on startup to select a mode, and one will be suggested based on your detected hardware.

* 640x200 monochrome (CGA)
* 640x200 inverse monochrome (Palmtop CGA)
* 320x200 4 colours (CGA)
* 320x200 16 colours (Composite CGA)
* 640x200 16 colours (EGA)
* 640x350 monochrome (EGA)
* 640x350 16 colours (EGA)
* 640x480 monochrome (VGA)
* 640x480 16 colours (VGA)
* 320x200 256 colours (VGA)
* 720x348 monochrome (Hercules)
* 640x400 monochrome (Olivetti M24)
* 640x400 monochrome (Toshiba T3100)
* 240x128 monochrome (HP 95LX)
* 640x200 16 colours (Amstrad PC1512)
* 640x400 256 colours (VESA SVGA)
* 640x480 256 colours (VESA SVGA)
* 800x600 256 colours (VESA SVGA)
* 1024x768 256 colours (VESA SVGA)
* 320x200 16 colours (EGA, `-video=t`)

## Command line options

You can use a URL as an argument to load a specific page on startup. This can also be a path to a local HTML file.

| Option       | Effect |
|--------------|--------|
| -invert      | Start monochrome modes with inverted screen colours, useful for some LCD monitors |
| -noems       | Disable EMS memory usage |
| -noxms       | Disable XMS memory usage |
| -noimages    | Skip automatic image loading. Right-click a missing image and choose **Show image** to load it in place, even with images or JPEG disabled. |
| -useswap     | Experimental disk swapping mode to increase available memory |
| -translit    | Render Cyrillic text using transliteration fallback |
| -linalloc=#  | Set linear page allocator chunk size, e.g. `-linalloc=8k`, `-linalloc=4k`, or `-linalloc 8` |
| -jpegbest    | Use higher quality JPEG colour dithering instead of the faster default palette path |
| -jpegfast    | Use the faster JPEG palette path; this is the default |
| -jpgbest     | Alias for `-jpegbest` |
| -jpgfast     | Alias for `-jpegfast` |

| -video=#     | Skip the video mode selection menu and choose a mode ahead of time, e.g. `-video=a` |

## Debug command line options

These options are mainly intended for testing, benchmarking, memory diagnostics, and hardware troubleshooting.

| Option          | Effect |
|-----------------|--------|
| -memlog         | Enable memory debug log output |
| -debugmem       | Enable memory debug diagnostics |
| -debug          | Enable general debug diagnostics |
| -bootlog        | Enable early startup / boot diagnostics |
| -dumppage       | Dump parsed page/debug page information |
| -netstats       | Enable network and image loading statistics |
| -downloadstats  | Enable download transfer statistics |
| -netlegacy      | Use legacy network pumping behaviour |
| -pagedrain      | Use page-drain network/debug mode |
| -bulkpump=#     | Service the network during file downloads every 4 KiB by default on DOS. Use `-bulkpump=1k` to change the interval or `-bulkpump=0` to disable extra calls. |
| -dnssafe        | Use conservative DNS request mode for unstable packet driver or ARP/DNS setups |
| -nomouse        | Disable mouse initialization, useful for startup diagnostics |
| -nonet          | Disable network initialization, useful for startup diagnostics |
 
For example `MICROWEB -noems http://68k.news` will load the 68k.news website on startup but disable the EMS routines

## HTTPS limitations
TLS encryption is currently not supported which means that only HTTP servers can be accessed directly. There are some options for HTTPS sites:
* Use a proxy server such as [retro-proxy](https://github.com/DrKylstein/retro-proxy) which converts HTTPS to HTTP. You can configure a proxy server by setting the HTTP_PROXY environment variable before running MicroWeb. e.g. `SET HTTP_PROXY=192.168.0.50:8000`
* Use the [FrogFind!](http://www.frogfind.com) web service to view a stripped down version of a site. If MicroWeb is redirected to an HTTPS site then it will generate a FrogFind link for your convenience.
* Webone is working good, just set HTTP_PROXY
* Added experimental support for Crypto Ancienne


## HTTPS through Crypto Ancienne / carl

MicroWeb-X can use [Crypto Ancienne](https://github.com/classilla/cryanc) through its `carl` helper to access `https://` URLs without doing TLS on the DOS machine itself.

This is different from a rewriting proxy. MicroWeb-X still sends a normal HTTP-style request, but for HTTPS URLs it forwards the full `https://` URL to the `carl` proxy. The proxy performs the TLS connection on a modern machine and returns a plain HTTP response back to MicroWeb-X.

This is useful for old DOS machines that do not have the CPU time or memory needed for TLS, while still keeping the browser side simple.

### Building carl

On a modern machine on the same network as the DOS machine:

```sh
git clone https://github.com/classilla/cryanc.git
cd cryanc
gcc -O3 -o carl carl.c
```

You can test it directly with:

```sh
./carl -i https://example.com/
```

### Running carl through socat

`carl` is not a long-running proxy server by itself. It is designed to handle one request through standard input and standard output, so it needs to be run behind a small TCP wrapper such as `socat`.

A convenient setup is to create a small wrapper script.

Create `carl-wrap.sh`:

```sh
#!/bin/sh

/home/dmitry/cryanc/carl -t -p -s 2>>/tmp/carl.err
rc=$?

echo "$(date) carl exited rc=$rc" >> /tmp/carl-exit.log

exit 0
```

Make it executable:

```sh
chmod +x /home/dmitry/cryanc/carl-wrap.sh
```

Then create `run.sh`:

```sh
socat -d -d TCP-LISTEN:8765,bind=0.0.0.0,reuseaddr,fork EXEC:/home/dmitry/cryanc/carl-wrap.sh
```

Run it:

```sh
./run.sh
```

The `-p` option puts `carl` into proxy mode. The `-s` option makes replies friendlier for old HTTP/1.0 clients. The `-t` option disables the default timeout, which is useful when testing from slow machines or emulators.

The wrapper always exits with status `0`, even if one particular `carl` request fails. This prevents a single bad URL or failed TLS request from stopping the whole `socat` listener.

You can check the logs with:

```sh
tail -f /tmp/carl-exit.log /tmp/carl.err
```

### Configuring MicroWeb-X

On the DOS machine, set `CRYPTO_PROXY` to the IP address and port of the machine running `carl`.

For example, if the proxy machine is `192.168.1.14` and `socat` is listening on port `8765`:

```bat
SET CRYPTO_PROXY=192.168.1.14:8765
MICROWEB.EXE https://example.com/
```

When `CRYPTO_PROXY` is set, MicroWeb-X will send `https://` requests to the Crypto Ancienne proxy instead of trying to connect directly to port 443.

Internally, the request sent to the proxy looks like this:

```http
GET https://example.com/ HTTP/1.0
Host: example.com
User-Agent: MicroWeb-X
Connection: close

```

The DOS machine only talks plain HTTP to the proxy. The TLS connection is handled by `carl` on the modern machine.

### Testing the proxy from another machine

You can test the proxy without MicroWeb-X by sending a raw request:

```sh
printf 'GET https://example.com/ HTTP/1.0\r\nHost: example.com\r\nConnection: close\r\n\r\n' | nc 192.168.1.14 8765
```

If the proxy is working, it should return a normal HTTP response and the HTML from `example.com`.

### Security notes

Do not expose this proxy to the public internet. The example above listens on `0.0.0.0`, which means all network interfaces. This is convenient on a local network, but it can become an open proxy if the port is reachable from outside.

Use it only on a trusted LAN, or restrict access with a firewall.

Crypto Ancienne / `carl` is intended as a practical compatibility layer for old machines. It should not be treated as a full high-security TLS solution.


## Network setup
MicroWeb uses Michael Brutman's [mTCP networking library](http://www.brutmanlabs.org/mTCP/) for the network stack. You will need a DOS packet driver relevant to your network interface. You can read more about configuring DOS networking [here](http://brutmanlabs.org/Dos_Networking/dos_networking.html)

## Build instructions
To build you will need the [OpenWatcom 1.9 C++ compiler](https://sourceforge.net/projects/openwatcom/files/open-watcom-1.9/). 
Run `build.bat` or `rebuild.bat` in `project/DOS` on Windows. On macOS with Wine,
install Watcom in `C:\WATCOM19` in the Wine prefix (default `$HOME/.wine-watcom`)
and run `bash project/DOS/build-wine.sh rebuild` from the repository root.

The version lives in `src/Version.h`. With Python 3 and Git, the wrappers record
the branch, commit and changes to tracked files. A plain `wmake` build uses
`unknown` for Git fields and ignores any old stamp. To include a stamp in a
DOSBox-X build, run `python3 project/DOS/gitinfo.py > src/gitinfo.h` on the host
and pass `gitinfo=-DMW_GIT_INFO` to `wmake` in DOS.

