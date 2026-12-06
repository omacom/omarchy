# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. To ma być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_, w którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez żadnej konfiguracji z Twojej strony:

- **Bieżący obraz ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w Linuksie. Hasło do dysku chroni Twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora sieciowa jest włączona.** Cały ruch przychodzący jest blokowany, z wyjątkiem tego niewielkiego zakresu, którego potrzebuje sieć domowa. Zobacz [zaporę sieciową](#the-firewall).
- **Poprawki bezpieczeństwa docierają szybko.** Arch, dystrybucja, na której zbudowano Omarchy, jest dystrybucją ciągłą, więc poprawka każdej luki jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update` i już ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Pozostała część tego rozdziału opisuje to, co możesz zmienić: swoje hasła, kiedy maszyna o nie prosi, jak przekazać maszynę dalej oraz Secure Boot. Informacje o logowaniu odciskiem palca i FIDO2 znajdziesz w [uwierzytelnianiu sprzętowym](38-hardware-authentication.md).

## Zmiana haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je jako takie same, a _Update > Password_ w menu Omarchy (`Super + Space`) zmienia oba naraz, więc pozostają takie same. Program prosi o bieżące hasło do dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia hasło logowania tak, aby było zgodne.

- Na maszynie bez szyfrowania dysku zmienia tylko hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_. Program poprosi o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi je jako hasło logowania.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy drive password` w terminalu.

## sudo bez hasła

Czasem chcesz, aby `sudo` przestało pytać o hasło, najczęściej gdy agent AI wykonuje za Ciebie długi odcinek pracy systemowej. _Setup > Security > Passwordless Sudo_ pyta, na jak długo zezwolić na dostęp: **15 minut**, **1 godzina**, **1 dzień** lub **Na stałe**. Gdy dostęp jest aktywny, obok pozostałych wskaźników na górnym pasku pojawia się czerwona ikona ostrzeżenia. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć dostęp. Możesz też podać własną liczbę minut (od 1 do 1440) za pomocą `omarchy sudo passwordless 30` albo użyć `omarchy sudo passwordless permanent`.

Dostęp czasowy wygasa automatycznie, w tym natychmiast po wznowieniu z uśpienia, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Dostęp stały przetrwa ponowne uruchomienia i pozostaje włączony, dopóki go nie wyłączysz.

Aktualizacja Omarchy może zakończyć dostęp czasowy przed czasem. A jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że dostęp bez hasła jest wyłączony.

Miej co do tego jasność: gdy jest włączony, wszystko, co działa jako Twój użytkownik, może zrobić wszystko jako root bez pytania. To jest cały sens i to jest też całe ryzyko.

## Logowanie bez hasła

Niektóre maszyny muszą uruchamiać się bez nikogo, kto wpisałby hasło do dysku: maszyna zdalna, serwer domowy albo taka, którą przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc maszyna uruchamia się prosto do pulpitu, na **Następne uruchomienie**, **Następne 3 uruchomienia** lub **Zawsze**. Wybudzenie ze snu również przestaje pytać o hasło. Uruchom to ponownie, aby wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już maszyny przed kimś, kto ją zabierze: klucz podróżuje razem z nią. Włączaj je tylko na tak długo, jak potrzebujesz. (W sprawie bezobsługowych instalacji takich maszyn zobacz [instalacje nienadzorowane](06-unattended-installs.md).)

## Agent SSH

Jeśli Twój klucz SSH ma hasło, jesteś o nie proszony przy każdym `ssh` lub `git push`. Agent SSH przechowuje za Ciebie odblokowany klucz, więc hasło wpisujesz raz. Omarchy nie uruchamia go od razu po instalacji, ale włączenie go to jeden krok:

1. Wybierz _Setup > Security > SSH Agent_ w menu Omarchy.
2. Wyloguj się i zaloguj ponownie, aby każda aplikacja o nim wiedziała.

Przy pierwszym użyciu klucza z hasłem pojawi się okno dialogowe proszące o nie, z opcją zapamiętania go w bazie kluczy, aby nie pytać ponownie.

Aby go wyłączyć, wybierz _Remove > Services > SSH Agent_ i wyloguj się, a potem zaloguj ponownie.

Jeśli używasz 1Password do swoich kluczy SSH, nie potrzebujesz tego. 1Password ma własnego agenta.

## Zapora sieciowa

Zapora sieciowa jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolony ruch przychodzący | Dlaczego |
| --- | --- |
| Port 53317 | Udostępnianie plików [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w sieci odnajdywać się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym pobieranie adresu z routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko na adresie mostu Docker (172.17.0.1), własnym resolverze komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Dwie kolejne rzeczy są zablokowane, choć mógłbyś oczekiwać, że będą otwarte:

- **SSH jest wyłączone** do czasu, aż włączysz je przez _Setup > Security > SSHD_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciw atakom brute force).
- **Docker nie może przez przypadek otworzyć portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione na zewnątrz.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy opiera się wyłącznie na pakietach z własnych repozytoriów Archa core/extra/multilib (na maszynach ARM — Arch Linux ARM) oraz własnego Omarchy Package Repository. Możesz instalować oprogramowanie z AUR, ale instalacja podstawowa tego nie robi. Tylko kilka opcjonalnych instalacji, np. przeglądarki firm trzecich, pobiera pakiety z AUR.

Infrastruktura dystrybucji Omarchy (obrazy ISO, pakiety Omarchy, mirror Archa) jest hostowana w CDN Cloudflare, za jego ochroną przed DDoS, co utrzymuje jej dostępność. Wszystko jest podpisane, zobacz [klucze podpisywania](#signing-keys).

## Przekazywanie dalej używanej maszyny

Jeśli przekazujesz swoją maszynę komuś innemu, nie musisz jej reinstalować. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, podaj hasło szyfrowania dysku, jeśli zostaniesz o nie poproszony, i uruchom ponownie.

To kasuje każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe wprowadzone od instalacji oraz czyści tożsamość maszyny: połączenia sieciowe, klucze hosta i wszystko. To, co wstanie ponownie, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wpisał własne imię i hasło, które odblokowuje również dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które warto wiedzieć najpierw:

- Działa to przez przywrócenie bazowej [migawki](48-system-snapshots.md), którą tworzy instalator, więc jest dostępne tylko na maszynach zainstalowanych z obrazu ISO Omarchy.
- Przywracanie ustawień fabrycznych nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, przed reinstalacją i przekazaniem maszyny dalej użyj procedury bezpiecznego wymazywania producenta dysku.
- Jeśli włączyłeś Secure Boot, [wyłącz go](#turn-off-secure-boot) przed resetowaniem. Maszyna przeniesiona do systemd-boot na potrzeby Secure Boot wraca do pierwotnego bootloadera, więc jej następny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisywania

Każdy obraz ISO i pakiet Omarchy jest podpisany, więc możesz sprawdzić, czy to, co pobrałeś, jest tym, co Omarchy opublikowało. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i w ten sposób każda przyszła zmiana klucza trafi na Twoją maszynę.

Podpis dla dowolnego wydania ISO znajdziesz, dodając `.sig` do jego adresu URL, np. `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji chińskiej zaczynają się zamiast tego od `omarchy-cn`, np. `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że komputer sprawdza, czy bootloader (mały program, który uruchamia Omarchy) oraz jądro są podpisane, zanim je uruchomi, więc przy starcie nie może załadować się nic, w co ingerowano. Nie potrzebujesz tego do codziennego użytku, ale niektóre gry tak, np. [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów PC z procesorami Intel i AMD oraz na maszynach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym jądrem ARM64 (`linux-omarchy-efi-signed`, np. obsługiwane laptopy Snapdragon). Nie jest dostępny na komputerach Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na maszynach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot. ZBook wymaga obejścia problemu z uśpieniem, które koliduje z Secure Boot.

Najłatwiejszy sposób konfiguracji to _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), które prowadzi Cię przez wszystko poniżej i otwiera się ponownie po każdym restarcie. Jeśli tego elementu menu nie ma, Secure Boot nie jest dostępny w tej instalacji. Poniższe kroki to to samo wykonywane ręcznie.

Kilka kroków odbywa się w ustawieniach UEFI, ekranie konfiguracji firmware, który kiedyś nazywano BIOS-em. `systemctl reboot --firmware-setup` restartuje bezpośrednio do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączony.
- Niektórych starszych migawek nie można przywrócić.

Następnie sprawdź każde z poniższych:

- **Windows z BitLockerem?** [Zawieś BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- **Aktualny system?** Uruchom `omarchy update` i uruchom ponownie, jeśli poprosi.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, układ bezpieczeństwa w komputerze (często zwany Intel PTT lub AMD fTPM), oraz **IOMMU**, który ogranicza to, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Ustawienia UEFI muszą na to pozwalać. Niektóre laptopy, np. wiele modeli Razer Blade, nie pozwalają i jeszcze nie mogą używać Secure Boot.
- **Który bootloader?** Uruchom `omarchy boot backend`. Jeśli powie `limine`, musisz użyć menu zamiast poniższych kroków, ponieważ najpierw przeniesie komputer do systemd-boot, bootloadera, którego potrzebuje Secure Boot. Zajmuje to dwa restarty i nie można tego cofnąć. Przeniesienie usuwa starsze migawki, a Windows może zniknąć z menu rozruchu, więc przed rozpoczęciem upewnij się, że własne menu rozruchu komputera może uruchomić Windows.

### Włączanie Secure Boot

1. Sprawdź, czy komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisze, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom sprawdzenie ponownie.

2. Jeśli już skonfigurowałeś Secure Boot Omarchy i zachowałeś jego klucze albo zarządzasz kluczami przy użyciu `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj się z osobą zarządzającą tymi kluczami. Wyczyszczenie ich może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie komputer do ustawień UEFI za pomocą `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w tabeli poniżej, następnie zapisz i wyjdź.

3. Z powrotem w Omarchy zarejestruj klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie komputer bezpośrednio do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym uruchomieniu bezpośrednio po **Clear All Secure Boot Keys** firmware HP może raz wymazać nowo zarejestrowane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zarejestruj je jeszcze raz, a następnie włącz **Secure Boot** w UEFI. Na innych modelach uruchom ponownie normalnie.

4. Większość komputerów sama włącza po tym Secure Boot. Jeśli Twój nie, włącz go w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**.

5. Sprawdź, czy działa. Każda linia powinna mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli zawiesiłeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc jeśli nie możesz jej znaleźć, sprawdź instrukcję komputera.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Pozostaw Custom Mode włączony. Jeśli potem na komputerze stacjonarnym z kartą graficzną ekran przy starcie pozostaje czarny, podłącz monitor do płyty głównej zamiast tego. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaproponuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (lub _Boot Options_ w OmniBook): **Clear All Secure Boot Keys**, a następnie potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pozostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać klucza odzyskiwania, gdy zmieni się konfiguracja rozruchu. Więc jeśli używasz też Windows z BitLockerem, zawieś go na czas konfiguracji Secure Boot. (Zawieszenie tutaj wystarczy. Instalowanie Omarchy obok Windows jest inne: w tym celu BitLocker musi być [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzie indziej niż na tym komputerze. Następnie, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy, aby ponownie włączyć BitLocker, uruchom Windows z własnego menu rozruchu komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLockerem, [zawieś go](#windows-and-bitlocker) najpierw.
2. Uruchom ponownie komputer do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli zawiesiłeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Sprawdzenie wspomina o modułach DKMS | Moduły DKMS to sterowniki, które komputer zbudował sam, a Secure Boot nie może ich załadować. Usuń pakiet `-dkms`, który wymienia, oraz jego pozostały folder w `/var/lib/dkms`, albo zastąp go podpisaną wersją Omarchy, np. `linux-omarchy-nvidia-open` zamiast `nvidia-open-dkms`. W przypadku kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas rejestracji | Twój firmware mógł wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, np. `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w linii `sbctl tracking`. Jeśli błąd wymienia jądro, reinstaluj je za pomocą `sudo pacman -S linux-omarchy`. Jeśli wymienia loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Przywracanie ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |
