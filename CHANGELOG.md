# Changelog

## [0.1.0-rc1] - 2026-05-28

First release candidate of MicroWeb-X. Version 0.1.0 based on Microweb 2.1  

This release focuses on making MicroWeb-X more practical on real DOS hardware: better image support, lower conventional-memory pressure, more robust networking, improved UI input, Cyrillic text support, and stronger diagnostics for debugging difficult pages.

### Highlights

- Added practical PNG decoding support.
- Replaced the old JPEG path with a TJpgDec-based decoder.
- Significantly optimized GIF, PNG, JPEG, CGA, monochrome, and VESA drawing paths for DOS.
- Added experimental HTTPS support through Crypto Ancienne (`CRYPTO_PROXY`).
- `http://` requests may use `HTTP_PROXY`; `https://` requests may use `CRYPTO_PROXY`.
- Reduced conventional-memory pressure through allocator tuning, OOM tracking, and allocator trimming.
- Improved real-hardware stability around DOS networking, mTCP cleanup, stalled reads, downloads, and packet-driver edge cases.
- Added basic modern web features: GET forms, hidden inputs, URL/form encoding fixes, cookies/redirect improvements, and HTML entity handling in URLs.
- Added Cyrillic rendering support with charset detection and optional transliteration fallback.
- Improved mouse, keyboard, dropdown, context menu, scrolling, and text field behaviour.
- Added memory, image, network, download, and build diagnostics useful for DOS hardware testing.
- Removed DOS FPU runtime dependencies from the Open Watcom build.
- Restored and maintained Windows build compatibility for the current codebase.

### Images and Rendering

- Added initial PNG image decoding and integrated it into the common image pipeline.
- Added TJpgDec-based JPEG decoding with native output paths, fast palette output, decode cancellation, dimension probing, and decode diagnostics.
- Optimized GIF decoding with faster LZW bit reading, dictionary improvements, safer output clamping, reduced stack pressure, and faster scaling/dithering paths.
- Optimized PNG and inflate hot paths, including faster sample scaling and Huffman decode lookup paths.
- Optimized JPEG palette mapping, scaling, and fixed-point hot paths for slow DOS targets.
- Improved CGA, monochrome, EGA/VGA/VESA rendering paths, including packed blits, pixel-phase preservation, VESA copy/fill experiments, and safer progressive image clipping.
- Fixed image decoder teardown, PNG buffer cleanup, JPEG edge cases, GIF output bounds, and several image loading regressions.

### Memory and Stability


- Reworked the linear page allocator to use configurable dynamic chunks. Default chunk is 8k now.
- Added runtime allocator tuning with `-linalloc=8k`, `-linalloc=4k`, and related forms.
- Made allocator errors sticky until reset so page-level OOM cannot be missed.
- Trimmed excess allocator chunks after OOM or unusually large pages to return conventional heap to later PNG/JPEG temporary allocations.
- Made layout abort safely on page allocator OOM and avoid starting image loading from incomplete layout state.
- Added stronger memory diagnostics for allocator state, chunk usage, waste, invalid memory block handles, and OOM paths.
- Hardened memory block handles and improved crash localization through debug call-site logging.

### Networking and Downloads

- Added experimental HTTPS support through Crypto Ancienne (`CRYPTO_PROXY`).
- `http://` requests may use `HTTP_PROXY`; `https://` requests may use `CRYPTO_PROXY`.
- HTTPS is handled by an external `carl` proxy, while MicroWeb-X sends a normal plaintext HTTP proxy request with an absolute `https://` URL.
- Improved proxy handling by keeping the original target host for `Host:` headers and cookies.
- Improved handling of unknown-length page responses to avoid hangs when a proxy/server omits `Content-Length` and does not close cleanly.
- Added redirect diagnostics, an 8-hop redirect limit, and bounded `Location:` URL generation to avoid memory corruption on long redirects.
- Added a one-shot GET header-stall retry for requests that send headers but receive no HTTP status line.
- Improved DOS networking stability around stalled reads, TCP receive windows, download pumping, and fragmented transfers.
- Improved mTCP cleanup and shutdown behaviour, including safer interrupt-vector restoration and protection against dirty state between runs.
- Added DNS safe/conservative mode for diagnosing packet-driver or ARP/DNS stalls. Remove later.
- Added network idle, legacy, pagedrain, bulk pump, and manual pump diagnostic modes. Remove pagedrain later.
- Improved download progress, speed reporting, completion/cancellation status, and separation between page loads and file downloads.
- Improved image loading order so same-host prioritization no longer starves earlier off-host images.
- Added optional network statistics and release-build guards for network debug logging.

### HTML, Forms, URLs, and Text

- Added GET form submission support.
- Added hidden input submission.
- Added percent-encoding for form values, including unsafe ASCII and high bytes.
- Fixed `&amp;` handling in URLs.
- Improved Wiby-style form submission, redirects, and cookie handling.
- Added optional legacy HTML list autoclose support.
- Added Cyrillic support with charset detection for UTF-8, CP1251, CP866, and fallback encodings.
- Added optional Cyrillic transliteration mode.
- Fixed CP1251 rendering paths and prepared groundwork for future CP866 DOS input remapping.

### UI and Input

- Added browser-like keyboard scrolling with `Space` and `Shift+Space`.
- Added third mouse button scrolling and mouse chord scrolling.
- Changed quit shortcuts to more generic DOS-friendly combinations such as `Alt+X`, `Ctrl+X`, and `F10`.
- Added Exit hint.
- Improved dropdown/select mouse handling so popup clicks no longer pass through to page links.
- Improved text field and textarea boundary behaviour.
- Improved context menu input, placement, redraw damage handling, and download action.
- Fixed scroll behaviour and preserved the stable cross-platform scroll path.
- Fixed address-bar/text-selection visibility in VESA and high-colour modes.

### Build, Tests, and Tooling

- Removed DOS FPU/emulator runtime dependencies from the Open Watcom build.
- Replaced floating-point constants in TJpgDec with fixed integer constants.
- Fixed Windows build compatibility for PNG/inflate, TJpgDec, MemoryLog, and `CLOCKS_PER_SEC`.
- Added host-side tests for URL cleanup and form encoding.
- Added disassembly build target support for hot-path investigation.
- Added ignore rules for PVS-Studio, Windows release artifacts, and generated disassembly outputs.
- Added and cleaned up debug/release build switches for memory, network, and image diagnostics.

### Useful Runtime Flags

```bat
MICROWEB -noimages
MICROWEB -dumppage
MICROWEB -invert
MICROWEB -useswap
MICROWEB -noems
MICROWEB -noxms
MICROWEB -memlog
MICROWEB -debugmem
MICROWEB -debug
MICROWEB -translit
MICROWEB -transliterate
MICROWEB -linalloc=8k
MICROWEB -linalloc=4k
MICROWEB -netlegacy
MICROWEB -pagedrain
MICROWEB -netstats
MICROWEB -downloadstats
MICROWEB -bulkpump=8k
MICROWEB -dnssafe
MICROWEB -dnsconservative
```

### Practical Hardware Test Combinations

```bat
MICROWEB -memlog -linalloc=16k
MICROWEB -memlog -linalloc=4k
MICROWEB -memlog -noems -noxms
MICROWEB -memlog -useswap
MICROWEB -bootlog -nomouse
MICROWEB -bootlog -nonet
MICROWEB -bootlog -dnssafe
MICROWEB -netstats -pagedrain
MICROWEB -netstats -netlegacy
```

### Known Limitations

- JPEGs are hard for 8086/286, even with optimizations.
- PNG support targets practical web PNGs, not full coverage of every uncommon PNG variant.
- Progressive JPEG is unsupported.
- Cyrillic support works, but charset/transliteration still needs UI-level controls.
