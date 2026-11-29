# Kūrimo įrankiai

## Alternatyvūs redaktoriai

Omarchy naujuose įdiegimuose pagal numatytuosius nustatymus pateikiama su Plain kaip numatytuoju redaktoriumi ir iš anksto įdiegtu [Neovim](https://neovim.io/), bet jei norite kažko šiek tiek labiau įprasto ir pažįstamo, galite paleisti Omarchy Menu (`Super + Space`) ir peržiūrėti parinktis skiltyje _Install > Editor_. Ten išvardyti VSCode, Cursor, Zed, Sublime Text, Helix, Vim ir Emacs. Jei nerasite to, ko ieškote, apsilankykite _Install > Package_ ir pažiūrėkite, ar tai nėra Arch pakete (o jei ne, pabandykite _Install > AUR_ ir patikrinkite AUR).

Originalus `vi` redaktorius taip pat pasiekiamas iš karto. Paleiskite `vi filename`, kad redaguotumėte failą terminale.

Temų derinimas siūlomas `VSCode`, `Cursor`, `VSCodium` ir `Helix`.

Visos sistemos numatytąjį redaktorių galite nustatyti skiltyje `Setup > Defaults > Editor`.

## Aplinka

Omarchy palaiko daugybės kūrimo aplinkų nustatymą per Omarchy Menu (`Super + Space`) skiltį _Install > Development_. Žinoma, rasite _Ruby on Rails_, bet ir visus tris pagrindinius JavaScript vykdymo laikus (Node.js, Bun, Deno), taip pat populiarius PHP karkasus, tokius kaip Laravel ir Symfony. O, ir dar yra Go, Rust, Python, Java, Elixir (su Phoenix), .NET, OCaml, Zig, Clojure ir Scala. Tai labai platus pasirinkimas!

Daugumą šių aplinkų tvarko [Mise](https://mise.jdx.dev/). Tai įrankis, leidžiantis įdiegti ir paleisti kelias programavimo kalbos versijas tame pačiame kompiuteryje. Tai panašu į rbenv ar rvm, skirtus Ruby, ar virtualenv, skirtą Python, bet veikia su daugybe skirtingų aplinkų.

Pavyzdžiui, norėdami įdiegti Ruby, paleistumėte `mise use -g ruby` – tai ir įdiegs Ruby, ir nustatys jį kaip visuotinį numatytąjį. Arba, jei jūsų projektas turi .ruby-version failą, galite tiesiog paleisti `mise i` to projekto šaknyje.

## Iš anksto įdiegti CLI įrankiai

`uv`, Node.js ir `playwright-cli` (kad agentai galėtų valdyti naršyklę naudodami įdiegtą Chrome) pateikiami įdiegti kaip paketai, o `omarchy update` palaiko juos atnaujintus kartu su likusia sistema. [Hunk](https://github.com/modem-dev/hunk) ir GitHub, Basecamp, Cloudflare bei HEY CLI pasiekiami vienu pasirinkimu skiltyje _Install > CLI_, o [kodavimo agentai](17-ai.md) – skiltyje _Install > AI > CLI_.

mise tvarko tik tas vykdymo aplinkas, kurias nustatėte iš _Install > Development_; Omarchy per jį pati nieko neįdiegia. Paleiskite `omarchy update`, kad atnaujintumėte jas kartu su likusia Omarchy dalimi; `mup` slapyvardis atnaujina tik mise tvarkomus įrankius. Norėdami pridėti kitą įrankį į savo konfigūraciją, naudokite `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) vargu ar reikia pristatyti. Jis leidžia paleisti izoliuotus konteinerius, o Omarchy įdiegia viską, ko reikia, kad jis gerai veiktų, įskaitant patį Docker ir [Docker Compose](https://docs.docker.com/compose/).

Pagal numatytuosius nustatymus jūsų naudotojas *nėra* `docker` grupėje. Ta grupė iš esmės yra root be slaptažodžio – bet kas, kas joje yra, gali paleisti `docker run -v /:/host` ir perimti kompiuterį – todėl vienas nesąžiningas scenarijus ar priklausomybė, veikianti jūsų vardu, priešingu atveju būtų per vieną komandą nuo root. Taigi komandinėje eilutėje Docker paleidžiate su `sudo` (`sudo docker ps`, `sudo docker compose up`), o grafiniai įrankiai, kurie bendrauja su demonu – Windows VM – paprašo autorizacijos, kai jos reikia. Jei norite susigrąžinti patogumą, kai grupės nereikia, ir suprantate kompromisą, įjunkite tai skiltyje **Setup > Security > Sudoless Docker** (arba paleiskite `omarchy-setup-security-sudoless-docker`), kuri po įspėjimo pridės jus prie `docker` grupės; tada paprastas `docker` ir `d` slapyvardis vėl veiks be `sudo`.

Įprastas duomenų bazes vietiniam kūrimui Docker galite nustatyti naudodami _Install > Development > Docker DB_ Omarchy meniu.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) yra `gh`, skirtas darbui su saugyklomis, problemomis ir pull request'ais iš terminalo. _Setup > Git_ įdiegia jį, kai ten pasirenkate prisijungti prie GitHub: atidaromas GitHub naujo žetono puslapis, kuriame jau užpildytas jūsų kompiuterio pavadinimas ir tinkamos apimtys, todėl jums tereikia sugeneruoti žetoną ir įklijuoti jį atgal. Arba įdiekite jį atskirai iš _Install > CLI > GitHub_. Tada `gh repo clone org/repo` nuklonuoja saugyklą; paleiskite `gh --help`, kad susipažintumėte su jo komandomis.

[Lazygit](https://github.com/jesseduffield/lazygit) yra iš anksto įdiegtas darbui su pačiu Git.
