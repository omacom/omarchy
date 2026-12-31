# Kehitystyökalut

Omarchy on tehty ohjelmointia varten. Tässä luvussa käsitellään editorit, kieliyympäristöt, Docker ja Git-työkalut, jotka ovat joko jo asennettuina tai yhden valinnan päässä Omarchy-valikossa.

## Vaihtoehtoiset editorit

Omarchyn mukana tulee [Plain](20-guis.md#plain) oletuseditorina uusissa asennuksissa ja [Neovim](30-neovim.md) esiasennettuna, mutta jos haluat jotain hieman valtavirtaisempaa ja tutumpaa, avaa Omarchy-valikko (`Super + Space`) ja katso vaihtoehdot kohdasta _Asenna > Editori_: VSCode, Grok Build (aiemmin Cursor), Zed, Sublime Text, Helix, Vim ja Emacs.

Jos et löydä etsimääsi, tarkista kohdasta _Asenna > Paketti_, onko sille olemassa Arch-pakettia, ja jos ei ole, kokeile kohtaa _Asenna > AUR_ tarkistaaksesi AUR:n, Arch User Repositoryn eli yhteisön tekemien pakettien arkiston. Katso [muut paketit](17-other-packages.md).

Alkuperäinen `vi`-editori on myös saatavilla suoraan valmiina. Suorita `vi filename` muokataksesi tiedostoa päätteessä.

Teeman yhteensovitus on tarjolla ohjelmille `VSCode`, `Grok Build`, `VSCodium` ja `Helix`.

Voit asettaa järjestelmänlaajuisen oletuseditorin kohdassa _Asetukset > Oletukset > Editori_.

## Ympäristö

Omarchy tukee kokonaisen joukon kehitysympäristöjen käyttöönottoa Omarchy-valikon kohdan _Asenna > Kehitys_ kautta (`Super + Space`). Löydät sieltä tietenkin _Ruby on Railsin_, mutta myös kaikki kolme suurta JavaScript-ajoympäristöä (Node.js, Bun, Deno) sekä suosittuja PHP-kehyksiä kuten Laravel ja Symfony. Ai niin, ja tarjolla ovat myös Go, Rust, Python, Java, Elixir (Phoenixin kanssa), .NET, OCaml, Zig, Clojure ja Scala. Valikoima on todella laaja!

Suurinta osaa näistä ympäristöistä hallinnoi [Mise](https://mise.jdx.dev/). Se on työkalu, jonka avulla voit asentaa ja käyttää useita ohjelmointikielen versioita samalla koneella. Se on kuin rbenv tai rvm Rubylle tai virtualenv Pythonille, mutta se toimii monille eri ympäristöille.

Asentaaksesi esimerkiksi Rubyn itse suoritat komennon `mise use -g ruby`, joka sekä asentaa Rubyn että asettaa sen maailmanlaajuiseksi oletukseksi. Tai jos projektissasi on `.ruby-version`-tiedosto, voit vain suorittaa komennon `mise i` kyseisen projektin juuressa.

Mise hallinnoi vain niitä ajoympäristöjä, jotka otat käyttöön kohdasta _Asenna > Kehitys_ tai itse komennolla `mise use`; Omarchy ei asenna sen kautta mitään omin päin. `omarchy update` päivittää ne muun Omarchyn mukana, ja aliaskomento `mup` päivittää vain Misen hallinnoimat työkalut.

## Esiasennetut CLI-työkalut

`uv`, Node.js ja `playwright-cli` (jotta agentit voivat ohjata selainta asennettua Chromea käyttäen) tulevat asennettuina paketteina, ja `omarchy update` pitää ne ajan tasalla muun järjestelmän mukana. [Hunk](https://github.com/modem-dev/hunk) sekä GitHub-, Basecamp-, Cloudflare- ja HEY-CLI:t ovat yhden valinnan päässä kohdassa _Asenna > CLI_, ja [koodausagentit](32-ai.md) kohdassa _Asenna > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) ei juuri esittelyjä kaipaa. Sen avulla voit ajaa eristettyjä kontteja, ja Omarchy asentaa kaiken sen hyvään käyttöön tarvittavan, mukaan lukien itse Dockerin ja [Docker Composen](https://docs.docker.com/compose/).

Komentorivillä ajat Dockeria `sudo`-komennolla: `sudo docker ps`, `sudo docker compose up`. Dockerin kanssa keskustelevat graafiset työkalut, kuten [Windows VM](24-windows-vm.md), pyytävät valtuutusta tarvittaessa.

Tämä johtuu siitä, että käyttäjäsi ei oletuksena kuulu `docker`-ryhmään. Tämä ryhmä on käytännössä salasanaton root: kuka tahansa siihen kuuluva voi ajaa komennon `docker run -v /:/host` ja ottaa koneen haltuunsa, joten yksi sinun oikeuksillasi ajettava kelmi skripti tai riippuvuus olisi muuten vain yhden komennon päässä root-oikeuksista.

Jos haluat mukavuussyistä ajaa Dockeria ilman `sudo`-komentoa ja ymmärrät kompromissin, ota se käyttöön kohdassa _Asetukset > Tietoturva > Sudoless Docker_ (tai suorita `omarchy security sudoless docker`), joka lisää sinut varoituksen jälkeen `docker`-ryhmään. Silloin pelkkä `docker` ja alias `d` toimivat ilman `sudo`-komentoa.

Voit ottaa käyttöön yleiset tietokannat paikallista kehitystä varten Dockerissa Omarchy-valikon kohdassa _Asenna > Kehitys > Docker DB_.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) on `gh`, jolla työskentelet repositoryjen, issueiden ja pull requestien kanssa päätteestä. _Asetukset > Git_ asentaa sen, kun valitset siellä kirjautumisen GitHubiin: se avaa GitHubin uuden token-sivun tietokoneesi nimi ja oikeat käyttöoikeusalueet valmiiksi täytettyinä, joten sinun tarvitsee vain luoda token ja liittää se takaisin. Tai asenna se erikseen kohdasta _Asenna > CLI > GitHub_. Sitten `gh repo clone org/repo` kloonaa repositoryn; suorita `gh --help` tutkiaksesi sen komentoja.

[Lazygit](29-tuis.md#lazygit) on esiasennettu itse Gitin kanssa työskentelyä varten.
