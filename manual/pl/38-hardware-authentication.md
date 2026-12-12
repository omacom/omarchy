# Uwierzytelnianie sprzętowe

Nie musisz za każdym razem wpisywać hasła. Omarchy może uwierzytelnić cię za pomocą czytnika linii papilarnych w laptopie lub klucza bezpieczeństwa FIDO2. Oba skonfigurujesz z menu Omarchy (`Super + Space`).

| | Odcisk palca | Klucz FIDO2 |
| --- | --- | --- |
| Odblokowanie z ekranu blokady | Tak | Nie |
| `sudo` w terminalu | Tak | Tak |
| Monity o autoryzację systemową | Tak | Tak |

### Uwierzytelnianie odciskiem palca

Uruchom _Setup > Security > Fingerprint_ w menu Omarchy. Otworzy to pełnoekranowy odcisk palca, który wypełnia się w miarę dotykania czujnika. W tle Omarchy instaluje pakiet obsługi odcisków palców, pobiera twój odcisk i go weryfikuje.

Od tej pory możesz używać odcisku palca, aby odblokować komputer z ekranu blokady (który możesz wywołać za pomocą `Super + Ctrl + L`), przechodzić w tryb sudo i autoryzować monity systemowe.

Kilka rzeczy, o których warto wiedzieć:

- Gdy ekran blokady wyłączy wyświetlacz, czujnik przechodzi w stan spoczynku, aby oszczędzać energię, więc przed dotknięciem go wybudź ekran dowolnym klawiszem lub touchpadem.
- Gdy pokrywa laptopa jest zamknięta, monit o odcisk palca jest automatycznie pomijany, więc od razu przechodzisz do monitu o hasło, zamiast czekać na czujnik, do którego nie masz dostępu.
- Jeśli w innych sytuacjach musisz pracować na klawiaturze zewnętrznej, która nie ma czujnika, naciśnij `Ctrl + C`, gdy `sudo` poprosi o odcisk palca.

Usuń uwierzytelnianie odciskiem palca za pomocą _Remove > Security > Fingerprint_.

### Uwierzytelnianie FIDO2

Jeśli używasz urządzenia FIDO2, skonfiguruj je za pomocą _Setup > Security > Security Key_. Obejmuje to `sudo` i monity o autoryzację systemową, ale nie odblokowywanie komputera.

Usuń je za pomocą _Remove > Security > Security Key_.
