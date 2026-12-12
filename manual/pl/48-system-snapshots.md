# Migawki systemu

Migawka to zapisana kopia systemu, do której możesz wrócić przy starcie, gdy coś się zepsuje. Omarchy tworzy jedną automatycznie przed każdą aktualizacją, więc zła aktualizacja nigdy nie jest dalej niż jeden restart od cofnięcia. Własną możesz utworzyć w dowolnym momencie poleceniem `omarchy snapshot create`.

Migawka obejmuje system, a nie Twoje własne pliki. Przywraca główny system plików, w którym mieszka system operacyjny i jego pakiety, ale nie `/home`. Jest więc lekarstwem na zepsutą aktualizację systemu, a nie sposobem na odzyskanie utraconych plików osobistych. Do tych potrzebujesz własnej kopii zapasowej: zobacz [migawki to nie kopie zapasowe](#snapshots-are-not-backups).

## Który masz bootloader?

Bootloader to mały program, który uruchamia Omarchy po włączeniu maszyny, i to w nim przy starcie są wymienione migawki. Omarchy używa jednego z dwóch, a kroki się różnią. Uruchom `omarchy boot backend`, aby zobaczyć, który masz:

| Co wypisuje | Co masz | Gdzie występuje |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nowe instalacje UEFI |
| `limine` | Limine | Starsze instalacje, maszyny z BIOS i Maki z Intelem |

## Z systemd-boot

1. **Uruchom migawkę.** Wybierz _System > Migawki_ w menu Omarchy (`Super + Space`) i wybierz migawkę, do której chcesz się uruchomić. Maszyna uruchomi się w niej ponownie jeden raz. Jeśli system nie uruchamia się na tyle, aby to zrobić, przytrzymaj `Space` podczas startu maszyny, aby zobaczyć menu rozruchowe, w którym każda migawka jest wymieniona od najnowszej, wraz z jej wersją Omarchy i datą.
2. **Wypróbuj ją.** Migawka uruchamia się z tymczasową warstwą na wierzchu, więc możesz używać jej normalnie, ale wszystko, co zmienisz, zniknie przy następnym restarcie.
3. **Uczyń ją swoim systemem.** Kliknij powiadomienie, które pojawi się po zalogowaniu, wybierz _System > Migawki > Przywróć tę migawkę_ albo uruchom `omarchy snapshot restore`. Przywracanie następuje podczas restartu maszyny.

System w stanie sprzed przywracania zostaje w menu rozruchowym jako _Before restore_, a `omarchy snapshot restore backup` go przywraca.

Z terminala:

| Polecenie | Co robi |
| --- | --- |
| `omarchy snapshot list` | Wyświetla migawki, do których możesz się uruchomić |
| `omarchy snapshot boot 12` | Restartuje jeden raz do migawki 12 |
| `omarchy snapshot restore 12` | Czyni migawkę 12 systemem przy następnym restarcie |
| `omarchy snapshot restore --cancel` | Zmienia zdanie przed tym restartem |

## Z Limine

1. **Otwórz menu rozruchowe.** Domyślnie pozostaje ukryte, więc naciśnij dowolny klawisz, gdy tylko Limine się uruchomi, aby je wyświetlić.
2. **Uruchom migawkę.** Wybierz migawkę, do której chcesz się uruchomić, na podstawie daty i wersji. Wersja Omarchy z czasu migawki jest pokazana w lewym dolnym rogu.

![Menu rozruchowe Limine z listą datowanych migawek pod Omarchy](images/snapshots-bootloader.webp)

3. **Uczyń ją swoim systemem.** Gdy się zalogujesz, wyskakuje powiadomienie informujące, że jesteś w migawce możliwej do uruchomienia. Kliknij je, aby rozpocząć przywracanie, albo uruchom `omarchy snapshot restore`.

![Powiadomienie mówiące, że jesteś w migawce i powinieneś ją przywrócić przed restartem](images/snapshots-restore.webp)

Instalacja Limine przechodzi na systemd-boot, gdy uruchomisz _Konfiguracja > Bezpieczeństwo > Secure Boot_ (zobacz [Secure Boot](49-security.md#secure-boot)). Tego przejścia nie da się cofnąć i usuwa ono migawki utworzone przed nim, więc najpierw upewnij się, że żadnej z nich nie potrzebujesz.

## Czego przywracanie nie rusza

Ponieważ `/home` nie jest cofane, dwie rzeczy mogą Cię po przywróceniu zaskoczyć:

- **Twój katalog `~/.config` jest zachowywany bez zmian.** Jeśli cofasz się do wcześniejszej wersji biblioteki lub aplikacji, która przechowuje swoje pliki konfiguracyjne w nowszym formacie, będziesz musiał poradzić sobie z tym ręcznie.
- **Zapis Omarchy o tym, które migracje zostały uruchomione, też jest zachowywany.** Mieszka w Twoim katalogu domowym, więc migracje, które uruchomiono po utworzeniu migawki, pozostają oznaczone jako wykonane, mimo że zmiany, które wprowadziły w głównym systemie plików, zostały cofnięte, a następne `omarchy update` nie uruchomi ich ponownie. Jeśli więc po przywróceniu znów zaktualizujesz system i nadal będzie brakować czegoś, co wcześniejsza aktualizacja skonfigurowała, to jest prawdopodobny powód.

## Migawki to nie kopie zapasowe

Migawki chronią system, a nie Twoją pracę. Nie obejmują Twojego katalogu domowego i mieszkają na tym samym dysku co wszystko inne, więc nie przywrócą pliku, który usunąłeś, i znikną, jeśli dysk padnie albo laptop zostanie ukradziony. Omarchy nie robi kopii zapasowych Twoich plików za Ciebie. Musisz wybrać sposób i go skonfigurować.

Rzeczy warte zachowania są wszystkie w Twoim katalogu domowym: Twoje dokumenty, zdjęcia i projekty, Twoje ustawienia w `~/.config` oraz Twoje klucze w `~/.ssh`. Trzy łatwe sposoby na trzymanie drugiej kopii:

- **Synchronizacja z chmurą.** Zainstaluj Dropbox przez _Instalacja > Usługa > Dropbox_ i trzymaj swoje dokumenty w jego katalogu. Zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md).
- **Kopiowanie na dysk zewnętrzny.** Podłącz go i sprawdź, gdzie pojawia się w Files. Jeśli montuje się w `/run/media/$USER/Backup`, uruchom `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Późniejsze uruchomienia kopiują zmienione pliki i zachowują pliki, które usunąłeś z laptopa. Używaj zaszyfrowanego dysku, jeśli kopiujesz wrażliwe pliki, takie jak klucze SSH.
- **Kopiowanie na inną maszynę.** Ten sam `rsync` działa przez SSH: `rsync -a ~/Work/ nas:Work/`. W przypadku katalogu, który chcesz mieć ciągle odzwierciedlany podczas pracy, zobacz `rsw` w [funkcjach powłoki](28-shell-functions.md).

Kod jest najbezpieczniejszy, gdy wypchniesz go do zdalnego repozytorium git. O tym, które pliki ustawień są Twoje i warto je zachować, zobacz [dotfiles](44-dotfiles.md).

Niezależnie od tego, co wybierzesz, kopia zapasowa, która leży w tej samej torbie co laptop, pokrywa tylko połowę tego, co może pójść źle.
