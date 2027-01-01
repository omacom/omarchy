# Zrzuty ekranu i nagrywanie

Wszystko, co możesz przechwycić z ekranu, jest przypisane do klawisza `Print Screen`. Sam klawisz robi zdjęcie, a modyfikatory służą do nagrywania, pobierania koloru albo odczytywania tekstu z obszaru. Jeśli Twoja klawiatura w ogóle nie ma klawisza `Print Screen`, `Super + Ctrl + Alt + C` robi ten sam zrzut ekranu, a `Super + Ctrl + C` otwiera cały zestaw jako menu.

| Skrót klawiszowy | Funkcja |
| ------ | -------- |
| `Print Screen` | Zrzut ekranu |
| `Super + Ctrl + Alt + C` | Zrzut ekranu |
| `Alt + Print Screen` | Nagrywanie ekranu (lub zatrzymanie trwającego nagrania) |
| `Super + Shift + Ctrl + Alt + C` | Nagrywanie ekranu bez dźwięku, z pominięciem menu (naciśnij ponownie, aby zatrzymać) |
| `Super + Print Screen` | Selektor kolorów |
| `Super + Ctrl + Print Screen` | Wyodrębnianie tekstu z obszaru |
| `Super + Ctrl + C` | Menu przechwytywania |
| `Super + Ctrl + .` | Transkodowanie zdjęcia lub filmu |

## Zrzuty ekranu

Naciśnij `Print Screen` (lub `Super + Ctrl + Alt + C`), a Omasnap, narzędzie Omarchy do zrzutów ekranu, przechwyci aktywny monitor, zanim pojawi się jego nakładka, więc nic nie przesunie się pod Tobą, gdy celujesz. Przeciągnij dowolny obszar, kliknij okno, aby je przechwycić, albo kliknij pustą przestrzeń, aby przechwycić cały monitor. Naciśnij `S` przed rysowaniem, aby przechwycić przewijany obszar. Zmieniłeś zdanie? Naciśnij ten sam klawisz ponownie, aby zamknąć Omasnap.

Po wybraniu obszaru Omasnap zapisuje przechwycony obraz, kopiuje go do schowka i pokazuje powiadomienie z jego miniaturą, tak jak dzieje się to w przypadku zapisanego nagrania ekranu. Wybierz Open, aby wyświetlić zapisany zrzut w przeglądarce obrazów, albo Edit, aby dodać do niego adnotacje.

Edytor adnotacji może rysować strzałki, linie, kształty, wyróżnienia, numerowane znaczniki i tekst oraz dodawać bezpieczne redakcje. Może też przycinać lub wycinać część obrazu, wyodrębniać z niego tekst i dodawać tło. W edytorze naciśnij `Return`, aby skopiować i zapisać gotowy PNG, `Ctrl + C`, aby skopiować go bez zapisywania, albo `Ctrl + S`, aby zapisać go bez kopiowania.

Zapisane zrzuty ekranu trafiają domyślnie do `~/Pictures/Screenshots`, pod nazwą taką jak `screenshot-2026-08-13_14-22-05-firefox.png`. Ustaw zmienną środowiskową `OMASNAP_SCREENSHOT_DIR`, aby używać innego katalogu. Zobacz [FAQ](51-faq.md), aby dowiedzieć się, gdzie umieszczać zmienne środowiskowe. Omasnap tworzy katalog, gdy zapisuje pierwszy zrzut. Ustaw `[output] autosave = false` w `~/.config/omasnap/omasnap.conf`, aby wyłączyć automatyczne zapisywanie; przechwycone obrazy są wtedy tylko kopiowane i wyświetlane w podglądzie przez 7 sekund, który możesz utrzymać na ekranie za pomocą przycisku przypinania albo `Ctrl + P`.

Z terminala `omarchy screenshot` otwiera tę samą nakładkę, a Ty możesz wybrać jej tryb początkowy: `omarchy capture screenshot region`, `windows`, `fullscreen` albo `scroll`. Drugi argument `copy` albo `save` wysyła zrzut bezpośrednio do tego miejsca docelowego. Aby edytować przed wygenerowaniem wyniku, użyj `omarchy screenshot --editor=overlay` dla edytora pełnoekranowego albo `omarchy screenshot --editor=window` dla osobnego okna.

### Obsługa selektora z klawiatury

Gdy zaznaczenie jest aktywne, w ogóle nie musisz używać myszy:

| Klawisz | Funkcja |
| --- | -------- |
| `S` | Przełączanie trybu przewijanego obszaru |
| `Super + Arrow keys` | Przechodzenie między oknami w trybie Window |
| `Return` | Przechwycenie wyróżnionego okna |
| `Ctrl + A` | Przechwycenie całego aktywnego monitora |
| `R` | Przywrócenie ostatniego obszaru narysowanego w tej sesji |
| `Esc` | Zamknięcie Omasnap |

Te przypisania istnieją tylko wtedy, gdy Omasnap jest otwarty, więc nie mogą kolidować z niczym w Twojej własnej konfiguracji.

## Nagrywanie ekranu

`Alt + Print Screen` otwiera _Trigger > Capture > Screenrecord_, które pyta, co chcesz umieścić na ścieżce dźwiękowej: brak dźwięku, dźwięk pulpitu, dźwięk pulpitu plus mikrofon albo dźwięk pulpitu plus mikrofon plus kamera internetowa. Ta ostatnia opcja pojawia się tylko wtedy, gdy rzeczywiście masz podłączoną kamerę. Wybierz jedną opcję, a selektor nagrywania Omarchy pozwoli Ci przeciągnąć obszar albo kliknąć okno lub monitor. Aby pominąć menu i od razu nagrywać bez dźwięku, naciśnij `Super + Shift + Ctrl + Alt + C`.

Wynikiem jest MP4 w `~/Videos`, o nazwie `screenrecording-2026-08-13_14-22-05.mp4`. Ustaw `OMARCHY_SCREENRECORD_DIR`, aby to zmienić, ale pamiętaj, że w odróżnieniu od katalogu zrzutów ekranu ten musi już istnieć, w przeciwnym razie nagrywanie odmówi rozpoczęcia.

Nagrywanie działa na gpu-screen-recorder, który koduje na GPU przy 60fps i w razie potrzeby przechodzi na CPU. Wszystko większe niż 4K jest nagrywane w 4K, więc plik odtwarza się wszędzie. Na GPU, których nie obsługuje, takich jak Apple Silicon, Omarchy nagrywa zamiast tego za pomocą wf-recorder.

Podczas nagrywania w górnym pasku pojawia się mały wskaźnik. Kliknij go, aby zatrzymać. Możesz też zatrzymać nagrywanie, naciskając ponownie `Alt + Print Screen`, albo za pomocą wpisu _Stop Screenrecording_ w _Trigger > Capture > Screenrecord_, który pojawia się tylko wtedy, gdy coś rzeczywiście się nagrywa.

Zatrzymanie robi trochę porządków, zanim odda Ci plik: pierwsza klatka jest przycinana, a jeśli jest dźwięk, jego głośność jest wyrównywana (do -14 LUFS), a trzask na samym początku jest wyciszany. Następnie pojawia się powiadomienie z miniaturą z nagrania. Wybierz _Open_, aby odtworzyć plik w Omaview, albo _Cut_, aby przyciąć go w Omacut.

### Widoczne skróty klawiszowe

Robisz screencast? Włącz _Trigger > Toggle > Visible Hotkeys On_ (albo uruchom `omarchy toggle visible-hotkeys`), a każdy naciśnięty przez Ciebie skrót klawiszowy pojawi się na ekranie jako rząd klawiszy. Pokazywane są tylko kombinacje z `Super`, `Ctrl` albo `Alt`, nigdy to, co wpisujesz, więc hasło nie trafi do nagrania. _Visible Hotkeys Off_ w tym samym miejscu ponownie to wyłącza.

### Nakładka kamery internetowej

Gdy nagrywasz z kamerą internetową, kamera pojawia się jako przypięte, przycięte okno portretowe w prawym dolnym rogu tego, co nagrywasz. Jeśli leży na czymś, czego potrzebujesz, zmień jego rozmiar w locie:

| Skrót klawiszowy | Funkcja |
| ------ | -------- |
| `Super + Alt + [` | Zmniejszenie nakładki kamery internetowej |
| `Super + Alt + ]` | Zwiększenie nakładki kamery internetowej |

Są trzy rozmiary (mały, średni i duży), a skróty klawiszowe przechodzą między nimi. Średni jest domyślny. Są proporcjonalne względem nagrania, więc kamera zajmuje tę samą część kadru niezależnie od tego, czy nagrywasz monitor 1080p, czy 6K. A jeśli nagrałeś obszar, a nie cały ekran, nakładka zakotwicza się w rogu tego obszaru, a nie monitora, więc pozostaje wewnątrz ujęcia.

