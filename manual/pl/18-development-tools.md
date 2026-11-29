# Narzędzia deweloperskie

## Alternatywne edytory

Omarchy jest dostarczane z Plain jako domyślnym edytorem w nowych instalacjach i z preinstalowanym [Neovim](https://neovim.io/), ale jeśli chcesz czegoś bardziej mainstreamowego i znajomego, możesz otworzyć Omarchy Menu (`Super + Space`) i zobaczyć opcje w _Install > Editor_. Mamy tam wymienione VSCode, Cursor, Zed, Sublime Text, Helix, Vim i Emacs. Jeśli nie znajdziesz tego, czego szukasz, sprawdź _Install > Package_ i zobacz, czy nie ma tego w pakiecie Arch (a jeśli nie, spróbuj _Install > AUR_, aby sprawdzić AUR).

Oryginalny edytor `vi` jest również dostępny od razu po instalacji. Uruchom `vi filename`, aby edytować plik w terminalu.

Dopasowywanie motywu jest oferowane dla `VSCode`, `Cursor`, `VSCodium` i `Helix`.

Ogólnosystemowy domyślny edytor możesz ustawić w `Setup > Defaults > Editor`.

## Środowiska

Omarchy obsługuje konfigurowanie całej gamy środowisk deweloperskich w sekcji _Install > Development_ w Omarchy Menu (`Super + Space`). Znajdziesz tam oczywiście _Ruby on Rails_, ale także wszystkie trzy główne środowiska uruchomieniowe dla JavaScript (Node.js, Bun, Deno), a także popularne frameworki PHP, takie jak Laravel i Symfony. A, i jest też Go, Rust, Python, Java, Elixir (z Phoenix), .NET, OCaml, Zig, Clojure i Scala. To bardzo szeroki wybór!

Większością tych środowisk zarządza [Mise](https://mise.jdx.dev/). To narzędzie, które pozwala instalować i uruchamiać wiele wersji języka programowania na tej samej maszynie. To jak rbenv lub rvm dla Ruby albo virtualenv dla Python, ale działa dla całej gamy różnych środowisk.

Aby zainstalować, powiedzmy, Ruby, uruchom `mise use -g ruby`, co zarówno zainstaluje Ruby, jak i ustawi go jako globalny domyślny. Albo, jeśli twój projekt ma plik .ruby-version, możesz po prostu uruchomić `mise i` w katalogu głównym tego projektu.

## Preinstalowane narzędzia CLI

`uv`, Node.js i `playwright-cli` (aby agenty mogły sterować przeglądarką, używając zainstalowanego Chrome) są zainstalowane jako pakiety, a `omarchy update` utrzymuje je w aktualności wraz z resztą systemu. [Hunk](https://github.com/modem-dev/hunk) oraz CLI dla GitHub, Basecamp, Cloudflare i HEY są o jeden wybór dalej w _Install > CLI_, a [agenty kodujące](17-ai.md) w _Install > AI > CLI_.

mise zarządza wyłącznie środowiskami uruchomieniowymi, które skonfigurujesz w _Install > Development_; Omarchy samo z siebie niczego przez niego nie instaluje. Uruchom `omarchy update`, aby zaktualizować je wraz z resztą Omarchy; alias `mup` aktualizuje wyłącznie narzędzia zarządzane przez mise. Aby dodać kolejne narzędzie do własnej konfiguracji, użyj `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) chyba nie wymaga przedstawiania. Pozwala uruchamiać izolowane kontenery, a Omarchy instaluje wszystko, co potrzebne, aby działał dobrze, w tym samego Dockera i [Docker Compose](https://docs.docker.com/compose/).

Domyślnie twój użytkownik *nie* należy do grupy `docker`. Ta grupa to w praktyce root bez hasła — wszystko, co do niej należy, może wykonać `docker run -v /:/host` i przejąć kontrolę nad maszyną — więc jeden złośliwy skrypt lub zależność uruchomiona jako ty byłaby inaczej o jedno polecenie od roota. Dlatego w wierszu poleceń uruchamiasz Dockera z `sudo` (`sudo docker ps`, `sudo docker compose up`), a narzędzia graficzne, które komunikują się z demonem — VM z Windows — proszą o autoryzację, gdy jej potrzebują. Jeśli chcesz z powrotem wygodę konfiguracji bez grupy i rozumiesz kompromis, włącz ją w **Setup > Security > Sudoless Docker** (lub uruchom `omarchy-setup-security-sudoless-docker`), co doda cię do grupy `docker` po wyświetleniu ostrzeżenia; wtedy zwykłe `docker` i alias `d` znów działają bez `sudo`.

Popularne bazy danych do lokalnego developmentu w Dockerze możesz skonfigurować, używając _Install > Development > Docker DB_ w menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) to `gh`, do pracy z repozytoriami, zgłoszeniami i pull requestami z terminala. _Setup > Git_ instaluje go, gdy zdecydujesz się tam zalogować do GitHub: otwiera nową stronę tokenu GitHub z już wypełnioną nazwą twojego komputera i odpowiednimi zakresami uprawnień, więc wystarczy, że wygenerujesz token i wkleisz go z powrotem. Albo zainstaluj go osobno z _Install > CLI > GitHub_. Wtedy `gh repo clone org/repo` klonuje repozytorium; uruchom `gh --help`, aby poznać jego polecenia.

[Lazygit](https://github.com/jesseduffield/lazygit) jest preinstalowany do pracy z samym Gitem.
