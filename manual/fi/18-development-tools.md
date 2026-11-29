# Kehitystyökalut

## Vaihtoehtoiset editorit

Omarchy toimitetaan uusissa asennuksissa Plain oletuseditorina ja [Neovim](https://neovim.io/) esiasennettuna, mutta jos haluat jotain hieman valtavirtaisempaa ja tutumpaa, voit avata Omarchy Menun (`Super + Space`) ja katsoa vaihtoehdot kohdasta _Install > Editor_. Siellä on listattuna VSCode, Cursor, Zed, Sublime Text, Helix, Vim ja Emacs. Jos et löydä etsimääsi, kurkkaa kohtaan _Install > Package_ ja katso, eikö se löydy Arch-paketista (ja jos ei, kokeile kohtaa _Install > AUR_ tarkistaaksesi AUR:n).

Alkuperäinen `vi`-editori on myös saatavilla suoraan paketista. Muokkaa tiedostoa päätteessä ajamalla `vi filename`.

Teeman sovitus on tarjolla kohteille `VSCode`, `Cursor`, `VSCodium` ja `Helix`.

Voit asettaa koko järjestelmän oletuseditorin kohdassa `Setup > Defaults > Editor`.

## Ympäristö

Omarchy tukee kokonaisen liudan kehitysympäristöjen käyttöönottoa Omarchy Menun (`Super + Space`) osion _Install > Development_ kautta. Sieltä löydät tietenkin kohteen _Ruby on Rails_, mutta myös kaikki kolme suurta ajoympäristöä JavaScriptille (Node.js, Bun, Deno) sekä suositut PHP-kehykset, kuten Laravel ja Symfony. Ai niin, ja mukana ovat myös Go, Rust, Python, Java, Elixir (ja Phoenix), .NET, OCaml, Zig, Clojure ja Scala. Valikoima on todella laaja!

Suurinta osaa näistä ympäristöistä hallinnoi [Mise](https://mise.jdx.dev/). Se on työkalu, jonka avulla voit asentaa ja ajaa samalla koneella useita versioita ohjelmointikielestä. Se on kuin rbenv tai rvm Rubylle tai virtualenv Pythonille, mutta se toimii monille erilaisille ympäristöille.

Asentaaksesi esimerkiksi Rubyn ajaisit komennon `mise use -g ruby`, joka sekä asentaa Rubyn että asettaa sen yleiseksi oletukseksi. Tai jos projektissasi on .ruby-version-tiedosto, voit vain ajaa komennon `mise i` kyseisen projektin juuressa.

## Esiasennetut CLI-työkalut

`uv`, Node.js ja `playwright-cli` (jotta agentit voivat ohjata selainta asennettua Chromea käyttäen) tulevat asennettuina paketteina, ja `omarchy update` pitää ne ajan tasalla muun järjestelmän mukana. [Hunk](https://github.com/modem-dev/hunk) sekä GitHub-, Basecamp-, Cloudflare- ja HEY-CLI:t ovat yhden valinnan päässä kohdassa _Install > CLI_, ja [koodausagentit](17-ai.md) kohdassa _Install > AI > CLI_.

mise hallinnoi vain niitä ajoympäristöjä, jotka otat käyttöön kohdasta _Install > Development_; Omarchy ei asenna sen kautta mitään omin päin. Päivitä ne muun Omarchyn mukana ajamalla `omarchy update`; alias `mup` päivittää vain mise-hallinnoidut työkalut. Lisää toinen työkalu omaan määritykseesi komennolla `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) tuskin esittelyjä kaipaa. Sen avulla voit ajaa eristettyjä kontteja, ja Omarchy asentaa kaiken sen hyvään ajamiseen tarvittavan, mukaan lukien itse Dockerin ja [Docker Composen](https://docs.docker.com/compose/).

Oletuksena käyttäjäsi *ei* ole `docker`-ryhmässä. Tuo ryhmä on käytännössä salasanaton root — mikä tahansa siinä oleva voi komennolla `docker run -v /:/host` ottaa koneen haltuunsa — joten yksi ainoa sinun tunnuksellasi ajettava kelmi skripti tai riippuvuus olisi muuten yhden komennon päässä rootista. Komentorivillä ajatkin Dockeria `sudo`n kanssa (`sudo docker ps`, `sudo docker compose up`), ja daemonin kanssa keskustelevat graafiset työkalut — Windows VM — pyytävät valtuutusta tarvittaessa. Jos haluat takaisin ryhmättömän käyttötavan mukavuuden ja ymmärrät siihen liittyvän kompromissin, ota se käyttöön kohdasta **Setup > Security > Sudoless Docker** (tai aja `omarchy-setup-security-sudoless-docker`), joka lisää sinut `docker`-ryhmään varoituksen jälkeen; sen jälkeen tavallinen `docker` ja alias `d` toimivat taas ilman `sudo`a.

Voit ottaa tavalliset tietokannat paikalliseen kehitykseen Dockerissa käyttöön Omarchy-valikon kohdasta _Install > Development > Docker DB_.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) on `gh`, jolla voit työskennellä repositorioiden, issueiden ja pull requestien parissa päätteestä käsin. _Setup > Git_ asentaa sen, kun valitset siellä kirjautua GitHubiin: se avaa GitHubin uuden token-sivun tietokoneesi nimi ja oikeat scopesit valmiiksi täytettyinä, joten sinun tarvitsee vain luoda token ja liittää se takaisin. Tai asenna se erikseen kohdasta _Install > CLI > GitHub_. Sitten `gh repo clone org/repo` kloonaa repositorion; tutustu sen komentoihin ajamalla `gh --help`.

[Lazygit](https://github.com/jesseduffield/lazygit) on esiasennettu itse Gitin kanssa työskentelyä varten.
