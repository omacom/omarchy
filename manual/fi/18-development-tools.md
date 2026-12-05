# Kehitystyökalut

## Vaihtoehtoiset editorit

Omarchy toimitetaan niin, että Plain on oletuseditori uusissa asennuksissa ja [Neovim](https://neovim.io/) on esiasennettuna, mutta jos haluat jotain hieman valtavirtaisempaa ja tutumpaa, voit avata Omarchy Menun (`Super + Space`) ja katsoa vaihtoehdot kohdasta _Install > Editor_. Siellä on listattuna VSCode, Grok Build (entinen Cursor), Zed, Sublime Text, Helix, Vim ja Emacs. Jos et löydä etsimääsi, kurkkaa kohtaan _Install > Package_ ja katso, eikö se ole Arch-paketissa (ja jos ei ole, kokeile kohtaa _Install > AUR_ tarkistaaksesi AUR).

Alkuperäinen `vi`-editori on myös saatavilla suoraan valmiina. Aja `vi filename` muokataksesi tiedostoa päätteessä.

Teeman sovitus on tarjolla editoreille `VSCode`, `Grok Build`, `VSCodium` ja `Helix`.

Voit asettaa koko järjestelmän oletuseditorin kohdasta `Setup > Defaults > Editor`.

## Ympäristö

Omarchy tukee kokonaisen liudan kehitysympäristöjen käyttöönottoa Omarchy Menun (`Super + Space`) _Install > Development_ -osion kautta. Löydät sieltä tietenkin _Ruby on Rails_ -kehykset, mutta myös kaikki kolme suurta JavaScript-ajoympäristöä (Node.js, Bun, Deno) sekä suositut PHP-kehykset, kuten Laravel ja Symfony. Ai niin, ja tarjolla ovat myös Go, Rust, Python, Java, Elixir (Phoenixin kanssa), .NET, OCaml, Zig, Clojure ja Scala. Valikoima on todella laaja!

Suurinta osaa näistä ympäristöistä hallinnoi [Mise](https://mise.jdx.dev/). Se on työkalu, jonka avulla voit asentaa ja ajaa saman ohjelmointikielen useita versioita samalla koneella. Se on kuin rbenv tai rvm Rubylle tai virtualenv Pythonille, mutta se toimii monissa eri ympäristöissä.

Asentaaksesi esimerkiksi Rubyn ajaisit komennon `mise use -g ruby`, joka sekä asentaa Rubyn että asettaa sen globaaliksi oletukseksi. Tai jos projektissasi on .ruby-version-tiedosto, voit vain ajaa komennon `mise i` kyseisen projektin juuressa.

## Esiasennetut CLI-työkalut

`uv`, Node.js ja `playwright-cli` (jolla agentit ohjaavat selainta asennettua Chromea käyttäen) tulevat asennettuina paketteina, ja `omarchy update` pitää ne ajan tasalla muun järjestelmän mukana. [Hunk](https://github.com/modem-dev/hunk) sekä GitHub-, Basecamp-, Cloudflare- ja HEY-CLI:t ovat yhden valinnan päässä kohdassa _Install > CLI_, ja [koodausagentit](17-ai.md) kohdassa _Install > AI > CLI_.

Mise hallinnoi vain niitä ajoympäristöjä, jotka otat käyttöön kohdasta _Install > Development_; Omarchy ei asenna sen kautta mitään omin päin. Aja `omarchy update` päivittääksesi ne muun Omarchyn mukana; `mup`-alias päivittää vain Misen hallinnoimat työkalut. Lisää toinen työkalu omaan määritykseesi komennolla `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) tuskin kaipaa esittelyä. Sen avulla voit ajaa eristettyjä kontteja, ja Omarchy asentaa kaiken, mitä sen kunnolliseen ajamiseen tarvitaan, mukaan lukien itse Dockerin ja [Docker Composen](https://docs.docker.com/compose/).

Oletuksena käyttäjäsi *ei* ole `docker`-ryhmässä. Tuo ryhmä on käytännössä salasanaton root — mikä tahansa siihen kuuluva voi ajaa komennon `docker run -v /:/host` ja ottaa koneen haltuunsa — joten yksi ainoa sinun tunnuksellasi ajettava roistoskripti tai riippuvuus olisi muuten yhden komennon päässä rootista. Niinpä ajat Dockeria komentorivillä käyttäen `sudo`a (`sudo docker ps`, `sudo docker compose up`), ja daemonin kanssa keskustelevat graafiset työkalut — Windows VM — pyytävät valtuutusta silloin, kun ne sitä tarvitsevat. Jos haluat ryhmättömän käytön mukavuuden takaisin ja ymmärrät kompromissin, ota se käyttöön kohdasta **Setup > Security > Sudoless Docker** (tai aja `omarchy-setup-security-sudoless-docker`), joka lisää sinut varoituksen jälkeen `docker`-ryhmään; sen jälkeen tavallinen `docker` ja `d`-alias toimivat taas ilman `sudo`a.

Voit ottaa yleiset tietokannat paikalliseen kehitykseen Dockerissa käyttöön Omarchy-valikon kohdasta _Install > Development > Docker DB_.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) on `gh`, jolla työskentelet repojen, issueiden ja pull requestien kanssa päätteestä käsin. _Setup > Git_ asentaa sen, kun valitset siellä GitHubiin kirjautumisen: se avaa GitHubin uuden token-sivun, jossa tietokoneesi nimi ja oikeat scopet on täytetty valmiiksi, joten sinun tarvitsee vain luoda token ja liittää se takaisin. Tai asenna se erikseen kohdasta _Install > CLI > GitHub_. Sitten `gh repo clone org/repo` kloonaa repon; aja `gh --help` tutkiaksesi sen komentoja.

[Lazygit](https://github.com/jesseduffield/lazygit) on esiasennettuna itse Gitin kanssa työskentelyä varten.
