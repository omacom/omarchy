# Dual boot z Windows

Możesz zainstalować Omarchy obok Windows (lub innego systemu operacyjnego) na tym samym dysku i wybierać między nimi przy uruchamianiu komputera. Omarchy potrzebuje tylko nieprzydzielonego miejsca, które uzyskasz, zmniejszając partycję Windows. Strona Omarchy jest szyfrowana dokładnie tak jak przy instalacji na całym dysku, za pomocą LUKS, standardowego linuksowego szyfrowania dysku.

Całość składa się z czterech kroków:

1. Wyłącz [BitLocker](#bitlocker) w Windows, jeśli jest włączony.
2. [Zwolnij miejsce](#making-space-on-windows), zmniejszając partycję Windows.
3. [Zainstaluj Omarchy](#installing-omarchy) w wolnym miejscu.
4. [Wybierz system operacyjny](#choosing-your-os-at-boot) przy uruchamianiu.

Zanim zaczniesz, zrób kopię zapasową wszystkiego, czego nie możesz sobie pozwolić stracić. Zmiana rozmiaru partycji to rutynowa operacja, ale nadal operacja na dysku.

## BitLocker

BitLocker to szyfrowanie dysku w Windows, a instalator Omarchy zatrzyma się, jeśli dysk nadal go używa. Dlatego najpierw je wyłącz:

1. W Windows wyłącz BitLocker dla każdego dysku na tym dysku w **Panel sterowania > BitLocker Drive Encryption** albo wyłącz **Ustawienia > Prywatność i bezpieczeństwo > Szyfrowanie urządzenia**.
2. Poczekaj, aż odszyfrowywanie się zakończy, zanim zmniejszysz wolumin.

Wstrzymanie BitLocker tu nie wystarczy. (Wstrzymanie robisz przed [konfiguracją Secure Boot](49-security.md#windows-and-bitlocker), a to inna robota.)

![Ustawienia Windows z wyłączonym szyfrowaniem urządzenia](images/dual-boot-7.webp)

## Zwalnianie miejsca w Windows

1. Wpisz `disk management` w menu Start i wybierz opcję **Utwórz i sformatuj partycje dysku twardego**.

   ![Wyszukiwanie w menu Start systemu Windows hasła "disk management"](images/dual-boot-1.webp)

2. Kliknij partycję Windows prawym przyciskiem myszy i wybierz **Zmniejsz wolumin**.

   ![Klikanie partycji C: prawym przyciskiem myszy w Zarządzaniu dyskami i wybieranie opcji Zmniejsz wolumin](images/dual-boot-2.webp)

3. Wprowadź wartość, o jaką chcesz zmniejszyć wolumin. Będzie to rozmiar Twojej przyszłej instalacji Omarchy, wraz z jej partycją rozruchową.

   ![Okno dialogowe zmniejszania z wartością 51200 MB wpisaną jako rozmiar do zmniejszenia](images/dual-boot-3.webp)

Po zakończeniu powinieneś zobaczyć coś podobnego, gdzie sekcja 50 GB to w tym przykładzie miejsce, w którym zostanie zainstalowany Omarchy.

![Zarządzanie dyskami pokazujące 50 GB nieprzydzielonego miejsca za partycją C:](images/dual-boot-4.webp)

## Instalacja Omarchy

Uruchom komputer z pamięci USB z Omarchy i przejdź przez instalator tak jak w [Instalacja Omarchy](02-getting-started.md). Jedyna różnica pojawia się po wybraniu dysku: otrzymasz opcję **Free space install**. Wybierz ją, aby instalator nie wyczyścił całego dysku.

![Instalator z wybraną opcją "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Potwierdź, że wszystko wygląda dobrze, i poczekaj, aż instalacja zakończy się normalnie.

![Instalator proszący o potwierdzenie instalacji Omarchy w 50 GB wolnego miejsca](images/dual-boot-6.webp)

## Wybór systemu operacyjnego przy uruchamianiu

To, jak wybierasz między Omarchy a Windows, zależy od bootloadera, małego programu, który uruchamia system operacyjny. Uruchom `omarchy boot backend`, aby zobaczyć, który masz:

| Wyświetla | Jak przejść do Windows |
| --- | --- |
| `systemd-boot` | Windows pokazuje się sam w menu rozruchowym. Jeśli menu się nie pojawi, przytrzymaj `Space` podczas uruchamiania komputera. Jeśli Windows nie ma na liście, wybierz zamiast tego Windows Boot Manager z własnego menu rozruchowego komputera. |
| `limine` | Uruchom `limine-scan`, aby dodać Windows do menu. Naciśnij dowolny klawisz, gdy tylko uruchomi się Limine, aby otworzyć menu. |

## Ponowne włączanie BitLocker

Jeśli później ponownie włączysz BitLocker, uruchamiaj Windows z własnego menu rozruchowego komputera, a nie z menu Omarchy. Po uruchomieniu z menu Omarchy Windows poprosi o swój klucz odzyskiwania BitLocker.

A jeśli później skonfigurujesz Secure Boot, przed zrobieniem tego [wstrzymaj BitLocker](49-security.md#windows-and-bitlocker).

## Ponowna instalacja Windows

Jeśli ten komputer był dostarczony z Windows, jego klucz produktu jest zapisany w oprogramowaniu układowym. Uruchom `omarchy windows key`, aby go wyświetlić, dzięki czemu będziesz mógł ponownie aktywować Windows, jeśli kiedykolwiek zainstalujesz go ponownie na tej maszynie.
