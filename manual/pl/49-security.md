# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. Ma to być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_, w którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez niczego do skonfigurowania z Twojej strony:

- **Bieżące ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w Linuksie. Twoje hasło dysku chroni Twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora sieciowa jest włączona.** Cały ruch przychodzący jest zablokowany, z wyjątkiem niewielkiej części, której potrzebuje sieć domowa. Zobacz [zapora sieciowa](#the-firewall).
- **Poprawki bezpieczeństwa trafiają szybko.** Arch, dystrybucja, na której zbudowane jest Omarchy, to dystrybucja rolling, więc poprawka każdej podatności jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update` i ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Reszta tego rozdziału dotyczy tego, co możesz zmienić: Twoich haseł, tego, kiedy komputer o nie pyta, jak przekazać komputer dalej oraz Secure Boot. W sprawie logowania odciskiem palca i FIDO2 zobacz [uwierzytelnianie sprzętowe](38-hardware-authentication.md).

## Zmiana haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je jako takie same, a _Update > Password_ w menu Omarchy (`Super + Space`) zmienia oba naraz, więc pozostają takie same. Pyta o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia Twoje hasło logowania tak, aby pasowało.

- Na komputerze bez szyfrowania dysku zmienia tylko Twoje hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_. Zapyta o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi Twoje hasło logowania na nie.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom w terminalu `omarchy drive password`.

## Sudo bez hasła

Czasami chcesz, żeby `sudo` przestało pytać, najczęściej wtedy, gdy agent AI wykonuje za Ciebie długi ciąg prac systemowych. _Setup > Security > Passwordless Sudo_ pyta, jak długo zezwalać na dostęp: **15 minut**, **1 godzina**, **1 dzień** lub **Na stałe**. Dopóki dostęp jest aktywny, obok pozostałych wskaźników na górnym pasku pojawia się czerwona ikona ostrzeżenia. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć dostęp. Możesz też podać własną liczbę minut (od 1 do 1440) poleceniem `omarchy sudo passwordless 30` albo użyć `omarchy sudo passwordless permanent`.

Dostęp ograniczony czasowo wygasa automatycznie, w tym natychmiast po wznowieniu z uśpienia, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Dostęp stały przetrwa ponowne uruchomienia i pozostaje włączony, dopóki go nie wyłączysz.

Aktualizacja Omarchy może zakończyć dostęp ograniczony czasowo wcześniej. A jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że dostęp bez hasła jest wyłączony.

Miej co do tego jasność: dopóki jest włączony, wszystko, co działa jako Twój użytkownik, może bez pytania zrobić jako root wszystko. Właśnie o to chodzi i właśnie na tym polega całe ryzyko.

## Logowanie bez hasła

Niektóre komputery muszą uruchamiać się, gdy nie ma nikogo, kto wpisałby hasło dysku: komputer zdalny, serwer domowy albo taki, który przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc komputer uruchamia się prosto do pulpitu, na **Następne uruchomienie**, **Następne 3 uruchomienia** lub **Zawsze**. Budzenie ze snu również przestaje pytać o Twoje hasło. Uruchom to ponownie, aby wyłączyć, co usuwa klucz z dysku.

Dopóki jest włączone, szyfrowanie nie chroni już komputera przed kimś, kto go zabierze: klucz podróżuje razem z nim. Włączaj je tylko na tak długo, jak tego potrzebujesz. (W sprawie instalacji takich komputerów bez udziału człowieka zobacz [instalacje nienadzorowane](06-unattended-installs.md).)

## Agent SSH

Jeśli Twój klucz SSH ma hasło, jesteś o nie pytany za każdym razem, gdy używasz `ssh` lub `git push`. Agent SSH przechowuje dla Ciebie odblokowany klucz, więc hasło wpisujesz raz. Omarchy nie uruchamia go od razu po instalacji, ale włączenie go to jeden krok:

1. Wybierz _Setup > Security > SSH Agent_ w menu Omarchy.
2. Wyloguj się i zaloguj ponownie, aby każda aplikacja o nim wiedziała.

Przy pierwszym użyciu klucza z hasłem okno dialogowe poprosi o nie, z opcją zapamiętania go w Twoim pęku kluczy, abyś nie był pytany ponownie.

Aby wyłączyć, wybierz _Remove > Services > SSH Agent_ i wyloguj się oraz zaloguj ponownie.

Jeśli używasz 1Password do swoich kluczy SSH, nie potrzebujesz tego. 1Password ma własnego agenta.

## Zapora sieciowa

Zapora sieciowa jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolone przychodzące | Dlaczego |
| --- | --- |
| Port 53317 | Udostępnianie plików [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym uzyskiwanie adresu z Twojego routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko na adresie mostu Docker (172.17.0.1), własnym resolverze komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Jeszcze dwie rzeczy są zablokowane, choć mógłbyś oczekiwać, że będą otwarte:

- **SSH jest wyłączone**, dopóki nie włączysz go przez _Setup > Security > SSHD_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciwko atakom brute force).
- **Docker nie może przypadkiem otworzyć portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy polega wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (na komputerach ARM z repozytoriów Arch Linux ARM) oraz własnego Omarchy Package Repository. Możesz instalować oprogramowanie z AUR, ale instalacja bazowa tego nie robi. Tylko kilka opcjonalnych instalacji, np. przeglądarki firm trzecich, pobiera z AUR.

Infrastruktura dystrybucji Omarchy (ISO, pakiety Omarchy, mirror Arch) jest hostowana w CDN Cloudflare, za jego ochroną przed DDoS, co zapewnia jej dostępność. Wszystko jest podpisane, zobacz [klucze podpisywania](#signing-keys).

## Przekazywanie komputera, którego już używałeś

Jeśli przekazujesz swój komputer komuś innemu, nie musisz instalować go ponownie. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, podaj hasło szyfrowania dysku, jeśli zostaniesz o nie poproszony, i uruchom ponownie.

To kasuje każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe, które wprowadziłeś od instalacji, oraz czyści tożsamość komputera: połączenia sieciowe, klucze hosta i całą resztę. To, co wstanie, to kreator konfiguracji z pierwszego uruchomienia, gotowy, by jego nowy właściciel wpisał własne imię i hasło, które odblokowuje też dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które musisz wiedzieć wcześniej:

- Działa to poprzez przywrócenie bazowej [migawki](48-system-snapshots.md), którą wykonuje instalator, więc jest dostępne tylko na komputerach zainstalowanych z ISO Omarchy.
- Przywrócenie ustawień fabrycznych nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku kasuje Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, przed ponowną instalacją i przekazaniem komputera użyj procedury bezpiecznego wymazywania producenta dysku.
- Jeśli włączyłeś Secure Boot, [wyłącz go](#turn-off-secure-boot) przed resetem. Komputer, który dla Secure Boot został przeniesiony na systemd-boot, wraca do swojego pierwotnego bootloadera, więc jego kolejny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisywania

Każde ISO i pakiet Omarchy jest podpisany, więc możesz sprawdzić, czy to, co pobrałeś, jest tym, co opublikowało Omarchy. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj w openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i właśnie w ten sposób każda przyszła zmiana klucza trafia na Twój komputer.

Podpis dla każdej wersji ISO znajdziesz, dodając `.sig` do jej URL, np. `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edycji chińskiej zaczynają się natomiast od `omarchy-cn`, np. `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że Twój komputer sprawdza, czy bootloader (mały program, który uruchamia Omarchy) i jądro są podpisane, zanim je uruchomi, więc nic, przy czym manipulowano, nie może załadować się przy starcie. Nie potrzebujesz go do codziennego użycia, ale niektóre gry tak, np. [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów Intel i AMD. Nie jest dostępny na komputerach ARM (laptopach RTX Spark, DGX Spark, laptopach Snapdragon, Raspberry Pi), Macach, Steam Decku ani HP ZBook Ultra G3a 16. ZBook potrzebuje obejścia problemu snu, które koliduje z Secure Boot.

Najłatwiejszy sposób skonfigurowania go to _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), który prowadzi Cię przez wszystko poniżej i otwiera się ponownie po każdym ponownym uruchomieniu. Jeśli tej pozycji menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji. Kroki poniżej to to samo, zrobione ręcznie.

Kilka kroków odbywa się w Twoich ustawieniach UEFI, na ekranie konfiguracji firmware, który dawniej nazywano BIOS. `systemctl reboot --firmware-setup` uruchamia ponownie prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączone.
- Niektórych starszych migawek nie można przywrócić.

Następnie sprawdź każde z poniższych:

- **Windows z BitLocker?** [Wstrzymaj BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w swoich ustawieniach UEFI.
- **Aktualny?** Uruchom `omarchy update` i uruchom ponownie, jeśli Cię o to poprosi.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, chip bezpieczeństwa w Twoim komputerze (często zwany Intel PTT lub AMD fTPM), oraz **IOMMU**, które odgradza to, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Twoje ustawienia UEFI muszą na to pozwalać. Niektóre laptopy, np. wiele Razer Blades, na to nie pozwalają i jeszcze nie mogą używać Secure Boot.
- **Który bootloader?** Uruchom `omarchy boot backend`. Jeśli powie `limine`, musisz użyć menu zamiast kroków poniżej, ponieważ najpierw przenosi Twój komputer na systemd-boot, bootloader, którego potrzebuje Secure Boot. Wymaga to dwóch ponownych uruchomień i nie można tego cofnąć. Przeniesienie kasuje Twoje starsze migawki, a Windows może zniknąć z menu rozruchowego, więc przed rozpoczęciem upewnij się, że własne menu rozruchowe Twojego komputera może uruchomić Windows.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisze, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom sprawdzenie ponownie.

2. Jeśli już skonfigurowałeś Omarchy Secure Boot i zachowałeś jego klucze albo zarządzasz swoimi kluczami za pomocą `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj się z tym, kto zarządza tymi kluczami. Wyczyszczenie ich może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI poleceniem `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w tabeli poniżej, a następnie zapisz i wyjdź.

3. Z powrotem w Omarchy włącz Secure Boot i uruchom ponownie:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Większość komputerów sama włącza Secure Boot po tym. Jeśli Twój tego nie robi, włącz je w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**.

5. Sprawdź, czy działa. Każda linia powinna mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję swojego komputera, jeśli nie możesz tego znaleźć.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Zostaw Custom Mode włączony. Jeśli na komputerze stacjonarnym z kartą graficzną ekran pozostaje potem czarny przy starcie, podłącz monitor do płyty głównej. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. W niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaproponuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, a następnie potwierdź po ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Zostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać swojego klucza odzyskiwania, gdy zmieni się konfiguracja rozruchu. Więc jeśli używasz też Windows z BitLocker, wstrzymaj go podczas konfigurowania Secure Boot. (Wstrzymanie tutaj wystarczy. Instalowanie Omarchy obok Windows to co innego: do tego BitLocker musi zostać [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzieś poza tym komputerem. Następnie, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy włączyć BitLocker ponownie, uruchom Windows z własnego menu rozruchowego swojego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, najpierw [go wstrzymaj](#windows-and-bitlocker).
2. Uruchom ponownie do ustawień UEFI poleceniem `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Sprawdzenie wspomina o modułach DKMS | Moduły DKMS to sterowniki, które Twój komputer zbudował sam, a Secure Boot nie może ich załadować. Usuń pakiet `-dkms`, który wymienia, oraz jego pozostały folder w `/var/lib/dkms`, albo zastąp go podpisaną wersją Omarchy, np. `linux-omarchy-nvidia-open` zamiast `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas rejestrowania | Twoje firmware mogło wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, np. `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w linii `sbctl tracking`. Jeśli błąd wymienia jądro, zainstaluj je ponownie poleceniem `sudo pacman -S linux-omarchy`. Jeśli wymienia loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Przywrócenie ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |
