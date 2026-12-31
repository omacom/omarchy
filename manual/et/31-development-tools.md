# Arendustööriistad

Omarchy on tehtud programmeerimiseks. Selles peatükis käsitletakse redaktoreid, keelekeskkondi, Dockerit ja Giti tööriistu, mis on kas juba paigaldatud või Omarchy menüüs ühe valiku kaugusel.

## Alternatiivsed redaktorid

Omarchy tarnitakse uutel paigaldustel vaikimisi redaktorina [Plain](20-guis.md#plain) ja eelpaigaldatud [Neovim](30-neovim.md), aga kui soovid midagi tavapärasemat ja tuttavamat, ava Omarchy menüü (`Super + Space`) ja vaata valikuid jaotises _Install > Editor_: VSCode, Grok Build (varem Cursor), Zed, Sublime Text, Helix, Vim ja Emacs.

Kui sa ei leia otsitavat, vaata jaotist _Install > Package_, kas selle jaoks on olemas Archi pakett, ja kui ei ole, proovi jaotist _Install > AUR_, et kontrollida AUR-i, Archi kasutajate repositooriumi kogukonna tehtud pakettidega. Vt [muud paketid](17-other-packages.md).

Algne `vi` redaktor on samuti kohe olemas. Käivita faili terminalis muutmiseks `vi filename`.

Teema sobitamist pakutakse redaktoritele `VSCode`, `Grok Build`, `VSCodium` ja `Helix`.

Süsteemiülese vaikimisi redaktori saad määrata jaotises _Setup > Defaults > Editor_.

## Keskkond

Omarchy toetab tervet hulka arenduskeskkondade seadistamist Omarchy menüü (`Super + Space`) jaotise _Install > Development_ kaudu. Loomulikult leiad sealt _Ruby on Rails_, aga ka kõik kolm peamist JavaScripti käituskeskkonda (Node.js, Bun, Deno), samuti populaarsed PHP raamistikud nagu Laravel ja Symfony. Oh, ja seal on ka Go, Rust, Python, Java, Elixir (koos Phoenixiga), .NET, OCaml, Zig, Clojure ja Scala. See on väga lai valik!

Enamikku neist keskkondadest haldab [Mise](https://mise.jdx.dev/). See on tööriist, mis võimaldab paigaldada ja käitada samas masinas programmeerimiskeele mitut versiooni. See on nagu rbenv või rvm Ruby jaoks või virtualenv Pythoni jaoks, aga see töötab paljude erinevate keskkondadega.

Et paigaldada näiteks Ruby ise, käivitaksid `mise use -g ruby`, mis nii paigaldab Ruby kui ka määrab selle globaalseks vaikeseadeks. Või kui su projektil on `.ruby-version` fail, võid lihtsalt käivitada selle projekti juurkaustas `mise i`.

Mise haldab ainult neid käituskeskkondi, mille seadistad jaotisest _Install > Development_ või ise käsuga `mise use`; Omarchy ei paigalda selle kaudu omal algatusel midagi. `omarchy update` värskendab neid koos ülejäänud Omarchyga ja alias `mup` värskendab ainult Mise hallatavaid tööriistu.

## Eelpaigaldatud CLI tööriistad

`uv`, Node.js ja `playwright-cli` (et agendid saaksid brauserit juhtida, kasutades paigaldatud Chrome'i) on paigaldatud pakettidena ja `omarchy update` hoiab neid koos ülejäänud süsteemiga ajakohasena. [Hunk](https://github.com/modem-dev/hunk) ning GitHubi, Basecampi, Cloudflare'i ja HEY CLI-d on ühe valiku kaugusel jaotises _Install > CLI_ ja [kodeerimisagendid](32-ai.md) jaotises _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) ei vaja peaaegu mingit tutvustust. See võimaldab sul käitada isoleeritud konteinereid ja Omarchy paigaldab kõik selle heaks käitamiseks vajaliku, sealhulgas Dockeri enda ja [Docker Compose](https://docs.docker.com/compose/).

Käsureal käivitad Dockerit `sudo` abil: `sudo docker ps`, `sudo docker compose up`. Graafilised tööriistad, mis Dockeriga suhtlevad, näiteks [Windows VM](24-windows-vm.md), küsivad vajadusel autoriseerimist.

Seda seetõttu, et vaikimisi sinu kasutaja *ei ole* `docker` grupis. See grupp on sisuliselt paroolita root: igaüks selles saab käivitada `docker run -v /:/host` ja masina üle võtta, nii et üksainus sinu nimel töötav petturlik skript või sõltuvus oleks muidu root'ist ühe käsu kaugusel.

Kui soovid mugavust käitada Dockerit ilma `sudo`ta ja mõistad kompromissi, luba see jaotisest _Setup > Security > Sudoless Docker_ (või käivita `omarchy security sudoless docker`), mis lisab sind pärast hoiatust `docker` gruppi. Seejärel töötavad tavaline `docker` ja alias `d` ilma `sudo`ta.

Kohaliku arenduse jaoks levinud andmebaasid saad Dockeris seadistada Omarchy menüü jaotise _Install > Development > Docker DB_ abil.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) on `gh`, repositooriumide, probleemide ja tõmbetaotlustega terminalist töötamiseks. _Setup > Git_ paigaldab selle, kui valid seal GitHubi sisse logida: see avab GitHubi uue tokeni lehe, kus on sinu arvuti nimi ja õiged ulatused juba täidetud, nii et sul jääb ainult token genereerida ja see tagasi kleepida. Või paigalda see eraldi jaotisest _Install > CLI > GitHub_. Seejärel `gh repo clone org/repo` kloonib repositooriumi; selle käskude uurimiseks käivita `gh --help`.

[Lazygit](29-tuis.md#lazygit) on Giti endaga töötamiseks eelpaigaldatud.
