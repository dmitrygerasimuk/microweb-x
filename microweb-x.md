# MicroWeb-X notes

Подробные заметки по изменениям, которые были сделаны в ветке MicroWeb-X: оптимизации DOS real-mode сборки, поддержка новых форматов/кодировок, исправления UI, диагностика памяти и вспомогательная Windows-сборка.

## Цели

- Удержать браузер работоспособным на реальном DOS-железе, где conventional memory меньше и сильнее фрагментирована, чем в эмуляторах.
- Перенести тяжелые данные страницы и изображений в EMS/XMS/Swap там, где это возможно.
- Сохранить совместимость с низкими видеорежимами: CGA, Hercules, EGA/VGA/VESA.
- Добавить минимальный набор современных HTML-возможностей: PNG, GET forms, hidden inputs, корректное кодирование URL и русский текст.
- Дать удобную диагностику через командную строку, чтобы проблемные страницы можно было разбирать без пересборки.

## GIF decoder

Файлы:
- `src/Image/Gif.cpp`
- `src/Image/Gif.h`
- `src/Image/Decoder.cpp`
- `src/Image/Image.h`

Что сделано:
- LZW-коды читаются через bit buffer, без побитового цикла на каждый входной байт.
- GIF dictionary хранит `first` byte строки, чтобы не ходить по цепочке `prev` при добавлении новых кодов.
- Decode stack вынесен из локального стека функции в объект декодера, чтобы не давить tiny DOS stack.
- Цветовой dithering для 8bpp вынесен в предрасчитанный `colourDitherLUT[16][256]`.
- Для horizontal scaling строится `xScaleBuffer`, чтобы не пересчитывать DDA на каждой строке.
- Non-interlaced vertical scaling переведен с `long`-делений на аккумулятор.
- 8bpp output loop частично развернут по 4 пикселя.
- Добавлен `Image::hasTransparency`, чтобы blit-код мог пропускать проверки прозрачности для непрозрачных изображений.
- Добавлена защита вывода строк GIF: decoder больше не пишет за пределы output image lines, что закрывает падение с `invalid pointer type` на некоторых картинках.
- В `MEMLOG` добавлен trace места использования битого `MemBlockHandle`, поэтому падения вида `invalid-use file=..\..\src\Image\Gif.cpp line=909` теперь локализуются быстро.

Результат:
- GIF быстрее декодируются на DOS.
- Меньше давление на стек.
- Ошибочные/странные GIF не должны портить memory block handles при выходе за границу изображения.

## PNG decoder

Файлы:
- `src/Image/Png.cpp`
- `src/Image/Png.h`
- `src/Image/Decoder.cpp`
- `lib/inflate/inflate.c`
- `lib/inflate/inflate.h`
- `project/DOS/Makefile`
- `project/Windows/Windows.vcxproj`

Что сделано:
- Заглушка PNG с чтением только dimensions заменена начальной реальной реализацией отображения PNG.
- Добавлен DOS-friendly inflate из `lib/inflate`.
- PNG decoder подключен к общему image pipeline рядом с GIF/JPEG.
- DOS-сборка линкует `inflate.c`.
- Windows-сборка тоже теперь линкует `lib\inflate\inflate.c`, иначе `Png.obj` падал на `_inflate_zlib`.

Ограничения:
- Реализация ориентирована на практичные web PNG, а не на полный coverage всех экзотических вариантов PNG.
- Inflate на Windows собирается с предупреждениями MSVC про narrowing `uint16_t -> uint8_t`; они не блокируют сборку.

## CGA / 2bpp rendering

Файл:
- `src/Draw/Surf2bpp.cpp`

Что сделано:
- Для CGA 2bpp добавлены pack tables для упаковки 8bpp image pixels в CGA bytes.
- Fast path для непрозрачных изображений пропускает проверку каждого пикселя на `TRANSPARENT_COLOUR_VALUE`.
- Pack tables сохраняют CGA/composite phase behavior старого кода (`colour | (colour << 4)`), чтобы composite CGA цвета не ломались.
- Исправлялись зависания/ребуты при выборе CGA 320x200 4-colour mode.
- Отдельно проверялось, что VESA-режимы не ломаются от CGA-правок.
- `MemBlockHandle::Get()` для image lines оставлен внутри построчного цикла, так как handle access может менять активный backing storage.

Результат:
- CGA-режим стал запускаться стабильнее.
- Скроллбар и packed rendering стали ближе к исходному поведению, хотя CGA остается самым чувствительным режимом.

## CGA mono / 1bpp rendering

Файл:
- `src/Draw/Surf1bpp.cpp`

Что сделано:
- Добавлен `BlitMonoBits()` с fast paths для совпадающего bit alignment и byte-aligned source.
- Центральные aligned chunks копируются байтами/словами вместо побитового цикла.
- Для DOS добавлены Watcom inline asm helpers:
  - `CopyMonoBytes`: `rep movsw` + хвостовой `rep movsb`.
  - `CopyMonoBytesInvert`: `lodsw/not ax/stosw` + хвостовой byte.
- Для `HLine`, `FillRect`, `InvertRect` полные байты теперь обрабатываются при `count >= 8`, а не только `count > 8`.
- `MemBlockHandle::Get()` намеренно оставлен внутри row loop.

Результат:
- Ускорен монохромный blit.
- Меньше лишней работы при отрисовке 1bpp изображений и UI.

## Progressive image drawing

Файл:
- `src/Nodes/ImgNode.cpp`

