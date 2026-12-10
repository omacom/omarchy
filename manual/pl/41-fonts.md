# Czcionki

Omarchy używa jednej czcionki o stałej szerokości do wszystkiego: terminala, górnego paska i wszystkiego innego, co takiej czcionki wymaga. Domyślnie jest to JetBrainsMono Nerd Font, z wyjątkiem instalacji w języku chińskim uproszczonym, która zaczyna od Maple Mono CN (zobacz poniżej).

![Neovim z kodem Ruby w JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Zmień ją w menu Omarchy (`Super + Space`) w sekcji _Wygląd > Czcionka_.

Zainstaluj inne popularne czcionki programistyczne w sekcji _Instalacja > Styl > Czcionka_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN są dostępne za jednym kliknięciem. Są dostarczane w wersjach Nerd Font, które dodają glify ikon, na których opierają się górny pasek i terminal. Zainstalowanie jednej z nich przełącza na nią także cały system, a w każdej chwili możesz przełączyć z powrotem w sekcji _Wygląd > Czcionka_.

## Chiński, japoński i koreański

Chiński, japoński i koreański mają wiele wspólnych znaków, ale niektóre z nich rysują inaczej, więc ten sam znak dla jednego czytelnika wygląda dobrze, a dla innego obco. Wybranie jednego z tych języków w sekcji _Konfiguracja > Region > Język_ albo jego metody wprowadzania ustawia za Ciebie pasujące formy.

Aby wybrać je samodzielnie, uruchom w terminalu `omarchy font cjk` z jednym z poniższych argumentów:

| Argument | Formy |
| --- | --- |
| `jp` | japońskie |
| `kr` | koreańskie |
| `sc` | chiński uproszczony |
| `tc` | chiński tradycyjny (Tajwan) |
| `hk` | chiński tradycyjny (Hongkong) |
| `default` | wybór systemu, czyli formy japońskie |

Dwie rzeczy zachowują własne formy, niezależnie od tego, co ustawisz: tekst, który strona internetowa lub dokument oznacza własnym językiem, oraz cały pulpit, gdy jego językiem jest jeden z tych trzech.

Do terminala, który wyświetla chiński, używaj Maple Mono CN. Sama rysuje znaki Han, każdy o szerokości dokładnie dwóch komórek, w tym samym stylu co jej litery łacińskie i ikony. Omarchy zainstalowane w języku chińskim uproszczonym zaczyna od niej, a późniejsza zmiana języka nie zmienia czcionki.

Maple Mono CN zawsze rysuje znaki Han w formach z Chin kontynentalnych. Więc wszędzie tam, gdzie jest Twoją czcionką o stałej szerokości, tekst Han o stałej szerokości wygląda tak, jak ona go rysuje, i nie zmienia tego ani powyższe ustawienie form, ani własny znacznik języka strony. Te działają tylko na pozostałe czcionki.
