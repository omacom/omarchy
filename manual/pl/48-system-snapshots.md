# Migawki systemu

Migawka to zapisana kopia systemu, do której możesz wrócić przy uruchamianiu, gdy coś się zepsuje. Omarchy tworzy ją automatycznie przed każdą aktualizacją, więc zła aktualizacja nigdy nie jest dalej niż jeden restart od cofnięcia. Własną migawkę możesz utworzyć w dowolnym momencie poleceniem `omarchy snapshot create`.

Migawka obejmuje system, a nie Twoje własne pliki. Przywraca główny system plików, w którym znajduje się system operacyjny wraz z pakietami, ale nie `/home`. Jest więc sposobem na naprawę zepsutej aktualizacji systemu, a nie na odzyskanie utraconych plików osobistych. Do tego potrzebujesz własnej kopii zapasowej: zobacz [migawki to nie kopie zapasowe](#snapshots-are-not-backups).

## Który bootloader masz?

Bootloader to mały program, który uruchamia Omarchy po włączeniu komputera, i to właśnie w nim migawki są wymienione podczas rozruchu. Omarchy używa jednego z dwóch, a kroki się różnią. Uruchom `omarchy boot backend`, aby sprawdzić, który masz:

| Zwraca | Masz | Występuje w |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nowe instalacje UEFI |
| `limine` | Limine | Starsze instalacje, komputery z BIOS i komputery Mac z procesorem Intel |

## Z systemd-boot

1. **Uruchom migawkę.** Wybierz _System > Migawki_ w menu Omarchy (`Super + Space`) i wskaż migawkę, do której chcesz się uruchomić. Komputer jeden raz uruchomi się ponownie do tej migawki. Jeśli system nie uruchamia się na tyle, aby to zrobić, przytrzymaj `Space` podczas startu komputera, aby zobaczyć menu rozruchowe, w którym każda migawka jest wymieniona od najnowszej, wraz z wersją Omarchy i datą.
2. **Wypróbuj ją.** Migawka uruchamia się z tymczasową warstwą na wierzchu, więc możesz używać jej normalnie, ale wszystko, co zmienisz, zniknie przy następnym restarcie.
3. **Uczyń ją swoim systemem.** Kliknij powiadomienie, które pojawia się po zalogowaniu, wybierz _System > Migawki > Przywróć tę migawkę_ albo uruchom `omarchy snapshot restore`. Przywracanie odbywa się podczas restartu komputera.

System w stanie sprzed przywrócenia pozostaje w menu rozruchowym jako _Przed przywróceniem_, a `omarchy snapshot restore backup` przywraca go z powrotem.

Z terminala:

| Polecenie | Co robi |
| --- | --- |
| `omarchy snapshot list` | Wyświetla migawki, do których możesz się uruchomić |
| `omarchy snapshot boot 12` | Jeden raz uruchamia ponownie do migawki 12 |
| `omarchy snapshot restore 12` | Czyni migawkę 12 systemem przy następnym restarcie |
| `omarchy snapshot restore --cancel` | Pozwala zmienić zdanie przed tym restartem |

## Z Limine

1. **Otwórz menu rozruchowe.** Domyślnie pozostaje ukryte, więc naciśnij dowolny klawisz, gdy tylko Limine się uruchomi, aby je wyświetlić.
2. **Uruchom migawkę.** Wybierz migawkę, do której chcesz się uruchomić, na podstawie daty i wersji. Wersja Omarchy z czasu utworzenia migawki jest pokazana w lewym dolnym rogu.

   ![Menu rozruchowe Limine z listą migawki z datami pod Omarchy](images/snapshots-bootloader.webp)

3. **Uczyń ją swoim systemem.** Po zalogowaniu wyskakuje powiadomienie informujące, że jesteś w migawce rozruchowej. Kliknij je, aby rozpocząć przywracanie, albo uruchom `omarchy snapshot restore`.

   ![Powiadomienie mówiące, że jesteś w migawce i powinieneś ją przywrócić przed ponownym uruchomieniem](images/snapshots-restore.webp)

Instalacja Limine przechodzi na systemd-boot, gdy uruchomisz _Konfiguracja > Bezpieczeństwo > Secure Boot_ (zobacz [Secure Boot](49-security.md#secure-boot)). Tego przejścia nie da się cofnąć i usuwa ono migawki utworzone przed nim, więc najpierw upewnij się, że żadnej z nich nie potrzebujesz.

## Czego przywracanie nie dotyka

Ponieważ `/home` nie jest cofane, po przywróceniu dwie rzeczy mogą Cię zaskoczyć:

- **Twój katalog `~/.config` zostaje bez zmian.** Jeśli wracasz do wcześniejszej wersji biblioteki lub aplikacji, która przechowuje swoje pliki konfiguracyjne w nowszym formacie, będziesz musiał zająć się tym ręcznie.
- **Rejestr Omarchy dotyczący tego, które migracje zostały uruchomione, też zostaje.** Znajduje się w Twoim katalogu domowym, więc migracje, które zostały uruchomione po utworzeniu migawki, pozostają oznaczone jako wykonane, mimo że zmiany, które wprowadziły w głównym systemie plików, zostały wycofane, a następne `omarchy update` nie uruchomi ich ponownie. Więc jeśli po przywróceniu zaktualizujesz ponownie i nadal brakuje czegoś, co skonfigurowała wcześniejsza aktualizacja, to jest prawdopodobna przyczyna.

## Migawki to nie kopie zapasowe

Migawki chronią system, nie Twoją pracę. Nie obejmują Twojego katalogu domowego i znajdują się na tym samym dysku co wszystko inne, więc nie przywrócą pliku, który usunąłeś, i znikną, jeśli dysk padnie albo laptop zostanie skradziony. Omarchy nie tworzy kopii zapasowych Twoich plików za Ciebie. Musisz wybrać sposób i go skonfigurować.

Rzeczy warte zachowania znajdują się wszystkie w Twoim katalogu domowym: Twoje dokumenty, zdjęcia i projekty, Twoje ustawienia w `~/.config` oraz Twoje klucze w `~/.ssh`. Trzy łatwe sposoby na trzymanie drugiej kopii:

- **Synchronizacja z chmurą.** Zainstaluj Dropbox przez _Instaluj > Usługa > Dropbox_ i trzymaj swoje dokumenty w jego folderze. Zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md).
- **Kopiowanie na dysk zewnętrzny.** Podłącz go i sprawdź, gdzie pojawia się w Files. Jeśli montuje się w `/run/media/$USER/Backup`, uruchom `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Późniejsze uruchomienia kopiują zmienione pliki i zachowują pliki, które usunąłeś z laptopa. Używaj zaszyfrowanego dysku, jeśli kopiujesz wrażliwe pliki, takie jak klucze SSH.
- **Kopiowanie na inny komputer.** Ten sam `rsync` działa po SSH: `rsync -a ~/Work/ nas:Work/`. Jeśli chcesz, aby folder był ciągle odzwierciedlany podczas pracy, zobacz `rsw` w [funkcjach powłoki](28-shell-functions.md).

Kod jest najbezpieczniejszy, gdy wypchniesz go do zdalnego repozytorium git. Aby dowiedzieć się, które pliki ustawień warto zachować jako własne, zobacz [dotfiles](44-dotfiles.md).

Niezależnie od tego, który sposób wybierzesz, kopia zapasowa, która leży w tej samej torbie co laptop, pokrywa tylko połowę tego, co może pójść źle.