Что сделано:
- Исправлен progressive redraw: после создания `croppedContext` blit теперь вызывается именно через него, а не через исходный `context`.

Результат:
- Прогрессивная дорисовка картинок не рисует за пределы clip area.

## EGA / VGA / VESA video handling

Файлы:
- `src/VidModes.cpp`
- `src/DOS/Platform.cpp`
- `src/DOS/SurfVESA.cpp`
- `src/Draw/Surf8bpp.cpp`
- `src/Interface.cpp`

Что сделано:
- EGA 640x350 mono mode больше не использует linear `Format_1BPP` framebuffer path; он переведен на planar EGA renderer.
- Автодетект 64K EGA теперь предлагает 640x200 EGA, а не 640x350 16-colour mode.
- Добавлялся и проверялся VESA 640x400/800x600 path.
- Для VESA/high-color режимов исправлена потеря текста при выделении адресной строки: selection теперь рисуется явными foreground/background цветами, а не только инвертированным прямоугольником.
- Отдельно проверялось, что исправления CGA не регрессируют VESA/VGA.

Результат:
- VESA-режимы снова стабильно открываются.
- Выделенный текст адресной строки читается, а не превращается в сплошной темный блок.

## Data pack assets

Файл:
- `src/DataPack.cpp`

Что сделано:
- Встроенные bitmap assets помечаются как потенциально transparent, чтобы быстрые opaque blit paths не ломали иконки и UI assets.

## Memory diagnostics

Файлы:
- `src/App.cpp`
- `src/App.h`
- `src/Memory/Memory.cpp`
- `src/Memory/MemoryLog.h`
- `src/Memory/MemBlock.cpp`
- `src/Memory/MemBlock.h`
- `src/Memory/LinAlloc.h`

Что сделано:
- Отладка памяти переведена с compile-time define на ключ командной строки.
- Добавлены ключи:
  - `-memlog`
  - `-debugmem`
  - `-debug`
- При включении debug memory log создается `C:\MEMLOG.TXT`, а если не получилось, то `MEMLOG.TXT` в текущей директории.
- Логируются инициализация/сброс/shutdown `MEMBLOCK`, EMS, XMS и `LINALLOC`.
- `MemBlockHandle` теперь проверяет тип handle перед доступом.
- При invalid handle пишется raw dump первых байт handle, тип, conventional pointer, swap position, EMS/XMS поля.
- Добавлен `GetPtrDebug(file, line)`, чтобы видеть место, где впервые пойман неправильный handle.
- Fatal error по `Invalid pointer type` теперь сопровождается диагностикой в `MEMLOG`.

Полезные строки лога:

```text
MEMLOG enabled
MEMBLOCK init useSwap=0 useEMS=1 useXMS=1
EMS init ok pages=...
XMS init ok handle=...
LINALLOC init first=... chunk=...
MEMBLOCK invalid-handle op=get ...
MEMBLOCK invalid-use file=... line=...
LINALLOC fail-new-chunk size=... chunks=... used=...
```

## LinearAllocator chunk size

Файлы:
- `src/Memory/LinAlloc.h`
- `src/App.cpp`
- `src/App.h`

Проблема:
- На эмуляторе страница могла открываться даже с `-noems -noxms`, а на реальном железе падала с `out of memory loading page`.
- Лог показывал, что EMS/XMS почти свободны, а реально падал conventional/far heap:

```text
LINALLOC fail-new-chunk size=56 chunks=4 used=65420
```

Что сделано:
- `LINALLOC` переведен с fixed-size struct chunk на динамический chunk.
- По умолчанию сохранено старое поведение: chunk около 16K.
- Добавлен runtime-ключ для экспериментов на железе:

```bat
MICROWEB -linalloc=8k
MICROWEB -linalloc=8192
MICROWEB -linalloc 8
```

Семантика:
- Числа `1..64` считаются килобайтами.
- Значения ограничены диапазоном `1K..16K`.
- `-linalloc=8k` реально просит у DOS блок около 8K, а не выделяет 16K под капотом.
- В `MEMLOG` видно выбранный размер:

```text
LINALLOC config chunk=8192
LINALLOC init first=... chunk=8192
```

Зачем это нужно:
- На реальном DOS часто трудно найти непрерывный 16K conventional block после загрузки драйверов, packet driver, mouse driver, EMS/XMS manager и сетевого стека.
- 8K/4K chunks дают шанс той же странице пройти дальше без переработки DOM allocator.

Риск:
- Чем меньше chunk, тем больше overhead на служебные заголовки и больше отдельных heap allocation.
- Очень большая одиночная allocation больше выбранного chunk data size не пройдет. Для обычных DOM/node allocations это нормально.

Следующий шаг, если 8K не хватит:
- Переносить часть строк/атрибутов DOM из `pageAllocator` в `MemBlock`, чтобы они уходили в EMS/XMS/Swap.

## Forms and URLs

Файлы:
- `src/Nodes/Form.cpp`
- `src/Nodes/Form.h`
- `src/FormEncoding.h`
- `src/Tags.cpp`
- `src/Parser.cpp`
- `src/URL.h`

Что сделано:
- Реализованы GET forms.
- Поля формы теперь кодируются как query string.
- Добавлены hidden inputs.
- `&amp;` в URL декодируется, чтобы ссылки вида `index.php?a=1&amp;b=2` открывались как `index.php?a=1&b=2`.
- Добавлено percent-encoding для form values:
  - пробел кодируется как `+`;
  - unsafe ASCII и high bytes кодируются как `%XX`;
  - CP1251/8-bit ввод не разваливается при отправке формы.
