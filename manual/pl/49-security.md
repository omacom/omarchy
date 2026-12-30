# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. Ma to być system operacyjny, na którym możesz wykonywać _Prawdziwą Pracę_ w _Prawdziwym Świecie_, w którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez żadnej konfiguracji z Twojej strony:

- **Bieżący obraz ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w Linuksie. Twoje hasło do dysku chroni Twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora jest włączona.** Cały ruch przychodzący jest zablokowany poza niewielką ilością, której potrzebuje sieć domowa. Zobacz [zaporę](#the-firewall).
- **Poprawki bezpieczeństwa docierają szybko.** Arch, dystrybucja, na której opiera się Omarchy, to dystrybucja typu rolling, więc poprawka każdej podatności jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update`, a ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Pozostała część tego rozdziału dotyczy tego, co możesz zmienić: Twoich haseł, tego, kiedy maszyna o nie prosi, sposobu przekazania maszyny dalej oraz Secure Boot. Informacje o logowaniu odciskiem palca i FIDO2 znajdziesz w rozdziale [uwierzytelnianie sprzętowe](38-hardware-authentication.md).

## Zmiana haseł

Instalacja zaszyfrowana ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je jako takie same, a opcja _Aktualizacja > Hasło_ w menu Omarchy (`Super + Space`) zmienia oba naraz, więc pozostają takie same. Prosi o bieżące hasło do dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia do niego Twoje hasło logowania.

- Na maszynie bez szyfrowania dysku zmienia tylko Twoje hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom ponownie _Aktualizacja > Hasło_. Zapyta o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi do niego Twoje hasło logowania.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy drive password` w terminalu.

## Sudo bez hasła

Czasem chcesz, żeby `sudo` przestało pytać, najczęściej wtedy, gdy agent AI wykonuje dla Ciebie długi odcinek pracy systemowej. Opcja _Konfiguracja > Bezpieczeństwo > Sudo bez hasła_ włącza to, i pozostaje to włączone, również po ponownych uruchomieniach, dopóki tego nie wyłączysz. Ikona ostrzeżenia, w większości motywów czerwona, przez cały czas siedzi obok pozostałych wskaźników na górnym pasku. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć sudo bez hasła. Z terminala jest to `omarchy security passwordless sudo`.

Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że sudo bez hasła jest wyłączone.

Miej oczy otwarte w tej sprawie: gdy jest włączone, wszystko, co działa jako Twój użytkownik, może zrobić wszystko jako root bez pytania. Dokładnie o to chodzi i dokładnie na tym polega ryzyko.

## Blokada dysku

Na komputerze z układem bezpieczeństwa TPM 2.0 opcja _Konfiguracja > Bezpieczeństwo > Blokada dysku_ wiąże Twój zaszyfrowany dysk z tym komputerem. Nadal wpisujesz to samo hasło do dysku przy starcie, ale działa ono tylko razem z układem, więc ktoś, kto wyjmie dysk lub go skopiuje, nie otworzy go samym hasłem. Nowa instalacja normalnie włącza to sama, gdy komputer to obsługuje, ale pozostawia to wyłączone na zaszyfrowanym dysku, który przygotowałeś samodzielnie.

Włączenie tego daje Ci klucz odzyskiwania, chyba że dysk już go ma. Zapisz go w swoim menedżerze haseł: otworzy dysk, jeśli układ kiedykolwiek zostanie zresetowany lub wymieniony. Wybierz Blokada dysku ponownie, aby to wyłączyć, co powinieneś zrobić przed przeniesieniem dysku do innego komputera lub wymianą płyty głównej. W terminalu `omarchy security tpm` robi to samo.

## Logowanie bez hasła

Niektóre maszyny muszą uruchamiać się bez nikogo, kto wpisałby hasło do dysku: maszyna zdalna, serwer domowy albo taka, którą przekazałeś agentowi. Opcja _Konfiguracja > Bezpieczeństwo > Logowanie bez hasła_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc maszyna uruchamia się prosto do Twojego pulpitu. Budzenie ze snu również przestaje prosić o Twoje hasło. Pozostaje włączone, z ikoną ostrzeżenia na górnym pasku, dopóki nie klikniesz tej ikony lub nie uruchomisz tego ponownie, aby to wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już maszyny przed kimś, kto ją zabierze: klucz podróżuje razem z nią. Włączaj to tylko na tak długo, jak tego potrzebujesz. (Informacje o instalacjach takich maszyn bez nadzoru znajdziesz w rozdziale [instalacje nienadzorowane](06-unattended-installs.md).)

## Klucze SSH

Każdy komputer z TPM, układem bezpieczeństwa wbudowanym w większość laptopów od 2016 roku, może mieć własny klucz SSH, powiązany z tym układem. Między Twoimi komputerami nigdy nie jest kopiowane nic tajnego, a zgubienie laptopa oznacza usunięcie jednego klucza. Uruchom `omarchy security ssh key`, aby zobaczyć klucz publiczny tego komputera. Za pierwszym razem tworzy go.

Klucz działa bez hasła zabezpieczającego ani monitu, a jego plik jest bezużyteczny na każdej innej maszynie, więc nie da się go skopiować i użyć gdzie indziej. Program działający jako Ty na tym komputerze nadal może go używać, gdy działa. Klucze TPM to ECDSA, a nie Ed25519, co GitHub i OpenSSH akceptują.

Komputer bez TPM, taki jak Mac z Apple Silicon, nie dostaje klucza od Omarchy. Przynieś własny, z hasłem zabezpieczającym.

Aby używać klucza między swoimi komputerami, zaloguj się za pomocą `gh auth login`, aby pokazać Publish i Revoke w menu SSH.

1. Wybierz _Konfiguracja > Bezpieczeństwo > SSH > Opublikuj klucz w GitHubie_ na każdym komputerze albo uruchom `omarchy security ssh publish`. Tworzy klucz, jeśli jeszcze go nie ma, kopiuje go i otwiera stronę GitHub do jego dodawania. Nazwij go nazwą komputera, żebyś mógł je rozróżniać. To również pozwala Ci wykonywać `git push` przez SSH.
2. Na komputerze, do którego chcesz się logować, wybierz _Konfiguracja > Bezpieczeństwo > SSH > Zezwól na logowanie_ i zdecyduj się pobrać swoje klucze z GitHub.
3. Gdy dodajesz lub wycofujesz komputer, wybierz _Konfiguracja > Bezpieczeństwo > SSH > Synchronizuj klucze z GitHub_ (albo uruchom `omarchy security ssh sync`) na tych, do których się logujesz. Dodaje klucze opublikowane od tego czasu i usuwa te, które usunąłeś z GitHub. Klucze dodane ręcznie pozostają nietknięte. Każde konto jest przypięte do swojego ID konta GitHub, więc jeśli ktoś inny kiedykolwiek przejmie Twoją nazwę użytkownika, synchronizacja odmówi, zamiast wpuścić jego klucze. Po zmianie nazwy własnego konta zsynchronizuj nową nazwę.

Aby wycofać komputer albo odciąć zgubiony, wybierz _Konfiguracja > Bezpieczeństwo > SSH > Odwołaj klucz w GitHubie_ (albo uruchom `omarchy security ssh revoke`). Otwiera stronę GitHub z Twoimi kluczami i pokazuje odcisk palca tego komputera, żebyś mógł usunąć właściwy, a następnie wykonaj synchronizację jak w kroku 3. Jeśli usuniesz ostatni klucz na swoim koncie GitHub, synchronizacja odmówi, zamiast zablokować Ci dostęp, więc usuń ręcznie jego linię `github:` z `~/.ssh/authorized_keys`.

Jeśli każdy klucz na zsynchronizowanym koncie ma już lokalne ograniczenia SSH, synchronizacja zapisuje jego ID konta GitHub w komentarzu `# omarchy-ssh-sync` w `~/.ssh/authorized_keys`. Usuń ten komentarz, aby przestać synchronizować, zachowując klucze z ograniczeniami.

GitHub usuwa klucze, które nie były z nim używane przez rok. Komputer, który loguje się tylko do Twoich innych komputerów, odpadnie w ten sposób, a następna synchronizacja usunie mu dostęp.

## Agent SSH

Na komputerze z TPM Omarchy od razu uruchamia agenta SSH: agenta TPM, który przechowuje klucz tego komputera. Inne klucze, które dodasz za pomocą `ssh-add`, trafiają dalej do własnego agenta OpenSSH za nim, więc jeden agent obsługuje oba, a hasło zabezpieczające klucza wpisujesz raz na logowanie.

Jeśli wcześniej skonfigurowałeś starszego agenta gcr, Omarchy zostawiło go w spokoju. Wybierz _Konfiguracja > Bezpieczeństwo > SSH > Przełącz na TPM_, aby się przenieść, a następnie wyloguj się i zaloguj ponownie. Tworzy klucz tego komputera, a jeśli `~/.ssh/config` kieruje ssh do gcr, kieruje tę linię do agenta TPM i zachowuje stary plik jako `~/.ssh/config.bak`. Uruchamiaj `ssh-add path/to/private-key` po każdym logowaniu, aby odblokować klucz, który gcr odblokowywał z Twojego pęku kluczy.

Jeśli używasz 1Password do SSH, jego linia `IdentityAgent` w `~/.ssh/config` kieruje ssh poza kluczem tego komputera, a `omarchy security ssh key` tak właśnie mówi. Usuń tę linię, aby używać klucza TPM, albo zachowaj oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje, jak pozwolić agentowi TPM sięgać również po klucze 1Password.

## Zapora

Zapora jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolone przychodzące | Powód |
| --- | --- |
| Port 53317 | Udostępnianie plików [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w Twojej sieci znajdować się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym otrzymywanie adresu z routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko pod adresem mostu Docker (172.17.0.1), własnym resolverem komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Dwie kolejne rzeczy są zablokowane, choć mógłbyś się spodziewać, że będą otwarte:

- **SSH jest wyłączone**, dopóki nie włączysz go przez _Konfiguracja > Bezpieczeństwo > SSH > Zezwól na logowanie_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczoną częstością prób w ramach ochrony przed brute force). Opcja _Zatrzymaj logowanie_ w tym samym menu wyłącza je ponownie.
- **Docker nie może przypadkowo otwierać portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione na zewnątrz.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy polega tylko na pakietach z własnych repozytoriów Arch core/extra/multilib (w przypadku maszyn ARM z repozytoriów Arch Linux ARM) oraz z własnego Omarchy Package Repository. Możesz instalować oprogramowanie z AUR, ale instalacja podstawowa tego nie robi. Tylko kilka opcjonalnych instalacji, takich jak przeglądarki firm trzecich, pobiera z AUR.

Infrastruktura dystrybucyjna Omarchy (obrazy ISO, pakiety Omarchy, mirror Arch) jest hostowana na CDN Cloudflare, za jego ochroną przed DDoS, co zapewnia jej dostępność. Wszystko jest podpisane, zobacz [klucze podpisywania](#signing-keys).

## Przekazywanie maszyny, której już używałeś

Jeśli przekazujesz swoją maszynę komuś innemu, nie musisz jej ponownie instalować. Uruchom _Usuń > Reset fabryczny_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wpisz hasło szyfrowania dysku, jeśli zostaniesz o to poproszony, i uruchom ponownie.

Usuwa to każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe, które wprowadziłeś od instalacji, oraz czyści tożsamość maszyny: połączenia sieciowe, klucze hosta i wszystko. To, co wraca, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wpisał własne imię i hasło, które odblokowuje też dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które musisz najpierw wiedzieć:

- Działa to przez przywrócenie bazowej [migawki](48-system-snapshots.md), którą tworzy instalator, więc jest dostępne tylko na maszynach zainstalowanych z ISO Omarchy.
- Reset fabryczny nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, użyj procedury bezpiecznego wymazywania producenta dysku przed ponowną instalacją i przekazaniem maszyny.
- Jeśli włączyłeś Secure Boot, [wyłącz go](#turn-off-secure-boot) przed resetem. Maszyna przeniesiona do systemd-boot na potrzeby Secure Boot wraca do swojego pierwotnego bootloadera, więc jej następny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisywania

Każdy obraz ISO i pakiet Omarchy jest podpisany, więc możesz sprawdzić, czy to, co pobrałeś, jest tym, co Omarchy opublikowało. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i właśnie w ten sposób przyszła zmiana klucza dociera do Twojej maszyny.

Podpis każdego wydania ISO znajdziesz, dodając `.sig` do jego URL, na przykład `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` albo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji chińskiej zaczynają się zamiast tego od `omarchy-cn`, na przykład `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że Twój komputer sprawdza, czy bootloader (mały program, który uruchamia Omarchy) i jądro są podpisane, zanim je uruchomi, więc nic, przy czym manipulowano, nie może załadować się przy starcie. Nie potrzebujesz tego do codziennego użytku, ale niektóre gry tak, na przykład [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów PC z Intel i AMD oraz na maszynach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym jądrem ARM64 (`linux-omarchy-efi-signed`, takich jak obsługiwane laptopy Snapdragon). Nie jest dostępne na Macach, Raspberry Pi, Steam Deck ani na maszynach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot.

Najłatwiej skonfigurujesz to przez _Konfiguracja > Bezpieczeństwo > Secure Boot_ w menu Omarchy (`Super + Space`), które prowadzi Cię przez konfigurację i otwiera się ponownie po każdym ponownym uruchomieniu. Jeśli tej pozycji menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji. Kroki poniżej to to samo, zrobione ręcznie. Na płytach MSI sprawdź również ustawienie wstępne oprogramowania układowego w kroku 4 rozdziału [Włączanie Secure Boot](#turn-on-secure-boot).

Kilka kroków odbywa się w ustawieniach UEFI, na ekranie konfiguracji oprogramowania układowego, który kiedyś nazywał się BIOS. Polecenie `systemctl reboot --firmware-setup` uruchamia ponownie prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączone.
- Niektórych starszych migawek nie można przywrócić.

Następnie sprawdź każde z poniższych:

- **Windows z BitLocker?** [Zawieś BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- **Aktualne?** Uruchom `omarchy update` i uruchom ponownie, jeśli Cię o to poprosi.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, układ bezpieczeństwa w Twoim komputerze (często nazywany Intel PTT lub AMD fTPM), oraz **IOMMU**, które odgradza to, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Twoje ustawienia UEFI muszą na to pozwalać. Niektóre laptopy, takie jak wiele Razer Blades, tego nie robią i jeszcze nie mogą używać Secure Boot.
- **Nadal na Limine z dyskiem MBR?** Zanim Omarchy będzie mogło przełączyć się na systemd-boot na potrzeby Secure Boot, dysk zawierający Twoją partycję systemową EFI musi używać GPT. Przełączenie zatrzymuje się przed wprowadzeniem zmian, jeśli znajdzie MBR (`dos`).
- **Który bootloader?** Uruchom `omarchy boot backend`. Jeśli powie `limine`, musisz użyć menu, a nie kroków poniżej, ponieważ najpierw przenosi Twój komputer do systemd-boot, bootloadera, którego potrzebuje Secure Boot. Wymaga to dwóch ponownych uruchomień i nie da się tego cofnąć. Przeniesienie usuwa Twoje starsze migawki, a Windows może zniknąć z menu rozruchu, więc zanim zaczniesz, upewnij się, że własne menu rozruchu komputera może uruchomić Windows.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisze, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom sprawdzenie ponownie.

2. Jeśli już skonfigurowałeś Secure Boot Omarchy i zachowałeś jego klucze albo zarządzasz kluczami za pomocą `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj się z tym, kto zarządza tymi kluczami. Zmiana ich może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i wykonaj kroki dla swojego oprogramowania układowego poniżej, aby wejść w Setup Mode. Zapisz końcowe zmiany i uruchom Omarchy.

3. Po powrocie do Omarchy zapisz klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   W modelu Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie prosto do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym uruchomieniu bezpośrednio po **Clear All Secure Boot Keys** oprogramowanie układowe HP może raz wymazać nowo zapisane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zapisz klucze jeszcze raz, a następnie włącz **Secure Boot** w UEFI. W innych modelach uruchom ponownie normalnie.

4. Większość komputerów sama włącza Secure Boot po tym kroku. Jeśli Twój tego nie robi, włącz je w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**.

   Na płytach MSI, jeśli Twoje ustawienia UEFI mają opcję **Secure Boot Preset**, upewnij się, że jest ustawiona na **Maximum Security**, nawet jeśli Secure Boot włączyło się automatycznie. Zrób to przed wznowieniem BitLocker, jeśli go zawiesiłeś. Ustawienie wstępne **Hardware/OS Compatibility** może pozwalać na komponenty rozruchowe, które nie przechodzą kontroli podpisu.

5. Sprawdź, czy działa. Każda linia powinna mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli zawiesiłeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Użyj kroków dla swojego oprogramowania układowego, aby wejść w Setup Mode. W innych markach wybierz opcję, która czyści **wszystkie** klucze Secure Boot. Wybieraj **Restore Factory Keys** tylko wtedy, gdy te kroki tego wymagają. Unikaj **Reset All Keys** i **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję komputera, jeśli nie możesz znaleźć tej opcji.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Zostaw Custom Mode włączony. W modelach z menu _Security_ InsydeH2O (takich jak XPS 13 DX13260) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ włącz **Custom Mode** i ustaw **Delete all Keys** na **YES**; zaakceptuj każdy kod potwierdzenia pokazany przy ponownym uruchomieniu. Zobacz [Rozwiązywanie problemów](#troubleshooting). Jeśli ekran pozostanie potem czarny przy starcie na komputerze stacjonarnym z kartą graficzną, podłącz monitor zamiast tego do płyty głównej. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. W niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaproponuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (albo _Boot Options_ w OmniBook): **Clear All Secure Boot Keys**, a następnie potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > PK Options_: usuń tylko **Platform Key (PK)**. Zostaw **Enforce Secure Boot** tak, jak jest, podczas usuwania PK. Unikaj **Erase all Secure Boot Settings**, które w wadliwym oprogramowaniu układowym może ukryć stan Secure Boot przed Linuksem. Jeśli już wymazałeś klucze, wyłącz **Enforce Secure Boot**, wybierz **Restore Secure Boot to Factory Settings**, a następnie zapisz i uruchom Omarchy raz. Wróć do oprogramowania układowego, aby usunąć PK, i zostaw **Enforce Secure Boot** wyłączone, dopóki Omarchy nie zapisze swoich kluczy. Po zapisaniu i ponownym uruchomieniu włącz **Enforce Secure Boot** ponownie w UEFI, jeśli Secure Boot pozostaje wyłączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać swojego klucza odzyskiwania, gdy zmieni się konfiguracja rozruchu. Więc jeśli używasz również Windows z BitLocker, zawieś go na czas konfigurowania Secure Boot. (Zawieszenie tutaj wystarczy. Instalowanie Omarchy obok Windows jest inne: do tego BitLocker musi zostać [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzieś indziej niż na tym komputerze. Następnie, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy włączyć BitLocker ponownie, uruchom Windows z własnego menu rozruchu komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, [zawieś go](#windows-and-bitlocker) najpierw.
2. Uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Po powrocie do Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli zawiesiłeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Sprawdzenie wspomina o modułach DKMS | Moduły DKMS to sterowniki, które Twój komputer zbudował samodzielnie, a Secure Boot nie może ich załadować. Usuń pakiet `-dkms`, który wymienia, oraz jego pozostały folder w `/var/lib/dkms`, albo zastąp go podpisaną wersją Omarchy, taką jak `linux-omarchy-nvidia-open` dla `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd `immutable` klucza podczas zapisywania | Istniejący klucz oprogramowania układowego może blokować zapisywanie. Jeśli konfigurujesz z nowymi kluczami, postępuj zgodnie z [instrukcjami dla swojego oprogramowania układowego](#clearing-secure-boot-keys), aby wejść w Setup Mode. |
| Konfiguracja ciągle prosi o wyczyszczenie kluczy albo UEFI oferuje tylko **Audit Mode** | W wadliwym oprogramowaniu układowym Dell wyczyść wszystkie klucze Secure Boot i wybierz **Audit Mode** w UEFI. W oprogramowaniu układowym XPS 13 DX13260 InsydeH2O (zakładka _Security_) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ ustaw **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** oraz zaakceptuj kod potwierdzenia pokazany przy ponownym uruchomieniu. Egzekwowanie Secure Boot pozostaje wyłączone, gdy oprogramowanie układowe jest w Audit Mode. Uruchom Omarchy i otwórz _Konfiguracja > Bezpieczeństwo > Secure Boot_. Wybierz **Re-enroll Secure Boot keys**, jeśli jest oferowane, następnie potwierdź **Enable Secure Boot now?** i postępuj zgodnie z instrukcjami ponownego uruchamiania kreatora. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w linii `sbctl tracking`. Jeśli błąd wymienia jądro, zainstaluj je ponownie za pomocą `sudo pacman -S linux-omarchy`. Jeśli wymienia loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Reset fabryczny lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |
