# Przeglądarki

Omarchy jest dostarczane z [Google Chrome](https://www.google.com/chrome/) jako domyślną przeglądarką. `Super + Shift + Return` (lub `Super + Shift + B`) ją otwiera, a `Super + Shift + Alt + B` otwiera okno prywatne. Jej wygląd jest dopasowany do reszty systemu i to właśnie w niej działa każda [aplikacja webowa](19-web-apps.md).

![Google Chrome w motywie Omarchy pokazujący omarchy.org](images/browsers-chrome.webp)

Chrome otwiera się od razu w oknie przeglądarki: nie ma ekranu powitalnego ani monitu o zalogowanie, statystyki użytkowania i raporty o awariach nie są wysyłane do Google, a monity dotyczące prywatności reklam są wyłączone. Nadal możesz zalogować się na swoje konto Google przyciskiem profilu, kiedy tylko chcesz korzystać z synchronizacji.

Jeśli Chrome nie jest w twoim guście, nie jesteś na niego skazany. W menu Omarchy, pod _Zainstaluj > Przeglądarka_, znajdziesz [Chromium](https://www.chromium.org/) (prostą, otwartoźródłową wersję, z której powstaje Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) i [Ladybird](https://ladybird.org/) (Edge tylko na maszynach x86). Wybierz jedną, a Omarchy ją zainstaluje, skonfiguruje z sensownymi ustawieniami domyślnymi i zastosuje do niej twój obecny motyw.

## Ustawianie jednej z nich jako domyślnej

Zainstalowanie przeglądarki nie czyni jej domyślną. Aby ją zmienić, przejdź do _Konfiguracja > Domyślne > Przeglądarka_ i wybierz jedną. Obecna domyślna jest oznaczona znacznikiem wyboru, a wybranie przeglądarki, której jeszcze nie masz, najpierw ją zainstaluje.

Z terminala wygląda to tak:

```bash
omarchy default browser firefox
```

Uruchom to bez argumentu, a pokaże ci obecną domyślną. Ustawia to domyślną dla całego systemu, więc nie tylko skróty klawiszowe Omarchy się do tego stosują. Wszystko, co otwiera link, od aplikacji czatu po polecenie w terminalu, trafia do wybranej przez ciebie przeglądarki.

## Copy URL i Download Video

Przeglądarki z rodziny Chromium (sam Chromium, Chrome, Edge, Brave i Brave Origin) są dostarczane z trzema rozszerzeniami Omarchy: dwoma, które sięgają poza przeglądarkę do reszty systemu, i jednym, które porządkuje WhatsApp.

**Copy URL** umieszcza adres bieżącej karty w schowku za pomocą `Alt + Shift + L`. To szybsze niż klikanie w pasek adresu i kopiowanie, a ponieważ przechodzi przez schowek systemowy, a nie schowek przeglądarki, otrzymujesz powiadomienie Omarchy potwierdzające to, a adres URL jest od razu dostępny w [historii schowka](11-unified-clipboard-history.md) i każdej innej aplikacji. Jest też przycisk na pasku narzędzi, jeśli wolisz klikać.

**Download Video** pobiera wideo odtwarzane na stronie, którą oglądasz, za pomocą `Alt + Shift + D`. Przekazuje adres URL do [yt-dlp](https://github.com/yt-dlp/yt-dlp), więc działa na znacznie większej liczbie serwisów niż tylko YouTube, a pobrane pliki trafiają do `~/Videos`. Powiadomienie towarzyszy pobieraniu, podając jego nazwę i rozmiar, a na końcu odtwarza wideo, gdy je klikniesz. Jeśli pobieranie się nie powiedzie, powie dlaczego i zaproponuje ponowną próbę. Ustaw `OMARCHY_YTDLP_DIR`, jeśli wolisz, aby pliki trafiały gdzie indziej. Zobacz [FAQ](51-faq.md), aby dowiedzieć się, gdzie umieszczać zmienne środowiskowe.

Oba rozszerzenia komunikują się z Omarchy za pośrednictwem małego programu pomocniczego, który jest instalowany wraz z przeglądarką. To właśnie ten element sprawia, że wideo ze strony internetowej może trafić do twojego katalogu domowego, a adres URL do historii schowka, czego normalne rozszerzenie samo w sobie nie potrafi.

**WhatsApp Slim** sprawia, że WhatsApp Web podąża za motywem systemowym i zwija listę czatów, gdy okno jest wąskie.

Są one dostępne tylko dla rodziny Chromium. Firefox i Zen ich nie otrzymują.

## Firefox i Zen

Firefox i Zen to inna rodzina, więc są traktowane inaczej: Omarchy konfiguruje je z sensownymi ustawieniami domyślnymi i przełącza w natywny tryb Wayland (Wayland to system wyświetlania, na którym działa Omarchy), który jest potrzebny do skalowania ułamkowego i płynnego przewijania gładzikiem.

Nie otrzymują powyższych rozszerzeń Chromium i nie są objęte motywami Omarchy, więc te części doświadczenia musisz skonfigurować samodzielnie.

## Ladybird

Ladybird to przeglądarka napisana od podstaw, z własnym silnikiem, innym niż silnik Chromium czy Firefoxa. Jest wciąż w wersji alpha, więc spodziewaj się witryn, które jeszcze nie działają, a Omarchy instaluje ją taką, jaka jest: bez rozszerzeń, bez motywu, bez zasad. Nie ma też okna prywatnego, więc `Super + Shift + Alt + B` otwiera ją z tymczasowym profilem, który jest usuwany po jej zamknięciu. [Aplikacje webowe](19-web-apps.md) nadal działają w Chrome lub Chromium.

## Usuwanie przeglądarki

Każdą z tych przeglądarek, włącznie z Chrome, można ponownie usunąć w _Usuń > Przeglądarka_. Linki będą wtedy kierowane do Chrome lub Chromium, jeśli ta druga nadal jest zainstalowana.