- Код URL-encoding вынесен в `src/FormEncoding.h`, чтобы его можно было тестировать на хосте без подтягивания всего UI.

Результат:
- Поисковые формы и простые GET-формы начали работать.
- Hidden поля участвуют в submit.
- Ссылки с HTML entity ampersand больше не теряют параметры.

## Cyrillic text and input

Файлы:
- `src/Parser.cpp`
- `src/Parser.h`
- `src/Tags.cpp`
- `src/Font.cpp`
- `assets/Fonts/*`
- `tools/FontGen.cpp`

Что сделано:
- Добавлена начальная поддержка кириллицы.
- Сначала был добавлен режим транслитерации для CP1251/UTF-8 русского текста.
- Транслитерация не удалена и оставлена как fallback/экспериментальный режим:

```bat
MICROWEB -translit
MICROWEB -transliterate
```

- Затем добавлено нормальное отображение кириллицы через CP1251-шрифты.
- Parser умеет распознавать charset:
  - `utf-8` / `utf8`
  - `windows-1251` / `cp1251` / `cp-1251`
  - `cp866` / `ibm866` / `866`
  - latin fallback charsets
- Для DOS-ввода учтен будущий remap CP866 -> page encoding, потому что клавиатурный ввод под DOS обычно приходит в CP866.

Результат:
- Русские страницы стали читабельными при наличии CP1251-шрифтов.
- Можно сравнивать нормальную кириллицу и транслитерацию без пересборки.

## Keyboard/UI navigation

Файлы:
- `src/Interface.cpp`
- `src/KeyCodes.h`
- `src/DOS/DOSInput.cpp`

Что сделано:
- Space scrolls page down.
- Shift+Space scrolls page up.
- Поведение добавлено как browser-like navigation, чтобы не тянуться к scrollbar на старом железе.

Команды:

```text
Space       page down
Shift+Space page up
```

## Dropdown/select mouse handling

Файлы:
- `src/Interface.cpp`
- `src/Nodes/Select.cpp`
- `src/Nodes/Select.h`

Проблема:
- Выпадающий список можно было выбирать стрелками, но клик по тексту option часто проходил сквозь popup в страницу.
- Если под popup была ссылка, клик срабатывал по ссылке, а не по option.

Что сделано:
- `SelectNode` теперь хранит активный dropdown handler.
- `AppInterface::PickNode()` сначала проверяет активный dropdown.
- Пока dropdown открыт, клики внутри popup направляются в него.
- Клик вне popup закрывает dropdown и не пробивает underlying page link.

Результат:
- Клик по тексту option выбирает option.
- Фон страницы больше не имеет приоритет над раскрытым списком.

## Text selection rendering

Файлы:
- `src/Interface.cpp`
- video surface draw paths

Проблема:
- В VESA/high-resolution режимах выделение адресной строки иногда рисовало только инвертированный блок, а текст исчезал.

Что сделано:
- Selection text рисуется явными цветами.
- Инверсия используется как visual background, но текст поверх нее больше не теряется.

Результат:
- URL в адресной строке читается даже при выделении.

## Load/download status

Файлы:
- `src/App.cpp`
- `src/HTTP.cpp`
- `src/Nodes/Status.cpp`

Что сделано:
- Улучшена диагностика статусов загрузки.
- Разделены случаи обычной загрузки страницы и download flow, чтобы статус `Download Complete` не появлялся там, где пользователь просто открыл страницу.
- Download flow больше не пытается показывать отдельную HTML-страницу завершения скачивания. На практике эта страница не обновлялась надежно и оставляла пользователя на старом `Downloading`-экране.
- Итог скачивания теперь пишется в status bar:
  - `Download complete: X in Y.Z sec (N KB/s)`.
- Во время скачивания status bar показывает прогресс и скорость:
  - `Downloading 350 KB/4 MB [300 KB/s]`.
- Добавлен общий расчет скорости через `CalculateTransferSpeedKbps()`, чтобы progress и final status считались одинаково.
- `LoadTask::GetContent()` теперь аккуратно сохраняет `bytesDownloaded`, `contentSize` и `downloadComplete`, даже если mTCP/HTTP уже перевел request в `Stopped`.
- Это важно для file download: `HTTPRequest::ReadData()` может сам вызвать `Stop()` на Content-Length completion, и раньше файл закрывался через `LoadTask::Stop()` раньше, чем `FinishFileDownload()` успевал показать корректный итог.
- `FinishFileDownload()` теперь:
  - закрывает файл;
  - снимает bulk transfer mode;
  - останавливает request;
  - пишет итог в status bar.
- `CancelFileDownload()` больше не создает отдельную страницу отмены, а пишет `Download cancelled` в status bar.

Проверка:
- DOS-сборка проходила через `project\DOS\build.bat`.
- В DOSBox-X после скачивания в status bar стал виден speed/progress и итог, а не только `Loading complete`.

## DOS networking, mTCP cleanup and DNS safe mode

Файлы:
- `src/DOS/Platform.cpp`
- `src/DOS/DOSNet.cpp`
- `src/DOS/DOSNet.h`
- `lib/mTCP/TCPLIB/UTILS.CPP`
- `lib/mTCP/TCPINC/UTILS.H`
- `lib/mTCP/TCPLIB/TIMER.CPP`
- `lib/mTCP/TCPLIB/DNS.CPP`
- `lib/mTCP/TCPINC/DNS.H`

