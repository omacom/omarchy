# Przeglądarki

Omarchy jest dostarczane z [Google Chrome](https://www.google.com/chrome/) jako domyślną przeglądarką. `Super + Shift + Return` (lub `Super + Shift + B`) otwiera ją, a `Super + Shift + Alt + B` otwiera okno prywatne. Ma motyw dopasowany do reszty Twojego systemu i to właśnie w niej działa każda [aplikacja internetowa](19-web-apps.md).

![Google Chrome w motywie Omarchy wyświetlająca omarchy.org](images/browsers-chrome.webp)

Chrome otwiera się od razu w oknie przeglądarki: nie ma ekranu powitalnego ani prośby o zalogowanie, statystyki użytkowania i raporty o awariach nie są wysyłane do Google, a komunikaty dotyczące prywatności reklam są wyłączone. Nadal możesz zalogować się na swoje konto Google przyciskiem profilu, kiedy tylko chcesz korzystać z synchronizacji.

Jeśli Chrome nie jest w Twoim guście, nie jesteś na niego skazany. W menu Omarchy w sekcji _Install > Browser_ znajdziesz [Chromium](https://www.chromium.org/) (zwykłą, otwartoźródłową wersję, na bazie której powstaje Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) i [Ladybird](https://ladybird.org/) (Edge tylko na maszynach x86). Wybierz jedną, a Omarchy ją zainstaluje, skonfiguruje z rozsądnymi ustawieniami domyślnymi i zastosuje do niej Twój obecny motyw.

## Wybór domyślnej przeglądarki

Zainstalowanie przeglądarki nie czyni jej domyślną. Aby to zmienić, przejdź do _Setup > Defaults > Browser_ i wybierz jedną. Obecna domyślna przeglądarka jest oznaczona znacznikiem wyboru, a wybranie przeglądarki, której jeszcze nie masz, najpierw ją zainstaluje.

Z terminala zrobisz to tak:

```bash
omarchy default browser firefox
```

Uruchom to polecenie bez argumentu, a powie Ci, która przeglądarka jest obecnie domyślna. Ustawia to domyślną przeglądarkę dla całego systemu, więc nie tylko skróty klawiszowe Omarchy się do tego stosują. Wszystko, co otwiera link, od aplikacji do czatu po polecenie w terminalu, trafia do wybranej przez Ciebie przeglądarki.

## Copy URL i Download Video

Przeglądarki z rodziny Chromium (sam Chromium, Chrome, Edge, Brave i Brave Origin) są dostarczane z trzema rozszerzeniami Omarchy: dwoma, które wychodzą poza przeglądarkę i sięgają do reszty Twojego systemu, oraz jednym, które porządkuje WhatsApp.

**Copy URL** umieszcza adres bieżącej karty w Twoim schowku za pomocą `Alt + Shift + L`. Jest to szybsze niż klikanie w pasek adresu i kopiowanie, a ponieważ odbywa się to przez schowek systemowy, a nie schowek przeglądarki, otrzymujesz powiadomienie Omarchy z potwierdzeniem, a URL jest od razu dostępny w [historii schowka](11-unified-clipboard-history.md) i w każdej innej aplikacji. Jest też przycisk na pasku narzędzi, jeśli wolisz klikać.

**Download Video** pobiera wideo odtwarzane na stronie, którą oglądasz, za pomocą `Alt + Shift + D`. Przekazuje URL do [yt-dlp](https://github.com/yt-dlp/yt-dlp), więc działa na znacznie większej liczbie serwisów niż tylko YouTube, a pobrany plik trafia do `~/Videos`. Postęp jest wyświetlany na tym samym wskaźniku ekranowym, z którego korzystają głośność i jasność, i aktualizuje się w miejscu, zamiast piętrzyć powiadomienia. Ustaw `OMARCHY_YTDLP_DIR`, jeśli wolisz, aby pliki trafiały gdzie indziej. Zobacz [FAQ](51-faq.md), aby dowiedzieć się, gdzie umieszczać zmienne środowiskowe.

Oba rozszerzenia komunikują się z Omarchy za pomocą małego programu pomocniczego, który jest instalowany wraz z przeglądarką. To właśnie ten element sprawia, że wideo ze strony internetowej może trafić do Twojego katalogu domowego, a URL do historii Twojego schowka, czego zwykłe rozszerzenie samo w sobie nie potrafi zrobić.

**WhatsApp Slim** sprawia, że WhatsApp Web podąża za motywem Twojego systemu i zwija listę czatów, gdy okno jest wąskie.

Są one dostępne tylko dla przeglądarek z rodziny Chromium. Firefox i Zen ich nie otrzymują.

## Firefox i Zen

Firefox i Zen należą do innej rodziny, więc są traktowane inaczej: Omarchy konfiguruje je z rozsądnymi ustawieniami domyślnymi i przełącza je w natywny tryb Wayland (Wayland to system wyświetlania, na którym działa Omarchy), który jest Ci potrzebny do skalowania ułamkowego i płynnego przewijania za pomocą gładzika.

Nie otrzymują powyższych rozszerzeń Chromium i nie są objęte motywami Omarchy, więc te części doświadczenia musisz skonfigurować samodzielnie.

## Ladybird

Ladybird to przeglądarka napisana od podstaw, z własnym silnikiem, a nie silnikiem Chromium czy Firefox. Jest nadal w wersji alpha, więc spodziewaj się witryn, które jeszcze nie działają, a Omarchy instaluje ją taką, jaka jest: bez rozszerzeń, bez motywu i bez zasad. Nie ma też okna prywatnego, więc `Super + Shift + Alt + B` otwiera ją z tymczasowym profilem, który jest usuwany po jej zamknięciu. [Aplikacje internetowe](19-web-apps.md) nadal działają w Chrome lub Chromium.

## Ponowne usuwanie przeglądarki

Każdą z tych przeglądarek, w tym Chrome, można ponownie usunąć w sekcji _Remove > Browser_. Linki będą wówczas otwierane w Chrome lub Chromium, jeśli druga z tych przeglądarek jest nadal zainstalowana.
