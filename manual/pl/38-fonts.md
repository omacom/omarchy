# Czcionki

Omarchy domyślnie używa JetBrainsMono Nerd Font jako czcionki terminala i systemu, z wyjątkiem instalacji dla Chin kontynentalnych (region `cn`), która zaczyna się od Maple Mono CN (patrz poniżej).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Możesz to zmienić w menu _Wygląd > Czcionka_ w menu Omarchy (`Super + Space`). Ustawia to czcionkę monospace wszędzie: w terminalu, na pasku i we wszystkim innym, co o nią prosi.

Inne popularne czcionki programistyczne możesz zainstalować w menu _Instaluj > Styl > Czcionka_ w menu Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN są o jedno kliknięcie stąd, w wersjach Nerd Font, dzięki czemu glify na pasku i w terminalu nadal działają. Zainstalowanie jednej z nich przełącza na nią cały system, a w każdej chwili możesz przełączyć z powrotem w menu _Wygląd > Czcionka_.

## Chiński, japoński i koreański

Chiński, japoński i koreański mają wiele wspólnych znaków, ale niektóre z nich rysują inaczej, więc ten sam znak wygląda dla jednego czytelnika dobrze, a dla innego obco. Wybranie jednego z tych języków w menu _Konfiguracja > Region > Język_ lub jego metody wprowadzania ustawia odpowiednie formy. Aby wybrać je samodzielnie, uruchom w terminalu `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) lub `hk` (Hong Kong); `omarchy font cjk default` wraca do wyboru systemu, czyli form japońskich. Tekst oznaczony przez stronę internetową lub dokument własnym językiem oraz cały pulpit, gdy jest w jednym z tych języków, zachowuje formy tego języka.

W terminalu pokazującym chiński Maple Mono CN sama rysuje znaki Han, każdy o szerokości dokładnie dwóch komórek, w tym samym stylu co jej litery łacińskie i ikony. Instalacja dla Chin kontynentalnych zaczyna się od niej. Ponieważ sama rysuje znaki Han, w formach Chin kontynentalnych, powyższe ustawienie form oraz język, którym strona lub dokument oznacza swój tekst, docierają tylko do czcionek zapasowych: wszędzie tam, gdzie Maple Mono jest czcionką monospace, znaki Han w tekście monospace są rysowane na jej sposób.