Możesz też wywołać to bezpośrednio za pomocą `omarchy capture webcam resize small` albo `reset`, aby wrócić do średniego rozmiaru.

## Udostępnianie ekranu podczas rozmowy

Gdy klikniesz przycisk udostępniania podczas rozmowy wideo, czy to w Google Meet, Zoom, Teams albo Slack w przeglądarce, czy jako aplikacji internetowej, Omarchy otwiera własny selektor i pyta, co powinna zobaczyć druga strona. Dopasowuje się do Twojego motywu i pokazuje podgląd każdego wyboru.

1. Rozpocznij udostępnianie z poziomu rozmowy, tak samo jak na każdym innym systemie.
2. Wybierz, co udostępnić: jeden ze swoich ekranów (to karta, na której otwiera się selektor), pojedyncze okno albo obszar, który przeciągniesz.
3. Kliknij podgląd. Jedno kliknięcie wystarczy.

Zakończ udostępnianie z poziomu samej rozmowy.

Ten sam selektor pojawia się dla każdej innej aplikacji, która prosi o przechwycenie Twojego ekranu.

## Tekst, kody QR i kolory

`Super + Ctrl + Print Screen` zaznacza obszar i umieszcza znajdujący się w nim tekst w schowku. Jest to opisane w [wyodrębnianiu tekstu](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ robi tę samą sztuczkę z kodami QR. Zaznacz obszar z kodem, a zdekodowana wartość trafi do schowka. Szuka tylko kodów QR, a nie innych kodów kreskowych.

Zdekodowana wartość trafia do schowka i nigdzie indziej. Nie jest wypisywana, nie ma jej w powiadomieniu i nie zostaje w [historii schowka](11-unified-clipboard-history.md#clipboard-history). Kody QR rutynowo niosą sekrety, takie jak kod konfiguracyjny uwierzytelniania dwuskładnikowego, a nie chcesz, aby to znalazło się w logu. Wklejanie nadal działa bez problemu.

`Super + Print Screen` (albo _Trigger > Capture > Color_) zamienia kursor w pipetę. Kliknij cokolwiek na ekranie, a kolor trafi do schowka. Naciśnij skrót klawiszowy ponownie, aby wyjść bez wybierania.

## Transkodowanie przed udostępnieniem

Nagranie ekranu 4K lub surowy HEIC z telefonu jest często zbyt duży, aby po prostu go wysłać. `Super + Ctrl + .` (albo _Trigger > Transcode_) to naprawia. Oferuje Ci rozmyty selektor plików dla `~/Pictures` i `~/Videos`, a następnie pyta o format i rozmiar.

Zdjęcia trafiają do jpg lub png w jakości wysokiej, średniej albo niskiej, które ograniczają szerokość odpowiednio do 3160, 2160 i 1080 pikseli. Filmy trafiają do mp4 albo animowanego gif w 4k, 1080p albo 720p. Przekonwertowany plik jest zapisywany obok oryginału z rozdzielczością w nazwie (`demo-1080p.mp4`), a ścieżka jest kopiowana do schowka jako URI pliku, więc możesz wkleić ją bezpośrednio do aplikacji, która przyjmuje upuszczane pliki.

Działa to też z terminala, jeśli już wiesz, czego chcesz: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Jest też `omarchy transcode ascii`, które zamienia obraz w grafikę ASCII. To służy głównie do [brandingu](42-branding.md).

### Powiększanie i transkrypcja

Dwa kolejne polecenia używają [lokalnych modeli](32-ai.md#local-models), więc nic nie opuszcza Twojej maszyny:

- `omarchy media upscale photo.png --5k` powiększa zdjęcie i zapisuje je obok oryginału. Najpierw skonfiguruj model za pomocą `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` wypisuje to, co zostało powiedziane w nagraniu lub filmie, a `omarchy media transcribe talk.mp4 -o talk.srt` tworzy napisy. Najpierw skonfiguruj model za pomocą `omarchy models use best voice`.

## Wysyłanie tego gdzieś

Gdy już masz plik, `Super + Ctrl + S` otwiera menu Share i wysyła go do innego urządzenia w Twojej sieci za pośrednictwem LocalSend. Zobacz [LocalSend](20-guis.md#localsend), aby dowiedzieć się więcej na ten temat.
