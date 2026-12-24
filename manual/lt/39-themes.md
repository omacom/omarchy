# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy turi dvidešimt tris gražias temas. Jas galite pasirinkti Omarchy meniu per _Išvaizda > Tema_ (`Super + Space`) arba iškart pereiti prie temų pasirinkimo naudodami `Super + Ctrl + T`.

Kiekviena tema stilizuoja darbalaukį, terminalą, Neovim, Activity Monitor (btop), jūsų naršyklę (Chrome, Chromium, Edge arba Brave) ir visą Omarchy apvalkalą: viršutinę juostą, meniu, pranešimus, garsumo ir ryškumo iššokančiuosius langus bei užrakinimo ekraną. Obsidian programoje Omarchy temą turite pasirinkti rankiniu būdu programoje per _Išvaizda > Temos_.

Temos turi foninių vaizdų rinkinį, iš kurių galite rinktis naudodami `Super + Ctrl + W`. Kaip pridėti savo, žr. [fonus](40-backgrounds.md).

Dar daugiau temų rasite [papildomų temų puslapyje](https://omarchy.org/themes/) arba netgi galite [susikurti savo temą](43-making-your-own-theme.md).

### Programų piktogramos

Programų paleidimo priemonėje ir doke esančios piktogramos nupieštos jūsų temos spalvomis, todėl jos keičiasi kartu su tema. Jos yra iš piktogramų rinkinio, kurį pasirenkate atskirai nuo temos skiltyje _Išvaizda > Piktogramos_, iš kiekvieno rinkinio peržiūrų, taip pat kaip renkantis temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programos, atpažįstamos iš savo logotipo, pvz., Chrome, HEY ar YouTube, išlaiko savo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programas piešia kaip 8 bitų pikselių grafiką, kaip pieštų sena žaidimų konsolė.
- _Original_ kiekvieną programą rodo su piktograma, kurią jai suteikė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Kito žmogaus sukurtą piktogramų rinkinį galite įdiegti per _Diegti > Stilius > Piktogramos_ (arba `omarchy icons install <git url>`), o vėl jį pašalinti per _Pašalinti > Piktogramos_. _Atnaujinti > Papildomos piktogramos_ atsiunčia naujausią jūsų įdiegtų rinkinių versiją.

Norėdami sukurti savo, įdėkite piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programai, pavadintą pagal programos `.desktop` failo (jos paleidimo įrašo) eilutę `Icon=`:

- Failas, kurio pavadinimas baigiasi `.svg`, rodomas toks, koks yra.
- Failas, kurio pavadinimas baigiasi `.svg.tpl`, piešiamas temos spalvomis: ten, kur turi būti spalva, rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}`.
- Pridėkite `preview.png`, kad jūsų rinkinys būtų rodomas pasirinkimo lange. Be jo Omarchy peržiūrą nupieš iš jūsų piktogramų.

Numatytasis rinkinys, esantis `/usr/share/omarchy/icons/papercraft/`, yra gera vieta pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įdėkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Paleidimas ir prisijungimas

Ekranas, kuriame paleidžiantis kompiuteriui prašoma disko slaptažodžio, ir prisijungimo ekranas taip pat paklūsta temai. Kiekvieną kartą, kai perjungiate temas, jie perima jos fono, teksto, akcento ir raudoną spalvas, todėl nėra jokio atskiro atrakinimo dizaino, kurį reikėtų pasirinkti. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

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
