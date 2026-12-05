# Razvojni alati

Omarchy je napravljen za programiranje. Ovo poglavlje pokriva uređivače, jezična okruženja, Docker i Git alate koji su već instalirani ili su na jedan odabir u Omarchy izborniku.

## Alternativni uređivači

Omarchy dolazi s [Plain](20-guis.md#plain) kao zadanim uređivačem na novim instalacijama i unaprijed instaliranim [Neovim](30-neovim.md), ali ako želite nešto malo uobičajenije i poznatije, otvorite Omarchy izbornik (`Super + Space`) i pogledajte opcije pod _Instaliraj > Uređivač_: VSCode, Grok Build (prije Cursor), Zed, Sublime Text, Helix, Vim i Emacs.

Ako ne pronađete ono što tražite, provjerite _Instaliraj > Paket_ da vidite postoji li Arch paket za to, a ako ne postoji, pokušajte _Instaliraj > AUR_ da provjerite AUR, Arch User Repository paketa koje je izradila zajednica. Pogledajte [druge pakete](17-other-packages.md).

Izvorni uređivač `vi` također je dostupan odmah po instalaciji. Pokrenite `vi filename` da uredite datoteku u terminalu.

Podudaranje tema nudi se za `VSCode`, `Grok Build`, `VSCodium` i `Helix`.

Zadani uređivač za cijeli sustav možete postaviti pod _Postavljanje > Zadane postavke > Uređivač_.

## Okruženje

Omarchy podržava postavljanje cijelog niza razvojnih okruženja kroz odjeljak _Instaliraj > Razvoj_ u Omarchy izborniku (`Super + Space`). Naravno, pronaći ćete _Ruby on Rails_, ali i sva tri glavna runtime okruženja za JavaScript (Node.js, Bun, Deno), kao i popularne PHP okvire poput Laravela i Symfonyja. Oh, a tu su i Go, Rust, Python, Java, Elixir (s Phoenix), .NET, OCaml, Zig, Clojure i Scala. To je vrlo širok izbor!

Većinom tih okruženja upravlja [Mise](https://mise.jdx.dev/). To je alat koji vam omogućuje instaliranje i pokretanje više verzija programskog jezika na istom računalu. To je kao rbenv ili rvm za Ruby ili virtualenv za Python, ali radi za hrpu različitih okruženja.

Da biste sami instalirali, recimo, Ruby, pokrenuli biste `mise use -g ruby`, što će i instalirati Ruby i postaviti ga kao globalnu zadanu verziju. Ili, ako vaš projekt ima datoteku `.ruby-version`, možete jednostavno pokrenuti `mise i` u korijenu tog projekta.

Mise upravlja samo runtime okruženjima koja postavite iz _Instaliraj > Razvoj_ ili sami s `mise use`; Omarchy sam od sebe kroz njega ništa ne instalira. `omarchy update` ažurira ih zajedno s ostatkom Omarchyja, a alias `mup` ažurira samo alate kojima upravlja Mise.

## Unaprijed instalirani CLI alati

`uv`, Node.js i `playwright-cli` (da agenti upravljaju preglednikom, koristeći instalirani Chrome) dolaze instalirani kao paketi, a `omarchy update` održava ih ažurnima zajedno s ostatkom sustava. [Hunk](https://github.com/modem-dev/hunk) te GitHub, Basecamp, Cloudflare i HEY CLI-ji udaljeni su jedan odabir pod _Instaliraj > CLI_, a [agenti za kodiranje](32-ai.md) pod _Instaliraj > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) jedva da treba ikakvo predstavljanje. Omogućuje vam pokretanje izoliranih kontejnera, a Omarchy instalira sve što je potrebno da dobro radi, uključujući sam Docker i [Docker Compose](https://docs.docker.com/compose/).

Na naredbenom retku Docker pokrećete sa `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafički alati koji komuniciraju s Dockerom, poput [Windows VM](24-windows-vm.md), traže autorizaciju kada im je potrebna.

To je zato što vaš korisnik prema zadanim postavkama *nije* u grupi `docker`. Ta je grupa zapravo root bez lozinke: sve u njoj može pokrenuti `docker run -v /:/host` i preuzeti računalo, pa bi inače jedna zlonamjerna skripta ili ovisnost koja se pokreće kao vi bila samo jednu naredbu udaljena od roota.

Ako želite praktičnost pokretanja Dockera bez `sudo` i razumijete kompromis, omogućite to iz _Postavljanje > Sigurnost > Docker bez sudoa_ (ili pokrenite `omarchy setup security sudoless docker`), što vas nakon upozorenja dodaje u grupu `docker`. Tada obični `docker` i alias `d` rade bez `sudo`.

Uobičajene baze podataka za lokalni razvoj u Dockeru možete postaviti pomoću _Instaliraj > Razvoj > Docker DB_ u Omarchy izborniku.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh`, za rad s repozitorijima, issueima i pull requestovima iz terminala. _Postavljanje > Git_ instalira ga kada se tamo odlučite prijaviti na GitHub: otvara GitHubovu stranicu za novi token s imenom vašeg računala i ispravno ispunjenim opsezima, pa samo trebate generirati token i zalijepiti ga natrag. Ili ga instalirajte zasebno iz _Instaliraj > CLI > GitHub_. Zatim `gh repo clone org/repo` klonira repozitorij; pokrenite `gh --help` da istražite njegove naredbe.

[Lazygit](29-tuis.md#lazygit) unaprijed je instaliran za rad sa samim Gitom.
