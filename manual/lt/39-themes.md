# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy pateikiama su dvidešimt trimis gražiomis temomis. Jas galite pasirinkti per _Išvaizda > Tema_ Omarchy meniu (`Super + Space`) arba pereiti tiesiai prie temų parinkiklio naudodami `Super + Ctrl + T`.

Kiekviena tema formuoja darbalaukio, terminalo, Neovim, Activity Monitor (btop), jūsų naršyklės (Chrome, Chromium, Edge arba Brave) ir visos Omarchy aplinkos stilių: viršutinę juostą, meniu, pranešimus, garso ir ryškumo iššokančius langus bei užrakinimo ekraną. Obsidian programoje Omarchy temą turite rankiniu būdu pasirinkti per _Išvaizda > Temos_ programos viduje.

Temos turi foninių vaizdų rinkinį, iš kurio galite rinktis naudodami `Super + Ctrl + W`. Žr. [fonai](40-backgrounds.md), jei norite pridėti savo.

Dar daugiau temų galite rasti [papildomų temų puslapyje](https://omarchy.org/themes/) arba net [susikurti savo temą](43-making-your-own-theme.md).

### Programėlių piktogramos

Programėlių paleidimo priemonės ir doko piktogramos piešiamos jūsų temos spalvomis, todėl keičiasi kartu su ja. Jos yra iš piktogramų rinkinio, kurį pasirenkate atskirai nuo temos skiltyje _Išvaizda > Piktogramos_, peržiūrėdami kiekvieno rinkinio peržiūras, taip pat, kaip renkantis temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programėlės, žinomos iš savo logotipo, pavyzdžiui, Chrome, HEY arba YouTube, išlaiko savo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programėles piešia kaip 8 bitų pikselių grafiką, kaip tai darytų sena žaidimų konsolė.
- _Original_ kiekvieną programėlę rodo su piktograma, kurią jai suteikė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Kito sukurta piktogramų rinkinį galite įdiegti per _Diegimas > Stilius > Piktogramos_ (arba `omarchy icons install <git url>`), o pašalinti – per _Šalinimas > Piktogramos_. _Atnaujinimas > Papildomos piktogramos_ atsiunčia naujausią jūsų įdiegtų rinkinių versiją.

Norėdami susikurti savo, įkelkite piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programėlei, pavadintą pagal programėlės `.desktop` failo (jos paleidimo įrašo) eilutę `Icon=`:

- Failas, besibaigiantis `.svg`, rodomas toks, koks yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}` ten, kur turi būti spalva.
- Pridėkite `preview.png`, kad rinkinys būtų rodomas parinkiklyje. Be jo Omarchy peržiūrą nupiešia iš jūsų piktogramų.

Numatytasis rinkinys, esantis `/usr/share/omarchy/icons/papercraft/`, yra gera vieta pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įkelkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Paleidimas ir prisijungimas

Ekranas, kuris paleidžiant kompiuterį prašo disko slaptažodžio, ir prisijungimo ekranas taip pat atitinka temą. Kiekvieną kartą keičiant temas, jie perima jos foną, tekstą, akcento ir raudoną spalvas, todėl nėra atskiro atrakinimo dizaino, kurį reikėtų rinktis. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia tema būtų pasirinkta.

![Disko slaptažodžio ekranas trijose temose, kiekvienoje su Omarchy logotipu ir slaptažodžio lauku tos temos spalvomis](images/themes-login.webp)

### Temos

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
