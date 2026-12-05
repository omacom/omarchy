# Zrzuty ekranu i nagrywanie

Wszystko, co możesz przechwycić z ekranu, wisi na klawiszu Print Screen. Sam klawisz robi zdjęcie, a modyfikatory robią nagranie, kolor albo tekst wewnątrz obszaru. Jeśli Twoja klawiatura w ogóle nie ma klawisza Print Screen, `Super + Ctrl + Alt + C` robi ten sam zrzut ekranu, a `Super + Ctrl + C` otwiera cały zestaw jako menu.

| Skrót klawiszowy | Funkcja |
| ------ | -------- |
| `Print Screen` | Zrzut ekranu |
| `Super + Ctrl + Alt + C` | Zrzut ekranu |
| `Alt + Print Screen` | Nagrywanie ekranu (lub zatrzymanie trwającego nagrania) |
| `Super + Shift + Ctrl + Alt + C` | Nagrywanie ekranu bez dźwięku, z pominięciem menu (naciśnij ponownie, aby zatrzymać) |
| `Super + Print Screen` | Próbnik kolorów |
| `Super + Ctrl + Print Screen` | Wyodrębnij tekst z obszaru |
| `Super + Ctrl + C` | Menu przechwytywania |
| `Super + Ctrl + .` | Transkoduj obraz lub wideo |

## Zrzuty ekranu

Naciśnij `Print Screen` (lub `Super + Ctrl + Alt + C`), a Omasnap przechwyci monitor z fokusem, zanim pojawi się jego nakładka, więc nic nie przesunie się pod Tobą, gdy celujesz. Przeciągnij dowolny obszar, kliknij okno, aby je przechwycić, lub kliknij pustą przestrzeń, aby przechwycić cały monitor. Naciśnij `S` przed rysowaniem, aby przechwycić przewijany obszar. Zmieniłeś zdanie? Naciśnij ten sam klawisz ponownie, aby zamknąć Omasnap.

Po wybraniu obszaru Omasnap zapisuje przechwycenie, kopiuje je do schowka i pokazuje powiadomienie z jego miniaturką, tak jak robi to zapisane nagranie ekranu. Wybierz Open, aby wyświetlić zapisany zrzut w przeglądarce obrazów, lub Edit, aby dodać do niego adnotacje.

Edytor adnotacji potrafi rysować strzałki, linie, kształty, podświetlenia, ponumerowane znaczniki, tekst i bezpieczne redakcje; przycinać lub wycinać część obrazu; wykonywać OCR na jego tekście; oraz dodawać tło. W edytorze naciśnij `Enter`, aby skopiować i zapisać gotowy PNG, `Ctrl + C`, aby skopiować bez zapisywania, lub `Ctrl + S`, aby zapisać bez kopiowania.

Zapisane zrzuty ekranu trafiają domyślnie do `~/Pictures/Screenshots`, pod nazwą taką jak `screenshot-2026-08-13_14-22-05-firefox.png`. Ustaw `OMASNAP_SCREENSHOT_DIR`, aby użyć innego katalogu — zobacz [FAQ](46-faq.md), gdzie umieszczać zmienne środowiskowe sesji. Omasnap tworzy katalog, gdy zapisuje pierwszy zrzut. Ustaw `[output] autosave = false` w `~/.config/omasnap/omasnap.conf`, aby wyłączyć automatyczne zapisywanie; przechwycenia są wtedy tylko kopiowane i pokazywane w podglądzie przez 7 sekund, który możesz utrzymać na ekranie przyciskiem przypięcia lub `Ctrl + P`.

Z terminala `omarchy screenshot` otwiera tę samą nakładkę, a możesz wybrać jej tryb startowy: `omarchy capture screenshot region`, `windows`, `fullscreen` lub `scroll`. Drugi argument `copy` lub `save` wysyła zrzut prosto do tego miejsca docelowego. Aby edytować przed wyjściem, użyj `omarchy screenshot --editor=overlay` dla edytora pełnoekranowego lub `omarchy screenshot --editor=window` dla osobnego okna.

### Obsługa selektora z klawiatury

Gdy selekcja jest otwarta, w ogóle nie musisz używać myszy:

| Klawisz | Funkcja |
| --- | -------- |
| `S` | Przełącz tryb przewijanego obszaru |
| `Super + Arrow keys` | Poruszaj się między oknami w trybie Window |
| `Return` | Przechwyć podświetlone okno |
| `Ctrl + A` | Przechwyć cały monitor z fokusem |
| `R` | Przywróć ostatni obszar narysowany w tej sesji |
| `Esc` | Zamknij Omasnap |

Te powiązania istnieją tylko, gdy Omasnap jest otwarty, więc nie mogą kolidować z niczym w Twojej własnej konfiguracji.

## Nagrywanie ekranu

`Alt + Print Screen` otwiera _Trigger > Capture > Screenrecord_, które pyta, co chcesz mieć na ścieżce dźwiękowej: brak dźwięku, dźwięk pulpitu, pulpit plus mikrofon lub pulpit plus mikrofon plus kamerę internetową. Ta ostatnia opcja pojawia się tylko, jeśli faktycznie masz podłączoną kamerę. Wybierz jedną, a selektor nagrywania Omarchy pozwoli Ci przeciągnąć obszar lub kliknąć okno albo monitor. Aby pominąć menu i od razu nagrywać bez dźwięku, naciśnij `Super + Shift + Ctrl + Alt + C`.

