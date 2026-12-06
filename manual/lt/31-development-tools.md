# Kūrimo įrankiai

Omarchy sukurta programavimui. Šiame skyriuje aprašomi redaktoriai, kalbų aplinkos, Docker ir Git įrankiai, kurie arba jau įdiegti, arba pasiekiami vienu pasirinkimu Omarchy meniu.

## Alternatyvūs redaktoriai

Omarchy naujuose įdiegimuose kaip numatytąjį redaktorių pateikia [Plain](20-guis.md#plain) ir iš anksto įdiegtą [Neovim](30-neovim.md), bet jei norite kažko įprastesnio ir pažįstamesnio, atidarykite Omarchy meniu (`Super + Space`) ir peržiūrėkite parinktis skiltyje _Įdiegti > Redaktorius_: VSCode, Grok Build (anksčiau Cursor), Zed, Sublime Text, Helix, Vim ir Emacs.

Jei nerandate to, ko ieškote, patikrinkite _Įdiegti > Paketas_, ar tam yra Arch paketas, o jei ne, pabandykite _Įdiegti > AUR_ ir patikrinkite AUR – Arch vartotojų bendruomenės sukurtų paketų saugyklą. Žr. [kitus paketus](17-other-packages.md).

Originalusis `vi` redaktorius taip pat pasiekiamas iš karto. Paleiskite `vi filename`, kad redaguotumėte failą terminale.

Temų atitikimas siūlomas `VSCode`, `Grok Build`, `VSCodium` ir `Helix`.

Visos sistemos numatytąjį redaktorių galite nustatyti skiltyje _Sąranka > Numatytieji > Redaktorius_.

## Aplinka

Omarchy palaiko daugybės kūrimo aplinkų sąranką per Omarchy meniu (`Super + Space`) skiltį _Įdiegti > Kūrimas_. Žinoma, rasite _Ruby on Rails_, bet ir visas tris pagrindines JavaScript vykdymo aplinkas (Node.js, Bun, Deno), taip pat populiarius PHP karkasus, tokius kaip Laravel ir Symfony. O taip, dar yra Go, Rust, Python, Java, Elixir (su Phoenix), .NET, OCaml, Zig, Clojure ir Scala. Tai labai platus pasirinkimas!

Didžiąją dalį šių aplinkų valdo [Mise](https://mise.jdx.dev/). Tai įrankis, leidžiantis viename kompiuteryje įdiegti ir naudoti kelias programavimo kalbos versijas. Tai tarsi rbenv ar rvm, skirti Ruby, arba virtualenv, skirtas Python, tik jis veikia su daugybe skirtingų aplinkų.

Norėdami patys įdiegti, tarkime, Ruby, paleistumėte `mise use -g ruby` – tai ir įdiegs Ruby, ir nustatys ją kaip visuotinai numatytąją. Arba, jei jūsų projektas turi `.ruby-version` failą, galite tiesiog paleisti `mise i` to projekto šakniniame kataloge.

Mise valdo tik tas vykdymo aplinkas, kurias nustatote per _Įdiegti > Kūrimas_ arba patys su `mise use`; Omarchy per ją pati nieko neįdiegia. `omarchy update` jas atnaujina kartu su likusia Omarchy dalimi, o `mup` trumpinys atnaujina tik Mise valdomus įrankius.

## Iš anksto įdiegti CLI įrankiai

`uv`, Node.js ir `playwright-cli` (kad agentai galėtų valdyti naršyklę naudodami įdiegtą Chrome) įdiegiami kaip paketai, o `omarchy update` juos nuolat atnaujina kartu su likusia sistema. [Hunk](https://github.com/modem-dev/hunk) bei GitHub, Basecamp, Cloudflare ir HEY CLI pasiekiami vienu pasirinkimu skiltyje _Įdiegti > CLI_, o [kodavimo agentai](32-ai.md) – skiltyje _Įdiegti > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) vargu ar reikia pristatyti. Jis leidžia leisti izoliuotus konteinerius, o Omarchy įdiegia viską, ko reikia, kad jis gerai veiktų, įskaitant patį Docker ir [Docker Compose](https://docs.docker.com/compose/).

Komandinėje eilutėje Docker naudojate su `sudo`: `sudo docker ps`, `sudo docker compose up`. Grafiniai įrankiai, bendraujantys su Docker, pavyzdžiui, [Windows VM](24-windows-vm.md), paprašo leidimo, kai jo prireikia.

Taip yra todėl, kad pagal numatymą jūsų vartotojas *nėra* `docker` grupėje. Ta grupė iš esmės yra root be slaptažodžio: bet kas, kas joje yra, gali paleisti `docker run -v /:/host` ir perimti kompiuterį, todėl vienas nepatikimas scenarijus ar priklausomybė, veikianti jūsų vardu, kitaip būtų per vieną komandą nuo root.

Jei norite patogumo naudoti Docker be `sudo` ir suprantate kompromisą, įjunkite tai skiltyje _Sąranka > Sauga > Docker be sudo_ (arba paleiskite `omarchy setup security sudoless docker`) – tai po įspėjimo įtrauks jus į `docker` grupę. Tada paprastas `docker` ir `d` trumpinys veiks be `sudo`.

Įprastas duomenų bazes vietiniam kūrimui Docker galite susidiegti per Omarchy meniu skiltį _Įdiegti > Kūrimas > Docker DB_.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) – tai `gh`, skirtas dirbti su saugyklomis, issues ir pull requests iš terminalo. _Sąranka > Git_ jį įdiegia, kai ten nusprendžiate prisijungti prie GitHub: atidaromas GitHub naujo prieigos rakto puslapis, kuriame jau įrašytas jūsų kompiuterio pavadinimas ir reikiamos teisės, todėl jums tereikia sugeneruoti prieigos raktą ir įklijuoti jį atgal. Arba įdiekite jį atskirai per _Įdiegti > CLI > GitHub_. Tada `gh repo clone org/repo` klonuoja saugyklą; paleiskite `gh --help`, kad peržiūrėtumėte jo komandas.

[Lazygit](29-tuis.md#lazygit) iš anksto įdiegtas darbui su pačiu Git.
