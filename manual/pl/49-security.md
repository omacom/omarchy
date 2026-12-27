# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. Ma to być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_, w którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez żadnej konfiguracji z Twojej strony:

- **Bieżący obraz ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w Linuksie. Twoje hasło dysku chroni Twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora jest włączona.** Cały ruch przychodzący jest blokowany, poza niewielką częścią, której potrzebuje sieć domowa. Zobacz [zaporę](#the-firewall).
- **Poprawki bezpieczeństwa trafiają szybko.** Arch, dystrybucja, na której zbudowano Omarchy, jest dystrybucją typu rolling, więc poprawka każdej podatności jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update` i już ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Reszta tego rozdziału dotyczy tego, co możesz zmienić: Twoich haseł, tego, kiedy komputer o nie pyta, jak przekazać komputer dalej oraz Secure Boot. Informacje o logowaniu odciskiem palca i FIDO2 znajdziesz w sekcji [uwierzytelnianie sprzętowe](38-hardware-authentication.md).

## Zmiana haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je jako takie same, a _Aktualizacja > Hasło_ w menu Omarchy (`Super + Space`) zmienia oba naraz, więc pozostają takie same. Pyta o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia do niego dopasowane hasło logowania.

- Na komputerze bez szyfrowania dysku zmienia tylko Twoje hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom ponownie _Aktualizacja > Hasło_. Zapyta o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi do niego Twoje hasło logowania.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom w terminalu `omarchy drive password`.

## Sudo bez hasła

Czasami chcesz, żeby `sudo` przestało pytać o hasło, najczęściej wtedy, gdy agent AI wykonuje za Ciebie długi fragment pracy systemowej. _Konfiguracja > Bezpieczeństwo > Sudo bez hasła_ włącza tę opcję i pozostaje ona włączona, także po ponownych uruchomieniach, dopóki jej nie wyłączysz. Przez cały ten czas obok pozostałych wskaźników na górnym pasku znajduje się czerwona ikona ostrzeżenia. Kliknij ją lub ponownie uruchom polecenie, aby wyłączyć sudo bez hasła. W terminalu służy do tego `omarchy security passwordless sudo`.

Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że sudo bez hasła jest wyłączone.

Spójrz na to trzeźwo: gdy ta opcja jest włączona, wszystko, co działa jako Twój użytkownik, może wykonać wszystko jako root bez pytania. Dokładnie o to chodzi i dokładnie na tym polega ryzyko.

## Blokada dysku

Na komputerze z układem zabezpieczającym TPM 2.0 opcja _Konfiguracja > Bezpieczeństwo > Blokada dysku_ wiąże Twój zaszyfrowany dysk z tym komputerem. Nadal wpisujesz przy starcie to samo hasło dysku, ale działa ono tylko razem z układem, więc ktoś, kto wyjmie dysk lub go skopiuje, nie otworzy go samym hasłem. Nowa instalacja zwykle włącza tę funkcję sama, gdy komputer ją obsługuje, ale pozostawia ją wyłączoną na zaszyfrowanym dysku, który przygotowałeś samodzielnie.

Włączenie jej daje Ci klucz odzyskiwania, chyba że dysk ma go już. Zapisz go w swoim menedżerze haseł: otworzy dysk, jeśli układ kiedykolwiek zostanie zresetowany lub wymieniony. Wybierz ponownie Blokada dysku, aby ją wyłączyć, co powinieneś zrobić przed przeniesieniem dysku do innego komputera lub wymianą płyty głównej. W terminalu to samo robi `omarchy security tpm`.

## Logowanie bez hasła

Niektóre komputery muszą uruchamiać się bez nikogo, kto wpisałby hasło dysku: komputer zdalny, serwer domowy lub taki, który przekazałeś agentowi. _Konfiguracja > Bezpieczeństwo > Logowanie bez hasła_ umieszcza klucz odblokowujący dysk w obrazie startowym, więc komputer uruchamia się prosto do Twojego pulpitu. Budzenie ze snu również przestaje pytać o Twoje hasło. Opcja pozostaje włączona, z czerwoną ikoną ostrzeżenia na górnym pasku, dopóki nie klikniesz tej ikony lub nie uruchomisz jej ponownie, aby ją wyłączyć, co usuwa klucz z dysku.

Gdy jest włączona, szyfrowanie nie chroni już komputera przed kimś, kto go zabierze: klucz podróżuje razem z nim. Włączaj ją tylko tak długo, jak tego potrzebujesz. (Informacje o instalacjach takich komputerów bez nadzoru znajdziesz w sekcji [instalacje nienadzorowane](06-unattended-installs.md).)

## Klucze SSH

Każdy komputer z TPM, układem zabezpieczającym wbudowanym w większość laptopów od 2016 roku, może mieć własny klucz SSH powiązany z tym układem. Między Twoimi komputerami nigdy nie jest kopiowane nic tajnego, a zgubienie laptopa oznacza usunięcie jednego klucza. Uruchom `omarchy security ssh key`, aby zobaczyć klucz publiczny tego komputera. Za pierwszym razem tworzy on klucz.

Klucz działa bez hasła ani monitu, a jego plik jest bezużyteczny na każdym innym komputerze, więc nie można go skopiować i użyć gdzie indziej. Program działający jako Ty na tym komputerze może go nadal używać, gdy jest uruchomiony. Klucze TPM to ECDSA, a nie Ed25519, które akceptują zarówno GitHub, jak i OpenSSH.

Komputer bez TPM, taki jak Mac z Apple Silicon, nie otrzymuje klucza od Omarchy. Przynieś własny, z hasłem.

Aby używać klucza między swoimi komputerami, zaloguj się za pomocą `gh auth login`, aby pokazać Publish i Revoke w menu SSH.

1. Wybierz _Konfiguracja > Bezpieczeństwo > SSH > Opublikuj klucz w GitHub_ na każdym komputerze lub uruchom `omarchy security ssh publish`. Tworzy klucz, jeśli jeszcze go nie ma, kopiuje go i otwiera stronę GitHub służącą do jego dodania. Nazwij go nazwą komputera, abyś mógł je rozróżniać. To także pozwala Ci wykonywać `git push` przez SSH.
2. Na komputerze, do którego chcesz się logować, wybierz _Konfiguracja > Bezpieczeństwo > SSH > Zezwól na logowanie_ i zdecyduj się pobrać swoje klucze z GitHub.
3. Gdy dodajesz lub wycofujesz komputer, wybierz _Konfiguracja > Bezpieczeństwo > SSH > Synchronizuj klucze z GitHub_ (lub uruchom `omarchy security ssh sync`) na tych, do których się logujesz. Dodaje klucze opublikowane od tego czasu i usuwa te, które usunąłeś z GitHub. Klucze dodane ręcznie pozostają nietknięte. Każde konto jest przypięte do swojego identyfikatora konta GitHub, więc jeśli ktoś inny kiedykolwiek przejmie Twoją nazwę użytkownika, synchronizacja odmówi, zamiast wpuścić jego klucze. Po zmianie nazwy własnego konta zsynchronizuj nową nazwę.

Aby wycofać komputer lub odciąć zgubiony, wybierz _Konfiguracja > Bezpieczeństwo > SSH > Odwołaj klucz w GitHub_ (lub uruchom `omarchy security ssh revoke`). Otwiera stronę GitHub z Twoimi kluczami i pokazuje odcisk palca tego komputera, abyś mógł usunąć właściwy, a następnie wykonaj synchronizację jak w kroku 3. Jeśli usuniesz ostatni klucz na swoim koncie GitHub, synchronizacja odmówi, zamiast zablokować Ci dostęp, więc usuń ręcznie jego wiersz `github:` z `~/.ssh/authorized_keys`.

Jeśli każdy klucz na zsynchronizowanym koncie ma już lokalne ograniczenia SSH, synchronizacja zapisuje jego identyfikator konta GitHub w komentarzu `# omarchy-ssh-sync` w `~/.ssh/authorized_keys`. Usuń ten komentarz, aby przestać synchronizować, zachowując klucze z ograniczeniami.

GitHub usuwa klucze, które nie były z nim używane przez rok. Komputer, który loguje się tylko do Twoich innych komputerów, odpadnie w ten sposób, a następna synchronizacja usunie mu dostęp.

## Agent SSH

Na komputerze z TPM Omarchy od razu uruchamia agenta SSH: agenta TPM, który przechowuje klucz tego komputera. Inne klucze dodawane za pomocą `ssh-add` trafiają dalej do własnego agenta OpenSSH za nim, więc jeden agent obsługuje oba, a hasło klucza wpisujesz raz na logowanie.

Jeśli wcześniej skonfigurowałeś starszego agenta gcr, Omarchy zostawił go w spokoju. Wybierz _Konfiguracja > Bezpieczeństwo > SSH > Przełącz na TPM_, aby się przenieść, a następnie wyloguj się i zaloguj ponownie. Tworzy klucz tego komputera, a jeśli `~/.ssh/config` kieruje ssh do gcr, wskazuje ten wiersz na agenta TPM i zachowuje stary plik jako `~/.ssh/config.bak`. Uruchamiaj `ssh-add path/to/private-key` po każdym logowaniu, aby odblokować klucz, który gcr odblokowywał z Twojego pęku kluczy.

Jeśli używasz 1Password do SSH, jego wiersz `IdentityAgent` w `~/.ssh/config` kieruje ssh poza klucz tego komputera i `omarchy security ssh key` o tym mówi. Usuń ten wiersz, aby używać klucza TPM, lub zachowaj oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje, jak pozwolić agentowi TPM sięgać także po klucze 1Password.

## Zapora

Zapora jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolony ruch przychodzący | Dlaczego |
| --- | --- |
| Port 53317 | Udostępnianie plików [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym uzyskiwanie adresu z Twojego routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko pod adresem mostu Docker (172.17.0.1), własnym resolverem komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Dwie kolejne rzeczy są zablokowane, choć mógłbyś spodziewać się, że będą otwarte:

- **SSH jest wyłączone**, dopóki nie włączysz go przez _Konfiguracja > Bezpieczeństwo > SSH > Zezwól na logowanie_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczoną liczbą prób w celu ochrony przed atakami siłowymi). _Zatrzymaj logowanie_ w tym samym menu wyłącza je ponownie.
- **Docker nie może przez przypadek otworzyć portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione na zewnątrz.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy polega wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (w przypadku komputerów ARM — Arch Linux ARM) oraz własnego Omarchy Package Repository. Możesz instalować oprogramowanie z AUR, ale instalacja bazowa tego nie robi. Tylko kilka opcjonalnych instalacji, takich jak przeglądarki firm trzecich, pobiera z AUR.

Infrastruktura dystrybucyjna Omarchy (obrazy ISO, pakiety Omarchy, mirror Arch) jest hostowana w CDN Cloudflare, za jego ochroną przed DDoS, co zapewnia jej dostępność. Wszystko jest podpisane, zobacz [klucze podpisywania](#signing-keys).

## Przekazywanie używanego komputera

Jeśli przekazujesz swój komputer komuś innemu, nie musisz go ponownie instalować. Uruchom _Usuwanie > Przywracanie ustawień fabrycznych_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wpisz hasło szyfrowania dysku, jeśli zostaniesz o to poproszony, i uruchom ponownie.

Usuwa to każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe wprowadzone od instalacji oraz czyści tożsamość komputera: połączenia sieciowe, klucze hosta i całą resztę. To, co wraca, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wpisał własne imię i hasło, które odblokowuje także dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które warto wiedzieć wcześniej:

- Działa to poprzez przywrócenie bazowej [migawki](48-system-snapshots.md), którą tworzy instalator, więc jest dostępne tylko na komputerach zainstalowanych z obrazu ISO Omarchy.
- Przywracanie ustawień fabrycznych nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, przed ponowną instalacją i przekazaniem komputera użyj procedury bezpiecznego wymazywania producenta dysku.
- Jeśli włączyłeś Secure Boot, [wyłącz go](#turn-off-secure-boot) przed resetowaniem. Komputer przeniesiony do systemd-boot na potrzeby Secure Boot wraca do pierwotnego programu rozruchowego, więc jego następny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisywania

Każdy obraz ISO i pakiet Omarchy jest podpisany, więc możesz sprawdzić, czy to, co pobrałeś, jest tym, co Omarchy opublikowało. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj w openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i w ten sposób każda przyszła zmiana klucza trafia na Twój komputer.

Podpis dla dowolnego wydania ISO znajdziesz, dodając `.sig` do jego adresu URL, np. `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji chińskiej zaczynają się zamiast tego od `omarchy-cn`, np. `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że komputer sprawdza, czy program rozruchowy (mały program, który uruchamia Omarchy) i jądro są podpisane, zanim je uruchomi, więc przy starcie nie może załadować się nic, w co ingerowano. Nie potrzebujesz go do codziennego użytku, ale niektóre gry go wymagają, np. [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów PC z procesorami Intel i AMD oraz na komputerach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym jądrem ARM64 (`linux-omarchy-efi-signed`, takich jak obsługiwane laptopy Snapdragon). Nie jest dostępny na komputerach Mac, Raspberry Pi, Steam Deck ani komputerach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot.

Najłatwiej skonfigurować go przez _Konfiguracja > Bezpieczeństwo > Secure Boot_ w menu Omarchy (`Super + Space`), które prowadzi Cię przez konfigurację i otwiera się ponownie po każdym restarcie. Jeśli tej pozycji menu tam nie ma, Secure Boot nie jest dostępny w tej instalacji. Poniższe kroki to to samo wykonywane ręcznie. Na płytach MSI sprawdź także ustawienie wstępne oprogramowania układowego w kroku 4 sekcji [Włączanie Secure Boot](#turn-on-secure-boot).

Kilka kroków odbywa się w ustawieniach UEFI, na ekranie konfiguracji oprogramowania układowego, który kiedyś nazywano BIOS. `systemctl reboot --firmware-setup` restartuje prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączony.
- Niektórych starszych migawek nie można przywrócić.

Następnie sprawdź każdy z tych punktów:

- **Windows z BitLocker?** [Wstrzymaj BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- **Wszystko aktualne?** Uruchom `omarchy update` i uruchom ponownie, jeśli Cię o to poprosi.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, układ zabezpieczający w Twoim komputerze (często nazywany Intel PTT lub AMD fTPM), oraz **IOMMU**, który ogranicza to, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Ustawienia UEFI muszą Ci na to pozwalać. Niektóre laptopy, jak wiele Razer Blades, tego nie robią i jeszcze nie mogą używać Secure Boot.
- **Nadal używasz Limine na dysku MBR?** Zanim Omarchy będzie mogło przełączyć się na systemd-boot na potrzeby Secure Boot, dysk zawierający partycję systemową EFI musi używać GPT. Przełączenie zatrzymuje się przed wprowadzeniem zmian, jeśli znajdzie MBR (`dos`).
- **Który program rozruchowy?** Uruchom `omarchy boot backend`. Jeśli powie `limine`, musisz użyć menu zamiast poniższych kroków, ponieważ najpierw przenosi Twój komputer do systemd-boot, programu rozruchowego potrzebnego Secure Boot. Wymaga to dwóch restartów i nie można tego cofnąć. Przeniesienie usuwa starsze migawki, a Windows może zniknąć z menu rozruchu, więc przed rozpoczęciem upewnij się, że własne menu rozruchu komputera może uruchomić Windows.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisuje, jesteś gotowy. Jeśli zgłasza problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom sprawdzenie ponownie.

2. Jeśli skonfigurowałeś już Omarchy Secure Boot i zachowałeś jego klucze lub zarządzasz kluczami przy użyciu `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj się z osobą zarządzającą tymi kluczami. Ich wyczyszczenie może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI przy użyciu `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w poniższej tabeli, a następnie zapisz i wyjdź.

3. Z powrotem w Omarchy zapisz klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie prosto do ustawień UEFI przy użyciu `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym uruchomieniu bezpośrednio po **Clear All Secure Boot Keys** oprogramowanie układowe HP może raz wymazać nowo zapisane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zapisz klucze jeszcze raz, a następnie włącz **Secure Boot** w UEFI. Na innych modelach uruchom ponownie normalnie.

4. Większość komputerów włącza Secure Boot sama po tym kroku. Jeśli Twój tego nie robi, włącz go w ustawieniach UEFI. Na płytach ASUS ustaw także **OS Type** na **Windows UEFI Mode**.

   Na płytach MSI, jeśli ustawienia UEFI mają opcję **Secure Boot Preset**, upewnij się, że jest ustawiona na **Maximum Security**, nawet jeśli Secure Boot włączył się automatycznie. Zrób to przed wznowieniem BitLocker, jeśli go wstrzymałeś. Ustawienie wstępne **Hardware/OS Compatibility** może pozwalać na komponenty rozruchowe, które nie przechodzą kontroli podpisów.

5. Sprawdź, czy działa. Każdy wiersz powinien mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję komputera, jeśli nie możesz tego znaleźć.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Pozostaw Custom Mode włączony. Na modelach z menu _Security_ InsydeH2O (takich jak XPS 13 DX13260) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ włącz **Custom Mode** i ustaw **Delete all Keys** na **YES**; zaakceptuj każdy kod potwierdzenia pokazany przy restarcie. Zobacz [Rozwiązywanie problemów](#troubleshooting). Jeśli potem ekran przy starcie na komputerze stacjonarnym z kartą graficzną pozostaje czarny, podłącz monitor do płyty głównej. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaproponuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (lub _Boot Options_ w OmniBook): **Clear All Secure Boot Keys**, a następnie potwierdź przy restarcie. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pozostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać klucza odzyskiwania, gdy zmienia się konfiguracja rozruchu. Więc jeśli używasz także Windows z BitLocker, wstrzymaj go podczas konfigurowania Secure Boot. (Wstrzymanie tutaj wystarcza. Instalowanie Omarchy obok Windows to co innego: do tego BitLocker musi zostać [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzie indziej niż na tym komputerze. Następnie, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy, aby ponownie włączyć BitLocker, uruchom Windows z własnego menu rozruchu komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, najpierw [wstrzymaj go](#windows-and-bitlocker).
2. Uruchom ponownie do ustawień UEFI przy użyciu `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Kontrola wspomina o modułach DKMS | Moduły DKMS to sterowniki, które Twój komputer zbudował samodzielnie, a Secure Boot nie może ich załadować. Usuń nazwany przez nią pakiet `-dkms` i jego pozostały folder w `/var/lib/dkms` lub zastąp go podpisaną wersją Omarchy, taką jak `linux-omarchy-nvidia-open` dla `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas zapisywania | Twoje oprogramowanie układowe mogło wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| Konfiguracja ciągle prosi o wyczyszczenie kluczy lub UEFI oferuje tylko **Audit Mode** | W dotkniętym oprogramowaniu układowym Dell wyczyść wszystkie klucze Secure Boot i wybierz **Audit Mode** w UEFI. W oprogramowaniu układowym XPS 13 DX13260 InsydeH2O (karta _Security_) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ ustaw **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** oraz zaakceptuj kod potwierdzenia pokazany przy restarcie. Wymuszanie Secure Boot pozostaje wyłączone, gdy oprogramowanie układowe jest w Audit Mode. Uruchom Omarchy i otwórz _Konfiguracja > Bezpieczeństwo > Secure Boot_. Wybierz **Re-enroll Secure Boot keys**, jeśli jest oferowane, a następnie potwierdź **Enable Secure Boot now?** i postępuj zgodnie z instrukcjami restartu kreatora. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw także **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w wierszu `sbctl tracking`. Jeśli błąd wskazuje jądro, zainstaluj je ponownie przy użyciu `sudo pacman -S linux-omarchy`. Jeśli wskazuje program ładujący, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Przywracanie ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |
