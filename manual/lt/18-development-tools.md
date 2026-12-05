# Kūrimo įrankiai

## Alternatyvūs redaktoriai

Omarchy naujuose įdiegimuose pagal numatytuosius nustatymus pateikiama su Plain kaip redaktoriumi ir iš anksto įdiegta [Neovim](https://neovim.io/), bet jei norėtumėte kažko šiek tiek labiau įprasto ir pažįstamo, galite paleisti Omarchy meniu (`Super + Space`) ir peržiūrėti parinktis skiltyje _Install > Editor_. Ten išvardyti VSCode, Grok Build (anksčiau Cursor), Zed, Sublime Text, Helix, Vim ir Emacs. Jei nerandate to, ko ieškote, peržiūrėkite _Install > Package_ ir pažiūrėkite, ar jo nėra Arch pakete (o jei nėra, pabandykite _Install > AUR_ ir patikrinkite AUR).

Originalus `vi` redaktorius taip pat pasiekiamas iš karto. Paleiskite `vi filename`, kad redaguotumėte failą terminale.

Temų atitikimas siūlomas `VSCode`, `Grok Build`, `VSCodium` ir `Helix`.

Visos sistemos numatytąjį redaktorių galite nustatyti skiltyje `Setup > Defaults > Editor`.

## Aplinka

Omarchy palaiko daugybės kūrimo aplinkų nustatymą per Omarchy meniu (`Super + Space`) skiltį _Install > Development_. Žinoma, ten rasite _Ruby on Rails_, bet ir visus tris pagrindinius JavaScript vykdymo laikus (Node.js, Bun, Deno), taip pat populiarius PHP karkasus, tokius kaip Laravel ir Symfony. O taip pat yra Go, Rust, Python, Java, Elixir (su Phoenix), .NET, OCaml, Zig, Clojure ir Scala. Tai labai platus pasirinkimas!

Daugumą šių aplinkų valdo [Mise](https://mise.jdx.dev/). Tai įrankis, leidžiantis tame pačiame kompiuteryje įdiegti ir paleisti kelias programavimo kalbos versijas. Jis panašus į rbenv ar rvm, skirtus Ruby, arba virtualenv, skirtą Python, bet veikia su daugybe skirtingų aplinkų.

Norėdami įdiegti, tarkime, Ruby, paleistumėte `mise use -g ruby`, ir tai ir įdiegs Ruby, ir nustatys jį kaip visuotinį numatytąjį. Arba, jei jūsų projektas turi .ruby-version failą, galite tiesiog paleisti `mise i` to projekto šakniniame kataloge.

## Iš anksto įdiegti CLI įrankiai

`uv`, Node.js ir `playwright-cli` (skirtas agentams valdyti naršyklę naudojant įdiegtą Chrome) pateikiami įdiegti kaip paketai, o `omarchy update` juos atnaujina kartu su likusia sistema. [Hunk](https://github.com/modem-dev/hunk) ir GitHub, Basecamp, Cloudflare bei HEY CLI galima pasirinkti skiltyje _Install > CLI_, o [programavimo agentus](17-ai.md) — skiltyje _Install > AI > CLI_.

mise valdo tik tuos vykdymo laikus, kuriuos nustatėte iš _Install > Development_; Omarchy per jį pati nieko neįdiegia. Paleiskite `omarchy update`, kad atnaujintumėte juos kartu su likusia Omarchy dalimi; aliasas `mup` atnaujina tik mise valdomus įrankius. Norėdami pridėti kitą įrankį prie savo konfigūracijos, naudokite `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) vargu ar reikia pristatyti. Jis leidžia paleisti izoliuotus konteinerius, o Omarchy įdiegia viską, ko reikia, kad jis veiktų gerai, įskaitant patį Docker ir [Docker Compose](https://docs.docker.com/compose/).

Pagal numatytuosius nustatymus jūsų naudotojas *nėra* `docker` grupėje. Ta grupė iš esmės yra root be slaptažodžio — bet kas joje gali paleisti `docker run -v /:/host` ir perimti kompiuterį — todėl vienam kenkėjiškam scenarijui ar priklausomybei, veikiančiai jūsų vardu, kitaip iki root trūktų tik vienos komandos. Todėl komandinėje eilutėje Docker paleidžiate su `sudo` (`sudo docker ps`, `sudo docker compose up`), o grafiniai įrankiai, kurie bendrauja su demonu — Windows VM — prašo autorizacijos, kai jos reikia. Jei norite susigrąžinti patogumą dirbti be `sudo` ir suprantate kompromisą, įjunkite tai skiltyje **Setup > Security > Sudoless Docker** (arba paleiskite `omarchy-setup-security-sudoless-docker`), kuri po įspėjimo prideda jus prie `docker` grupės; tada paprastas `docker` ir aliasas `d` vėl veiks be `sudo`.

Įprastas duomenų bazes vietiniam kūrimui Docker galite nustatyti naudodami _Install > Development > Docker DB_ Omarchy meniu.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) yra `gh`, skirtas dirbti su saugyklomis, pranešimais apie problemas ir pull request'ais iš terminalo. _Setup > Git_ jį įdiegia, kai ten pasirenkate prisijungti prie GitHub: jis atidaro GitHub naujo tokeno puslapį, kuriame jau užpildyti jūsų kompiuterio pavadinimas ir tinkamos apimtys, todėl jums tereikia sugeneruoti tokeną ir įklijuoti jį atgal. Arba įdiekite jį atskirai iš _Install > CLI > GitHub_. Tada `gh repo clone org/repo` klonuoja saugyklą; paleiskite `gh --help`, kad peržiūrėtumėte jo komandas.

[Lazygit](https://github.com/jesseduffield/lazygit) yra iš anksto įdiegtas darbui su pačiu Git.
