# Migawki systemu

Tworzymy migawki automatycznie przy każdej aktualizacji Omarchy, ale jeśli chcesz utworzyć własną, możesz użyć `omarchy-snapshot create`.

To, jak uruchamiasz i przywracasz migawkę, zależy od programu rozruchowego, z którego startuje Twoja maszyna. Nowe instalacje UEFI używają systemd-boot; starsze instalacje, maszyny z BIOS i komputery Mac z procesorem Intel używają Limine. `omarchy-boot-backend` powie Ci, który masz. Starsza instalacja przechodzi na systemd-boot, gdy uruchomisz _Setup > Security > Secure Boot_ (zobacz [Secure Boot](48-security.md#secure-boot)). Tego przejścia nie da się cofnąć i usuwa ono migawki wykonane przed nim, więc najpierw upewnij się, że żadna z nich nie jest Ci potrzebna.

## Z systemd-boot

Wybierz _System > Snapshots_ w menu Omarchy i wybierz migawkę, do której chcesz się uruchomić. Maszyna uruchomi się do niej jednorazowo. Albo przytrzymaj Space podczas startu maszyny, aby zobaczyć menu rozruchowe, w którym każda migawka jest wymieniona od najnowszej, wraz z wersją Omarchy i datą.

Migawka uruchamia się z tymczasową warstwą na wierzchu, więc możesz używać jej normalnie, ale wszystko, co zmienisz, zniknie przy następnym ponownym uruchomieniu. Aby ją zachować, uczyń ją swoim systemem: kliknij powiadomienie, które pojawia się po zalogowaniu, wybierz _System > Snapshots > Restore This Snapshot_ albo uruchom `omarchy-snapshot restore`. Przywracanie odbywa się podczas ponownego uruchamiania maszyny. System w stanie sprzed tego momentu pozostaje w menu rozruchowym jako _Before restore_, a `omarchy-snapshot restore backup` przywraca go z powrotem.

Z terminala:

- `omarchy-snapshot list` wyświetla migawki, które możesz uruchomić;
- `omarchy-snapshot boot 12` uruchamia ponownie do migawki 12 jednorazowo;
- `omarchy-snapshot restore 12` sprawia, że migawka 12 staje się systemem przy następnym ponownym uruchomieniu, a `omarchy-snapshot restore --cancel` pozwala Ci zmienić zdanie przed tym ponownym uruchomieniem.

## Z Limine

Aby uruchomić i przywrócić migawkę, wybierasz ją z programu rozruchowego Limine. Menu rozruchowe pozostaje domyślnie ukryte, więc naciśnij dowolny klawisz, gdy tylko Limine się uruchomi, aby je wyświetlić.

Na tym ekranie wybierz migawkę, do której chcesz się uruchomić, na podstawie daty i wersji. Wersję Omarchy z czasu wykonania migawki widać w lewym dolnym rogu.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Po wejściu do środka pojawi się powiadomienie informujące Cię, że jesteś w uruchamialnej migawce, a jeśli je klikniesz, rozpocznie się proces przywracania. Alternatywnie możesz skorzystać z `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Co obejmuje przywracanie

Przywracanie przywraca główny system plików, ale nie Twój `/home`. Działa więc przy cofaniu zepsutej aktualizacji systemu, ale nie przy odzyskiwaniu utraconych plików osobistych.

Oznacza to również, że Twój katalog `~/.config` pozostaje bez zmian. Więc jeśli cofasz się do wcześniejszej wersji biblioteki lub aplikacji, która przechowuje pliki konfiguracyjne w nowym formacie, będziesz musiał zająć się tym ręcznie.

To samo dotyczy własnego zapisu Omarchy o tym, które migracje już zostały uruchomione: znajduje się on w Twoim katalogu domowym, więc przetrwa przywracanie. Migracje, które zostały uruchomione po wykonaniu migawki, pozostają oznaczone jako wykonane, nawet jeśli zmiany, które wprowadziły w głównym systemie plików, zostały wycofane, a następna `omarchy update` nie uruchomi ich ponownie. Więc jeśli po przywróceniu zaktualizujesz ponownie i czegoś, co skonfigurowała wcześniejsza aktualizacja, nadal brakuje, to jest prawdopodobny powód.
