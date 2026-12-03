# Instalacja Dual Boot

Możesz zainstalować Omarchy na jednej partycji obok systemu Windows lub innych instalacji.

Ta metoda instalacji domyślnie nadal obejmuje szyfrowanie LUKS dla partycji, więc w praktyce nie różni się od instalacji na całym dysku i po prostu wymaga dostępnego wolnego miejsca na dysku.

## Zwolnienie miejsca w systemie Windows

Aby zainstalować system obok systemu Windows, wpisz `disk management` w menu Start i wybierz opcję **Utwórz i sformatuj partycje dysku twardego**.

 ![dual-boot-1](images/dual-boot-1.webp)

Znajdź odpowiednią partycję, kliknij ją prawym przyciskiem myszy i wybierz **Zmniejsz wolumin**.

![dual-boot-2](images/dual-boot-2.webp)

 Wprowadź wartość, o jaką chcesz zmniejszyć wolumin. Pamiętaj, że będzie to rozmiar Twojej przyszłej instalacji Omarchy łącznie z partycją rozruchową.

 ![dual-boot-3](images/dual-boot-3.webp)

Po zakończeniu powinieneś zobaczyć coś takiego, gdzie sekcja o rozmiarze 50GB to miejsce, w którym w tym przykładzie zainstalujemy Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalacja Omarchy

Proces instalacji Omarchy jest w praktyce taki sam jak zwykle. Po wybraniu dysku otrzymasz opcję **Instalacja w wolnym miejscu**. Wybierz tę opcję, aby zapobiec wyczyszczeniu całego dysku.

 ![dual-boot-5](images/dual-boot-5.webp)

Potwierdź, że wszystko wygląda dobrze, i poczekaj na zakończenie instalacji jak zwykle.
 ![dual-boot-6](images/dual-boot-6.webp)

## Dodawanie innych instalacji do bootloadera

Po zakończeniu instalacji Omarchy zauważysz, że domyślnym bootloaderem jest teraz Limine. Dzięki temu możesz też dodać do Limine opcje dla innych instalacji, takich jak Windows.

Aby dodać inne systemy operacyjne, uruchom `limine-scan` i postępuj zgodnie z monitami, aby dodać żądane wpisy do konfiguracji Limine. Menu rozruchowe domyślnie pozostaje ukryte i uruchamia Omarchy po jednej sekundzie. Aby wybrać Windows lub inny wpis, naciśnij dowolny klawisz, gdy tylko uruchomi się Limine; gdy pojawi się menu, użyj klawiszy strzałek, aby wybrać wpis, i naciśnij Enter. Jeśli Omarchy uruchomi się, zanim naciśniesz klawisz, uruchom komputer ponownie i spróbuj jeszcze raz.

## Bitlocker

Należy pamiętać, że ta metoda instalacji nie jest zgodna z funkcją Bitlocker, ponieważ szyfruje ona cały dysk, a nie tylko partycję. Jeśli napotkasz błąd informujący, że funkcja Bitlocker jest włączona, uruchom system Windows, przejdź do **Ustawienia -> Prywatność i bezpieczeństwo -> Szyfrowanie urządzenia** i wyłącz funkcję Bitlocker. Odszyfrowanie dysku może potrwać pewien czas.

 ![dual-boot-7](images/dual-boot-7.webp)

## Ponowna instalacja systemu Windows

Jeśli ten komputer był dostarczony z systemem Windows, jego klucz produktu jest zapisany w oprogramowaniu układowym. Uruchom `omarchy windows key`, aby go wyświetlić, dzięki czemu będziesz mógł ponownie aktywować system Windows, jeśli kiedykolwiek zainstalujesz go ponownie na tym komputerze.
