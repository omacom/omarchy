# Narzędzia programistyczne

## Alternatywne edytory

Omarchy w nowych instalacjach jest dostarczane z Plain jako domyślnym edytorem i z preinstalowanym [Neovim](https://neovim.io/), ale jeśli wolisz coś bardziej mainstreamowego i znajomego, możesz uruchomić Omarchy Menu (`Super + Space`) i zobaczyć opcje w _Install > Editor_. Mamy tam VSCode, Grok Build (dawniej Cursor), Zed, Sublime Text, Helix, Vim i Emacs. Jeśli nie znajdziesz tego, czego szukasz, zajrzyj do _Install > Package_ i sprawdź, czy nie ma tego w pakiecie Arch (a jeśli nie, spróbuj _Install > AUR_, aby sprawdzić AUR).

Oryginalny edytor `vi` jest również dostępny od razu po instalacji. Uruchom `vi filename`, aby edytować plik w terminalu.

Dopasowywanie motywu jest oferowane dla `VSCode`, `Grok Build`, `VSCodium` i `Helix`.

Domyślny edytor dla całego systemu możesz ustawić w `Setup > Defaults > Editor`.

## Środowisko

Omarchy obsługuje konfigurowanie całej masy środowisk programistycznych za pośrednictwem sekcji _Install > Development_ w Omarchy Menu (`Super + Space`). Znajdziesz tam oczywiście _Ruby on Rails_, ale także wszystkie trzy główne środowiska uruchomieniowe dla JavaScript (Node.js, Bun, Deno), jak również popularne frameworki PHP, takie jak Laravel i Symfony. A, i są tam też Go, Rust, Python, Java, Elixir (z Phoenix), .NET, OCaml, Zig, Clojure i Scala. To bardzo szeroki wybór!

Większością tych środowisk zarządza [Mise](https://mise.jdx.dev/). To narzędzie, które pozwala instalować i uruchamiać wiele wersji języka programowania na tej samej maszynie. Jest jak rbenv lub rvm dla Ruby albo virtualenv dla Python, ale działa dla mnóstwa różnych środowisk.

Aby zainstalować, powiedzmy, Ruby, uruchomisz `mise use -g ruby`, co zarówno zainstaluje Ruby, jak i ustawi go jako globalnie domyślny. Albo, jeśli twój projekt ma plik .ruby-version, możesz po prostu uruchomić `mise i` w katalogu głównym tego projektu.

## Preinstalowane narzędzia CLI

`uv`, Node.js i `playwright-cli` (aby agenci mogli sterować przeglądarką, używając zainstalowanego Chrome) są zainstalowane jako pakiety, a `omarchy update` utrzymuje je w aktualnym stanie wraz z resztą systemu. [Hunk](https://github.com/modem-dev/hunk) oraz CLI dla GitHub, Basecamp, Cloudflare i HEY są o jedno wybranie stąd w _Install > CLI_, a [agenci kodujący](17-ai.md) w _Install > AI > CLI_.

mise zarządza tylko środowiskami uruchomieniowymi, które skonfigurujesz z _Install > Development_; Omarchy samo z siebie niczego przez nie nie instaluje. Uruchom `omarchy update`, aby zaktualizować je wraz z resztą Omarchy; alias `mup` aktualizuje tylko narzędzia zarządzane przez mise. Aby dodać kolejne narzędzie do własnej konfiguracji, użyj `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) raczej nie wymaga żadnego wprowadzenia. Pozwala uruchamiać odizolowane kontenery, a Omarchy instaluje wszystko, co potrzebne, aby dobrze go uruchamiać, w tym samego Docker i [Docker Compose](https://docs.docker.com/compose/).

Domyślnie twój użytkownik *nie* należy do grupy `docker`. Ta grupa to w praktyce root bez hasła — wszystko, co do niej należy, może wykonać `docker run -v /:/host` i przejąć maszynę — więc jeden nieuczciwy skrypt lub zależność działająca jako ty byłaby w przeciwnym razie o jedno polecenie od root. Dlatego w wierszu poleceń uruchamiasz Docker z `sudo` (`sudo docker ps`, `sudo docker compose up`), a narzędzia graficzne komunikujące się z daemonem — Windows VM — proszą o autoryzację, gdy jej potrzebują. Jeśli chcesz odzyskać wygodę konfiguracji bez grupy i rozumiesz kompromis, włącz ją w **Setup > Security > Sudoless Docker** (lub uruchom `omarchy-setup-security-sudoless-docker`), co po ostrzeżeniu doda cię do grupy `docker`; wtedy zwykłe `docker` i alias `d` znów działają bez `sudo`.

Popularne bazy danych do lokalnego programowania w Docker możesz skonfigurować, używając _Install > Development > Docker DB_ w menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) to `gh`, do pracy z repozytoriami, zgłoszeniami i pull requestami z terminala. _Setup > Git_ instaluje go, gdy zdecydujesz się tam zalogować do GitHub: otwiera stronę nowego tokenu GitHub z nazwą twojego komputera i odpowiednimi zakresami uprawnień już wypełnionymi, więc musisz tylko wygenerować token i wkleić go z powrotem. Albo zainstaluj go samodzielnie z _Install > CLI > GitHub_. Wtedy `gh repo clone org/repo` klonuje repozytorium; uruchom `gh --help`, aby poznać jego polecenia.

[Lazygit](https://github.com/jesseduffield/lazygit) jest preinstalowany do pracy z samym Git.
