# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. To ma być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_, w którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez niczego do skonfigurowania z Twojej strony:

- **Aktualny obraz ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w Linuksie. Twoje hasło do dysku chroni Twoje pliki, jeśli Twój komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora sieciowa jest włączona.** Cały ruch przychodzący jest blokowany z wyjątkiem tego niewielkiego zakresu, którego potrzebuje sieć domowa. Zobacz [zaporę sieciową](#the-firewall).
- **Poprawki bezpieczeństwa docierają szybko.** Arch, dystrybucja, na której zbudowano Omarchy, jest dystrybucją ciągłą, więc poprawka każdej podatności jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update` i już ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Reszta tego rozdziału dotyczy tego, co możesz zmienić: Twoich haseł, tego, kiedy komputer o nie pyta, przekazywania komputera dalej oraz Secure Boot. Informacje o logowaniu odciskiem palca i FIDO2 znajdziesz w [uwierzytelnianiu sprzętowym](38-hardware-authentication.md).

## Zmiana haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je jako takie same, a _Update > Password_ w menu Omarchy (`Super + Space`) zmienia oba razem, więc pozostają takie same. Pyta o bieżące hasło do dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia Twoje hasło logowania tak, aby było zgodne.

- Na komputerze bez szyfrowania dysku zmienia tylko Twoje hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_. Zapyta o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi do niego Twoje hasło logowania.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy drive password` w terminalu.

## Sudo bez hasła

Czasem chcesz, aby `sudo` przestało pytać o hasło, najczęściej wtedy, gdy agent AI wykonuje za Ciebie długi odcinek pracy systemowej. _Setup > Security > Passwordless Sudo_ pyta, na jak długo zezwolić na dostęp: **15 minutes**, **1 Hour**, **1 Day** lub **Permanently**. Czerwona ikona ostrzeżenia pojawia się obok pozostałych wskaźników na górnym pasku, gdy dostęp jest aktywny. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć dostęp. Możesz też podać własną liczbę minut (od 1 do 1440) za pomocą `omarchy security passwordless sudo 30` lub użyć `omarchy security passwordless sudo permanent`.

Dostęp ograniczony czasowo wygasa automatycznie, w tym natychmiast po wznowieniu z uśpienia, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Stały dostęp przetrwa ponowne uruchomienia i pozostaje włączony, dopóki go nie wyłączysz.

Aktualizacja Omarchy może zakończyć dostęp ograniczony czasowo wcześniej. A jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że dostęp bez hasła jest wyłączony.

Spójrz na to trzeźwo: gdy jest włączone, wszystko, co działa jako Twój użytkownik, może zrobić wszystko jako root bez pytania. To jest cały sens tego rozwiązania i zarazem całe ryzyko.

## Logowanie bez hasła

Niektóre komputery muszą uruchamiać się bez nikogo, kto wpisałby hasło do dysku: komputer zdalny, serwer domowy albo taki, który przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc komputer uruchamia się prosto do Twojego pulpitu, na **Next boot**, **Next 3 boots** lub **Always**. Budzenie ze snu również przestaje pytać o Twoje hasło. Uruchom to ponownie, aby wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już komputera przed kimś, kto go zabierze: klucz podróżuje razem z nim. Włączaj je tylko na tak długo, jak tego potrzebujesz. (Informacje o bezobsługowych instalacjach takich komputerów znajdziesz w [instalacjach nienadzorowanych](06-unattended-installs.md).)

## Agent SSH

Jeśli Twój klucz SSH ma hasło, jesteś o nie pytany za każdym razem, gdy wykonujesz `ssh` lub `git push`. Agent SSH przechowuje dla Ciebie odblokowany klucz, więc wpisujesz hasło tylko raz. Omarchy nie uruchamia go od razu po instalacji, ale włączenie go to jeden krok:

1. Wybierz _Setup > Security > SSH Agent_ w menu Omarchy.
2. Wyloguj się i zaloguj ponownie, aby każda aplikacja o nim wiedziała.

Przy pierwszym użyciu klucza z hasłem okno dialogowe zapyta o nie, z opcją zapamiętania go w Twoim pęku kluczy, abyś nie był pytany ponownie.

Aby go wyłączyć, wybierz _Remove > Services > SSH Agent_ i wyloguj się oraz zaloguj ponownie.

Jeśli używasz 1Password do swoich kluczy SSH, nie potrzebujesz tego. 1Password ma własnego agenta.

## Zapora sieciowa

Zapora sieciowa jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolone przychodzące | Dlaczego |
| --- | --- |
| Port 53317 | Udostępnianie plików [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym uzyskiwanie adresu z Twojego routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko pod adresem mostka Docker (172.17.0.1), własnym resolverem komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Zablokowane są jeszcze dwie rzeczy, których mógłbyś się spodziewać otwartych:

- **SSH jest wyłączone**, dopóki nie włączysz go przez _Setup > Security > SSHD_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciw atakom siłowym).
- **Docker nie może przez przypadek otworzyć portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione na zewnątrz.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy polega wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (Arch Linux ARM na komputerach ARM) oraz własnego Omarchy Package Repository. Możesz instalować oprogramowanie z AUR, ale instalacja podstawowa tego nie robi. Tylko kilka opcjonalnych instalacji, takich jak przeglądarki firm trzecich, pobiera z AUR.

Infrastruktura dystrybucyjna Omarchy (obrazy ISO, pakiety Omarchy, mirror Arch) jest hostowana na CDN Cloudflare, za jego ochroną przed DDoS, która utrzymuje jej dostępność. Wszystko jest podpisane, zobacz [klucze podpisywania](#signing-keys).

## Przekazywanie dalej używanego przez Ciebie komputera

Jeśli przekazujesz swój komputer komuś innemu, nie musisz go ponownie instalować. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wpisz hasło szyfrowania dysku, jeśli zostaniesz o nie poproszony, i uruchom ponownie.

To usuwa każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe, które wprowadziłeś od instalacji, oraz czyści tożsamość komputera: połączenia sieciowe, klucze hosta i wszystko. To, co się uruchomi, to kreator konfiguracji z pierwszego uruchomienia, gotowy dla nowego właściciela, aby wpisał własne imię i hasło, które odblokowuje również dysk, jeśli jest zaszyfrowany.

Najpierw trzy rzeczy, które trzeba wiedzieć:

- Działa to poprzez przywrócenie bazowej [migawki](48-system-snapshots.md), którą wykonuje instalator, więc jest dostępne tylko na komputerach zainstalowanych z obrazu ISO Omarchy.
- Przywracanie ustawień fabrycznych nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, przed ponowną instalacją i przekazaniem komputera użyj procedury bezpiecznego wymazywania producenta dysku.
- Jeśli włączyłeś Secure Boot, [wyłącz go](#turn-off-secure-boot) przed resetowaniem. Komputer, który został przeniesiony na systemd-boot dla Secure Boot, wraca do swojego pierwotnego programu rozruchowego, więc następny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisywania

Każdy obraz ISO i pakiet Omarchy jest podpisany, więc możesz sprawdzić, czy to, co pobrałeś, jest tym, co opublikowało Omarchy. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i w ten sposób każda przyszła zmiana klucza dociera do Twojego komputera.

Podpis dla każdej wersji ISO znajdziesz, dodając `.sig` do jej URL, na przykład `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji chińskiej zaczynają się zamiast tego od `omarchy-cn`, na przykład `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że Twój komputer sprawdza, czy program rozruchowy (mały program, który uruchamia Omarchy) oraz jądro są podpisane, zanim je uruchomi, więc nic, przy czym majstrowano, nie może zostać załadowane przy starcie. Nie potrzebujesz go do codziennego użytku, ale niektóre gry tak, na przykład [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów Intel i AMD oraz na komputerach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym jądrem ARM64 (`linux-omarchy-efi-signed`, takich jak obsługiwane laptopy Snapdragon). Nie jest dostępny na komputerach Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na komputerach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot. ZBook wymaga obejścia dla snu, które koliduje z Secure Boot.

Najłatwiej skonfigurować go przez _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), które prowadzi Cię przez wszystko poniżej i otwiera się ponownie po każdym ponownym uruchomieniu. Jeśli nie ma tego elementu menu, Secure Boot nie jest dostępny w tej instalacji. Kroki poniżej to to samo wykonane ręcznie.

Kilka kroków odbywa się w Twoich ustawieniach UEFI, ekranie konfiguracji oprogramowania układowego, który kiedyś nazywano BIOS. `systemctl reboot --firmware-setup` uruchamia ponownie prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączony.
- Niektórych starszych migawek nie można przywrócić.

Następnie sprawdź każdy z tych punktów:

- **Windows z BitLocker?** [Wstrzymaj BitLocker](#windows-and-bitlocker), zanim cokolwiek zmienisz w ustawieniach UEFI.
- **Aktualny?** Uruchom `omarchy update` i uruchom ponownie, jeśli Cię o to poprosi.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, układ bezpieczeństwa w Twoim komputerze (często nazywany Intel PTT lub AMD fTPM), oraz **IOMMU**, które ogranicza to, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Twoje ustawienia UEFI muszą na to pozwalać. Niektóre laptopy, jak wiele Razer Blades, nie pozwalają i nie mogą jeszcze używać Secure Boot.
- **Który program rozruchowy?** Uruchom `omarchy boot backend`. Jeśli powie `limine`, musisz użyć menu zamiast kroków poniżej, ponieważ najpierw przenosi Twój komputer na systemd-boot, program rozruchowy, którego potrzebuje Secure Boot. Zajmuje to dwa ponowne uruchomienia i nie można tego cofnąć. Przeniesienie usuwa Twoje starsze migawki, a Windows może zniknąć z menu rozruchowego, więc zanim zaczniesz, upewnij się, że własne menu rozruchowe Twojego komputera może uruchomić Windows.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisze, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom sprawdzanie ponownie.

2. Jeśli już skonfigurowałeś Omarchy Secure Boot i zachowałeś jego klucze albo zarządzasz swoimi kluczami za pomocą `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj się z tym, kto zarządza tymi kluczami. Wyczyszczenie ich może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w tabeli poniżej, a następnie zapisz i wyjdź.

3. Z powrotem w Omarchy zapisz klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie prosto do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym uruchomieniu natychmiast po **Clear All Secure Boot Keys** oprogramowanie układowe HP może raz usunąć nowo zapisane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zapisz klucze jeszcze raz, a następnie włącz **Secure Boot** w UEFI. Na innych modelach uruchom ponownie normalnie.

4. Większość komputerów sama włącza Secure Boot po tym kroku. Jeśli Twój tego nie robi, włącz go w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**.

5. Sprawdź, czy działa. Każda linia powinna mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję swojego komputera, jeśli nie możesz tego znaleźć.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Pozostaw Custom Mode włączony. Jeśli ekran pozostanie potem czarny przy starcie na komputerze stacjonarnym z kartą graficzną, podłącz monitor zamiast tego do płyty głównej. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaoferuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (lub _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, a następnie potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pozostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać swojego klucza odzyskiwania, gdy konfiguracja rozruchowa się zmieni. Więc jeśli używasz również Windows z BitLocker, wstrzymaj go, gdy konfigurujesz Secure Boot. (Wstrzymanie tutaj wystarczy. Instalowanie Omarchy obok Windows jest inne: w tym przypadku BitLocker musi zostać [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzieś indziej niż na tym komputerze. Następnie, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy włączyć BitLocker z powrotem, uruchom Windows z własnego menu rozruchowego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, najpierw [go wstrzymaj](#windows-and-bitlocker).
2. Uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Sprawdzanie wspomina o modułach DKMS | Moduły DKMS to sterowniki, które Twój komputer zbudował sam, a Secure Boot nie może ich załadować. Usuń nazwany przez nie pakiet `-dkms` i pozostały po nim folder w `/var/lib/dkms` albo zastąp go podpisaną wersją Omarchy, na przykład `linux-omarchy-nvidia-open` dla `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas zapisywania | Twoje oprogramowanie układowe mogło wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, na przykład `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w linii `sbctl tracking`. Jeśli błąd wymienia jądro, zainstaluj je ponownie za pomocą `sudo pacman -S linux-omarchy`. Jeśli wymienia program ładujący, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Przywracanie ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |
