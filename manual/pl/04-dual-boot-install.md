# Dual boot z Windows

Możesz zainstalować Omarchy obok Windows (lub innego systemu operacyjnego) na tym samym dysku i wybierać między nimi przy uruchamianiu komputera. Omarchy potrzebuje tylko nieprzydzielonego miejsca, które utworzysz, zmniejszając partycję Windows. Strona Omarchy jest zaszyfrowana dokładnie tak jak przy instalacji na całym dysku, za pomocą LUKS, standardowego szyfrowania dysków w Linuksie.

Całość to cztery kroki:

1. Wyłącz [BitLocker](#bitlocker) w Windows, jeśli jest włączony.
2. [Zrób miejsce](#making-space-on-windows), zmniejszając partycję Windows.
3. [Zainstaluj Omarchy](#installing-omarchy) w wolnym miejscu.
4. [Wybieraj system operacyjny](#choosing-your-os-at-boot) przy rozruchu.

Zrób kopię zapasową wszystkiego, czego nie możesz sobie pozwolić stracić, zanim zaczniesz. Zmiana rozmiaru partycji to rutyna, ale to wciąż operacja chirurgiczna na twoim dysku.

## BitLocker

BitLocker to szyfrowanie dysku w Windows, a instalator Omarchy zatrzyma się, jeśli dysk nadal go używa. Więc najpierw go wyłącz:

1. W Windows wyłącz BitLocker dla każdego dysku na tym dysku w **Control Panel > BitLocker Drive Encryption** albo wyłącz **Settings > Privacy & security > Device encryption**.
2. Poczekaj, aż odszyfrowywanie się zakończy, zanim zmniejszysz wolumin.

Zawieszenie BitLockera tutaj nie wystarczy. (Zawieszenie robisz przed [konfigurowaniem Secure Boot](49-security.md#windows-and-bitlocker), a to inna robota.)

![Ustawienia Windows z wyłączonym szyfrowaniem urządzenia](images/dual-boot-7.webp)

## Tworzenie miejsca w Windows

1. Wpisz `disk management` w menu Start i wybierz opcję **Create and format hard disk partitions**.

![Wyszukiwanie „disk management” w menu Start Windows](images/dual-boot-1.webp)

2. Kliknij prawym przyciskiem myszy partycję Windows i wybierz **Shrink Volume**.

![Kliknięcie prawym przyciskiem myszy partycji C: w Disk Management i wybranie Shrink Volume](images/dual-boot-2.webp)

3. Wpisz wartość, o jaką chcesz zmniejszyć wolumin. Będzie to rozmiar twojej przyszłej instalacji Omarchy, łącznie z jej partycją rozruchową.

![Okno dialogowe zmniejszania z wpisaną wartością 51200 MB jako ilością do zmniejszenia](images/dual-boot-3.webp)

Po zakończeniu powinieneś zobaczyć coś takiego, gdzie sekcja 50 GB to w tym przykładzie miejsce, w którym zostanie zainstalowane Omarchy.

![Disk Management pokazujący 50 GB nieprzydzielonego miejsca za partycją C:](images/dual-boot-4.webp)

## Instalowanie Omarchy

Uruchom komputer z pendrive'a USB Omarchy i przejdź przez instalator tak jak w [Instalowanie Omarchy](02-getting-started.md). Jedyna różnica pojawia się po wybraniu dysku: dostaniesz opcję **Free space install**. Wybierz ją, aby instalator nie wyczyścił całego dysku.

![Instalator z wybraną opcją "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Potwierdź, że wszystko wygląda dobrze, i poczekaj, aż instalacja zakończy się jak zwykle.

![Instalator proszący o potwierdzenie instalacji Omarchy w 50 GB wolnego miejsca](images/dual-boot-6.webp)

## Wybieranie systemu operacyjnego przy rozruchu

To, jak wybierasz między Omarchy a Windows, zależy od twojego bootloadera, małego programu, który uruchamia system operacyjny. Uruchom `omarchy boot backend`, aby zobaczyć, który masz:

| Wypisuje | Jak dostać się do Windows |
| --- | --- |
| `systemd-boot` | Windows sam pojawia się w menu rozruchowym. Jeśli menu się nie pojawi, przytrzymaj `Space` podczas uruchamiania komputera. Jeśli Windows nie ma na liście, wybierz zamiast tego Windows Boot Manager z własnego menu rozruchowego komputera. |
| `limine` | Uruchom `limine-scan`, aby dodać Windows do menu. Naciśnij dowolny klawisz, gdy tylko uruchomi się Limine, aby otworzyć menu. |

## Ponowne włączanie BitLockera

Jeśli później ponownie włączysz BitLockera, uruchamiaj Windows z własnego menu rozruchowego komputera, a nie z menu Omarchy. Po uruchomieniu z menu Omarchy Windows poprosi o swój klucz odzyskiwania BitLockera.

A jeśli potem skonfigurujesz Secure Boot, najpierw [zawieś BitLockera](49-security.md#windows-and-bitlocker).

## Ponowna instalacja Windows

Jeśli ten komputer był dostarczony z Windows, jego klucz produktu jest zapisany w firmware. Uruchom `omarchy windows key`, aby go wypisać, żeby móc ponownie aktywować Windows, jeśli kiedykolwiek zainstalujesz go ponownie na tej maszynie.
