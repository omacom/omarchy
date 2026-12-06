# Narzędzia programistyczne

Omarchy jest stworzony do programowania. Ten rozdział omawia edytory, środowiska językowe, Docker i narzędzia Git, które są już zainstalowane albo znajdują się o jeden wybór od Ciebie w menu Omarchy.

## Alternatywne edytory

Omarchy jest dostarczany z [Plain](20-guis.md#plain) jako domyślnym edytorem w nowych instalacjach oraz z preinstalowanym [Neovim](30-neovim.md), ale jeśli chcesz czegoś trochę bardziej mainstreamowego i znajomego, otwórz menu Omarchy (`Super + Space`) i zobacz opcje w _Install > Editor_: VSCode, Grok Build (dawniej Cursor), Zed, Sublime Text, Helix, Vim i Emacs.

Jeśli nie znajdziesz tego, czego szukasz, sprawdź _Install > Package_, aby zobaczyć, czy istnieje dla tego pakiet Arch, a jeśli nie, wypróbuj _Install > AUR_, aby sprawdzić AUR, czyli Arch User Repository z pakietami tworzonymi przez społeczność. Zobacz [inne pakiety](17-other-packages.md).

Oryginalny edytor `vi` jest również dostępny od razu po instalacji. Uruchom `vi filename`, aby edytować plik w terminalu.

Dopasowywanie motywu jest oferowane dla `VSCode`, `Grok Build`, `VSCodium` i `Helix`.

Ogólnosystemowy domyślny edytor możesz ustawić w _Setup > Defaults > Editor_.

## Środowisko

Omarchy obsługuje konfigurowanie całej gamy środowisk programistycznych za pośrednictwem sekcji _Install > Development_ w menu Omarchy (`Super + Space`). Znajdziesz tam oczywiście _Ruby on Rails_, ale także wszystkie trzy główne środowiska uruchomieniowe dla JavaScript (Node.js, Bun, Deno), jak również popularne frameworki PHP, takie jak Laravel i Symfony. Aha, są też Go, Rust, Python, Java, Elixir (z Phoenix), .NET, OCaml, Zig, Clojure i Scala. To bardzo szeroki wybór!

Większość tych środowisk jest zarządzana przez [Mise](https://mise.jdx.dev/). To narzędzie, które pozwala instalować i uruchamiać wiele wersji języka programowania na tej samej maszynie. Jest jak rbenv lub rvm dla Ruby albo virtualenv dla Python, ale działa dla wielu różnych środowisk.

Aby samodzielnie zainstalować, powiedzmy, Ruby, uruchomiłbyś `mise use -g ruby`, co zarówno zainstaluje Ruby, jak i ustawi go jako globalnie domyślny. Albo, jeśli Twój projekt ma plik `.ruby-version`, możesz po prostu uruchomić `mise i` w katalogu głównym tego projektu.

Mise zarządza wyłącznie środowiskami uruchomieniowymi, które skonfigurujesz w _Install > Development_ lub samodzielnie za pomocą `mise use`; Omarchy sam z siebie niczego przez niego nie instaluje. Polecenie `omarchy update` aktualizuje je wraz z resztą Omarchy, a alias `mup` aktualizuje wyłącznie narzędzia zarządzane przez Mise.

## Preinstalowane narzędzia CLI

`uv`, Node.js i `playwright-cli` (aby agenci mogli sterować przeglądarką, korzystając z zainstalowanego Chrome) są dostarczane jako zainstalowane pakiety, a `omarchy update` utrzymuje je w aktualnym stanie wraz z resztą systemu. [Hunk](https://github.com/modem-dev/hunk) oraz CLI dla GitHub, Basecamp, Cloudflare i HEY masz o jeden wybór w _Install > CLI_, a [agentów kodujących](32-ai.md) w _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) właściwie nie wymaga przedstawiania. Pozwala uruchamiać izolowane kontenery, a Omarchy instaluje wszystko, co potrzebne, aby dobrze działał, w tym samego Docker i [Docker Compose](https://docs.docker.com/compose/).

W wierszu poleceń uruchamiasz Docker za pomocą `sudo`: `sudo docker ps`, `sudo docker compose up`. Narzędzia graficzne komunikujące się z Docker, takie jak [Windows VM](24-windows-vm.md), proszą o autoryzację, gdy jej potrzebują.

Dzieje się tak, ponieważ domyślnie Twój użytkownik *nie* należy do grupy `docker`. Ta grupa to w praktyce root bez hasła: wszystko, co do niej należy, może wykonać `docker run -v /:/host` i przejąć kontrolę nad maszyną, więc jeden złośliwy skrypt lub zależność działająca jako Ty byłaby w przeciwnym razie o jedno polecenie od roota.

Jeśli chcesz mieć wygodę uruchamiania Docker bez `sudo` i rozumiesz kompromis, włącz to w _Setup > Security > Sudoless Docker_ (albo uruchom `omarchy setup security sudoless docker`), co po ostrzeżeniu doda Cię do grupy `docker`. Wtedy zwykłe `docker` i alias `d` działają bez `sudo`.

Typowe bazy danych do lokalnego programowania w Docker możesz skonfigurować przy użyciu _Install > Development > Docker DB_ w menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) to `gh`, służące do pracy z repozytoriami, zgłoszeniami i pull requestami z terminala. _Setup > Git_ instaluje go, gdy zdecydujesz się tam zalogować do GitHub: otwiera stronę nowego tokenu GitHub z nazwą Twojego komputera i wypełnionymi właściwymi zakresami uprawnień, więc wystarczy, że wygenerujesz token i wkleisz go z powrotem. Albo zainstaluj go osobno z _Install > CLI > GitHub_. Następnie `gh repo clone org/repo` klonuje repozytorium; uruchom `gh --help`, aby poznać jego polecenia.

[Lazygit](29-tuis.md#lazygit) jest preinstalowany do pracy z samym Git.
