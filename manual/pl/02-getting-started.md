# Instalowanie Omarchy

Na Macu z Apple Silicon instalujesz zamiast tego z systemu macOS, bez ISO ani pendrive'a USB. Zobacz [Omarchy dla Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Na innych obsługiwanych maszynach Omarchy instaluje się z pendrive'a USB w mniej niż minutę na najszybszych nowoczesnych maszynach i nie dłużej niż 5 minut nawet na starszym komputerze. Instalacja jest zawsze w pełni zaszyfrowana, a instalacja na całym dysku wymazuje wybrany dysk, więc koniecznie zrób kopię zapasową, zanim użyjesz istniejącego dysku!

1. [Pobierz ISO Omarchy](https://omarchy.org/) dla swojej maszyny (zobacz [które ISO](#which-iso) poniżej).
2. Umieść je na pendrive'ie USB. Użyj [Rufus](https://rufus.ie/) w systemie Windows, [balenaEtcher](https://etcher.balena.io/) na Macu lub [caligula](https://github.com/ifd3f/caligula) w systemie Linux.
3. Wyłącz **Secure Boot** w ustawieniach UEFI (na ekranie oprogramowania układowego, który starsze PC nazywają BIOS-em), ale zostaw włączone **TPM 2.0**. Omarchy obsługuje Secure Boot, ale sam pendrive USB nie może się jeszcze z nim uruchomić, więc [skonfigurujesz je](49-security.md#secure-boot), gdy Omarchy zostanie zainstalowane.
4. Uruchom komputer z pendrive'a.
5. Odpowiedz na pytania konfiguracyjne i potwierdź je w ten sposób:

![Tabela podsumowania Twoich odpowiedzi w instalatorze, z Yes i „No, change it” poniżej](images/install-config.webp)

6. Wybierz dysk do instalacji i usiądź wygodnie, żeby obejrzeć pokaz instalacji.

![Instalator informuje, że Omarchy zainstalowano w 2.51 sekundy, z przyciskiem Reboot Now](images/install-done.webp)

Teraz jesteś gotowy na Omarchy!

Nie jesteś gotowy do instalacji? Naciśnij `Space` na ekranie powitalnym instalatora, aby wypróbować pełny pulpit Omarchy bez dotykania dysków. Sprzęt i sterowniki Twojej maszyny są skonfigurowane na czas sesji, więc możesz naprawdę przetestować Wi-Fi, dźwięk, motywy i aplikacje.

### Które ISO

Istnieją trzy obrazy ISO, więc wybierz ten dla swojej maszyny:

- **x86** dla PC z procesorem Intel lub AMD.
- **ARM** dla NVIDIA DGX Spark, laptopów RTX Spark firm ASUS i Dell oraz Raspberry Pi 4.
- **Snapdragon** dla laptopów z procesorem Qualcomm Snapdragon.

W Chinach kontynentalnych zamiast tego pobierz obrazy ISO edycji chińskiej z [omarchy.cn](https://omarchy.cn/).

### Cały dysk czy dual boot

Instalator oferuje dwa rodzaje instalacji:

- **Instalacja na całym dysku** przejmuje cały dysk i go wymazuje.
- **Instalacja w wolnym miejscu** umieszcza Omarchy w nieprzydzielonym miejscu na dysku. W ten sposób możesz uruchamiać je w trybie dual boot obok systemu Windows lub innego systemu operacyjnego. Najpierw musisz wyłączyć funkcję BitLocker w systemie Windows. Zobacz [instalacja dual boot](04-dual-boot-install.md).

### Używaj klawiatury przewodowej lub 2.4ghz!

Szyfrowanie całego dysku nie pozwoli Ci wprowadzić hasła z klawiatury Bluetooth przy uruchamianiu, tak samo jak nie możesz użyć klawiatury Bluetooth, aby wejść do BIOS-u na PC. Będziesz potrzebować klawiatury, która korzysta z odbiornika 2.4ghz albo z kabla (co i tak jest znacznie lepsze pod względem opóźnień!). Osobiście uwielbiam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalowanie dla innego właściciela

Jeśli przygotowujesz maszynę dla kogoś innego (członka rodziny, nowego pracownika, kupującego), nie powinieneś odpowiadać na osobiste pytania w jego imieniu. Naciśnij `Ctrl + C` na samym pierwszym ekranie instalatora (wybór klawiatury), a Omarchy zaproponuje zamiast tego przygotowanie maszyny dla innego właściciela.

System instaluje się od razu, ale cała osobista konfiguracja (układ klawiatury, nazwa użytkownika, hasło) jest odkładana do pierwszego uruchomienia maszyny. Dysk nadal jest zaszyfrowany, a hasło, które nowy właściciel wybierze przy tym pierwszym uruchomieniu, staje się również hasłem szyfrowania.

Maszynę, której już używałeś, można przekazać dalej również bez ponownej instalacji. Zobacz [resetowanie komputera](49-security.md).

### Instalacje nienadzorowane

Obraz ISO może też zainstalować się całkowicie samodzielnie, bez klawiatury i bez kreatora, gdy otrzyma swoją konfigurację na drugim dysku. To sposób, aby traktować Omarchy jako obraz bazowy dla maszyn VM i flot maszyn. Zobacz [instalacje nienadzorowane](06-unattended-installs.md).

### Szyfrowanie

Nie ma opcji instalacji bez szyfrowania. To bezpieczny i odpowiedzialny wybór dla każdego komputera, który może zostać zgubiony lub ukradziony. Nie chcesz, aby ktokolwiek z dostępem do Twojego sprzętu mógł dostać się do Twoich danych!

Dla maszyny, która musi uruchamiać się bez nikogo, kto wpisałby hasło dysku, takiej jak maszyna zdalna lub taka, którą przekazałeś agentowi, włącz zamiast tego [Logowanie bez hasła](49-security.md#passwordless-login).

### Język

Omarchy mówi w 50 językach, w tym samym zestawie co omarchy.org, a językiem domyślnym jest angielski. Aby przełączyć, otwórz menu Omarchy i przejdź do _Ustawienia > Region > Język_ lub uruchom `omarchy language <code>` w terminalu (`omarchy language list` pokazuje kody). Menu, pulpit i własne powiadomienia Omarchy zmieniają język od razu, a każda aplikacja, którą otworzysz później, również za nimi podąża. Aplikacje, które były już otwarte, przełączą się po ich ponownym uruchomieniu.

![Menu Omarchy przełączające się między językiem angielskim, katalońskim, greckim, polskim i syngaleskim](images/language-menu.webp)

Aby zachować język, ale zapisywać daty, godziny, liczby, pieniądze, jednostki i formaty papieru tak, jak robi to inny region (na przykład angielski z europejskimi datami i zegarem 24-godzinnym), wybierz region w _Ustawienia > Region > Formaty_, gdzie każdy wybór pokazuje przykład, lub uruchom `omarchy region formats <code>` (`omarchy region formats list` pokazuje kody). _Tak samo jak język_ wraca do formatów właściwych dla języka. Podobnie jak przełączenie języka, dotyczy to aplikacji, które otworzysz później.

Omarchy występuje w dwóch edycjach. Edycja chińska ma chińskie mirrory Omarchy (serwery, z których pobierane są aktualizacje) oraz aplikacje działające w Chinach kontynentalnych zamiast zablokowanych, wraz z ich skrótami klawiszowymi. Edycja globalna to cała reszta. Instalator wybiera edycję chińską na podstawie strefy czasowej Chin kontynentalnych.

Aby przełączyć, wybierz _Chiny_ lub _Globalna_ w _Ustawienia > Region > Edycja_ lub uruchom `omarchy region set cn` albo `omarchy region set global`. Dodaje to aplikacje i skróty klawiszowe edycji oraz od razu aktualizuje system z jej mirrorów; narzędzia programistyczne, takie jak npm, pip i Go, podążą za tym po następnym ponownym uruchomieniu.

### Pomoc, jeśli utkniesz

Jeśli utkniesz, zwykle znajdziesz kogoś chętnego do pomocy na kanale _#omarchy-help_ na [Discordzie społeczności](https://omarchy.org/discord).
