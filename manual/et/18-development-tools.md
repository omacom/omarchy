# Arendustööriistad

## Alternatiivsed redaktorid

Omarchy tuleb uutel installidel vaikimisi redaktorina Plainiga ja [Neovim](https://neovim.io/) on eelinstallitud, kuid kui tahad midagi veidi tavapärasemat ja tuttavamat, võid käivitada Omarchy Menu (`Super + Space`) ja vaadata valikuid jaotises _Install > Editor_. Meil on seal loetletud VSCode, Cursor, Zed, Sublime Text, Helix, Vim ja Emacs. Kui sa ei leia, mida otsid, vaata jaotist _Install > Package_ ja kontrolli, kas see pole mõnes Archi paketis (ja kui ei ole, proovi jaotist _Install > AUR_, et kontrollida AURi).

Algne `vi` redaktor on samuti kohe kasutusvalmis. Faili terminalis muutmiseks käivita `vi filename`.

Teemade sobitamist pakutakse redaktoritele `VSCode`, `Cursor`, `VSCodium` ja `Helix`.

Süsteemiülese vaikimisi redaktori saad määrata jaotises `Setup > Defaults > Editor`.

## Keskkond

Omarchy toetab terve hulga arenduskeskkondade seadistamist Omarchy Menu (`Super + Space`) jaotise _Install > Development_ kaudu. Leiad sealt muidugi _Ruby on Rails_i, aga ka kõik kolm peamist JavaScripti käituskeskkonda (Node.js, Bun, Deno), samuti populaarsed PHP raamistikud nagu Laravel ja Symfony. Oh, ja seal on ka Go, Rust, Python, Java, Elixir (koos Phoenixiga), .NET, OCaml, Zig, Clojure ja Scala. See on väga lai valik!

Enamikku neist keskkondadest haldab [Mise](https://mise.jdx.dev/). See on tööriist, mis võimaldab sul installida ja käitada samal masinal programmeerimiskeele mitut versiooni. See on nagu rbenv või rvm Ruby jaoks või virtualenv Pythoni jaoks, kuid see töötab paljude erinevate keskkondadega.

Näiteks Ruby installimiseks käivitaksid `mise use -g ruby`, mis nii installib Ruby kui ka määrab selle globaalseks vaikeseadeks. Või kui sinu projektil on .ruby-version fail, võid lihtsalt käivitada selle projekti juurkaustas käsu `mise i`.

## Eelinstallitud CLI tööriistad

`uv`, Node.js ja `playwright-cli` (et agendid saaksid brauserit juhtida, kasutades installitud Chrome'i) tulevad installitud pakettidena ja `omarchy update` hoiab neid koos ülejäänud süsteemiga ajakohasena. [Hunk](https://github.com/modem-dev/hunk) ning GitHubi, Basecampi, Cloudflare'i ja HEY CLI-d on ühe valiku kaugusel jaotises _Install > CLI_ ning [kodeerimisagendid](17-ai.md) jaotises _Install > AI > CLI_.

mise haldab ainult neid käituskeskkondi, mille seadistad jaotisest _Install > Development_; Omarchy ei installi selle kaudu omal käel midagi. Nende värskendamiseks koos ülejäänud Omarchyga käivita `omarchy update`; alias `mup` värskendab ainult mise hallatavaid tööriistu. Teise tööriista lisamiseks oma konfiguratsiooni kasuta käsku `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) ei vaja peaaegu mingit tutvustust. See võimaldab sul käitada isoleeritud konteinereid ja Omarchy installib kõik, mis on vajalik selle heaks toimimiseks, sealhulgas Dockeri enda ja [Docker Compose'i](https://docs.docker.com/compose/).

Vaikimisi ei kuulu sinu kasutaja `docker` rühma. See rühm on sisuliselt paroolita root — igaüks selles saab käivitada `docker run -v /:/host` ja masina üle võtta — nii et üksainus sinu nimel töötav petturlik skript või sõltuvus oleks muidu ühe käsu kaugusel rootist. Nii et käsureal käitad Dockerit koos `sudo`ga (`sudo docker ps`, `sudo docker compose up`) ja graafilised tööriistad, mis deemoniga suhtlevad — Windows VM —, küsivad vajadusel autoriseerimist. Kui tahad rühmadeta seadistuse mugavust tagasi ja mõistad kompromissi, luba see jaotisest **Setup > Security > Sudoless Docker** (või käivita `omarchy-setup-security-sudoless-docker`), mis lisab sind pärast hoiatust `docker` rühma; siis töötavad tavaline `docker` ja alias `d` taas ilma `sudo`ta.

Kohaliku arenduse jaoks levinud andmebaasid saad Dockeris seadistada Omarchy menüü jaotise _Install > Development > Docker DB_ abil.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) on `gh`, et töötada terminalist repositooriumide, issue'de ja pull request'idega. _Setup > Git_ installib selle, kui valid seal GitHubi sisse logida: see avab GitHubi uue tokeni lehe, kus on sinu arvuti nimi ja õiged load juba täidetud, nii et sul jääb vaid token genereerida ja tagasi kleepida. Või installi see eraldi jaotisest _Install > CLI > GitHub_. Seejärel kloonib `gh repo clone org/repo` repositooriumi; selle käskude uurimiseks käivita `gh --help`.

[Lazygit](https://github.com/jesseduffield/lazygit) on eelinstallitud, et töötada Giti endaga.
