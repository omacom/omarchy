# Narzędzia programistyczne

Omarchy powstało z myślą o programowaniu. Ten rozdział omawia edytory, środowiska językowe, Dockera i narzędzia Git, które są już zainstalowane albo są o jeden wybór stąd w menu Omarchy.

## Alternatywne edytory

Omarchy jest dostarczane z [Plain](20-guis.md#plain) jako domyślnym edytorem w nowych instalacjach oraz z preinstalowanym [Neovim](30-neovim.md), ale jeśli chcesz czegoś trochę bardziej mainstreamowego i znajomego, otwórz menu Omarchy (`Super + Space`) i zobacz opcje w _Install > Editor_: VSCode, Grok Build (dawniej Cursor), Zed, Sublime Text, Helix, Vim i Emacs.

Jeśli nie znajdziesz tego, czego szukasz, sprawdź _Install > Package_, czy istnieje dla tego pakiet Archa, a jeśli nie, spróbuj _Install > AUR_, żeby sprawdzić AUR, czyli Arch User Repository z pakietami tworzonymi przez społeczność. Zobacz [inne pakiety](17-other-packages.md).

Oryginalny edytor `vi` też jest dostępny od razu po instalacji. Uruchom `vi filename`, żeby edytować plik w terminalu.

Dopasowywanie motywu jest oferowane dla `VSCode`, `Grok Build`, `VSCodium` i `Helix`.

Ogólnosystemowy domyślny edytor możesz ustawić w _Setup > Defaults > Editor_.

## Środowisko

Omarchy pozwala skonfigurować całą masę środowisk programistycznych za pośrednictwem sekcji _Install > Development_ menu Omarchy (`Super + Space`). Znajdziesz tam oczywiście _Ruby on Rails_, ale też wszystkie trzy główne środowiska uruchomieniowe dla JavaScript (Node.js, Bun, Deno), a także popularne frameworki PHP, takie jak Laravel i Symfony. A, i jest też Go, Rust, Python, Java, Elixir (z Phoenix), .NET, OCaml, Zig, Clojure i Scala. To bardzo szeroki wybór!

Większością tych środowisk zarządza [Mise](https://mise.jdx.dev/). To narzędzie, które pozwala instalować i uruchamiać wiele wersji języka programowania na tej samej maszynie. To jak rbenv albo rvm dla Ruby albo virtualenv dla Pythona, ale działa dla całej masy różnych środowisk.

Żeby na przykład samodzielnie zainstalować Ruby, uruchomisz `mise use -g ruby` — to zarówno zainstaluje Ruby, jak i ustawi go jako globalną wersję domyślną. Albo, jeśli Twój projekt ma plik `.ruby-version`, możesz po prostu uruchomić `mise i` w katalogu głównym tego projektu.

Mise zarządza tylko środowiskami uruchomieniowymi, które skonfigurujesz w _Install > Development_ albo samodzielnie za pomocą `mise use`; Omarchy samo z siebie niczego przez nie nie instaluje. `omarchy update` aktualizuje je wraz z resztą Omarchy, a alias `mup` aktualizuje tylko narzędzia zarządzane przez Mise.

## Preinstalowane narzędzia CLI

`uv`, Node.js i `playwright-cli` (żeby agenci mogli sterować przeglądarką, korzystając z zainstalowanego Chrome) są zainstalowane jako pakiety, a `omarchy update` utrzymuje je w aktualności wraz z resztą systemu. [Hunk](https://github.com/modem-dev/hunk) oraz CLI dla GitHub, Basecamp, Cloudflare i HEY są o jeden wybór stąd w _Install > CLI_, a [agenci do programowania](32-ai.md) w _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) właściwie nie potrzebuje żadnego wprowadzenia. Pozwala uruchamiać odizolowane kontenery, a Omarchy instaluje wszystko, co potrzebne, żeby dobrze z niego korzystać, w tym samego Dockera i [Docker Compose](https://docs.docker.com/compose/).

W wierszu poleceń Dockera uruchamiasz z `sudo`: `sudo docker ps`, `sudo docker compose up`. Narzędzia graficzne, które komunikują się z Dockerem, takie jak [Windows VM](24-windows-vm.md), proszą o autoryzację, gdy jej potrzebują.

Dzieje się tak, ponieważ domyślnie Twój użytkownik *nie* należy do grupy `docker`. Ta grupa to w praktyce root bez hasła: wszystko, co do niej należy, może wykonać `docker run -v /:/host` i przejąć maszynę, więc jeden złośliwy skrypt albo zależność uruchomiona jako Ty byłaby w przeciwnym razie o jedno polecenie od roota.

Jeśli chcesz mieć wygodę uruchamiania Dockera bez `sudo` i rozumiesz kompromis, włącz to w _Setup > Security > Sudoless Docker_ (albo uruchom `omarchy security sudoless docker`) — po ostrzeżeniu doda Cię to do grupy `docker`. Wtedy zwykłe `docker` i alias `d` działają bez `sudo`.

Możesz skonfigurować popularne bazy danych do lokalnego programowania w Dockerze, korzystając z _Install > Development > Docker DB_ w menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) to `gh` — do pracy z repozytoriami, issue i pull requestami z terminala. _Setup > Git_ instaluje je, gdy zdecydujesz się tam zalogować do GitHuba: otwiera stronę nowego tokena GitHuba z nazwą Twojego komputera i wypełnionymi odpowiednimi zakresami uprawnień, więc musisz tylko wygenerować token i wkleić go z powrotem. Albo zainstaluj je osobno z _Install > CLI > GitHub_. Potem `gh repo clone org/repo` klonuje repozytorium; uruchom `gh --help`, żeby poznać jego polecenia.

[Lazygit](29-tuis.md#lazygit) jest preinstalowany do pracy z samym Gitem.
