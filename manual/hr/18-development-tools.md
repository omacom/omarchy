# Razvojni alati

## Alternativni uređivači

Omarchy na novim instalacijama dolazi s Plain kao zadanim uređivačem i predinstaliranim [Neovim](https://neovim.io/), no ako želite nešto malo uobičajenije i poznatije, možete pokrenuti Omarchy Menu (`Super + Space`) i pogledati mogućnosti pod _Install > Editor_. Ondje su navedeni VSCode, Grok Build (prije Cursor), Zed, Sublime Text, Helix, Vim i Emacs. Ako ne pronađete ono što tražite, provjerite _Install > Package_ i pogledajte nije li u nekom Arch paketu (a ako nije, pokušajte s _Install > AUR_ da provjerite AUR).

Izvorni uređivač `vi` također je dostupan odmah po instalaciji. Pokrenite `vi filename` da biste uredili datoteku u terminalu.

Usklađivanje teme nudi se za `VSCode`, `Grok Build`, `VSCodium` i `Helix`.

Zadani uređivač za cijeli sustav možete postaviti pod `Setup > Defaults > Editor`.

## Okruženje

Omarchy podržava postavljanje cijelog niza razvojnih okruženja putem odjeljka _Install > Development_ u Omarchy Menu (`Super + Space`). Ondje ćete, naravno, pronaći _Ruby on Rails_, ali i sva tri glavna runtimea za JavaScript (Node.js, Bun, Deno), kao i popularne PHP frameworke poput Laravela i Symfonyja. Oh, a tu su i Go, Rust, Python, Java, Elixir (s Phoenix), .NET, OCaml, Zig, Clojure i Scala. Izbor je doista vrlo širok!

Većinom tih okruženja upravlja [Mise](https://mise.jdx.dev/). To je alat koji vam omogućuje instaliranje i pokretanje više verzija programskog jezika na istom računalu. To je kao rbenv ili rvm za Ruby ili virtualenv za Python, ali radi za hrpu različitih okruženja.

Da biste instalirali, recimo, Ruby, pokrenuli biste `mise use -g ruby`, čime ćete i instalirati Ruby i postaviti ga kao globalnu zadanu verziju. Ili, ako vaš projekt ima datoteku .ruby-version, možete jednostavno pokrenuti `mise i` u korijenu tog projekta.

## Predinstalirani CLI alati

`uv`, Node.js i `playwright-cli` (kako bi agenti mogli upravljati preglednikom pomoću instaliranog Chrome) dolaze instalirani kao paketi, a `omarchy update` održava ih ažurnima zajedno s ostatkom sustava. [Hunk](https://github.com/modem-dev/hunk) te GitHub, Basecamp, Cloudflare i HEY CLI-ji udaljeni su samo jedan odabir pod _Install > CLI_, a [agenti za kodiranje](17-ai.md) pod _Install > AI > CLI_.

mise upravlja samo runtimeima koje postavite iz _Install > Development_; Omarchy sam putem njega ništa ne instalira. Pokrenite `omarchy update` da biste ih ažurirali zajedno s ostatkom Omarchyja; alias `mup` ažurira samo alate kojima upravlja mise. Da biste dodali još jedan alat u vlastitu konfiguraciju, upotrijebite `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) gotovo da i ne treba predstavljati. Omogućuje vam pokretanje izoliranih spremnika, a Omarchy instalira sve što je potrebno da bi dobro radio, uključujući sam Docker i [Docker Compose](https://docs.docker.com/compose/).

Prema zadanim postavkama vaš korisnik *nije* u grupi `docker`. Ta je grupa zapravo root bez lozinke — sve što je u njoj može pokrenuti `docker run -v /:/host` i preuzeti računalo — pa bi jedna jedina zlonamjerna skripta ili ovisnost koja se izvršava pod vašim korisnikom inače bila samo jednu naredbu udaljena od roota. Zato Docker na naredbenom retku pokrećete sa `sudo` (`sudo docker ps`, `sudo docker compose up`), a grafički alati koji komuniciraju s daemonom — Windows VM — traže autorizaciju kada im je potrebna. Ako želite natrag praktičnost postavke bez grupe i razumijete kompromis, omogućite je iz **Setup > Security > Sudoless Docker** (ili pokrenite `omarchy-setup-security-sudoless-docker`), što vas nakon upozorenja dodaje u grupu `docker`; tada obični `docker` i alias `d` ponovno rade bez `sudo`.

Uobičajene baze podataka za lokalni razvoj u Dockeru možete postaviti pomoću _Install > Development > Docker DB_ u izborniku Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh`, za rad s repozitorijima, issueima i pull requestovima iz terminala. _Setup > Git_ instalira ga kada se ondje odlučite prijaviti na GitHub: otvara GitHubovu stranicu za novi token s imenom vašeg računala i pravim opsezima već ispunjenima, pa trebate samo generirati token i zalijepiti ga natrag. Ili ga instalirajte zasebno iz _Install > CLI > GitHub_. Zatim `gh repo clone org/repo` klonira repozitorij; pokrenite `gh --help` da istražite njegove naredbe.

[Lazygit](https://github.com/jesseduffield/lazygit) je predinstaliran za rad sa samim Gitom.
