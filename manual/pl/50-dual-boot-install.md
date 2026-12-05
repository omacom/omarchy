# Instalacja Dual Boot

Możesz zainstalować Omarchy na jednej partycji obok systemu Windows lub innych instalacji.

Ten sposób instalacji nadal szyfruje partycję przy użyciu LUKS, więc w praktyce nie różni się od instalacji na całym dysku i wymaga jedynie dostępnego wolnego miejsca na dysku.

## Tworzenie miejsca w systemie Windows

Aby zainstalować system obok systemu Windows, wpisz `disk management` w menu Start i wybierz opcję **Utwórz i sformatuj partycje dysku twardego**.

 ![dual-boot-1](images/dual-boot-1.webp)

Jeśli system Windows używa funkcji BitLocker, [najpierw ją wyłącz](#bitlocker). Następnie kliknij partycję prawym przyciskiem myszy i wybierz **Zmniejsz wolumin**.

![dual-boot-2](images/dual-boot-2.webp)

 Wprowadź wartość, o jaką chcesz zmniejszyć wolumin. Pamiętaj, że będzie to rozmiar Twojej przyszłej instalacji Omarchy łącznie z partycją rozruchową.

 ![dual-boot-3](images/dual-boot-3.webp)

Po zakończeniu powinieneś zobaczyć coś takiego, gdzie sekcja o rozmiarze 50GB to miejsce, w którym w tym przykładzie zainstalujemy Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalacja Omarchy

Proces instalacji Omarchy jest w praktyce taki sam jak zwykle. Po wybraniu dysku otrzymasz opcję **Instalacja na wolnym miejscu**. Wybierz tę opcję, aby zapobiec wyczyszczeniu całego dysku.

 ![dual-boot-5](images/dual-boot-5.webp)

Potwierdź, że wszystko wygląda dobrze, i poczekaj na zakończenie instalacji jak zwykle.
 ![dual-boot-6](images/dual-boot-6.webp)

## Wybór systemu operacyjnego przy uruchomieniu

Uruchom `omarchy-boot-backend`, aby sprawdzić, które menu rozruchowe masz:

- **`systemd-boot`:** System Windows sam pojawia się w menu. Jeśli menu się nie pojawi, przytrzymaj `Space` podczas uruchamiania komputera. Jeśli systemu Windows nie ma na liście, zamiast tego wybierz Windows Boot Manager z własnego menu rozruchowego komputera.
- **`limine`:** Uruchom `limine-scan`, aby dodać system Windows do menu. Naciśnij dowolny klawisz, gdy tylko Limine się uruchomi, aby otworzyć menu.

## BitLocker

Instalator zatrzyma się, jeśli dysk nadal używa funkcji BitLocker. W systemie Windows wyłącz funkcję BitLocker dla wszystkich napędów na tym dysku w **Panel sterowania > Szyfrowanie dysków funkcją BitLocker** lub wyłącz **Ustawienia > Prywatność i zabezpieczenia > Szyfrowanie urządzenia**. Poczekaj, aż odszyfrowywanie się zakończy, zanim zmniejszysz wolumin. Zawieszenie funkcji BitLocker nie wystarczy.

 ![dual-boot-7](images/dual-boot-7.webp)

Jeśli później ponownie włączysz funkcję BitLocker, uruchamiaj system Windows z własnego menu rozruchowego komputera, a nie z menu Omarchy. Po uruchomieniu z menu Omarchy system Windows poprosi o klucz odzyskiwania funkcji BitLocker. I [zawieś funkcję BitLocker](48-security.md#windows-and-bitlocker), zanim skonfigurujesz Secure Boot.

## Ponowna instalacja systemu Windows

Jeśli ten komputer był dostarczony z systemem Windows, jego klucz produktu jest przechowywany w oprogramowaniu układowym. Uruchom `omarchy windows key`, aby go wyświetlić, dzięki czemu będziesz mógł ponownie aktywować system Windows, jeśli kiedykolwiek zainstalujesz go ponownie na tym komputerze.
