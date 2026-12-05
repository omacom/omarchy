# Czcionki

Omarchy używa JetBrainsMono Nerd Font jako czcionki terminala i systemu domyślnie, z wyjątkiem instalacji w języku chińskim uproszczonym, która zaczyna się od Maple Mono CN (zobacz poniżej).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Możesz to zmienić w menu _Wygląd > Czcionka_ w menu Omarchy (`Super + Space`). Ustawia to czcionkę o stałej szerokości wszędzie: w terminalu, na pasku i we wszystkim innym, co jej wymaga.

Inne popularne czcionki programistyczne możesz zainstalować przez _Instaluj > Styl > Czcionka_ w menu Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN są dostępne za jednym kliknięciem, w wersjach Nerd Font, więc glify na pasku i w terminalu nadal działają. Zainstalowanie jednej z nich przełącza na nią również cały system, a w każdej chwili możesz przełączyć z powrotem w _Wygląd > Czcionka_.

## Chiński, japoński i koreański

Chiński, japoński i koreański mają wiele wspólnych znaków, ale niektóre z nich rysują inaczej, więc ten sam znak wygląda dobrze dla jednego czytelnika, a obco dla innego. Wybranie jednego z tych języków w _Konfiguracja > Region > Język_ lub jego metody wprowadzania ustawia pasujące formy. Aby wybrać je samodzielnie, uruchom w terminalu `omarchy font cjk jp`, `kr`, `sc`, `tc` (Tajwan) lub `hk` (Hongkong); `omarchy font cjk default` wraca do wyboru systemu, czyli form japońskich. Tekst, który strona internetowa lub dokument oznacza własnym językiem, oraz cały pulpit, gdy jest ustawiony na jeden z tych języków, zachowuje formy tego języka.

W terminalu wyświetlającym chiński Maple Mono CN sama rysuje znaki Han, każdy o szerokości dokładnie dwóch komórek, w tym samym stylu co jej litery łacińskie i ikony. Omarchy zainstalowana w języku chińskim uproszczonym zaczyna z nią; późniejsza zmiana języka nie zmienia czcionki. Ponieważ sama rysuje znaki Han, w formach z Chin kontynentalnych, powyższe ustawienie form oraz język, którym strona lub dokument oznacza swój tekst, sięgają tylko czcionek zapasowych: wszędzie tam, gdzie Maple Mono jest czcionką o stałej szerokości, znaki Han w tekście o stałej szerokości są rysowane na jej sposób.
