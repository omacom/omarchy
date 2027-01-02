# Instalowanie Omarchy

Na Macu z Apple Silicon instalujesz zamiast tego z macOS, bez ISO ani pendrive'a USB. Zobacz [Omarchy dla Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Na innych obsługiwanych maszynach Omarchy instaluje się z pendrive'a USB w zaledwie kilka sekund na najszybszych nowoczesnych maszynach i nie dłużej niż 30 sekund nawet na starszym komputerze. Instalacja jest zawsze w pełni zaszyfrowana, a instalacja na całym dysku wymazuje wybrany dysk, więc koniecznie zrób kopię zapasową, zanim użyjesz istniejącego dysku!

1. [Pobierz ISO Omarchy](https://omarchy.org/) dla swojej maszyny (zobacz [które ISO](#which-iso) poniżej).
2. Umieść je na pendrive'ie USB. Użyj [Rufus](https://rufus.ie/) w Windows, [balenaEtcher](https://etcher.balena.io/) na Macu lub [caligula](https://github.com/ifd3f/caligula) w Linuksie.
3. Wyłącz **Secure Boot** w ustawieniach UEFI (ekran oprogramowania układowego, który starsze PC nazywają BIOS-em), ale zostaw włączone **TPM 2.0**. Omarchy obsługuje Secure Boot, ale sam pendrive USB nie może się jeszcze z nim uruchomić, więc [konfigurujesz je](49-security.md#secure-boot) po zainstalowaniu Omarchy.
4. Uruchom komputer z pendrive'a.
5. Odpowiedz na pytania konfiguracyjne i potwierdź je w ten sposób:

   ![Tabela podsumowania instalatora z Twoimi odpowiedziami, z Yes i "No, change it" poniżej](images/install-config.webp)

6. Wybierz dysk do instalacji i usiądź wygodnie, żeby obejrzeć pokaz instalacji.

   ![Instalator informujący, że Omarchy zostało zainstalowane w 2.51 sekundy, z przyciskiem Reboot Now](images/install-done.webp)

Teraz jesteś gotowy na Omarchy!

Nie jesteś gotowy do instalacji? Naciśnij `Space` na ekranie powitalnym instalatora, aby wypróbować pełny pulpit Omarchy bez dotykania dysków. Sprzęt i sterowniki Twojej maszyny zostaną skonfigurowane na czas sesji, więc możesz naprawdę przetestować Wi-Fi, dźwięk, motywy i aplikacje.

### Które ISO

Są trzy obrazy ISO, więc wybierz ten dla swojej maszyny:

- **x86** dla PC z procesorem Intel lub AMD.
- **ARM** dla NVIDIA DGX Spark, laptopów RTX Spark od ASUS i Dell oraz Raspberry Pi 4.
- **Snapdragon** dla laptopów z procesorem Qualcomm Snapdragon.

W Chinach kontynentalnych pobierz zamiast tego obrazy ISO edycji chińskiej z [omarchy.cn](https://omarchy.cn/).

### Cały dysk czy dual boot

Instalator oferuje dwa rodzaje instalacji:

- **Instalacja na całym dysku** przejmuje cały dysk i wymazuje go.
- **Instalacja w wolnym miejscu** umieszcza Omarchy w nieprzydzielonym miejscu na dysku. W ten sposób możesz używać dual boot obok Windows lub innego systemu operacyjnego. Najpierw musisz wyłączyć BitLocker w Windows. Zobacz [instalacja dual-boot](04-dual-boot-install.md).

### Używaj klawiatury przewodowej lub 2.4ghz!

Szyfrowanie całego dysku nie pozwoli Ci wpisać hasła z klawiatury Bluetooth podczas uruchamiania, tak jak nie możesz użyć klawiatury Bluetooth do wejścia do BIOS-u na PC. Będziesz potrzebować klawiatury, która używa odbiornika 2.4ghz albo kabla (co i tak jest znacznie lepsze pod względem opóźnień!). Osobiście uwielbiam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalowanie dla innego właściciela

Jeśli przygotowujesz maszynę dla kogoś innego (członka rodziny, nowego pracownika, kupującego), nie powinieneś odpowiadać na osobiste pytania w jego imieniu. Naciśnij `Ctrl + C` na samym pierwszym ekranie instalatora (wybór klawiatury), a Omarchy zaproponuje przygotowanie maszyny dla innego właściciela.

System instaluje się od razu, ale cała osobista konfiguracja (układ klawiatury, nazwa użytkownika, hasło) zostaje odłożona do pierwszego uruchomienia maszyny. Dysk nadal jest zaszyfrowany, a hasło, które nowy właściciel wybierze przy tym pierwszym uruchomieniu, staje się również hasłem szyfrowania.

Maszynę, której już używałeś, również możesz przekazać bez ponownej instalacji. Zobacz [resetowanie komputera](49-security.md).

### Instalacje nienadzorowane

Obraz ISO może też zainstalować się całkowicie samodzielnie, bez klawiatury i bez kreatora, gdy otrzyma swoją konfigurację na drugim dysku. W ten sposób traktujesz Omarchy jako obraz bazowy dla VM i maszyn flotowych. Zobacz [instalacje nienadzorowane](06-unattended-installs.md).

### Szyfrowanie

Nie ma opcji instalacji bez szyfrowania. To bezpieczny i odpowiedzialny wybór dla każdego komputera, który może zostać zgubiony lub ukradziony. Nie chcesz, żeby ktokolwiek z dostępem do Twojego sprzętu mógł dostać się do Twoich danych!

W przypadku maszyny, która musi uruchamiać się bez nikogo, kto mógłby wpisać hasło dysku, takiej jak maszyna zdalna lub taka, którą przekazałeś agentowi, włącz zamiast tego [Logowanie bez hasła](49-security.md#passwordless-login).

### Pomoc, gdy utkniesz

Jeśli utkniesz, zazwyczaj znajdziesz kogoś chętnego do pomocy na kanale _#omarchy-help_ na [społecznościowym Discordzie](https://omarchy.org/discord).