Проблема:
- После нескольких запусков на реальном железе иногда появлялось зависание: приложение переставало реагировать, а на любые клавиши был слышен только писк клавиатурного буфера.
- В `tracecrash.log` было видно, что mTCP успевает поставить interrupt vectors:
  - `int 1b` для Ctrl-Break;
  - `int 23` для Ctrl-C;
  - `int 1c` для timer tick.
- При нормальном выходе в `tracenorm.log` эти векторы возвращались назад.
- При аварийном сценарии после kill/exit следов возврата `1c/1b/23` не было.
- В crash-trace процесс останавливался до первого `chk_key_stat()`, то есть клавиатура, скорее всего, была симптомом: BIOS buffer заполнялся, но приложение еще не дошло до polling input.

Что выяснили по trace:
- Нормальный лог после init входил в main loop и начинал часто дергать `chk_key_stat()`.
- Crash-лог обрывался сразу после ранней инициализации памяти/UI, до первого keyboard poll.
- Это указывало на участок до UI input:
  - network pump;
  - mTCP timer/packet driver;
  - mouse init/poll;
  - ранний render/layout path.
- На железе после правок зависание перестало воспроизводиться, что усилило подозрение на испорченное состояние между сессиями, а не на один конкретный key polling call.

Что изменено в mTCP:
- `Utils::initStack()` теперь сохраняет старый `int 23` handler так же, как уже сохранял `int 1b`.
- `Utils::endStack()` теперь возвращает оба обработчика:
  - `setvect(0x1b, oldCtrlBreakHandler)`;
  - `setvect(0x23, oldCtrlCHandler)`.
- `Timer_start()` получил защиту от повторного hook:
  - если timer уже hooked, функция сразу возвращается.
- Это снижает риск двойной установки `int 1c` при повторной инициализации/нештатном сценарии.

Что изменено в DOS platform shutdown:
- В `src/DOS/Platform.cpp` добавлен общий idempotent cleanup:
  - защищен от повторного вызова через `platformShutdownStarted`;
  - вызывается и из `Platform::Shutdown()`, и из `Platform::FatalError()`;
  - дополнительно зарегистрирован через `atexit()`.
- Порядок cleanup намеренно изменен:
  - сначала `network->Shutdown()`;
  - потом `input->Shutdown()`;
  - затем `pageBlockAllocator.Shutdown()`;
  - затем `video->Shutdown()`.
- Сеть закрывается первой, чтобы mTCP как можно раньше снял packet/timer/Ctrl-C/Ctrl-Break hooks, пока видео/mouse cleanup еще не успели зависнуть или испортить окружение.
- Это особенно важно для DOSBox и реального DOS, где оставленный `int 1c` handler после выхода может ломать следующий запуск.

DNS safe mode:
- После cleanup-fix DOSBox начал стабильно работать и с обычным DNS, и с safe DNS.
- Для диагностики оставлен ключ:

```bat
MICROWEB -dnssafe
MICROWEB -dnsconservative
```

- В safe mode DNS не отключается.
- Меняется только поведение `Dns::sendRequest()`:
  - обычный режим mTCP после первого `Udp::sendUdp()` может крутить внутренний ARP/packet spin до `DNS_INITIAL_SEND_TIMEOUT`;
  - safe mode запрещает этот initial send spin и возвращает управление в общий browser/network pump.
- Это делает DNS resolve немного медленнее, но помогает проверить гипотезу, что проблема в агрессивном внутреннем DNS/ARP цикле.
- В нормальном режиме поведение mTCP сохранено.

Практические выводы:
- Если после падения/kill следующий запуск странно ломает DNS, keyboard или packet driver, первым делом проверять возврат `1c/1b/23` в trace.
- `-dnssafe` полезен как диагностический режим для DOSBox/SLIRP/нестабильных packet driver setup.
- Если проблема исчезает только с `-dnssafe`, значит вероятен конфликт в DNS initial ARP send loop.
- Если проблема исчезает и без `-dnssafe`, как произошло после cleanup-fix, значит первичным был не DNS, а грязное состояние interrupt vectors между сессиями.

## HTTP redirects and header stalls

Файлы:
- `src/HTTP.cpp`
- `src/HTTP.h`

Проблема:
- На DOSBox-X/WebOne удалось поймать зависание страницы на `Connecting to server` / `Receiving headers`.
- В `NETSTAT` было видно, что первый запрос к `http://lib.ru/win/` отправил `GET`, но не получил status line.
- Повторное открытие того же URL сразу получало `HTTP/1.1 200 OK`, а эталонная старая сборка проходила этот участок быстро.
- Отдельно проверялся redirect path: `301/302` мог быть не первопричиной конкретного зависания, но в коде были риски вокруг длинного `Location:`.

Что изменено:
- Добавлен лимит redirect chain: `MAX_HTTP_REDIRECTS = 8`.
- Redirect-follow теперь сохраняет счетчик только внутри цепочки, но сбрасывает его на новый внешний `HTTPRequest::Open()`.
- Добавлен `NETSTAT`-лог redirect:

```text
redirect code=... from="..." to="..." method=... nextMethod=... truncated=0
redirect-limit count=... code=... from="..." to="..."
```

