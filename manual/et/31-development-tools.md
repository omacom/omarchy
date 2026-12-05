# Arendustööriistad

Omarchy on tehtud programmeerimiseks. Selles peatükis käsitletakse tekstiredaktoreid, keelekeskkondi, Dockerit ja Giti tööriistu, mis on kas juba paigaldatud või Omarchy menüüs ühe valiku kaugusel.

## Alternatiivsed tekstiredaktorid

Omarchy tuleb uutel paigaldustel vaikimisi tekstiredaktorina kaasa [Plain](20-guis.md#plain) ja eelpaigaldatud on ka [Neovim](30-neovim.md), aga kui soovid midagi veidi tavapärasemat ja tuttavamat, ava Omarchy menüü (`Super + Space`) ja vaata valikuid jaotises _Install > Editor_: VSCode, Grok Build (endine Cursor), Zed, Sublime Text, Helix, Vim ja Emacs.

Kui sa ei leia seda, mida otsid, vaata jaotisest _Install > Package_, kas selle jaoks on olemas Archi pakett, ja kui ei ole, proovi jaotist _Install > AUR_, et kontrollida AURi, kogukonna loodud pakettide Arch User Repositoryt. Vaata [teisi pakette](17-other-packages.md).

Algsed `vi` tekstiredaktor on samuti kohe karbist võttes saadaval. Faili terminalis redigeerimiseks käivita `vi filename`.

Teemade sobitamist pakutakse rakendustele `VSCode`, `Grok Build`, `VSCodium` ja `Helix`.

Süsteemiülese vaikimisi tekstiredaktori saad määrata jaotises _Setup > Defaults > Editor_.

## Keskkond

Omarchy võimaldab seadistada terve rea arenduskeskkondi Omarchy menüü (`Super + Space`) jaotise _Install > Development_ kaudu. Sealt leiad loomulikult _Ruby on Rails_i, aga ka kõik kolm peamist JavaScripti käituskeskkonda (Node.js, Bun, Deno), samuti populaarsed PHP raamistikud nagu Laravel ja Symfony. Ah jaa, olemas on ka Go, Rust, Python, Java, Elixir (koos Phoenixiga), .NET, OCaml, Zig, Clojure ja Scala. See on väga lai valik!

Enamikku neist keskkondadest haldab [Mise](https://mise.jdx.dev/). See on tööriist, mis võimaldab paigaldada ja käitada samas masinas programmeerimiskeele mitut versiooni. See on nagu rbenv või rvm Ruby jaoks või virtualenv Pythoni jaoks, aga see töötab paljude erinevate keskkondade puhul.

Et paigaldada näiteks Ruby ise, käivitaksid käsu `mise use -g ruby`, mis nii paigaldab Ruby kui ka määrab selle globaalseks vaikevalikuks. Või kui sinu projektil on `.ruby-version` fail, võid lihtsalt käivitada selle projekti juurkataloogis käsu `mise i`.

Mise haldab ainult neid käituskeskkondi, mille seadistad jaotisest _Install > Development_ või ise käsuga `mise use`; Omarchy ei paigalda selle kaudu omal algatusel midagi. `omarchy update` värskendab neid koos ülejäänud Omarchyga ja alias `mup` värskendab ainult Mise hallatavaid tööriistu.

## Eelpaigaldatud CLI tööriistad

`uv`, Node.js ja `playwright-cli` (et agendid saaksid paigaldatud Chrome'i abil brauserit juhtida) on pakettidena paigaldatud ning `omarchy update` hoiab neid koos ülejäänud süsteemiga ajakohasena. [Hunk](https://github.com/modem-dev/hunk) ning GitHubi, Basecampi, Cloudflare'i ja HEY CLI-d on ühe valiku kaugusel jaotises _Install > CLI_ ning [kodeerimisagendid](32-ai.md) jaotises _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) vaevalt vajab tutvustamist. See võimaldab käitada isoleeritud konteinereid ja Omarchy paigaldab kõik selle heaks toimimiseks vajaliku, sealhulgas Dockeri enda ja [Docker Compose](https://docs.docker.com/compose/)i.

Käsureal käivitad Dockerit koos `sudo`ga: `sudo docker ps`, `sudo docker compose up`. Graafilised tööriistad, mis Dockeriga suhtlevad, näiteks [Windows VM](24-windows-vm.md), küsivad vajadusel autoriseerimist.

Seda seetõttu, et vaikimisi ei kuulu sinu kasutaja `docker` rühma. See rühm on sisuliselt paroolita root: igaüks selles rühmas saab käivitada `docker run -v /:/host` ja masina üle võtta, nii et üksainus sinu kasutajana töötav petturlik skript või sõltuvus oleks muidu rootist ühe käsu kaugusel.

Kui soovid mugavust käitada Dockerit ilma `sudo`ta ja mõistad sellega kaasnevat kompromissi, luba see jaotisest _Setup > Security > Sudoless Docker_ (või käivita `omarchy setup security sudoless docker`), mis lisab sind pärast hoiatust `docker` rühma. Seejärel töötavad tavaline `docker` ja alias `d` ilma `sudo`ta.

Kohalikuks arenduseks levinud andmebaasid saad Dockeris seadistada Omarchy menüü jaotise _Install > Development > Docker DB_ abil.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) on `gh`, millega saad terminalist töötada repositooriumide, issue'de ja pull request'idega. _Setup > Git_ paigaldab selle, kui otsustad seal GitHubi sisse logida: see avab GitHubi uue tokeni lehe, kus sinu arvuti nimi ja õiged load on juba täidetud, nii et sul jääb ainult token genereerida ja see tagasi kleepida. Või paigalda see eraldi jaotisest _Install > CLI > GitHub_. Seejärel kloonib `gh repo clone org/repo` repositooriumi; selle käskude uurimiseks käivita `gh --help`.

[Lazygit](29-tuis.md#lazygit) on Giti endaga töötamiseks eelpaigaldatud.