Nagrywanie działa na gpu-screen-recorder, który koduje na GPU przy 60fps i w razie potrzeby przechodzi na CPU. Wszystko większe niż 4K jest nagrywane w 4K, więc plik odtwarza się wszędzie. Na GPU, których nie obsługuje, takich jak Apple Silicon, Omarchy nagrywa zamiast tego za pomocą wf-recorder. Efektem jest MP4 w `~/Videos`, o nazwie `screenrecording-2026-08-13_14-22-05.mp4`. Ustaw `OMARCHY_SCREENRECORD_DIR`, aby to zmienić — ale pamiętaj, że w przeciwieństwie do katalogu zrzutów ekranu ten musi już istnieć, inaczej nagrywanie odmówi rozpoczęcia.

Podczas nagrywania na pasku pojawia się mały wskaźnik. Kliknij go, aby zatrzymać. Możesz też zatrzymać ponownie za pomocą `Alt + Print Screen` lub wpisu _Stop Screenrecording_ w _Trigger > Capture > Screenrecord_, który pojawia się tylko, gdy coś faktycznie się nagrywa.

Zatrzymanie robi trochę porządków, zanim odda Ci plik: pierwsza klatka jest przycinana, a jeśli jest dźwięk, jest normalizowany do -14 LUFS, przy czym trzask przechwytywania PipeWire na samym początku jest wyciszany. Potem pojawia się powiadomienie z miniaturką z nagrania. Wybierz _Open_, aby odtworzyć plik w Omaview, lub _Cut_, aby przyciąć go w Omacut.

### Nakładka kamery internetowej

Gdy nagrywasz z kamerą internetową, kamera pojawia się jako przypięte, przycięte okno portretowe w prawym dolnym rogu tego, co nagrywasz. Jeśli leży na czymś, czego potrzebujesz, zmień jej rozmiar w locie:

| Skrót klawiszowy | Funkcja |
| ------ | -------- |
| `Super + Alt + [` | Zmniejsz nakładkę kamery internetowej |
| `Super + Alt + ]` | Powiększ nakładkę kamery internetowej |

Są trzy rozmiary — mały, średni i duży — a skróty klawiszowe przechodzą między nimi. Średni jest domyślny. Są proporcjonalne do nagrania, więc kamera zajmuje tę samą część kadru, niezależnie od tego, czy nagrywasz monitor 1080p, czy 6K. A jeśli nagrałeś obszar, a nie cały ekran, nakładka jest zakotwiczona w rogu tego obszaru, a nie monitora, więc pozostaje wewnątrz ujęcia.

Możesz też wywołać to bezpośrednio za pomocą `omarchy-capture-webcam-resize small` lub `reset`, aby wrócić do średniego.

## Tekst, kody QR i kolory

`Super + Ctrl + Print Screen` zaznacza obszar i wykonuje na nim OCR do schowka. Jest to porządnie opisane w [Wyodrębnianie tekstu i dyktowanie](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ robi tę samą sztuczkę dla kodów QR. Zaznacz obszar z kodem, a zdekodowana wartość trafi do schowka. Szuka tylko kodów QR — gęsta zawartość ekranu ma zwyczaj dawać fałszywe trafienia jako kod kreskowy w przeciwnym razie. Warto wiedzieć: zdekodowana wartość trafia do schowka i nigdzie indziej. Nie jest wypisywana, nie ma jej w powiadomieniu i jest oznaczona jako wrażliwa, więc nie zostaje w [historii schowka](08-unified-clipboard-history.md). Kody QR rutynowo niosą sekrety — na przykład URI `otpauth://` stojące za kodem konfiguracji 2FA — a nie chcesz tego w logu. Wklejanie nadal działa bez problemu.

`Super + Print Screen` (lub _Trigger > Capture > Color_) zamienia kursor w zakraplacz. Kliknij cokolwiek na ekranie, a kolor trafi do schowka. Naciśnij skrót ponownie, aby wycofać się bez wybierania.

## Transkodowanie przed udostępnieniem

Nagranie ekranu 4K lub surowy HEIC z telefonu jest często zbyt duży, aby po prostu go wysłać. `Super + Ctrl + .` (lub _Trigger > Transcode_) to naprawia. Oferuje rozmyty selektor plików po `~/Pictures` i `~/Videos`, a potem pyta o format i rozmiar.

Obrazy trafiają do jpg lub png w jakości high, medium lub low, które ograniczają szerokość do 3160, 2160 i 1080 pikseli. Wideo trafia do mp4 lub animowanego gif w 4k, 1080p lub 720p. Przekonwertowany plik jest zapisywany obok oryginału z rozdzielczością w nazwie — `demo-1080p.mp4` — a ścieżka jest kopiowana do schowka jako URI pliku, więc możesz wkleić go bezpośrednio do aplikacji, która przyjmuje upuszczanie plików.

Działa też z terminala, jeśli już wiesz, czego chcesz: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Jest też `omarchy transcode ascii`, które zamienia obraz w grafikę ASCII — to jest głównie do [brandingu](41-branding.md).

## Wysyłanie tego gdzieś

Gdy już masz plik, `Super + Ctrl + S` otwiera menu Share i wysyła go do innego urządzenia w Twojej sieci przez LocalSend. Zobacz [GUIs](22-guis.md) w tej sprawie.
