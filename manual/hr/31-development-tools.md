# Razvojni alati

Omarchy je napravljen za programiranje. Ovo poglavlje pokriva uređivače, jezična okruženja, Docker i Git alate koji su ili već instalirani ili su na jedan odabir u Omarchy izborniku.

## Alternativni uređivači

Omarchy dolazi s [Plain](20-guis.md#plain) kao zadanim uređivačem na novim instalacijama i s [Neovim](30-neovim.md) predinstaliranim, ali ako želite nešto malo uobičajenije i poznatije, otvorite Omarchy izbornik (`Super + Space`) i pogledajte opcije pod _Install > Editor_: VSCode, Grok Build (prije Cursor), Zed, Sublime Text, Helix, Vim i Emacs.

Ako ne pronađete ono što tražite, provjerite _Install > Package_ da biste vidjeli postoji li Arch paket za to, a ako ne postoji, probajte _Install > AUR_ da biste provjerili AUR, Arch User Repository paketa koje je izradila zajednica. Pogledajte [ostali paketi](17-other-packages.md).

Izvorni uređivač `vi` također je dostupan odmah po instalaciji. Pokrenite `vi filename` za uređivanje datoteke u terminalu.

Usklađivanje teme nudi se za `VSCode`, `Grok Build`, `VSCodium` i `Helix`.

Zadani uređivač za cijeli sustav možete postaviti pod _Setup > Defaults > Editor_.

## Okruženje

Omarchy podržava postavljanje čitavog niza razvojnih okruženja kroz odjeljak _Install > Development_ u Omarchy izborniku (`Super + Space`). Naravno, pronaći ćete _Ruby on Rails_, ali i sva tri glavna runtime okruženja za JavaScript (Node.js, Bun, Deno), kao i popularne PHP okvire poput Laravela i Symfonyja. Oh, a tu su i Go, Rust, Python, Java, Elixir (s Phoenixom), .NET, OCaml, Zig, Clojure i Scala. Izbor je doista vrlo širok!

Većinom tih okruženja upravlja [Mise](https://mise.jdx.dev/). To je alat koji vam omogućuje instaliranje i pokretanje više verzija programskog jezika na istom računalu. Sličan je alatima rbenv ili rvm za Ruby ili virtualenv za Python, ali radi za gomilu različitih okruženja.

Da biste sami instalirali, recimo, Ruby, pokrenuli biste `mise use -g ruby`, što će i instalirati Ruby i postaviti ga kao globalnu zadanu verziju. Ili, ako vaš projekt ima datoteku `.ruby-version`, možete jednostavno pokrenuti `mise i` u korijenu tog projekta.

Mise upravlja samo runtime okruženjima koja postavite iz _Install > Development_ ili sami pomoću `mise use`; Omarchy samostalno kroz njega ništa ne instalira. `omarchy update` ažurira ih zajedno s ostatkom Omarchyja, a alias `mup` ažurira samo alate kojima upravlja Mise.

## Predinstalirani CLI alati

`uv`, Node.js i `playwright-cli` (da bi agenti mogli upravljati preglednikom pomoću instaliranog Chromea) dolaze instalirani kao paketi, a `omarchy update` održava ih ažurnima zajedno s ostatkom sustava. [Hunk](https://github.com/modem-dev/hunk) te GitHub, Basecamp, Cloudflare i HEY CLI alati udaljeni su jedan odabir pod _Install > CLI_, a [agenti za kodiranje](32-ai.md) pod _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) gotovo da i ne treba predstavljati. Omogućuje vam pokretanje izoliranih kontejnera, a Omarchy instalira sve što je potrebno za njegov dobar rad, uključujući sam Docker i [Docker Compose](https://docs.docker.com/compose/).

U naredbenom retku Docker pokrećete pomoću `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafički alati koji komuniciraju s Dockerom, poput [Windows VM](24-windows-vm.md), traže autorizaciju kada im je potrebna.

To je zato što vaš korisnik prema zadanim postavkama *nije* u grupi `docker`. Ta je grupa zapravo root bez lozinke: sve u njoj može pokrenuti `docker run -v /:/host` i preuzeti stroj, pa bi jedna zloćudna skripta ili ovisnost koja se pokreće kao vi inače bila samo jednu naredbu udaljena od roota.

Ako želite pogodnost pokretanja Dockera bez `sudo` i razumijete kompromis, omogućite to iz _Setup > Security > Sudoless Docker_ (ili pokrenite `omarchy security sudoless docker`), što vas nakon upozorenja dodaje u grupu `docker`. Tada običan `docker` i alias `d` rade bez `sudo`.

Uobičajene baze podataka za lokalni razvoj u Dockeru možete postaviti pomoću _Install > Development > Docker DB_ u Omarchy izborniku.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) je `gh`, za rad s repozitorijima, issueima i pull requestovima iz terminala. _Setup > Git_ instalira ga kada se tamo odlučite prijaviti na GitHub: otvara GitHubovu stranicu za novi token s imenom vašeg računala i ispravno popunjenim opsezima, pa token trebate samo generirati i zalijepiti natrag. Ili ga instalirajte samostalno iz _Install > CLI > GitHub_. Zatim `gh repo clone org/repo` klonira repozitorij; pokrenite `gh --help` za istraživanje njegovih naredbi.

[Lazygit](29-tuis.md#lazygit) je predinstaliran za rad sa samim Gitom.
