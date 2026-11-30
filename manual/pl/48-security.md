# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. To ma być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_. W którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Oto więc, co robimy:

1. *Szyfrowanie całego dysku jest zawsze włączone*: To najważniejszy krok w zabezpieczaniu fizycznej ochrony Twoich danych. Jeśli Twój komputer zostanie zgubiony lub skradziony, dane są w pełni zaszyfrowane przy użyciu standardowego LUKS (Linux Unified Key Setup).
2. *Zapora sieciowa jest domyślnie włączona*: Cały ruch przychodzący jest domyślnie blokowany, z kilkoma wyjątkami: port 53317 dla [LocalSend](https://localsend.org/); zapytania DNS do własnego resolvera komputera pod adresem mostka Docker (172.17.0.1), przyjmowane z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom; oraz multicast DNS (port 5353), który pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem, a także rozgłasza tam nazwę Twojego komputera. Oprócz tego zapora sieciowa zachowuje standardowe zezwolenia UFW na ping, uzyskiwanie adresu z routera (DHCP) oraz wykrywanie UPnP. Nawet ssh jest wyłączone, dopóki nie włączysz go przez _Konfiguracja > Bezpieczeństwo > SSHD_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem liczby prób w celu ochrony przed atakami brute force). Blokujemy nawet dostęp do Dockera przy użyciu konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby zapobiec przypadkowemu wystawieniu Twoich kontenerów na świat.
3. *Arch zawsze ma najnowsze aktualizacje*: Arch, dystrybucja bazowa, na której zbudowano Omarchy, jest dystrybucją typu rolling release. Oznacza to, że każda luka bezpieczeństwa odkryta i załatana w dowolnym pakiecie szybko staje się dostępna do instalacji przy użyciu `omarchy-update`. W ten sposób zawsze używasz najnowszych, najbezpieczniejszych wersji wszystkiego.
4. *Omarchy utrzymuje własne pakiety i mirror*: Omarchy domyślnie opiera się wyłącznie na pakietach z własnych repozytoriów Archa core/extra/multilib (Arch Linux ARM na maszynach ARM oraz dodatkowo Asahi ALARM na Apple Silicon) oraz własnym Omarchy Package Repository. Możesz instalować oprogramowanie bezpośrednio z AUR, ale instalacja podstawowa tego nie robi — tylko kilka opcjonalnych instalacji, takich jak przeglądarki firm trzecich, pobiera pakiety z AUR.
5. *Cloudflare chroni nas przed DDoS*: Infrastruktura dystrybucyjna Omarchy — obrazy ISO, pakiety Omarchy, mirror Archa — jest chroniona za potężną tarczą anty-DDoS Cloudflare i hostowana w ich CDN. Zapewnia to doskonałą dostępność.

## Zmiana haseł

W instalacji z szyfrowaniem masz dwa hasła: jedno, które odblokowuje dysk podczas uruchamiania, oraz drugie, którym się logujesz i którego używasz z `sudo`. Kreator konfiguracji ustawia je jako takie same. _Aktualizacja > Hasło_ w menu Omarchy zmienia oba naraz, więc pozostają takie same: prosi o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia hasło logowania tak, aby pasowało. Bez szyfrowania dysku zmienia tylko hasło logowania. Jeśli zmiana zostanie przerwana, uruchom ponownie _Aktualizacja > Hasło_: poprosi o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi do niego hasło logowania. Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy-drive-password` w terminalu.

## Przekazywanie maszyny, której już używałeś

Jeśli przekazujesz swoją maszynę komuś innemu, nie musisz instalować jej ponownie. Uruchom _Usuń > Przywracanie ustawień fabrycznych_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wprowadź hasło szyfrowania dysku, jeśli pojawi się prośba, i uruchom komputer ponownie. Spowoduje to wyczyszczenie każdego konta użytkownika i wszystkiego w `/home`, odrzucenie wszystkich pakietów i zmian systemowych wprowadzonych od czasu instalacji oraz wyczyszczenie tożsamości maszyny — połączeń sieciowych, kluczy hosta i wszystkiego. To, co uruchomi się ponownie, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wprowadził własne imię, hasło i hasło szyfrowania.

Działa to poprzez przywrócenie podstawowej migawki wykonanej przez instalator, więc jest dostępne tylko na maszynach zainstalowanych z obrazu ISO Omarchy. A na dysku zainstalowanym bez szyfrowania, na co pozwalały starsze instalatory, reset jest usunięciem danych, a nie bezpiecznym wymazaniem, więc jeśli dane były wrażliwe, zamiast tego wykonaj świeżą instalację.

## sudo bez hasła

Czasem chcesz, aby `sudo` przestało pytać, najczęściej gdy agent AI wykonuje dla Ciebie długi odcinek pracy systemowej. _Konfiguracja > Bezpieczeństwo > Sudo bez hasła_ pyta, jak długo zezwolić na dostęp: **15 minut**, **1 godzina**, **1 dzień** lub **Na stałe**. Gdy dostęp jest aktywny, obok innych wskaźników paska menu pojawia się czerwona ikona ostrzeżenia. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć dostęp. Możesz także podać własną liczbę minut (od 1 do 1440) za pomocą `omarchy-sudo-passwordless 30` lub użyć `omarchy-sudo-passwordless permanent`.

Dostęp czasowy wygasa automatycznie, w tym natychmiast po wznowieniu z uśpienia, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Dostęp stały przetrwa ponowne uruchomienia i pozostaje włączony, dopóki go nie wyłączysz.

Aktualizacja lub usunięcie pakietu ustawień Omarchy kończy każde tymczasowe przyznanie dostępu, zanim zmieni się jego obsługa wygasania. Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed próbą włączenia kolejnego przyznania; błąd nie oznacza, że dostęp bez hasła jest nieaktywny.

Miej co do tego jasność: gdy jest włączone, wszystko, co działa jako Twój użytkownik, może zrobić wszystko jako root bez pytania. To jest cały sens i to jest też całe ryzyko.

## Logowanie bez hasła

Niektóre maszyny muszą uruchamiać się, gdy nie ma nikogo, kto wpisałby hasło dysku: maszyna zdalna, serwer domowy lub taka, którą przekazałeś agentowi. _Konfiguracja > Bezpieczeństwo > Logowanie bez hasła_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc maszyna uruchamia się prosto do pulpitu, na **Następne uruchomienie**, **Następne 3 uruchomienia** lub **Zawsze**. Budzenie ze snu także przestaje pytać o Twoje hasło. Uruchom to ponownie, aby wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już maszyny przed kimś, kto ją zabierze: klucz podróżuje razem z nią. Włączaj je tylko na tak długo, jak potrzebujesz.

## Klucze podpisujące

Klucz publiczny dla wszystkich podpisów ISO i pakietu repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i będzie wykorzystywany do bezproblemowego wdrażania wszelkich potencjalnych aktualizacji.

Podpis dla każdej wersji ISO znajdziesz, dodając `.sig` do jej adresu URL, na przykład `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
