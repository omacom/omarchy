# Kehitystyökalut

Omarchy on tehty ohjelmointia varten. Tässä luvussa käydään läpi editorit, kieliyympäristöt, Docker ja Git-työkalut, jotka ovat joko jo asennettuina tai yhden valinnan päässä Omarchy-valikossa.

## Vaihtoehtoiset editorit

Omarchyn mukana tulee [Plain](20-guis.md#plain) oletuseditorina uusissa asennuksissa ja [Neovim](30-neovim.md) esiasennettuna, mutta jos haluat jotain hieman valtavirtaisempaa ja tutumpaa, avaa Omarchy-valikko (`Super + Space`) ja katso vaihtoehdot kohdasta _Install > Editor_: VSCode, Grok Build (aiemmin Cursor), Zed, Sublime Text, Helix, Vim ja Emacs.

Jos et löydä etsimääsi, tarkista kohdasta _Install > Package_, onko sille olemassa Arch-pakettia, ja jos ei ole, kokeile kohtaa _Install > AUR_ ja tarkista AUR, yhteisön tekemien pakettien Arch User Repository. Katso [muut paketit](17-other-packages.md).

Alkuperäinen `vi`-editori on myös saatavilla suoraan valmiina. Muokkaa tiedostoa päätteessä komennolla `vi filename`.

Teeman täsmäytystä tarjotaan ohjelmille `VSCode`, `Grok Build`, `VSCodium` ja `Helix`.

Voit asettaa koko järjestelmän oletuseditorin kohdassa _Setup > Defaults > Editor_.

## Ympäristö

Omarchy tukee kokonaisen liudan kehitysympäristöjen käyttöönottoa Omarchy-valikon (`Super + Space`) osion _Install > Development_ kautta. Sieltä löytyy tietenkin _Ruby on Rails_, mutta myös kaikki kolme tärkeintä JavaScript-ajoympäristöä (Node.js, Bun, Deno) sekä suositut PHP-kehykset, kuten Laravel ja Symfony. Ai niin, ja mukana ovat myös Go, Rust, Python, Java, Elixir (sekä Phoenix), .NET, OCaml, Zig, Clojure ja Scala. Valikoima on todella laaja!

Suurinta osaa näistä ympäristöistä hallitaan [Mise](https://mise.jdx.dev/)-työkalulla. Se on työkalu, jolla voit asentaa ja ajaa samalla koneella useita versioita samasta ohjelmointikielestä. Se on kuin rbenv tai rvm Rubylle tai virtualenv Pythonille, mutta se toimii monille eri ympäristöille.

Jos haluat asentaa esimerkiksi Rubyn itse, aja `mise use -g ruby`, joka sekä asentaa Rubyn että asettaa sen yleiseksi oletukseksi. Tai jos projektissasi on `.ruby-version`-tiedosto, voit vain ajaa komennon `mise i` kyseisen projektin juuressa.

Mise hallitsee vain niitä ajoympäristöjä, jotka otat käyttöön kohdasta _Install > Development_ tai itse komennolla `mise use`; Omarchy ei asenna sen kautta mitään omin päin. `omarchy update` päivittää ne muun Omarchyn mukana, ja `mup`-alias päivittää vain Misen hallitsemat työkalut.

## Esiasennetut CLI-työkalut

`uv`, Node.js ja `playwright-cli` (agenteille selaimen ohjaamiseen asennettua Chromea käyttäen) tulevat asennettuina paketteina, ja `omarchy update` pitää ne ajan tasalla muun järjestelmän mukana. [Hunk](https://github.com/modem-dev/hunk) sekä GitHub-, Basecamp-, Cloudflare- ja HEY-CLI:t ovat yhden valinnan päässä kohdassa _Install > CLI_, ja [koodausagentit](32-ai.md) kohdassa _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) tuskin kaipaa esittelyä. Sen avulla voit ajaa eristettyjä kontteja, ja Omarchy asentaa kaiken sen hyvään ajamiseen tarvittavan, itse Dockerin ja [Docker Compose](https://docs.docker.com/compose/) mukaan lukien.

Komentorivillä ajat Dockeria `sudo`-komennolla: `sudo docker ps`, `sudo docker compose up`. Graafiset työkalut, jotka keskustelevat Dockerin kanssa, kuten [Windows VM](24-windows-vm.md), pyytävät valtuutusta tarvittaessa.

Tämä johtuu siitä, että käyttäjäsi *ei* oletuksena kuulu `docker`-ryhmään. Kyseinen ryhmä on käytännössä salasanaton root: kaikki siihen kuuluvat voivat ajaa komennon `docker run -v /:/host` ja ottaa koneen haltuunsa, joten yksittäinen sinun tunnuksellasi ajettava roistoskripti tai riippuvuus olisi muuten yhden komennon päässä root-oikeuksista.

Jos haluat sen kätevyyden, että Dockeria voi ajaa ilman `sudo`-komentoa, ja ymmärrät kompromissin, ota se käyttöön kohdasta _Setup > Security > Sudoless Docker_ (tai aja `omarchy setup security sudoless docker`), joka lisää sinut `docker`-ryhmään varoituksen jälkeen. Silloin pelkkä `docker` ja `d`-alias toimivat ilman `sudo`-komentoa.

Voit ottaa yleiset tietokannat paikallista kehitystä varten käyttöön Dockerissa Omarchy-valikon kohdasta _Install > Development > Docker DB_.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) on `gh`, jolla työskentelet repositorioiden, issueiden ja pull requestien kanssa päätteestä käsin. _Setup > Git_ asentaa sen, kun valitset siellä kirjautumisen GitHubiin: se avaa GitHubin uuden token-sivun, johon tietokoneesi nimi ja oikeat käyttöoikeuslaajuudet on täytetty valmiiksi, joten sinun tarvitsee vain luoda token ja liittää se takaisin. Tai asenna se erikseen kohdasta _Install > CLI > GitHub_. Sitten `gh repo clone org/repo` kloonaa repositorion; tutustu sen komentoihin komennolla `gh --help`.

[Lazygit](29-tuis.md#lazygit) on esiasennettu itse Gitin kanssa työskentelyä varten.
