# Pierwsze kroki

Omarchy instaluje się przy użyciu obrazu ISO. Możesz wybrać instalację na całym dysku, która przejmuje cały dysk, albo instalację w wolnym miejscu, która umieszcza Omarchy w nieprzydzielonym miejscu na dysku — w ten sposób możesz korzystać z dual boot obok Windows lub innego systemu operacyjnego (zobacz [instalacja dual boot](50-dual-boot-install.md) — pamiętaj, że najpierw musisz wyłączyć BitLocker w Windows). Tak czy inaczej, instalacja domyślnie stosuje pełne szyfrowanie, a opcja całego dysku wyczyści wybrany dysk, więc koniecznie zrób kopię zapasową przed użyciem istniejącego dysku!

Na Macu z Apple Silicon instalujesz z poziomu macOS, bez obrazu ISO ani pendrive'a USB. Zobacz [Omarchy dla Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najpierw [pobierz obraz ISO Omarchy](https://omarchy.org/), umieść go na pendrive'ie USB (użyj [Rufus](https://rufus.ie/) w Windows, [balenaEtcher](https://etcher.balena.io/) na Macu albo [caligula](https://github.com/ifd3f/caligula) w Linuksie) i uruchom komputer z tego pendrive'a.

_Musisz wyłączyć Secure Boot i/lub TPM w BIOS-ie. Musisz je wyłączyć, aby móc zainstalować Omarchy. To mechanizmy bezpieczeństwa Microsoftu przeznaczone dla Windows i powiązanych z Microsoftem dystrybucji Linuksa._

Następnie odpowiedz na pytania konfiguracyjne i potwierdź je w ten sposób:

 ![install-config](images/install-config.webp)

Następnie wybierz dysk do instalacji, usiądź wygodnie i oglądaj pokaz instalacji. Na najszybszych nowoczesnych maszynach może to potrwać mniej niż minutę, ale nawet na starszym komputerze nie powinno zająć więcej niż 5 minut.

 ![install-done](images/install-done.webp)

Teraz wszystko gotowe — możesz korzystać z Omarchy!

### Używaj klawiatury przewodowej lub 2.4ghz!

Pełne szyfrowanie dysku nie pozwoli Ci wpisać hasła z klawiatury Bluetooth podczas uruchamiania. Tak samo jak nie możesz użyć klawiatury Bluetooth, aby wejść do BIOS-u na PC. Będziesz potrzebować klawiatury, która korzysta z odbiornika 2.4ghz albo z kabla (co i tak jest znacznie lepsze pod względem opóźnień!). Osobiście uwielbiam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalacja dla innego właściciela

Jeśli przygotowujesz maszynę dla kogoś innego — członka rodziny, nowego pracownika, kupującego — nie powinieneś odpowiadać na osobiste pytania w jego imieniu. Naciśnij `Ctrl + C` na samym pierwszym ekranie instalatora (wybór klawiatury), a Omarchy zaproponuje przygotowanie maszyny dla innego właściciela. System zainstaluje się od razu, ale cała osobista konfiguracja — układ klawiatury, nazwa użytkownika, hasło — zostanie odłożona do pierwszego uruchomienia maszyny. Dysk nadal jest domyślnie szyfrowany, a hasło, które nowy właściciel wybierze przy tym pierwszym uruchomieniu, stanie się również hasłem szyfrowania. (Maszynę, której już używałeś, również możesz przekazać bez ponownej instalacji — zobacz [resetowanie komputera](48-security.md).)

### Instalacje nienadzorowane

Obraz ISO może też zainstalować się całkowicie samodzielnie — bez klawiatury, bez kreatora — gdy otrzyma swoją konfigurację na drugim dysku. To sposób, aby traktować Omarchy jako obraz bazowy dla VM i flot maszyn. Zobacz [instalacje nienadzorowane](51-unattended-installs.md).

### Szyfrowanie

Omarchy zawsze instaluje się z szyfrowaniem. To bezpieczny, odpowiedzialny wybór dla każdego komputera, który może zostać zgubiony lub ukradziony. Nie chcesz, aby ktokolwiek z dostępem do Twojego sprzętu mógł dostać się do Twoich danych!

W przypadku maszyny, która musi uruchamiać się bez nikogo, kto mógłby wpisać hasło dysku, takiej jak maszyna zdalna albo taka, którą przekazałeś agentowi, włącz zamiast tego [logowanie bez hasła](48-security.md#passwordless-login).

### Język

Omarchy mówi w 50 językach — to ten sam zestaw co na omarchy.org — a domyślnym jest angielski. Aby zmienić język, otwórz menu Omarchy i przejdź do _Konfiguracja > Region > Język_ albo uruchom `omarchy language <code>` w terminalu (`omarchy language list` pokazuje kody). Menu, pulpit i własne powiadomienia Omarchy zmienią język natychmiast, a każda aplikacja, którą otworzysz później, również pójdzie w ich ślady. Aplikacje, które były już otwarte, przełączą się po ich ponownym uruchomieniu.

Aby zachować język, ale zapisywać daty, godziny, liczby, pieniądze, jednostki i rozmiary papieru tak, jak robi to inny region (na przykład angielski z europejskimi datami i zegarem 24-godzinnym), wybierz region w _Konfiguracja > Region > Formaty_, gdzie przy każdej opcji widać przykład, albo uruchom `omarchy region formats <code>` (`omarchy region formats list` pokazuje kody). _Tak samo jak język_ wraca do formatów właściwych dla danego języka. Podobnie jak zmiana języka, dotyczy to aplikacji, które otworzysz później.

### Pomoc, gdy utkniesz

Jeśli utkniesz, zazwyczaj znajdziesz kogoś chętnego do pomocy na kanale _#omarchy-help_ na [społecznościowym Discordzie](https://omarchy.org/discord).