- `Location:` больше не строится через небезопасный промежуточный `URL::GenerateFromRelative()` с unbounded `strcpy`.
- Для redirect добавлен bounded URL builder; если результат не помещается в `MAX_URL_LENGTH`, запрос не продолжается на обрезанный URL, а возвращает ошибку:

```text
Redirect URL too long
```

- Добавлен узкий one-shot retry для GET header stall:
  - только когда headers уже отправлены;
  - только если еще не пришел ни один байт response/status line;
  - только один раз;
  - timeout retry path сейчас 7 секунд.
- При срабатывании пишется:

```text
header-stall-retry count=1 url="..." ticks=...
```

Проверка:
- `project\DOS\build.bat` проходит без полного rebuild.
- Host tests проходят через `tests\build.bat && tests\run.bat`.
- В DOSBox-X повторный прогон с WebOne/NETSTAT после фикса был стабильным.

## Windows build

Файлы:
- `project/Windows/Windows.vcxproj`
- `src/App.h`
- `src/Windows/Platform.cpp`
- `src/Windows/WinNet.h`
- `src/Windows/WinNet.cpp`
- `src/Windows/WinVid.h`
- `src/Windows/WinInput.h`

Что сделано:
- Windows-сборка починена после добавления PNG/inflate.
- `lib\inflate\inflate.c` добавлен в `Windows.vcxproj`.
- Исправлен конфликт `winsock.h` и `WinSock2.h`:
  - перед `windows.h` задается `WIN32_LEAN_AND_MEAN`;
  - в `src/Windows/Platform.cpp` `WinSock2.h` подключается до `windows.h`.
- Windows Debug Win32 сборка проверена через MSBuild.

Команда проверки:

```bat
"C:\Program Files\Microsoft Visual Studio\2022\Community\Msbuild\Current\Bin\MSBuild.exe" project\Windows\Windows.vcxproj /p:Configuration=Debug /p:Platform=Win32 /m
```

Текущий статус совместимости:
- Windows 10/11: ожидаемо работает.
- Windows 7/8/8.1: вероятно работает при наличии нужного MSVC runtime.
- Windows XP: текущая `v142`/modern SDK сборка, скорее всего, не запустится.
- Windows 98: практически точно нет без отдельной старой toolchain/ANSI WinAPI конфигурации.

## Host tests

Файлы:
- `tests/TestMain.cpp`
- `tests/build.bat`
- `tests/run.bat`
- `src/FormEncoding.h`
- `.gitignore`

Что сделано:
- Добавлен маленький host-side test runner под Open Watcom NT target.
- Тесты можно гонять на хосте без DOSBox и без запуска браузера.
- В `.gitignore` добавлены `tests/*.exe`.

Команда:

```bat
tests\run.bat
```

Покрытые сценарии:
- URL cleanup декодирует `&amp;`.
- Relative URL декодирует `&amp;`.
- Relative path cleanup для `..\file.html`.
- Form URL encoding для пробелов и ASCII-symbols.
- Form URL encoding для CP1251/high bytes.

Текущий успешный вывод:

```text
PASS url clean decodes amp
PASS relative url decodes amp
PASS relative url path cleanup
PASS form url encoding
PASS form url encoding cp1251
All tests passed
```

## DOS build verification

Основная DOS-сборка проверялась через Watcom 1.9:

```bat
cd project\DOS
wmake.exe -a
```

Окружение:

```bat
set PATH=c:\watcom19\binnt;%PATH%
set INCLUDE=c:\watcom19\h
set WATCOM=c:\watcom19
set EDPATH=c:\watcom19\eddat
set WIPFC=c:\watcom19\wipfc
set LIBDOS=c:\watcom19\lib286\dos;c:\watcom19\lib286
```

Типичные предупреждения, которые уже встречались и не блокировали сборку:
- `Parser.cpp`: unreachable code.
- `Interface.cpp`: unreachable code.
- `DOSNet.cpp`: no reference to `__static_assert`.
- `Surf8bpp.cpp` / `SurfVESA.cpp`: unused `edge`.
- `Surf1512.cpp`: unused `SetBorderColour`.

