# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. Ma to być system operacyjny, którego możesz używać do _prawdziwej pracy_ w _prawdziwym świecie_, w którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez żadnej konfiguracji z Twojej strony:

- **Aktualny obraz ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w Linuksie. Hasło dysku chroni Twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora sieciowa jest włączona.** Cały ruch przychodzący jest blokowany poza niewielką ilością, której potrzebuje sieć domowa. Zobacz [zaporę sieciową](#the-firewall).
- **Poprawki bezpieczeństwa pojawiają się szybko.** Arch, dystrybucja, na której opiera się Omarchy, jest dystrybucją rolling, więc poprawka każdej luki jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update` i już ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Reszta tego rozdziału opisuje to, co możesz zmienić: Twoje hasła, to, kiedy komputer o nie pyta, sposób przekazania komputera dalej oraz Secure Boot. Informacje o logowaniu odciskiem palca i FIDO2 znajdziesz w [uwierzytelnianiu sprzętowym](38-hardware-authentication.md).

## Zmiana haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je tak samo, a _Update > Password_ w menu Omarchy (`Super + Space`) zmienia oba razem, więc pozostają takie same. Pyta o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a potem ustawia do niego Twoje hasło logowania.

- Na komputerze bez szyfrowania dysku zmienia tylko Twoje hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_. Zapyta o hasło, które teraz odblokowuje dysk, dokończy zmianę i ustawi do niego Twoje hasło logowania.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom w terminalu `omarchy drive password`.

## Sudo bez hasła

Czasem chcesz, aby `sudo` przestało pytać, najczęściej wtedy, gdy agent AI wykonuje za Ciebie długi fragment pracy systemowej. _Setup > Security > Passwordless Sudo_ pyta, jak długo zezwolić na dostęp: **15 minut**, **1 godzina**, **1 dzień** lub **na stałe**. Czerwona ikona ostrzeżenia pojawia się obok pozostałych wskaźników na górnym pasku, gdy dostęp jest aktywny. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć dostęp. Możesz też podać własną liczbę minut (od 1 do 1440) poleceniem `omarchy security passwordless sudo 30` lub użyć `omarchy security passwordless sudo permanent`.

Dostęp ograniczony czasowo wygasa automatycznie, w tym natychmiast po wznowieniu z uśpienia, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Stały dostęp przetrwa ponowne uruchomienia i pozostanie włączony, dopóki go nie wyłączysz.

Aktualizacja Omarchy może zakończyć dostęp ograniczony czasowo wcześniej. A jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że dostęp bez hasła jest wyłączony.

Miej co do tego jasność: gdy jest włączony, wszystko, co działa jako Twój użytkownik, może zrobić wszystko jako root bez pytania. To jest cały sens i to jest też całe ryzyko.

## Logowanie bez hasła

Niektóre komputery muszą uruchamiać się bez nikogo, kto wpisze hasło dysku: komputer zdalny, serwer domowy lub taki, który przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza w obrazie rozruchowym klucz, który odblokowuje dysk, więc komputer uruchamia się prosto do pulpitu, na **następne uruchomienie**, **następne 3 uruchomienia** lub **zawsze**. Budzenie ze snu również przestaje pytać o Twoje hasło. Uruchom to ponownie, aby wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już komputera przed kimś, kto go zabierze: klucz podróżuje razem z nim. Włączaj je tylko tak długo, jak potrzebujesz. (W sprawie instalacji takich komputerów bez nadzoru zobacz [instalacje nienadzorowane](06-unattended-installs.md).)

## Klucze SSH

Każdy komputer z TPM, układem zabezpieczającym wbudowanym w większość laptopów od 2016 roku, może mieć własny klucz SSH, powiązany z tym układem. Nic tajnego nigdy nie jest kopiowane między Twoimi komputerami, a zgubienie laptopa oznacza usunięcie jednego klucza. Uruchom `omarchy security ssh key`, aby zobaczyć klucz publiczny tego komputera. Za pierwszym razem tworzy jeden.

Klucz działa bez hasła ani monitu, a jego plik jest bezużyteczny na żadnym innym komputerze, więc nie można go skopiować i użyć gdzie indziej. Program działający jako Ty na tym komputerze nadal może go używać, gdy działa. Klucze TPM to ECDSA, a nie Ed25519, co akceptują zarówno GitHub, jak i OpenSSH.

Komputer bez TPM, taki jak Mac z Apple Silicon, nie otrzymuje klucza od Omarchy. Przynieś własny, z hasłem.

Aby używać klucza między swoimi komputerami, zaloguj się poleceniem `gh auth login`, aby pokazać Publish i Revoke w menu SSH.

1. Wybierz _Setup > Security > SSH > Publish SSH Key to GitHub_ na każdym komputerze lub uruchom `omarchy security ssh publish`. Tworzy klucz, jeśli jeszcze go nie ma, kopiuje go i otwiera stronę GitHub służącą do jego dodania. Nazwij go nazwą komputera, abyś mógł je rozróżniać. To również umożliwia Ci `git push` przez SSH.
2. Na komputerze, na który chcesz się logować, wybierz _Setup > Security > SSH > Allow SSH Logins_ i wybierz pobranie swoich kluczy z GitHub.
3. Gdy dodajesz lub wycofujesz komputer, wybierz _Setup > Security > SSH > Sync SSH Keys from GitHub_ (lub uruchom `omarchy security ssh sync`) na tych, na które się logujesz. Dodaje klucze opublikowane od tego czasu i usuwa te, które usunąłeś z GitHub. Klucze dodane ręcznie pozostawia w spokoju. Każde konto jest przypięte do swojego identyfikatora konta GitHub, więc jeśli ktoś inny kiedykolwiek przejmie Twoją nazwę użytkownika, synchronizacja odmówi, zamiast wpuścić jego klucze. Po zmianie nazwy własnego konta zsynchronizuj nową nazwę.

Aby wycofać komputer lub odciąć zgubiony, wybierz _Setup > Security > SSH > Revoke SSH Key on GitHub_ (lub uruchom `omarchy security ssh revoke`). Otwiera stronę GitHub z Twoimi kluczami i pokazuje odcisk tego komputera, abyś mógł usunąć właściwy, a potem wykonać synchronizację jak w kroku 3. Jeśli usuniesz ostatni klucz na swoim koncie GitHub, synchronizacja odmówi, zamiast zablokować Ci dostęp, więc usuń jego wiersz `github:` z `~/.ssh/authorized_keys` ręcznie.

Jeśli każdy klucz na zsynchronizowanym koncie ma już lokalne ograniczenia SSH, synchronizacja zapisuje jego identyfikator konta GitHub w komentarzu `# omarchy-ssh-sync` w `~/.ssh/authorized_keys`. Usuń ten komentarz, aby przestać synchronizować, zachowując ograniczone klucze.

GitHub usuwa klucze, które nie były z nim używane przez rok. Komputer, który loguje się tylko na Twoje inne komputery, zniknie w ten sposób, a następna synchronizacja usunie jego dostęp.

## Agent SSH

Na komputerze z TPM Omarchy od razu uruchamia agenta SSH: agenta TPM, który przechowuje klucz tego komputera. Inne klucze, które dodasz poleceniem `ssh-add`, trafiają dalej do własnego agenta OpenSSH za nim, więc jeden agent obsługuje oba, a hasło klucza wpisujesz raz na logowanie.

Jeśli wcześniej skonfigurowałeś starszego agenta gcr, Omarchy zostawiło go w spokoju. Wybierz _Setup > Security > SSH > Switch SSH to TPM_, aby się przenieść, a potem wyloguj się i zaloguj ponownie. Tworzy klucz tego komputera, a jeśli `~/.ssh/config` kieruje ssh do gcr, wskazuje ten wiersz na agenta TPM i zachowuje stary plik jako `~/.ssh/config.bak`. Uruchamiaj `ssh-add path/to/private-key` po każdym logowaniu, aby odblokować klucz, który gcr odblokowywał z Twojego pęku kluczy.

Jeśli używasz 1Password do SSH, jego wiersz `IdentityAgent` w `~/.ssh/config` kieruje ssh poza kluczem tego komputera, a `omarchy security ssh key` tak mówi. Usuń ten wiersz, aby używać klucza TPM, lub zachowaj oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje, jak pozwolić agentowi TPM sięgać również po klucze 1Password.

## Zapora sieciowa

Zapora sieciowa jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolony ruch przychodzący | Dlaczego |
| --- | --- |
| Port 53317 | Udostępnianie plików [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w Twojej sieci znajdować się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym uzyskiwanie adresu z routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko pod adresem mostu Docker (172.17.0.1), własnym resolverem komputera, z prywatnych zakresów adresów, które Docker nadaje swoim kontenerom |

Dwie kolejne rzeczy są zablokowane, a mógłbyś oczekiwać, że będą otwarte:

- **SSH jest wyłączone**, dopóki nie włączysz go przez _Setup > Security > SSH > Allow SSH Logins_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciw atakom siłowym). _Stop SSH Logins_ w tym samym menu wyłącza je ponownie.
- **Docker nie może przypadkiem otworzyć portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy polega tylko na pakietach z własnych repozytoriów Arch core/extra/multilib (Arch Linux ARM na komputerach ARM) oraz z własnego Omarchy Package Repository. Możesz instalować oprogramowanie z AUR, ale instalacja podstawowa tego nie robi. Tylko kilka opcjonalnych instalacji, takich jak przeglądarki firm trzecich, pobiera z AUR.

Infrastruktura dystrybucyjna Omarchy (obrazy ISO, pakiety Omarchy, mirror Arch) jest hostowana w CDN Cloudflare, za jego ochroną przed DDoS, która zapewnia jej dostępność. Wszystko jest podpisane, zobacz [klucze podpisywania](#signing-keys).

## Przekazywanie używanego komputera

Jeśli przekazujesz swój komputer komuś innemu, nie musisz go ponownie instalować. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wprowadź hasło szyfrowania dysku, jeśli zostaniesz poproszony, i uruchom ponownie.

To wymazuje każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe, które wprowadziłeś od instalacji, oraz czyści tożsamość komputera: połączenia sieciowe, klucze hosta i wszystko. To, co wraca, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wprowadził własne imię i hasło, które również odblokowuje dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które warto wiedzieć najpierw:

- Działa to przez przywrócenie podstawowej [migawki](48-system-snapshots.md), którą wykonuje instalator, więc jest dostępne tylko na komputerach zainstalowanych z obrazu ISO Omarchy.
- Przywracanie ustawień fabrycznych nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, użyj procedury bezpiecznego wymazywania producenta dysku przed ponowną instalacją i przekazaniem komputera.
- Jeśli włączyłeś Secure Boot, [wyłącz je](#turn-off-secure-boot) przed resetowaniem. Komputer, który został przeniesiony do systemd-boot dla Secure Boot, wraca do swojego oryginalnego bootloadera, więc jego następny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisywania

Każdy obraz ISO i pakiet Omarchy jest podpisany, więc możesz sprawdzić, czy to, co pobrałeś, jest tym, co Omarchy opublikowało. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i jest sposobem, w jaki każda przyszła zmiana klucza dotrze do Twojego komputera.

Podpis dla każdej wersji ISO znajdziesz, dodając `.sig` do jej URL, jak `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji China zaczynają się zamiast tego od `omarchy-cn`, jak `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że Twój komputer sprawdza, czy bootloader (mały program, który uruchamia Omarchy) i jądro są podpisane, zanim je uruchomi, więc przy starcie nie może załadować się nic, w co ingerowano. Nie potrzebujesz go do codziennego użytku, ale niektóre gry tak, jak [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów PC z Intel i AMD oraz na komputerach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym jądrem ARM64 (`linux-omarchy-efi-signed`, takich jak obsługiwane laptopy Snapdragon). Nie jest dostępne na Makach, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na komputerach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot. ZBook wymaga obejścia problemu snu, które jest w konflikcie z Secure Boot.

Najłatwiej skonfigurujesz je przez _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), które prowadzi Cię przez wszystko poniżej i otwiera się ponownie po każdym ponownym uruchomieniu. Jeśli nie ma tego elementu menu, Secure Boot nie jest dostępne w tej instalacji. Kroki poniżej to to samo zrobione ręcznie.

Kilka kroków odbywa się w ustawieniach UEFI, ekranie konfiguracji firmware, który kiedyś nazywano BIOS. `systemctl reboot --firmware-setup` uruchamia ponownie prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączone.
- Niektórych starszych migawek nie można przywrócić.

Potem sprawdź każde z poniższych:

- **Windows z BitLocker?** [Wstrzymaj BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- **Aktualny system?** Uruchom `omarchy update` i uruchom ponownie, jeśli zostaniesz o to poproszony.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, układ zabezpieczający w Twoim komputerze (często zwany Intel PTT lub AMD fTPM), oraz **IOMMU**, które ogranicza, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Twoje ustawienia UEFI muszą na to pozwolić. Niektóre laptopy, jak wiele Razer Blades, tego nie robią i jeszcze nie mogą używać Secure Boot.
- **Nadal na Limine z dyskiem MBR?** Zanim Omarchy będzie mogło przełączyć na systemd-boot dla Secure Boot, dysk zawierający Twoją partycję systemową EFI musi używać GPT. Przełączenie zatrzymuje się przed wprowadzeniem zmian, jeśli znajdzie MBR (`dos`).
- **Który bootloader?** Uruchom `omarchy boot backend`. Jeśli powie `limine`, musisz użyć menu zamiast kroków poniżej, ponieważ najpierw przenosi Twój komputer do systemd-boot, bootloadera, którego potrzebuje Secure Boot. Zajmuje to dwa ponowne uruchomienia i nie można tego cofnąć. Przeniesienie usuwa Twoje starsze migawki, a Windows może zniknąć z menu rozruchu, więc zanim zaczniesz, upewnij się, że własne menu rozruchu Twojego komputera może uruchomić Windows.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisuje, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom sprawdzanie ponownie.

2. Jeśli już skonfigurowałeś Omarchy Secure Boot i zachowałeś jego klucze lub zarządzasz kluczami za pomocą `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj z tym, kto zarządza tymi kluczami. Ich wyczyszczenie może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI poleceniem `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w tabeli poniżej, a potem zapisz i wyjdź.

3. Z powrotem w Omarchy zapisz klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie prosto do ustawień UEFI poleceniem `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym uruchomieniu bezpośrednio po **Clear All Secure Boot Keys** firmware HP może raz wymazać nowo zapisane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zapisz klucze jeszcze raz, a potem włącz **Secure Boot** w UEFI. Na innych modelach uruchom ponownie normalnie.

4. Większość komputerów sama włącza Secure Boot po tym. Jeśli Twój tego nie robi, włącz je w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**.

5. Sprawdź, czy działa. Każdy wiersz powinien mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję komputera, jeśli nie możesz tego znaleźć.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a potem **Delete All Keys**. Zostaw Custom Mode włączony. Na modelach z menu _Security_ InsydeH2O (takich jak XPS 13 DX13260) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a potem pod _Expert Key Management_ włącz **Custom Mode** i ustaw **Delete all Keys** na **YES**; zaakceptuj każdy kod potwierdzający pokazany przy ponownym uruchomieniu. Zobacz [Rozwiązywanie problemów](#troubleshooting). Jeśli ekran pozostaje potem czarny przy starcie na komputerze stacjonarnym z kartą graficzną, podłącz monitor zamiast tego do płyty głównej. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a potem _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a potem _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a potem _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaoferuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a potem _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (lub _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, a potem potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Zostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać swojego klucza odzyskiwania, gdy konfiguracja rozruchu się zmieni. Więc jeśli używasz też Windows z BitLocker, wstrzymaj je, gdy konfigurujesz Secure Boot. (Wstrzymanie tutaj wystarczy. Instalowanie Omarchy obok Windows jest inne: w tym przypadku BitLocker musi być [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzie indziej niż na tym komputerze. Potem, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy włączyć BitLocker ponownie, uruchom Windows z własnego menu rozruchu komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, [najpierw je wstrzymaj](#windows-and-bitlocker).
2. Uruchom ponownie do ustawień UEFI poleceniem `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Sprawdzanie wspomina o modułach DKMS | Moduły DKMS to sterowniki, które Twój komputer zbudował sam, a Secure Boot nie może ich załadować. Usuń pakiet `-dkms`, który wymienia, oraz jego pozostały folder w `/var/lib/dkms`, lub zastąp go podpisaną wersją Omarchy, taką jak `linux-omarchy-nvidia-open` dla `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas zapisywania | Twoje firmware mogło wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| Konfiguracja wciąż prosi o wyczyszczenie kluczy lub UEFI oferuje tylko **Audit Mode** | W dotkniętym firmware Dell wyczyść wszystkie klucze Secure Boot i wybierz **Audit Mode** w UEFI. W firmware InsydeH2O XPS 13 DX13260 (zakładka _Security_) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a potem pod _Expert Key Management_ ustaw **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** oraz zaakceptuj kod potwierdzający pokazany przy ponownym uruchomieniu. Egzekwowanie Secure Boot pozostaje wyłączone, gdy firmware jest w Audit Mode. Uruchom Omarchy i otwórz _Setup > Security > Secure Boot_. Wybierz **Re-enroll Secure Boot keys**, jeśli jest oferowane, a potem potwierdź **Enable Secure Boot now?** i postępuj zgodnie z instrukcjami ponownego uruchomienia kreatora. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w wierszu `sbctl tracking`. Jeśli błąd wymienia jądro, zainstaluj je ponownie poleceniem `sudo pacman -S linux-omarchy`. Jeśli wymienia loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Potem uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Przywracanie ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | [Najpierw wyłącz Secure Boot](#turn-off-secure-boot). |
