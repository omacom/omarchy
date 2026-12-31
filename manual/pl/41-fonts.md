# Czcionki

Omarchy używa jednej czcionki o stałej szerokości do wszystkiego: terminala, górnego paska i czegokolwiek innego, co takiej czcionki wymaga. Domyślnie to JetBrainsMono Nerd Font, z wyjątkiem instalacji w języku chińskim uproszczonym, która zaczyna z Maple Mono CN (zobacz poniżej).

![Neovim pokazujący kod Ruby w JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Zmienisz ją w _Wygląd > Czcionka_ w menu Omarchy (`Super + Space`).

Lista zawiera też inne popularne czcionki programistyczne: Cascadia Mono (jako CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (jako BitstromWera), Iosevka i Maple Mono CN. Wybierz taką, której jeszcze nie masz, a Omarchy pobierze ją przed przełączeniem na nią. Występują w wersjach Nerd Font, które dodają glify ikon, na których polegają górny pasek i terminal.

## Chiński, japoński i koreański

Chiński, japoński i koreański mają wiele wspólnych znaków, ale niektóre z nich rysują inaczej, więc ten sam znak wygląda dobrze dla jednego czytelnika, a obco dla innego. Wybranie jednego z tych języków w _Konfiguracja > Region > Język_ albo jego metody wprowadzania ustawia za ciebie dopasowane formy.

Aby wybrać je samodzielnie, uruchom `omarchy font cjk` w terminalu z jednym z tych argumentów:

| Argument | Formy |
| --- | --- |
| `jp` | Japońskie |
| `kr` | Koreańskie |
| `sc` | Chiński uproszczony |
| `tc` | Chiński tradycyjny (Tajwan) |
| `hk` | Chiński tradycyjny (Hongkong) |
| `default` | Wybór systemu, czyli formy japońskie |

Dwie rzeczy zachowują własne formy niezależnie od tego, co ustawisz: tekst, który strona internetowa lub dokument oznacza własnym językiem, oraz cały pulpit, gdy jego językiem jest jeden z tych trzech.

Do terminala, który pokazuje język chiński, użyj Maple Mono CN. Sama rysuje znaki Han, każdy o szerokości dokładnie dwóch komórek, w tym samym stylu co jej litery łacińskie i ikony. Omarchy zainstalowane w języku chińskim uproszczonym zaczyna z nią, a późniejsza zmiana języka nie zmienia czcionki.

Maple Mono CN zawsze rysuje znaki Han w formach z Chin kontynentalnych. Więc wszędzie tam, gdzie jest twoją czcionką o stałej szerokości, tekst Han o stałej szerokości wygląda po jej myśli, a nie zmienia tego ani ustawienie form powyżej, ani własny znacznik języka strony. Te działają tylko na inne czcionki.