## Useful runtime flags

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
MICROWEB -linalloc 8
MICROWEB -netlegacy
MICROWEB -pagedrain
MICROWEB -netstats
MICROWEB -downloadstats
MICROWEB -bulkpump=8k
MICROWEB -dnssafe
MICROWEB -dnsconservative
```

Практичные комбинации для железа:

```bat
MICROWEB -memlog -linalloc=8k
MICROWEB -memlog -linalloc=4k
MICROWEB -memlog -noems -noxms
MICROWEB -memlog -useswap
MICROWEB -bootlog -nomouse
MICROWEB -bootlog -nonet
MICROWEB -bootlog -dnssafe
MICROWEB -netstats -pagedrain
MICROWEB -netstats -netlegacy
```

## Known follow-ups

- Перенести больше DOM strings/attributes из `pageAllocator` в `MemBlock`, если реальное железо все еще упирается в `LINALLOC fail-new-chunk`.
- Добавить UI-настройку кодировки/транслитерации вместо только command-line flags.
- Доделать CP866 input remap для DOS-ввода.
- Расширить host tests: URL parser, HTML entities, charset detection, form submit, simple layout invariants.
- Добавить минимальные image decoder tests на маленьких GIF/PNG fixtures.
- Отдельно протестировать CGA 320x200 4-colour на реальном железе и нескольких эмуляторах.
- При желании сделать отдельную legacy Windows-конфигурацию для XP, но текущая Windows-сборка на это не рассчитана.

## 2026-05-24 TJpgDec JPEG path

- Applied `lib/tjpgdec/fix.patch` manually to `lib/tjpgdec/src/tjpgd.c`.
- Replaced the old in-tree JPEG decoder implementation with a TJpgDec-backed adapter.
- The adapter keeps the existing `ImageDecoder` push API, stores incoming JPEG bytes in 1 KiB `MemBlock` chunks, and exposes them to TJpgDec through `jd_prepare`/`jd_decomp` input callbacks.
- JPEG dimensions are taken from `jd_prepare`; full decode uses TJpgDec scaling (`scale` 0..3) and maps RGB888 callback rectangles into MicroWeb 8bpp or 1bpp image lines.
- Added `Tjpgd.obj` to the DOS Makefile and `MicroWeb.lnk`.
- Debug breadcrumbs go to `MEMLOG.TXT` when `-debug`, `-debugmem`, `-memlog`, or `-bootlog` enables `MemoryDebugLog`.
- Verified with `project/DOS/build.bat`; Open Watcom 1.9 build and DOS overlay link completed.

## 2026-05-24 JPEG surface follow-up

- `logs/320CGM.TXT` showed a CGA crash in `Surf2bpp.cpp` after `JPEG decode ok`: the 2bpp blitter kept an EMS pointer to the image line-handle table while mapping image pixel rows. On real EMS page frames that pointer can become stale and read pixel bytes as `MemBlockHandle` values.
- Fixed `Surf2bpp` to remap the image line-handle table for every output row before reading the row handle.
- Added a VESA 8bpp fast path for non-transparent images: copy whole spans with `memcpy`, splitting only at VESA bank boundaries, instead of calling `VESAPtr::Set()` per pixel. This should matter most for large JPEGs.
- Verified again with `project/DOS/build.bat`; build completed with the existing `SurfVESA.cpp` unused `edge` warning.

## 2026-05-24 JPEG decode status and direct output

- Added a visible `Decoding JPEG...` status before the final blocking TJpgDec decode pass. The status bar redraws immediately via the existing status node redraw path.
- Added a direct JPEG output path for `decompWidth == outputImage->width && decompHeight == outputImage->height`, avoiding per-pixel source coordinate divisions in the common 1:1 decode case.
- Verified with `project/DOS/build.bat`; DOS overlay link completed.
- Follow-up: `Node::Redraw()` now refreshes the software mouse immediately after `ShowMouse()`. This keeps the cursor visible during the blocking JPEG decode that follows the status redraw.
- Tried JPEG colour channel LUTs for RGB+dither -> palette mapping, but dropped the static table because it made the DOS build too fat. Kept the smaller x-scale lookup table for scaled output up to 1024 pixels wide, avoiding per-pixel source-X division for large scaled JPEGs.
- Verified after dropping the JPEG LUT with `project/DOS/build.bat`; `project/DOS/MicroWeb.exe` is 336528 bytes.

## 2026-05-25 no-FPU / no-emu87 DOS build

Goal for this pass:
- Build `MicroWeb.exe` for DOS/Open Watcom 1.9 without pulling `emu87.lib`, `math87l.lib`, `8087` startup/emulator code, or scanf floating-point support into the binary.
- Keep the changes narrow and DOS-friendly: no large refactor, no new runtime allocation, no modern C++.

Initial branch state:
- Branch: `feat-no-fpu`.
- `git status` was clean before edits.
- Recent log head was JPEG-related work:
  - `296bbf9 Show JPEG dimensions with noimages`
  - `fc6cd3d Use TJpgDec for JPEG decoding`
  - `2476505 add tjpgdec lib@`

### Removed `sscanf` from MicroWeb and mTCP TCPLIB path

The first suspect was `sscanf`, because Watcom can pull large formatted-input runtime support and floating-point related code through scanf-family helpers.

Replaced these call sites with small local parsers:
- `src/HTTP.cpp`
  - HTTP response status line parsing now uses `ParseHTTPStatusCode()`.
  - Replaces `sscanf(s, "%3d", &responseCode)`.
- `src/Parser.cpp`
  - CSS colour parsing now uses `HexDigitValue()`, `ParseHexByte()`, and `ParseHexNibble()`.
  - Replaces `#RRGGBB` / `#RGB` parsing through `sscanf`.
- `lib/mTCP/TCPLIB/DNS.CPP`
  - Numeric DNS input and hosts-file IP parsing now use a tiny local `parseIpv4Address()`.
- `lib/mTCP/TCPLIB/UTILS.CPP`
  - mTCP config parsing now uses small local helpers:
    - `parseUnsignedDecimal()`
    - `parseUnsignedHex()`
    - `parsePrefixedHex()`
    - `parseWord()`
    - `parseIpv4Address()`
    - `parseParenUnsignedLong()`
  - Covers packet interrupt, hostname, IP/netmask/gateway/nameserver, domain, hosts filename, MTU, DHCP timestamp/lease fields, and `DEBUGGING=0x...`.
- `lib/mTCP/TCPLIB/UNICODE.CPP`
  - Unicode translation table loading now uses `parseHexToken()` instead of `sscanf(lineBuffer, "%x %x", ...)`.

After this step:
- `rg -n "\bsscanf\s*\(" src lib/mTCP/TCPLIB` returned no matches.
- Full repo still has `sscanf` in standalone mTCP apps/tools, but those are not linked into MicroWeb:
  - `lib/mTCP/APPS/...`
  - `lib/mTCP/UTILS/PATCH.CPP`

