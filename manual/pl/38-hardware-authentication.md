# Uwierzytelnianie sprzętowe

Nie musisz za każdym razem wpisywać hasła. Omarchy może uwierzytelnić cię za pomocą czytnika linii papilarnych w twoim laptopie albo klucza bezpieczeństwa FIDO2. Oba skonfigurujesz z menu Omarchy (`Super + Space`).

| | Fingerprint | FIDO2 key |
| --- | --- | --- |
| Odblokowanie z ekranu blokady | Tak | Nie |
| `sudo` w terminalu | Tak | Tak |
| Monity autoryzacji systemowej | Tak | Tak |

### Uwierzytelnianie odciskiem palca

Uruchom _Setup > Security > Fingerprint_ w menu Omarchy. Otworzy się wtedy pełnoekranowy odcisk palca, który wypełnia się w miarę dotykania czytnika. Za kulisami Omarchy instaluje pakiet do obsługi odcisków palców, pobiera twój odcisk i go weryfikuje.

Odtąd możesz używać odcisku palca, aby odblokować komputer z ekranu blokady (który możesz wywołać za pomocą `Super + Ctrl + L`), korzystać z sudo i autoryzować monity systemowe.

Kilka rzeczy, które warto wiedzieć:

- Gdy ekran blokady wyłączy wyświetlacz, czytnik odpoczywa, aby oszczędzać energię, więc przed dotknięciem go obudź ekran dowolnym klawiszem albo panelem dotykowym.
- Gdy pokrywa laptopa jest zamknięta, monit o odcisk palca jest automatycznie pomijany, więc od razu przechodzisz do monitu o hasło, zamiast czekać na czytnik, do którego nie masz jak sięgnąć.
- Jeśli mimo wszystko musisz pracować na zewnętrznej klawiaturze, która nie ma czytnika, naciśnij `Ctrl + C`, gdy `sudo` poprosi o twój odcisk palca.

Uwierzytelnianie odciskiem palca usuniesz za pomocą _Remove > Security > Fingerprint_.

### Uwierzytelnianie FIDO2

Jeśli używasz urządzenia FIDO2, skonfiguruj je za pomocą _Setup > Security > Fido2_. Obejmuje to `sudo` i monity autoryzacji systemowej, ale nie odblokowywanie komputera.

Usuniesz je za pomocą _Remove > Security > Fido2_.
