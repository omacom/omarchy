# Uśpienie systemu

Omarchy domyślnie włącza usypianie, a hibernację po jej skonfigurowaniu, ale jeśli masz problemy z jedną z tych opcji na swojej maszynie, możesz je wyłączyć.

Na maszynach z NVIDIA GB10, takich jak DGX Spark i ASUS Ascent GX10, usypianie i hibernacja są wyłączone, tak jak w DGX OS od NVIDIA, ponieważ nie wykazano jeszcze, że uśpienie działa na tym sprzęcie. Przełącznik usypiania i konfiguracja hibernacji nie mają tam zastosowania. Aby ponownie włączyć uśpienie, usuń `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` za pomocą `sudo rm`; opcja Suspend wróci wtedy do menu, a hibernację będzie można skonfigurować tak jak na innych maszynach. Uruchomienie `sudo omarchy apply hardware --install-user "$USER"` przywróci ten plik.

### Profile zasilania

Na laptopie Omarchy zapamiętuje Twój profil zasilania osobno dla zasilania sieciowego i pracy na baterii oraz przełącza się między nimi, gdy podłączasz i odłączasz zasilanie. Domyślnie oznacza to profil performance na AC i balanced na baterii.

Najszybciej zmienisz to w panelu zasilania na górnym pasku (`Super + Ctrl + P`), który zawiera listę profili oferowanych przez Twoją maszynę. Na obsługiwanych laptopach ustawia też limit ładowania, z doładowaniem do 100% na czas podróży.

Listę profili oferowanych przez Twoją maszynę sprawdzisz poleceniem `omarchy powerprofiles list`, a profil dla stanu, w którym aktualnie jesteś, ustawisz poleceniem `omarchy powerprofiles set autodetect power-saver`. Aby ustawić drugi stan bez odłączania czegokolwiek, nazwij go wprost: `omarchy powerprofiles set battery power-saver`. Cokolwiek wybierzesz, to właśnie otrzymasz następnym razem, gdy znajdziesz się w tym stanie.

### Przełączanie usypiania

Usypianie przełączasz, uruchamiając `omarchy toggle suspend` w terminalu. To jedynie pokazuje/ukrywa opcję w menu _System_ (lub `Super + Esc`), dzięki czemu możesz sprawdzić, czy działa ona niezawodnie w Twoim systemie. Jeśli nie, możesz ją ponownie ukryć tym samym poleceniem.

### Przełączanie hibernacji

Hibernację konfigurujesz, uruchamiając `omarchy hibernation setup` w terminalu (nie jest dostępna na komputerach Mac z Apple Silicon). Hibernacja tworzy podwolumin /swap na dysku rozruchowym o rozmiarze Twojej fizycznej pamięci RAM, więc upewnij się, że masz dużo wolnego miejsca. Na maszynie z 32GB zawsze będziesz potrzebować ponad 32GB wolnego miejsca na ten wolumin. Hibernacja działa zarówno z systemd-boot, jak i Limine, ale nie przy włączonym [Secure Boot](48-security.md#secure-boot).

Po skonfigurowaniu zobaczysz opcję hibernacji w menu _System_ (lub `Super + Esc`) i będziesz mógł sprawdzić, czy działa ona niezawodnie w Twoim systemie. Jeśli nie, możesz ją ponownie usunąć, uruchamiając `omarchy hibernation remove`.
