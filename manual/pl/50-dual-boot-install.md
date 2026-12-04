# Instalacja dual boot

Możesz zainstalować Omarchy na jednej partycji obok Windows lub innych instalacji.

Ta metoda instalacji nadal domyślnie obejmuje szyfrowanie LUKS dla tej partycji, więc w praktyce nie różni się od instalacji na całym dysku i po prostu wymaga dostępnego wolnego miejsca na dysku.

## Zwolnienie miejsca w Windows

Aby zainstalować obok Windows, wpisz `disk management` w menu Start i wybierz opcję **Utwórz i sformatuj partycje dysku twardego**.

 ![dual-boot-1](images/dual-boot-1.webp)

Jeśli Windows używa funkcji BitLocker, najpierw [ją wyłącz](#bitlocker). Następnie kliknij partycję prawym przyciskiem myszy i wybierz **Zmniejsz wolumin**.

![dual-boot-2](images/dual-boot-2.webp)

 Wprowadź wartość, o jaką chcesz zmniejszyć wolumin. Pamiętaj, że będzie to rozmiar Twojej przyszłej instalacji Omarchy wraz z partycją rozruchową.

 ![dual-boot-3](images/dual-boot-3.webp)

Po zakończeniu powinieneś zobaczyć coś takiego, gdzie sekcja 50GB to w tym przykładzie miejsce, w którym zainstalujemy Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalowanie Omarchy

Proces instalacji Omarchy jest w praktyce taki sam jak zwykle. Po wybraniu dysku otrzymasz opcję **Instalacja w wolnym miejscu**. Wybierz tę opcję, aby zapobiec wyczyszczeniu całego dysku.

 ![dual-boot-5](images/dual-boot-5.webp)

Potwierdź, że wszystko wygląda dobrze, i poczekaj na zakończenie instalacji jak zwykle.
 ![dual-boot-6](images/dual-boot-6.webp)

## Wybór systemu operacyjnego przy rozruchu

Uruchom `omarchy-boot-backend`, aby sprawdzić, które menu rozruchowe masz:

- **`systemd-boot`:** Windows pojawia się w menu sam. Jeśli menu się nie pojawia, przytrzymaj `Space` podczas uruchamiania komputera. Jeśli Windows nie ma na liście, wybierz zamiast tego Windows Boot Manager z własnego menu rozruchowego komputera.
- **`limine`:** Uruchom `limine-scan`, aby dodać Windows do menu. Naciśnij dowolny klawisz, gdy tylko uruchomi się Limine, aby otworzyć menu.

## BitLocker

Instalator zatrzyma się, jeśli dysk nadal używa funkcji BitLocker. W Windows wyłącz BitLocker dla każdego dysku na tym dysku w **Panel sterowania > BitLocker Drive Encryption** lub wyłącz **Ustawienia > Prywatność i zabezpieczenia > Szyfrowanie urządzenia**. Poczekaj, aż zakończy odszyfrowywanie, zanim zmniejszysz wolumin. Zawieszenie funkcji BitLocker nie wystarczy.

 ![dual-boot-7](images/dual-boot-7.webp)

Jeśli później ponownie włączysz BitLocker, [zawies go](48-security.md#windows-and-bitlocker) przed skonfigurowaniem Secure Boot.

## Ponowna instalacja Windows

Jeśli ten komputer był dostarczony z Windows, jego klucz produktu jest przechowywany w oprogramowaniu układowym. Uruchom `omarchy windows key`, aby go wyświetlić, dzięki czemu będziesz mógł ponownie aktywować Windows, jeśli kiedykolwiek zainstalujesz go ponownie na tym komputerze.
