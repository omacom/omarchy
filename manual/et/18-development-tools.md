# Arendustööriistad

## Alternatiivsed redaktorid

Omarchy tarnitakse uutel paigaldustel vaikeredaktorina Plainiga ja eelpaigaldatud [Neovim](https://neovim.io/), aga kui soovid midagi veidi tavapärasemat ja tuttavamat, saad käivitada Omarchy menüü (`Super + Space`) ja vaadata valikuid jaotises _Paigalda > Redaktor_. Seal on loetletud VSCode, Grok Build (varem Cursor), Zed, Sublime Text, Helix, Vim ja Emacs. Kui sa ei leia otsitavat, vaata jaotist _Paigalda > Pakett_ ja kontrolli, kas see pole mõnes Archi paketis (ja kui ei ole, proovi jaotist _Paigalda > AUR_, et kontrollida AUR-i).

Algne `vi` redaktor on samuti kohe olemas. Käivita faili terminalis redigeerimiseks `vi filename`.

Teemade sobitamist pakutakse `VSCode`, `Grok Build`, `VSCodium` ja `Helix` jaoks.

Süsteemiülese vaikeredaktori saad määrata jaotises `Seadistamine > Vaikeväärtused > Redaktor`.

## Keskkond

Omarchy toetab tervet hulka arenduskeskkondade seadistamist Omarchy menüü (`Super + Space`) jaotise _Paigalda > Arendus_ kaudu. Sealt leiad loomulikult _Ruby on Rails_, aga ka kõik kolm peamist JavaScripti käituskeskkonda (Node.js, Bun, Deno), samuti populaarsed PHP raamistikud nagu Laravel ja Symfony. Ah jaa, seal on ka Go, Rust, Python, Java, Elixir (koos Phoenixiga), .NET, OCaml, Zig, Clojure ja Scala. On ikka väga lai valik!

Enamikku neist keskkondadest haldab [Mise](https://mise.jdx.dev/). See on tööriist, mis võimaldab sul samasse masinasse paigaldada ja käitada programmeerimiskeele mitut versiooni. See on nagu rbenv või rvm Ruby jaoks või virtualenv Pythoni jaoks, aga töötab paljude erinevate keskkondadega.

Näiteks Ruby paigaldamiseks käivitaksid `mise use -g ruby`, mis nii paigaldab Ruby kui ka määrab selle globaalseks vaikeväärtuseks. Või kui sinu projektil on .ruby-version fail, saad lihtsalt käivitada selle projekti juurkaustas `mise i`.

## Eelpaigaldatud CLI tööriistad

`uv`, Node.js ja `playwright-cli` (et agendid saaksid juhtida brauserit, kasutades paigaldatud Chrome'i) on paigaldatud pakettidena ja `omarchy update` hoiab need ajakohasena koos ülejäänud süsteemiga. [Hunk](https://github.com/modem-dev/hunk) ning GitHubi, Basecampi, Cloudflare'i ja HEY CLI-d on ühe valiku kaugusel jaotises _Paigalda > CLI_ ja [kodeerimisagendid](17-ai.md) jaotises _Paigalda > AI > CLI_.

mise haldab ainult käituskeskkondi, mille seadistad jaotisest _Paigalda > Arendus_; Omarchy ei paigalda selle kaudu omal algatusel midagi. Käivita nende värskendamiseks koos ülejäänud Omarchyga `omarchy update`; alias `mup` värskendab ainult mise hallatavaid tööriistu. Teise tööriista lisamiseks oma konfiguratsiooni kasuta käsku `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) ei vaja peaaegu mingit tutvustust. See võimaldab sul käitada isoleeritud konteinereid ja Omarchy paigaldab kõik selle heaks toimimiseks vajaliku, sealhulgas Dockeri enda ja [Docker Compose](https://docs.docker.com/compose/).

Vaikimisi ei kuulu sinu kasutaja *mitte* `docker` rühma. See rühm on sisuliselt paroolita root — igaüks selles saab käivitada `docker run -v /:/host` ja masina üle võtta — nii et üksainus petturlik skript või sinuna töötav sõltuvus oleks muidu rootist ühe käsu kaugusel. Seega käivitad käsureal Dockerit `sudo` abil (`sudo docker ps`, `sudo docker compose up`) ja graafilised tööriistad, mis deemoniga suhtlevad — Windows VM —, küsivad vajadusel autoriseerimist. Kui soovid rühmata seadistuse mugavust tagasi ja mõistad kompromissi, luba see jaotisest **Seadistamine > Turvalisus > Sudoless Docker** (või käivita `omarchy-setup-security-sudoless-docker`), mis lisab sind pärast hoiatust `docker` rühma; siis töötavad tavaline `docker` ja alias `d` jälle ilma `sudo`ta.

Saad seadistada levinud andmebaasid kohalikuks arenduseks Dockeris, kasutades Omarchy menüü jaotist _Paigalda > Arendus > Docker DB_.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) on `gh` repositooriumide, issue'de ja pull request'idega terminalist töötamiseks. _Seadistamine > Git_ paigaldab selle, kui otsustad seal GitHubi sisse logida: see avab GitHubi uue tokeni lehe, kus sinu arvuti nimi ja õiged õigused on juba täidetud, nii et sul jääb ainult token genereerida ja tagasi kleepida. Või paigalda see eraldi jaotisest _Paigalda > CLI > GitHub_. Seejärel kloonib `gh repo clone org/repo` repositooriumi; selle käskude uurimiseks käivita `gh --help`.

[Lazygit](https://github.com/jesseduffield/lazygit) on eelpaigaldatud Gitiga töötamiseks.
