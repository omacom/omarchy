# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. To ma być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_. W którym zgubienie laptopa nie może prowadzić do sytuacji awaryjnej związanej z bezpieczeństwem. Oto więc, co robimy:

1. *Szyfrowanie całego dysku jest zawsze włączone*: To najważniejszy krok w kierunku zabezpieczenia fizycznej ochrony Twoich danych. Jeśli Twój komputer zostanie zgubiony lub ukradziony, dane są w pełni zaszyfrowane przy użyciu standardowego LUKS (Linux Unified Key Setup).
2. *Zapora sieciowa jest włączona domyślnie*: Cały ruch przychodzący jest domyślnie blokowany, z kilkoma wyjątkami: port 53317 dla [LocalSend](https://localsend.org/); zapytania DNS do własnego resolvera komputera pod adresem mostka Docker (172.17.0.1), akceptowane z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom; oraz multicast DNS (port 5353), który pozwala drukarkom i innym urządzeniom w Twojej sieci wzajemnie się odnajdywać i rozgłasza tam również nazwę Twojego komputera. Oprócz tego zapora zachowuje standardowe zezwolenia UFW dla polecenia ping, uzyskiwania adresu z routera (DHCP) oraz wykrywania UPnP. Nawet ssh jest wyłączone, dopóki nie włączysz go przez _Setup > Security > SSHD_, co autoryzuje Twój klucz SSH, wyłącza logowanie za pomocą hasła i dopiero wtedy otwiera port 22 (z ograniczoną liczbą prób w celu ochrony przed atakami brute force). Blokujemy nawet dostęp do Dockera, używając konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby zapobiec przypadkowemu wystawieniu Twoich kontenerów na świat.
3. *Arch zawsze ma najnowsze aktualizacje*: Arch, dystrybucja bazowa, na której zbudowane jest Omarchy, to dystrybucja typu rolling release. Oznacza to, że każda wykryta i załatana luka w zabezpieczeniach dowolnego pakietu jest szybko dostępna do zainstalowania za pomocą `omarchy-update`. W ten sposób zawsze używasz najnowszych, najbezpieczniejszych wersji wszystkiego.
4. *Omarchy utrzymuje własne pakiety i własny mirror*: Domyślnie Omarchy opiera się wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (repozytoriów Arch Linux ARM na maszynach ARM) oraz na własnym Omarchy Package Repository. Możesz instalować oprogramowanie bezpośrednio z AUR, ale podstawowa instalacja tego nie robi — tylko kilka opcjonalnych instalacji, takich jak przeglądarki innych firm, pobiera pakiety z AUR.
5. *Cloudflare chroni nas przed atakami DDoS*: Infrastruktura dystrybucji Omarchy — obrazy ISO, pakiety Omarchy, mirror Arch — jest chroniona za potężną tarczą Cloudflare przeciwko atakom DDoS i hostowana na ich CDN. Zapewnia to doskonałą dostępność.

## Zmiana haseł

W zaszyfrowanej instalacji masz dwa hasła: jedno odblokowuje dysk podczas rozruchu, a drugie służy do logowania i używania `sudo`. Program instalacyjny ustawia je jako identyczne. _Update > Password_ w menu Omarchy zmienia oba jednocześnie, więc pozostają takie same: prosi o bieżące hasło dysku, następnie o nowe, zmienia hasło dysku, a potem ustawia hasło logowania tak, aby do niego pasowało. Bez szyfrowania dysku zmienia tylko hasło logowania. Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_: poprosi o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi do niego hasło logowania. Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy-drive-password` w terminalu.

## Przekazywanie komputera, którego już używałeś

Jeśli oddajesz swój komputer komuś innemu, nie musisz instalować systemu od nowa. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, w razie potrzeby podaj hasło szyfrowania dysku i uruchom komputer ponownie. Spowoduje to usunięcie wszystkich kont użytkowników i wszystkiego z `/home`, odrzucenie wszystkich pakietów i zmian systemowych wprowadzonych od czasu instalacji oraz wyczyszczenie tożsamości komputera — połączeń sieciowych, kluczy hosta i wszystkiego. Po ponownym uruchomieniu pojawi się kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wprowadził własne imię i nazwisko, hasło oraz hasło szyfrowania.

Działa to poprzez przywrócenie podstawowej migawki wykonanej przez instalator, więc jest dostępne tylko na komputerach zainstalowanych z obrazu ISO Omarchy. Na dysku zainstalowanym bez szyfrowania, na co pozwalały starsze instalatory, reset jest kasowaniem, a nie bezpiecznym wymazywaniem, więc jeśli dane były wrażliwe, zamiast tego wykonaj świeżą instalację.

## sudo bez hasła

Czasami chcesz, aby `sudo` przestało pytać o hasło, najczęściej wtedy, gdy agent AI wykonuje za Ciebie długi ciąg prac systemowych. _Setup > Security > Passwordless Sudo_ pyta, na jak długo zezwolić na dostęp: **15 minut**, **1 godzina**, **1 dzień** lub **na stałe**. Dopóki dostęp jest aktywny, obok pozostałych wskaźników na pasku menu pojawia się czerwona ikona ostrzeżenia. Kliknij ją lub ponownie uruchom polecenie, aby wyłączyć dostęp. Możesz także podać własną liczbę minut (od 1 do 1440) za pomocą `omarchy-sudo-passwordless 30` albo użyć `omarchy-sudo-passwordless permanent`.

Dostęp ograniczony czasowo wygasa automatycznie, w tym natychmiast po wznowieniu z uśpienia, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Stały dostęp przetrwa ponowne uruchomienia i pozostanie włączony, dopóki go nie wyłączysz.

Aktualizacja lub usunięcie pakietu ustawień Omarchy kończy każde tymczasowe przyznanie dostępu, zanim zmieni się obsługa jego wygaśnięcia. Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go, zanim spróbujesz włączyć kolejne przyznanie dostępu; błąd nie oznacza, że dostęp bez hasła jest nieaktywny.

Miej w tej sprawie jasny obraz sytuacji: gdy jest to włączone, wszystko, co działa jako Twój użytkownik, może wykonać dowolną czynność jako root bez pytania o zgodę. To jest cały sens tej funkcji i jednocześnie całe związane z nią ryzyko.

## Logowanie bez hasła

Niektóre komputery muszą uruchamiać się, gdy nie ma nikogo, kto mógłby wpisać hasło dysku: komputer zdalny, serwer domowy albo taki, który powierzyłeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, dzięki czemu komputer uruchamia się od razu do pulpitu, na **następny rozruch**, **następne 3 rozruchy** lub **zawsze**. Wybudzenie ze snu również przestaje wymagać hasła. Uruchom to ponownie, aby wyłączyć funkcję, co usunie klucz z dysku.

Gdy jest to włączone, szyfrowanie nie chroni już komputera przed kimś, kto go zabierze: klucz przemieszcza się wraz z nim. Włączaj to tylko na tak długo, jak jest Ci potrzebne.

## Klucze podpisujące

Klucz publiczny dla wszystkich podpisów obrazów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` także go zawiera i będzie używany do płynnego wdrażania wszelkich przyszłych aktualizacji.

Podpis dla dowolnego wydania ISO znajdziesz, dodając `.sig` do jego adresu URL, na przykład `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
