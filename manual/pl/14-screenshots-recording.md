# Zrzuty ekranu i nagrywanie

Wszystko, co możesz przechwycić z ekranu, jest przypisane do klawisza `Print Screen`. Sam klawisz robi zdjęcie, a modyfikatory nagrywają, pobierają kolor lub tekst z wnętrza obszaru. Jeśli Twoja klawiatura w ogóle nie ma klawisza `Print Screen`, `Super + Ctrl + Alt + C` robi ten sam zrzut ekranu, a `Super + Ctrl + C` otwiera cały zestaw jako menu.

| Skrót klawiszowy | Funkcja |
| ------ | -------- |
| `Print Screen` | Zrzut ekranu |
| `Super + Ctrl + Alt + C` | Zrzut ekranu |
| `Alt + Print Screen` | Nagrywanie ekranu (lub zatrzymanie trwającego nagrania) |
| `Super + Shift + Ctrl + Alt + C` | Nagrywanie ekranu bez dźwięku, z pominięciem menu (naciśnij ponownie, aby zatrzymać) |
| `Super + Print Screen` | Próbnik kolorów |
| `Super + Ctrl + Print Screen` | Wyodrębnianie tekstu z obszaru |
| `Super + Ctrl + C` | Menu przechwytywania |
| `Super + Ctrl + .` | Transkodowanie zdjęcia lub wideo |

## Zrzuty ekranu

Naciśnij `Print Screen` (lub `Super + Ctrl + Alt + C`), a Omasnap, narzędzie Omarchy do zrzutów ekranu, przechwytuje monitor z fokusem, zanim pojawi się jego nakładka, więc nic nie przesuwa się pod Tobą, gdy celujesz. Przeciągnij dowolny obszar, kliknij okno, aby je przechwycić, lub kliknij pustą przestrzeń, aby przechwycić cały monitor. Naciśnij `S` przed rysowaniem, aby przechwycić przewijany obszar. Zmieniłeś zdanie? Naciśnij ten sam klawisz ponownie, aby zamknąć Omasnap.

Po zaznaczeniu obszaru Omasnap zapisuje przechwycony obraz, kopiuje go do schowka i pokazuje powiadomienie z jego miniaturą, tak jak robi to zapisane nagranie ekranu. Wybierz Open, aby wyświetlić zapisany zrzut w przeglądarce obrazów, lub Edit, aby dodać do niego adnotacje.

Edytor adnotacji może rysować strzałki, linie, kształty, wyróżnienia, numerowane znaczniki, tekst i bezpieczne redakcje. Może też przyciąć lub wyciąć część obrazu, wyodrębnić z niego tekst i dodać tło. W edytorze naciśnij `Return`, aby skopiować i zapisać gotowy plik PNG, `Ctrl + C`, aby skopiować go bez zapisywania, lub `Ctrl + S`, aby zapisać go bez kopiowania.

Zapisane zrzuty ekranu trafiają domyślnie do `~/Pictures/Screenshots`, z nazwą taką jak `screenshot-2026-08-13_14-22-05-firefox.png`. Ustaw zmienną środowiskową `OMASNAP_SCREENSHOT_DIR`, aby używać innego katalogu. Zobacz [najczęściej zadawane pytania](51-faq.md), aby dowiedzieć się, gdzie umieszczać zmienne środowiskowe. Omasnap tworzy katalog, gdy zapisuje pierwszy zrzut. Ustaw `[output] autosave = false` w `~/.config/omasnap/omasnap.conf`, aby wyłączyć automatyczne zapisywanie; przechwycone obrazy są wtedy tylko kopiowane i pokazywane w podglądzie przez 7 sekund, który możesz utrzymać na ekranie za pomocą jego przycisku przypinania lub `Ctrl + P`.

Z terminala `omarchy screenshot` otwiera tę samą nakładkę, a możesz wybrać jej tryb początkowy: `omarchy capture screenshot region`, `windows`, `fullscreen` lub `scroll`. Drugi argument `copy` lub `save` wysyła zrzut prosto do tego miejsca docelowego. Aby edytować przed wyprowadzeniem, użyj `omarchy screenshot --editor=overlay` dla edytora pełnoekranowego lub `omarchy screenshot --editor=window` dla osobnego okna.

### Sterowanie selektorem z klawiatury

Gdy zaznaczenie jest aktywne, w ogóle nie musisz używać myszy:

| Klawisz | Funkcja |
| --- | -------- |
| `S` | Przełączanie trybu przewijanego obszaru |
| `Super + Arrow keys` | Przemieszczanie się między oknami w trybie Window |
| `Return` | Przechwycenie wyróżnionego okna |
| `Ctrl + A` | Przechwycenie całego monitora z fokusem |
| `R` | Przywrócenie ostatniego obszaru narysowanego w tej sesji |
| `Esc` | Zamknięcie Omasnap |

Te przypisania istnieją tylko, gdy Omasnap jest otwarty, więc nie mogą kolidować z niczym w Twojej własnej konfiguracji.

## Nagrywanie ekranu

`Alt + Print Screen` otwiera _Trigger > Capture > Screenrecord_, które pyta, co chcesz mieć na ścieżce dźwiękowej: brak dźwięku, dźwięk pulpitu, dźwięk pulpitu plus mikrofon lub dźwięk pulpitu plus mikrofon plus kamera internetowa. Ta ostatnia opcja pokazuje się tylko, jeśli faktycznie masz podłączoną kamerę. Wybierz jedną, a selektor nagrywania Omarchy pozwoli Ci przeciągnąć obszar lub kliknąć okno albo monitor. Aby pominąć menu i od razu nagrywać bez dźwięku, naciśnij `Super + Shift + Ctrl + Alt + C`.

Wynikiem jest plik MP4 w `~/Videos`, o nazwie `screenrecording-2026-08-13_14-22-05.mp4`. Ustaw `OMARCHY_SCREENRECORD_DIR`, aby to zmienić, ale pamiętaj, że w odróżnieniu od katalogu zrzutów ekranu ten musi już istnieć, w przeciwnym razie nagrywanie odmówi rozpoczęcia.

Nagrywanie działa na gpu-screen-recorder, który koduje na GPU przy 60fps i w razie potrzeby wraca do CPU. Wszystko większe niż 4K jest nagrywane w 4K, dzięki czemu plik odtwarza się wszędzie. Na GPU, których nie obsługuje, takich jak Apple Silicon, Omarchy nagrywa zamiast tego za pomocą wf-recorder.

Gdy nagrywasz, na górnym pasku pojawia się mały wskaźnik. Kliknij go, aby zatrzymać. Możesz też zatrzymać za pomocą `Alt + Print Screen` ponownie lub za pomocą wpisu _Stop Screenrecording_ w _Trigger > Capture > Screenrecord_, który pojawia się tylko, gdy coś faktycznie się nagrywa.

Zatrzymanie robi trochę porządków, zanim odda Ci plik: pierwsza klatka jest przycinana, a jeśli jest dźwięk, jego głośność jest wyrównywana (do -14 LUFS), a trzask na samym początku jest wyciszany. Następnie pojawia się powiadomienie z miniaturą z nagrania. Wybierz _Open_, aby odtworzyć plik w Omaview, lub _Cut_, aby przyciąć go w Omacut.

### Nakładka kamery internetowej

Gdy nagrywasz z kamerą internetową, kamera pojawia się jako przypięte, przycięte okno portretowe w prawym dolnym rogu tego, co nagrywasz. Jeśli leży na czymś, czego potrzebujesz, zmień jej rozmiar w locie:

| Skrót klawiszowy | Funkcja |
| ------ | -------- |
| `Super + Alt + [` | Zmniejszenie nakładki kamery internetowej |
| `Super + Alt + ]` | Zwiększenie nakładki kamery internetowej |

Są trzy rozmiary (mały, średni i duży), a skróty klawiszowe przechodzą między nimi. Średni jest domyślny. Są proporcjonalne do nagrania, więc kamera zajmuje tę samą część kadru, niezależnie od tego, czy nagrywasz monitor 1080p, czy 6K. A jeśli nagrałeś obszar, a nie cały ekran, nakładka jest zakotwiczona do rogu tego obszaru, a nie monitora, więc zostaje wewnątrz ujęcia.

Możesz też wywołać ją bezpośrednio za pomocą `omarchy capture webcam resize small` lub `reset`, aby wrócić do średniego.

## Udostępnianie ekranu podczas rozmowy

Gdy naciśniesz przycisk udostępniania podczas rozmowy wideo, niezależnie od tego, czy jest to Google Meet, Zoom, Teams czy Slack w przeglądarce lub jako aplikacja internetowa, Omarchy otwiera własny selektor i pyta, co druga strona powinna widzieć. Dopasowuje się do Twojego motywu i pokazuje podgląd każdego wyboru.

1. Rozpocznij udostępnianie z rozmowy, tak samo jak na dowolnym innym systemie.
2. Wybierz, co udostępnić: jeden ze swoich ekranów (to karta, na której otwiera się selektor), pojedyncze okno lub obszar, który przeciągniesz.
3. Kliknij podgląd. Jedno kliknięcie wystarczy.

Zatrzymaj udostępnianie z samej rozmowy.

Ten sam selektor pojawia się dla każdej innej aplikacji, która prosi o przechwycenie Twojego ekranu.

## Tekst, kody QR i kolory

`Super + Ctrl + Print Screen` zaznacza obszar i umieszcza tekst z niego w schowku. Jest to omówione w [wyodrębnianiu tekstu](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ robi tę samą sztuczkę dla kodów QR. Zaznacz obszar z kodem, a zdekodowana wartość trafi do schowka. Szuka tylko kodów QR, a nie innych kodów kreskowych.

Zdekodowana wartość trafia do schowka i nigdzie indziej. Nie jest wypisywana, nie ma jej w powiadomieniu i nie zostaje w [historii schowka](11-unified-clipboard-history.md#clipboard-history). Kody QR rutynowo niosą sekrety, takie jak kod konfiguracyjny uwierzytelniania dwuskładnikowego, i nie chcesz tego w logu. Wklejanie nadal działa bez problemu.

`Super + Print Screen` (lub _Trigger > Capture > Color_) zmienia kursor w pipetę. Kliknij cokolwiek na ekranie, a kolor trafi do schowka. Naciśnij skrót ponownie, aby wyjść bez wybierania.

## Transkodowanie przed udostępnieniem

Nagranie ekranu 4K lub surowy HEIC z telefonu jest często zbyt duże, aby po prostu je wysłać. `Super + Ctrl + .` (lub _Trigger > Transcode_) to naprawia. Oferuje Ci selektor plików z wyszukiwaniem rozmytym obejmujący `~/Pictures` i `~/Videos`, a następnie pyta o format i rozmiar.

Obrazy przechodzą do jpg lub png w jakości wysokiej, średniej lub niskiej, które ograniczają szerokość do 3160, 2160 i 1080 pikseli. Wideo przechodzi do mp4 lub animowanego gif w 4k, 1080p lub 720p. Przekonwertowany plik jest zapisywany obok oryginału z rozdzielczością w nazwie (`demo-1080p.mp4`), a ścieżka jest kopiowana do schowka jako URI pliku, więc możesz wkleić go bezpośrednio do aplikacji, która przyjmuje upuszczane pliki.

Działa też z terminala, jeśli już wiesz, czego chcesz: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Jest też `omarchy transcode ascii`, które zamienia obraz w grafikę ASCII. To głównie do [identyfikacji wizualnej](42-branding.md).

## Wysyłanie go gdzieś

Gdy już masz plik, `Super + Ctrl + S` otwiera menu Share i wysyła go do innego urządzenia w Twojej sieci za pośrednictwem LocalSend. Zobacz [LocalSend](20-guis.md#localsend), aby dowiedzieć się, jak to działa.