### First rebuild after removing `sscanf`

Command:

```bat
cd project\DOS
rebuild.bat
```

Result:
- DOS build completed.
- `project/DOS/MicroWeb.exe` size after this stage: `334128` bytes.
- `project/DOS/map.map` still showed FPU/emulator symbols:
  - `c:\watcom19/lib286/dos\emu87.lib`
  - `c:\watcom19/lib286\math87l.lib`
  - `__init_8087_emu`
  - `__8087`
  - `___EFG_scanf`

Conclusion:
- Removing `sscanf` was necessary but not sufficient.

### Found TJpgDec as the remaining FPU source

Binary search via object/string scan showed the real remaining anchor:

```bat
rg -a -n "__init_87|__8087|__CHP|FJSRQQ|FIWRQQ" project\DOS -g "*.obj" -g "*.exe"
```

It pointed at:
- `project/DOS/Tjpgd.obj`

The Makefile was compiling C-only objects differently from the C++ objects:
- C++ objects used `-fpc -D__NO_87`.
- `Tjpgd.obj` and `Inflate.obj` were built with `wcc` without those no-FPU flags.

Changed `project/DOS/Makefile`:
- `Inflate.obj` now builds with `-fpc -D__NO_87`.
- `Tjpgd.obj` now builds with `-fpc -D__NO_87`.

After rebuilding:
- `emu87.lib` and `math87l.lib` disappeared from the map.
- `FJSRQQ`, `FIWRQQ`, `FIDRQQ`, `FISRQQ`, `__CHP`, and `__init_87_emulator` disappeared from OBJ/EXE scans.
- `MicroWeb.exe` size dropped to `327136` bytes.

### Removed compile-time floating literals from TJpgDec

Even with `-fpc -D__NO_87`, `Tjpgd.obj` still contained Watcom float conversion/math helper references:
- `__I4FD`
- `__FDM`
- `__FDI4`

Cause:
- `lib/tjpgdec/src/tjpgd.c` had compile-time floating literals in fixed-point tables and colour conversion constants, for example:
  - `(uint16_t)(1.38704*8192)`
  - `(int32_t)(1.41421*4096)`
  - `(int)(1.402 * CVACC)`

Fix:
- Replaced TJpgDec floating expressions with precomputed integer fixed-point constants.
- `Ipsf[64]` now stores the already-computed `value * 8192` integer table.
- IDCT constants now use integers:
  - `M13 = 5792`
  - `M2 = 4433`
  - `M4 = 10703`
  - `M5 = 7568`
- YCbCr conversion constants now use integer values for both Watcom 16-bit and wider-int builds:
  - for `CVACC == 128`: `179`, `44`, `91`, `226`
  - for `CVACC == 1024`: `1435`, `352`, `731`, `1814`

This preserves the same fixed-point algorithm, but avoids asking Watcom to evaluate floating-point constants in the DOS build.

### Final verification

Command:

```bat
cd project\DOS
rebuild.bat
```

Result:
- Open Watcom 1.9 DOS build completed.
- `project/DOS/MicroWeb.exe` final size: `320560` bytes.
- `project/DOS/map.map` final size: `248826` bytes.

Checks that returned no matches:

```bat
rg -n -i "emu87|math87|8087|__87|__I4FD|__U4FD|__FDA|__FDM|__FDD|__FDI4|__FDU4|__RDI4|__RDU4|__CHP|FJSRQQ|FIWRQQ|FIDRQQ|FISRQQ|__init_87_emulator|sscanf|\bscanf\b" project\DOS\map.map
rg -a -n "__I4FD|__U4FD|__FDA|__FDM|__FDD|__FDI4|__FDU4|__RDI4|__RDU4|__CHP|FJSRQQ|FIWRQQ|FIDRQQ|FISRQQ|__init_87_emulator" project\DOS -g "*.obj" -g "*.exe"
rg -n "\bsscanf\s*\(" src lib\mTCP\TCPLIB lib\tjpgdec\src project\DOS\Makefile
```

Existing non-blocking Watcom warnings still appear:
- `Parser.cpp`: unreachable code.
- `Interface.cpp`: unreachable code.
- `DOSNet.cpp`: no reference to `__static_assert`.
- `Surf8bpp.cpp` / `SurfVESA.cpp`: unused `edge`.
- `Surf1512.cpp`: unused `SetBorderColour`.

### Files touched in this pass

- `src/HTTP.cpp`
- `src/Parser.cpp`
- `lib/mTCP/TCPLIB/DNS.CPP`
- `lib/mTCP/TCPLIB/UTILS.CPP`
- `lib/mTCP/TCPLIB/UNICODE.CPP`
- `lib/tjpgdec/src/tjpgd.c`
- `project/DOS/Makefile`
- `project/DOS/map.map`

Note:
- `project/DOS/map.map` is tracked and changed because it is regenerated by the DOS build. Decide at commit time whether to include it in the no-FPU commit or keep generated map updates separate.

## JPEG fast palette and TJpgDec tuning

### Runtime behaviour

The JPEG palette path is now optimized for slow DOS targets:
- Fast JPEG palette mapping is enabled by default.
- `-jpegfast` / `-jpgfast` keep the fast default explicitly.
- `-jpegbest` / `-jpgbest` restore the previous higher-quality colour dithering path.

