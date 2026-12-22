# Programavimo įrankiai

Omarchy sukurta programavimui. Šiame skyriuje aptariami redaktoriai, kalbų aplinkos, Docker ir Git įrankiai, kurie arba jau įdiegti, arba pasiekiami vienu pasirinkimu Omarchy meniu.

## Alternatyvūs redaktoriai

Omarchy naujuose diegimuose kaip numatytasis redaktorius pateikiamas [Plain](20-guis.md#plain), taip pat iš anksto įdiegtas [Neovim](30-neovim.md), tačiau jei norėtumėte kažko šiek tiek įprastesnio ir pažįstamesnio, atverkite Omarchy meniu (`Super + Space`) ir peržiūrėkite parinktis skiltyje _Install > Editor_: VSCode, Grok Build (anksčiau Cursor), Zed, Sublime Text, Helix, Vim ir Emacs.

Jei nerandate to, ko ieškote, skiltyje _Install > Package_ patikrinkite, ar tam yra Arch paketas, o jei ne, skiltyje _Install > AUR_ pabandykite patikrinti AUR – Arch vartotojų saugyklą su bendruomenės kuriamais paketais. Žr. [kiti paketai](17-other-packages.md).

Originalus `vi` redaktorius taip pat pasiekiamas iš karto. Paleiskite `vi filename`, kad redaguotumėte failą terminale.

Temų suderinimas siūlomas `VSCode`, `Grok Build`, `VSCodium` ir `Helix`.

Visos sistemos numatytąjį redaktorių galite nustatyti skiltyje _Setup > Defaults > Editor_.

## Kūrimo aplinkos

Omarchy leidžia susikonfigūruoti daugybę įvairių kūrimo aplinkų per Omarchy meniu (`Super + Space`) skiltį _Install > Development_. Žinoma, ten rasite _Ruby on Rails_, taip pat visus tris pagrindinius JavaScript vykdymo įrankius (Node.js, Bun, Deno) bei populiarius PHP karkasus, tokius kaip Laravel ir Symfony. O taip, dar yra Go, Rust, Python, Java, Elixir (su Phoenix), .NET, OCaml, Zig, Clojure ir Scala. Pasirinkimas tikrai labai platus!

Daugumą šių aplinkų tvarko [Mise](https://mise.jdx.dev/). Tai įrankis, leidžiantis įdiegti ir paleisti kelias programavimo kalbos versijas tame pačiame kompiuteryje. Tai panašu į rbenv ar rvm, skirtus Ruby, ar virtualenv, skirtą Python, tačiau veikia su daugybe skirtingų aplinkų.

Norėdami patys įdiegti, tarkime, Ruby, paleistumėte `mise use -g ruby` – taip ir įdiegsite Ruby, ir nustatysite ją kaip visuotinai numatytąją. Arba, jei jūsų projektas turi `.ruby-version` failą, to projekto šakniniame kataloge galite tiesiog paleisti `mise i`.

Mise tvarko tik tas vykdymo aplinkas, kurias susikonfigūruojate skiltyje _Install > Development_ arba patys su `mise use`; Omarchy per jį pati nieko nediegia. `omarchy update` jas atnaujina kartu su likusia Omarchy dalimi, o slapyvardis `mup` atnaujina tik Mise tvarkomus įrankius.

## Iš anksto įdiegti CLI įrankiai

`uv`, Node.js ir `playwright-cli` (skirtas agentams valdyti naršyklę naudojant įdiegtą Chrome) pateikiami kaip įdiegti paketai, o `omarchy update` juos atnaujina kartu su likusia sistema. [Hunk](https://github.com/modem-dev/hunk) bei GitHub, Basecamp, Cloudflare ir HEY CLI galima pasirinkti skiltyje _Install > CLI_, o [programavimo agentus](32-ai.md) – skiltyje _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) vargu ar reikia pristatyti. Jis leidžia paleisti izoliuotus konteinerius, o Omarchy įdiegia viską, ko reikia, kad jis veiktų gerai, įskaitant patį Docker ir [Docker Compose](https://docs.docker.com/compose/).

Komandinėje eilutėje Docker paleidžiate su `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafiniai įrankiai, bendraujantys su Docker, pavyzdžiui, [Windows VM](24-windows-vm.md), paprašo autorizacijos, kai jos reikia.

Taip yra todėl, kad pagal numatytuosius nustatymus jūsų vartotojas *nėra* `docker` grupėje. Ta grupė iš esmės yra root be slaptažodžio: bet kas joje gali paleisti `docker run -v /:/host` ir perimti kompiuterį, todėl vienas kenksmingas scenarijus ar priklausomybė, veikianti jūsų vardu, priešingu atveju būtų per vieną komandą nuo root.

Jei norite patogumo paleisti Docker be `sudo` ir suprantate šį kompromisą, įjunkite tai skiltyje _Setup > Security > Sudoless Docker_ (arba paleiskite `omarchy security sudoless docker`) – po įspėjimo būsite įtraukti į `docker` grupę. Tuomet paprastas `docker` ir slapyvardis `d` veiks be `sudo`.

Įprastas duomenų bazes vietiniam kūrimui Docker galite susikonfigūruoti Omarchy meniu skiltyje _Install > Development > Docker DB_.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) yra `gh`, skirtas dirbti su saugyklomis, problemomis ir pull request užklausomis iš terminalo. Skiltis _Setup > Git_ jį įdiegia, kai ten nusprendžiate prisijungti prie GitHub: atveriamas GitHub naujo prieigos rakto puslapis, kuriame jau įrašytas jūsų kompiuterio pavadinimas ir tinkamos teisės, todėl jums tereikia sugeneruoti prieigos raktą ir įklijuoti jį atgal. Arba įdiekite jį atskirai skiltyje _Install > CLI > GitHub_. Tuomet `gh repo clone org/repo` klonuoja saugyklą; paleiskite `gh --help`, kad susipažintumėte su jo komandomis.

[Lazygit](29-tuis.md#lazygit) iš anksto įdiegtas darbui su pačiu Git.
