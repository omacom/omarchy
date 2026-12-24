# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. To ma być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_, gdzie zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez żadnej konfiguracji z Twojej strony:

- **Bieżący obraz ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w Linuksie. Twoje hasło do dysku chroni Twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora sieciowa jest włączona.** Cały ruch przychodzący jest blokowany poza tym nielicznym, którego potrzebuje sieć domowa. Zobacz [zaporę sieciową](#the-firewall).
- **Poprawki bezpieczeństwa docierają szybko.** Arch, dystrybucja, na której zbudowano Omarchy, jest dystrybucją typu rolling, więc poprawka każdej podatności jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update` i już ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Reszta tego rozdziału dotyczy tego, co możesz zmienić: Twoich haseł, tego, kiedy maszyna o nie pyta, jak przekazać maszynę dalej oraz Secure Boot. Informacje o logowaniu odciskiem palca i FIDO2 znajdziesz w [uwierzytelnianiu sprzętowym](38-hardware-authentication.md).

## Zmiana haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je jako takie same, a _Update > Password_ w menu Omarchy (`Super + Space`) zmienia oba razem, więc pozostają takie same. Pyta o bieżące hasło do dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia Twoje hasło logowania tak, aby pasowało.

- Na maszynie bez szyfrowania dysku zmienia tylko Twoje hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom _Update > Password_ ponownie. Zapyta o hasło, które odblokowuje dysk teraz, dokończy zmianę i ustawi Twoje hasło logowania na nie.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy drive password` w terminalu.

## Sudo bez hasła

Czasami chcesz, żeby `sudo` przestało pytać, najczęściej gdy agent AI wykonuje dla Ciebie długi odcinek pracy systemowej. _Setup > Security > Passwordless Sudo_ włącza to i pozostaje to włączone, również po ponownych uruchomieniach, dopóki tego nie wyłączysz. Czerwona ikona ostrzeżenia znajduje się obok pozostałych wskaźników na górnym pasku przez cały czas. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć sudo bez hasła. Z terminala jest to `omarchy security passwordless sudo`.

Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że sudo bez hasła jest wyłączone.

Bądź co do tego trzeźwy: gdy jest włączone, wszystko, co działa jako Twój użytkownik, może zrobić wszystko jako root bez pytania. To jest cały sens i to jest też całe ryzyko.

## Blokada dysku

Na komputerze z układem zabezpieczającym TPM 2.0 _Setup > Security > Disk Lock_ wiąże Twój zaszyfrowany dysk z tym komputerem. Nadal wpisujesz to samo hasło do dysku przy starcie, ale działa ono tylko razem z układem, więc ktoś, kto wyjmie dysk lub go skopiuje, nie może go otworzyć samym hasłem. Nowa instalacja normalnie włącza to sama, gdy komputer to obsługuje, ale pozostawia to wyłączone na zaszyfrowanym dysku, który przygotowałeś samodzielnie.

Włączenie tego daje Ci klucz odzyskiwania, chyba że dysk już taki ma. Zapisz go w swoim menedżerze haseł: otwiera dysk, jeśli układ zostanie kiedykolwiek zresetowany lub wymieniony. Wybierz Disk Lock ponownie, aby to wyłączyć, co powinieneś zrobić przed przeniesieniem dysku do innego komputera lub wymianą płyty głównej. W terminalu `omarchy security tpm` robi to samo.

## Logowanie bez hasła

Niektóre maszyny muszą startować, gdy nie ma nikogo, kto wpisałby hasło do dysku: maszyna zdalna, serwer domowy lub taka, którą przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc maszyna startuje prosto do Twojego pulpitu. Budzenie ze snu również przestaje pytać o Twoje hasło. Pozostaje włączone, z czerwoną ikoną ostrzeżenia na górnym pasku, dopóki nie klikniesz tej ikony lub nie uruchomisz tego ponownie, aby to wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już maszyny przed kimś, kto ją zabierze: klucz podróżuje razem z nią. Włączaj to tylko na tak długo, jak tego potrzebujesz. (Informacje o instalacjach takich maszyn bez udziału człowieka znajdziesz w [instalacjach nienadzorowanych](06-unattended-installs.md).)

## Klucze SSH

Każdy komputer z TPM, układem zabezpieczającym wbudowanym w większość laptopów od 2016 roku, może mieć własny klucz SSH, powiązany z tym układem. Nic tajnego nigdy nie jest kopiowane między Twoimi komputerami, a zgubienie laptopa oznacza usunięcie jednego klucza. Uruchom `omarchy security ssh key`, aby zobaczyć klucz publiczny tego komputera. Za pierwszym razem tworzy taki klucz.

Klucz działa bez frazy hasła ani monitu, a jego plik jest bezużyteczny na każdej innej maszynie, więc nie można go skopiować i użyć gdzie indziej. Program działający jako Ty na tym komputerze nadal może go używać, gdy działa. Klucze TPM to ECDSA, a nie Ed25519, co GitHub i OpenSSH oba akceptują.

Komputer bez TPM, taki jak Mac z Apple Silicon, nie dostaje klucza od Omarchy. Przynieś własny, z frazą hasła.

Aby używać klucza między swoimi komputerami, zaloguj się za pomocą `gh auth login`, aby pokazać Publish i Revoke w menu SSH.

1. Wybierz _Setup > Security > SSH > Publish SSH Key to GitHub_ na każdym komputerze lub uruchom `omarchy security ssh publish`. Tworzy klucz, jeśli jeszcze go nie ma, kopiuje go i otwiera stronę GitHub do jego dodania. Nazwij go nazwą komputera, abyś mógł je odróżniać. To również pozwala Ci na `git push` przez SSH.
2. Na komputerze, na który chcesz się logować, wybierz _Setup > Security > SSH > Allow SSH Logins_ i zdecyduj się pobrać swoje klucze z GitHub.
3. Gdy dodajesz lub wycofujesz komputer, wybierz _Setup > Security > SSH > Sync SSH Keys from GitHub_ (lub uruchom `omarchy security ssh sync`) na tych, na które się logujesz. Dodaje klucze opublikowane od tego czasu i usuwa te, które usunąłeś z GitHub. Klucze dodane ręcznie pozostają nietknięte. Każde konto jest przypięte do swojego identyfikatora konta GitHub, więc jeśli ktoś inny kiedykolwiek przejmie Twoją nazwę użytkownika, synchronizacja odmówi, zamiast wpuścić jego klucze. Po zmianie nazwy własnego konta zsynchronizuj nową nazwę.

Aby wycofać komputer lub odciąć zgubiony, wybierz _Setup > Security > SSH > Revoke SSH Key on GitHub_ (lub uruchom `omarchy security ssh revoke`). Otwiera stronę GitHub z Twoimi kluczami i pokazuje odcisk klucza tego komputera, abyś mógł usunąć właściwy, a następnie wykonaj synchronizację jak w kroku 3. Jeśli usuniesz ostatni klucz na swoim koncie GitHub, synchronizacja odmówi, zamiast zablokować Ci dostęp, więc usuń jego wiersz `github:` z `~/.ssh/authorized_keys` ręcznie.

Jeśli każdy klucz na zsynchronizowanym koncie ma już lokalne ograniczenia SSH, synchronizacja zapisuje jego identyfikator konta GitHub w komentarzu `# omarchy-ssh-sync` w `~/.ssh/authorized_keys`. Usuń ten komentarz, aby przestać synchronizować, zachowując swoje ograniczone klucze.

GitHub usuwa klucze, które nie były z nim używane przez rok. Komputer, który loguje się tylko na Twoje inne komputery, odpadnie w ten sposób, a następna synchronizacja usunie jego dostęp.

## Agent SSH

Na komputerze z TPM Omarchy uruchamia agenta SSH od razu po instalacji: agenta TPM, który przechowuje klucz tego komputera. Inne klucze, które dodajesz za pomocą `ssh-add`, trafiają dalej do własnego agenta OpenSSH za nim, więc jeden agent obsługuje oba, a frazę hasła klucza wpisujesz raz na logowanie.

Jeśli wcześniej skonfigurowałeś starszego agenta gcr, Omarchy zostawiło go w spokoju. Wybierz _Setup > Security > SSH > Switch SSH to TPM_, aby się przenieść, a następnie wyloguj się i zaloguj ponownie. Tworzy klucz tego komputera, a jeśli `~/.ssh/config` wysyła ssh do gcr, kieruje ten wiersz na agenta TPM i zachowuje stary plik jako `~/.ssh/config.bak`. Uruchamiaj `ssh-add path/to/private-key` po każdym zalogowaniu, aby odblokować klucz, który gcr odblokowywało z Twojego magazynu kluczy.

Jeśli używasz 1Password do SSH, jego wiersz `IdentityAgent` w `~/.ssh/config` wysyła ssh poza klucz tego komputera, a `omarchy security ssh key` o tym mówi. Usuń ten wiersz, aby używać klucza TPM, lub zachowaj oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje, jak pozwolić agentowi TPM sięgać również do kluczy 1Password.

## Zapora sieciowa

Zapora sieciowa jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolone połączenia przychodzące | Dlaczego |
| --- | --- |
| Port 53317 | Udostępnianie plików [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym uzyskiwanie adresu z routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko pod adresem mostka Docker (172.17.0.1), własnym resolverem komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Jeszcze dwie rzeczy są zablokowane, choć mógłbyś się spodziewać, że będą otwarte:

- **SSH jest wyłączone**, dopóki nie włączysz go przez _Setup > Security > SSH > Allow SSH Logins_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciwko atakom brute force). _Stop SSH Logins_ w tym samym menu wyłącza je ponownie.
- **Docker nie może przypadkowo otwierać portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy opiera się wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (Arch Linux ARM na maszynach ARM) oraz własnego Omarchy Package Repository. Możesz instalować oprogramowanie z AUR, ale instalacja podstawowa tego nie robi. Tylko kilka opcjonalnych instalacji, jak przeglądarki firm trzecich, pobiera z AUR.

Infrastruktura dystrybucyjna Omarchy (obrazy ISO, pakiety Omarchy, mirror Arch) jest hostowana na CDN Cloudflare, za jego ochroną przed DDoS, co utrzymuje jej dostępność. Wszystko jest podpisane, zobacz [klucze podpisywania](#signing-keys).

## Przekazywanie maszyny, której już używałeś

Jeśli przekazujesz swoją maszynę komuś innemu, nie musisz jej ponownie instalować. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wprowadź hasło szyfrowania dysku, jeśli zostaniesz o nie poproszony, i uruchom ponownie.

Wymazuje to każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe, które wprowadziłeś od instalacji, oraz czyści tożsamość maszyny: połączenia sieciowe, klucze hosta i wszystko inne. To, co wraca, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wprowadził własne imię i hasło, które odblokowuje również dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które warto wiedzieć najpierw:

- Działa przez przywrócenie podstawowej [migawki](48-system-snapshots.md), którą wykonuje instalator, więc jest dostępne tylko na maszynach zainstalowanych z obrazu ISO Omarchy.
- Przywracanie ustawień fabrycznych nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, użyj procedury bezpiecznego wymazywania producenta dysku przed ponowną instalacją i przekazaniem maszyny.
- Jeśli włączyłeś Secure Boot, [wyłącz Secure Boot](#turn-off-secure-boot) przed resetowaniem. Maszyna, która została przeniesiona na systemd-boot dla Secure Boot, wraca do swojego pierwotnego bootloadera, więc jej następny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisywania

Każdy obraz ISO i pakiet Omarchy jest podpisany, więc możesz sprawdzić, czy to, co pobrałeś, jest tym, co Omarchy opublikowało. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj w openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i w ten sposób każda przyszła zmiana klucza dociera na Twoją maszynę.

Podpis dla każdej wersji ISO znajdziesz, dodając `.sig` do jej URL, jak `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji chińskiej zaczynają się zamiast tego od `omarchy-cn`, jak `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że Twój komputer sprawdza, czy bootloader (mały program, który uruchamia Omarchy) i jądro są podpisane, zanim je uruchomi, więc nic sfałszowanego nie może załadować się przy starcie. Nie potrzebujesz go do codziennego użytku, ale niektóre gry tak, jak [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów PC z Intel i AMD oraz na maszynach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym jądrem ARM64 (`linux-omarchy-efi-signed`, takich jak obsługiwane laptopy Snapdragon). Nie jest dostępne na Macach, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na maszynach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot. ZBook potrzebuje obejścia dla snu, które koliduje z Secure Boot.

Najłatwiej skonfigurować to przez _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), które prowadzi Cię przez konfigurację i otwiera się ponownie po każdym ponownym uruchomieniu. Jeśli tej pozycji menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji. Poniższe kroki to to samo wykonane ręcznie. Na płytach MSI sprawdź również preset oprogramowania układowego w kroku 4 w [Włączanie Secure Boot](#turn-on-secure-boot).

Kilka kroków odbywa się w ustawieniach UEFI, ekranie konfiguracji oprogramowania układowego, który kiedyś nazywał się BIOS. `systemctl reboot --firmware-setup` uruchamia ponownie prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączone.
- Niektórych starszych migawek nie można przywrócić.

Następnie sprawdź każde z poniższych:

- **Windows z BitLockerem?** [Wstrzymaj BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- **Aktualne?** Uruchom `omarchy update` i uruchom ponownie, jeśli o to poprosi.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, układ zabezpieczający w Twoim komputerze (często nazywany Intel PTT lub AMD fTPM), oraz **IOMMU**, które odgradza to, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Twoje ustawienia UEFI muszą na to pozwalać. Niektóre laptopy, jak wiele Razer Blades, tego nie robią i jeszcze nie mogą używać Secure Boot.
- **Nadal na Limine z dyskiem MBR?** Zanim Omarchy będzie mogło przełączyć się na systemd-boot dla Secure Boot, dysk zawierający Twoją partycję systemową EFI musi używać GPT. Przełączenie zatrzymuje się przed wprowadzeniem zmian, jeśli znajdzie MBR (`dos`).
- **Który bootloader?** Uruchom `omarchy boot backend`. Jeśli powie `limine`, musisz użyć menu zamiast poniższych kroków, ponieważ najpierw przenosi Twój komputer na systemd-boot, bootloader, którego potrzebuje Secure Boot. Zajmuje to dwa ponowne uruchomienia i nie można tego cofnąć. Przeniesienie usuwa Twoje starsze migawki, a Windows może zniknąć z menu rozruchowego, więc upewnij się, że własne menu rozruchowe Twojego komputera może uruchomić Windows, zanim zaczniesz.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisze, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom kontrolę ponownie.

2. Jeśli już skonfigurowałeś Secure Boot Omarchy i zachowałeś jego klucze lub zarządzasz kluczami za pomocą `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj się z tym, kto zarządza tymi kluczami. Wyczyszczenie ich może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w tabeli poniżej, a następnie zapisz i wyjdź.

3. Z powrotem w Omarchy zarejestruj klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie prosto do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym uruchomieniu bezpośrednio po **Clear All Secure Boot Keys** oprogramowanie układowe HP może raz wymazać nowo zarejestrowane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zarejestruj jeszcze raz, a następnie włącz **Secure Boot** w UEFI. Na innych modelach uruchom ponownie normalnie.

4. Większość komputerów włącza Secure Boot sama po tym. Jeśli Twój tego nie robi, włącz je w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**.

   Na płytach MSI, jeśli Twoje ustawienia UEFI mają opcję **Secure Boot Preset**, upewnij się, że jest ustawiona na **Maximum Security**, nawet jeśli Secure Boot włączyło się automatycznie. Zrób to przed wznowieniem BitLockera, jeśli go wstrzymałeś. Preset **Hardware/OS Compatibility** może zezwalać na komponenty rozruchowe, które nie przechodzą kontroli podpisów.

5. Sprawdź, czy działa. Każdy wiersz powinien mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję komputera, jeśli nie możesz tego znaleźć.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Pozostaw Custom Mode włączony. Na modelach z menu _Security_ InsydeH2O (takich jak XPS 13 DX13260) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ włącz **Custom Mode** i ustaw **Delete all Keys** na **YES**; zaakceptuj każdy kod potwierdzenia pokazany przy ponownym uruchomieniu. Zobacz [Rozwiązywanie problemów](#troubleshooting). Jeśli ekran pozostaje potem czarny przy starcie na komputerze stacjonarnym z kartą graficzną, podłącz monitor do płyty głównej zamiast tego. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaoferuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (lub _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, a następnie potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pozostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać klucza odzyskiwania, gdy konfiguracja rozruchu się zmieni. Więc jeśli używasz również Windows z BitLockerem, wstrzymaj go, gdy konfigurujesz Secure Boot. (Wstrzymanie tutaj wystarczy. Instalowanie Omarchy obok Windows jest inne: do tego BitLocker musi zostać [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzieś poza tym komputerem. Następnie, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy, aby ponownie włączyć BitLocker, uruchom Windows z własnego menu rozruchowego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLockerem, [wstrzymaj go](#windows-and-bitlocker) najpierw.
2. Uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Kontrola wspomina o modułach DKMS | Moduły DKMS to sterowniki, które Twój komputer zbudował sam, a Secure Boot nie może ich załadować. Usuń pakiet `-dkms`, który wymienia, i jego pozostały folder w `/var/lib/dkms` lub zastąp go podpisaną wersją Omarchy, taką jak `linux-omarchy-nvidia-open` dla `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas rejestrowania | Twoje oprogramowanie układowe mogło wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| Konfiguracja wciąż prosi o wyczyszczenie kluczy lub UEFI oferuje tylko **Audit Mode** | W dotkniętym oprogramowaniu układowym Dell wyczyść wszystkie klucze Secure Boot i wybierz **Audit Mode** w UEFI. W oprogramowaniu układowym XPS 13 DX13260 InsydeH2O (karta _Security_) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ ustaw **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** oraz zaakceptuj kod potwierdzenia pokazany przy ponownym uruchomieniu. Egzekwowanie Secure Boot pozostaje wyłączone, gdy oprogramowanie układowe jest w Audit Mode. Uruchom Omarchy i otwórz _Setup > Security > Secure Boot_. Wybierz **Re-enroll Secure Boot keys**, jeśli zostanie zaoferowane, a następnie potwierdź **Enable Secure Boot now?** i postępuj zgodnie z instrukcjami ponownego uruchomienia kreatora. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w wierszu `sbctl tracking`. Jeśli błąd wymienia jądro, zainstaluj je ponownie za pomocą `sudo pacman -S linux-omarchy`. Jeśli wymienia loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Przywracanie ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | [Wyłącz Secure Boot](#turn-off-secure-boot) najpierw. |