The fast path avoids the colour dither offset on 8bpp output and maps RGB332 directly through the palette LUT. 1bpp/monochrome output keeps the existing grey dither path.

### Timing and diagnostics

JPEG decode now logs timing data when the existing debug logs are enabled:
- `prepMs`
- `decodeMs`
- `totalMs`
- `JD_FASTDECODE`
- `JD_TBLCLIP`
- `palettefast`

`-netstats` also receives `jpeg-decode` records for successful and cancelled decodes.

### Scaling and output fixes

The scaled JPEG output path now:
- hoists common output state out of inner loops;
- uses the precomputed X scale table when possible;
- falls back to an incremental DDA-style X step instead of per-pixel division;
- uses ceil-style output bounds to avoid missing columns/rows between MCU rectangles.

This fixed the visible vertical/horizontal stripe artifacts that appeared on downscaled JPEG output.

### TJpgDec DOS-specific tuning

TJpgDec is now treated as a fixed Open Watcom 16-bit DOS target instead of a generic 16/32-bit library in the hot output path:
- YCbCr conversion constants are hardcoded for the 16-bit integer path.
- Runtime `sizeof(int)` selection was removed from `mcu_output`.
- `/ 128` colour conversion divisions were replaced with `>> 7`.
- The DC-only block descale uses `>> 8`.
- `JD_FASTDECODE`-dependent branches in a few hot spots are selected at compile time.
- `JpegDecoder::WorkAreaSize` accounts for TJpgDec work area growth when experimenting with `JD_FASTDECODE` levels.

Log comparison from the DOS test runs:
- `JPGTIMEN.TXT`: `28947 ms` summed JPEG decode time.
- `JPGFASTN.TXT`: `26637 ms`, about `2310 ms` faster with the fast palette path.
- `JPGNEWN.TXT`: `26531 ms`, about `106 ms` faster after the 16-bit TJpgDec micro-tuning.

`JD_FASTDECODE=2` was tested after increasing the work area, but it did not pay for itself on this target, so the default remains the smaller work-area configuration.

### Disassembly target

`project/DOS/Makefile` now includes `Tjpgd.obj` in the `disasm` recipe:
- generates `Tjpgd.asm`;
- copies `lib/tjpgdec/src/tjpgd.c` as `Tjpgd.c`.

The generated `project/DOS/disasm` directory remains ignored by git.

## JPEG YCbCr lookup and native output experiment

Added another JPEG optimization pass for testing:
- TJpgDec now builds small runtime YCbCr conversion tables:
  - `CrToR[256]`
  - `CbToB[256]`
  - `CbToG[256]`
  - `CrToG[256]`
- This removes the per-pixel colour conversion multiplies from `mcu_output`.
- Table cost is about 1.5 KB of static DOS data.

Added runtime TJpgDec output modes:
- `JD_OUT_RGB888` keeps the previous RGB888 callback buffer.
- `JD_OUT_GRAY8` outputs one byte per pixel for monochrome image targets.
- `JD_OUT_RGB332` outputs one byte per pixel for the fast JPEG palette path.

MicroWeb-X currently uses native output conservatively:
- 1bpp targets use `JD_OUT_GRAY8`.
- fast palette JPEGs use `JD_OUT_RGB332` only when TJpgDec scale is `0` or `3`.
- TJpgDec scale `1` and `2` still use RGB888 so the existing RGB averaging path remains correct.

Build check:

```bat
cd project\DOS
build.bat
```

Result:
- Open Watcom DOS build completed.
- Rebuilt `Jpeg.obj`, `Tjpgd.obj`, and linked `MicroWeb.exe`.

## Image loading follow-up: same-host priority, JPEG edge cases, manual pump

Follow-up testing in DOSBox and on real hardware found two separate classes of missing images:
- some off-host images could be skipped after same-host image priority once page layout had already finished;
- some downloaded JPEG files were complete on the wire but failed in the decoder.

### Image scan after same-host priority

When layout is finished, the fallback image scan now restarts from the document root instead of continuing only after the last loaded node.
This keeps the same-host priority behavior but prevents earlier off-host images from starving permanently.

This fixed the oldavista case where external badge images were skipped after same-host images had already been loaded.

### JPEG parser compatibility

`tjpgd` now accepts valid zero-payload JPEG segments such as an empty `COM` marker with length `2`.
The parser still keeps explicit minimum-length checks for segments that need payload:
- `SOF0`
- `DRI`
- `SOS`

This fixed baseline `SOF0` JPEGs seen in the `computercloset.org` logs, including:
- `TI_99-4A.jpg`
- `Apple_II.jpg`

Progressive JPEGs (`SOF2`) are still unsupported by the current tiny JPEG decoder and continue to fail as unsupported format. The logs identify these separately from network failures.

### JPEG/netstats diagnostics

JPEG decode failures now emit a `-netstats` line:

```text
jpeg-decode result=error code=... bytes=... prepared=... eoi=...
```

This avoids confusing fully downloaded but undecodable images with transport problems.

### Manual network pump debug key

Added a temporary debug hook on `F7`.
Pressing `F7` calls the normal `PumpNetwork()` helper once.

When `-netstats` is enabled it also logs:

```text
manual-pump ticks=... pageBusy=... contentBusy=...
```

This is intended for checking whether manual network updates affect stalls or delayed progress on real hardware.

Build check:

```bat
cd project\DOS
rebuild.bat
```

Result:
- Open Watcom DOS build completed.
- Rebuilt and linked `MicroWeb.exe`.
