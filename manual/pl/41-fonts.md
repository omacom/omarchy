# Czcionki

Omarchy używa jednej czcionki monospace do wszystkiego: terminala, górnego paska i wszystkiego innego, co takiej czcionki potrzebuje. Domyślnie jest to JetBrainsMono Nerd Font, z wyjątkiem instalacji w języku chińskim uproszczonym, która od początku używa Maple Mono CN (patrz niżej).

![Neovim showing Ruby code in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Zmień ją w sekcji _Wygląd > Czcionka_ w menu Omarchy (`Super + Space`).

Inne popularne czcionki programistyczne zainstalujesz przez _Wygląd > Czcionka > Instaluj_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN są dostępne za jednym kliknięciem. Są dostarczane w wersjach Nerd Font, które dodają glify ikon, na których opierają się górny pasek i terminal. Zainstalowanie jednej z nich przełącza na nią również cały system, a w dowolnym momencie możesz przełączyć się z powrotem w sekcji _Wygląd > Czcionka_.

## Chiński, japoński i koreański

Chiński, japoński i koreański mają wiele wspólnych znaków, ale niektóre z nich rysują odmiennie, więc ten sam znak wygląda dobrze dla jednego czytelnika, a obco dla innego. Wybranie jednego z tych języków w sekcji _Konfiguracja > Region > Język_ albo jego metody wprowadzania ustawi za Ciebie dopasowane formy.

Aby wybrać je samodzielnie, uruchom w terminalu `omarchy font cjk` z jednym z poniższych argumentów:

| Argument | Formy |
| --- | --- |
| `jp` | Japońskie |
| `kr` | Koreańskie |
| `sc` | Chiński uproszczony |
| `tc` | Chiński tradycyjny (Tajwan) |
| `hk` | Chiński tradycyjny (Hongkong) |
| `default` | Wybór systemu, czyli formy japońskie |

Dwie rzeczy zachowują własne formy niezależnie od tego, co ustawisz: tekst, który strona internetowa lub dokument oznacza własnym językiem, oraz cały pulpit, gdy jego językiem jest jeden z tych trzech.

W terminalu, który pokazuje chiński, używaj Maple Mono CN. Sama rysuje znaki Han, każdy o szerokości dokładnie dwóch komórek, w tym samym stylu co jej litery łacińskie i ikony. Omarchy zainstalowane w języku chińskim uproszczonym zaczyna właśnie od niej, a późniejsza zmiana języka nie zmienia czcionki.

Maple Mono CN zawsze rysuje znaki Han w formach z Chin kontynentalnych. Dlatego wszędzie tam, gdzie jest Twoją czcionką monospace, tekst Han w czcionce monospace wygląda tak, jak rysuje go ona, i nie zmienia tego ani ustawienie form opisane powyżej, ani znacznik języka samej strony. Te działają tylko na pozostałe czcionki.
