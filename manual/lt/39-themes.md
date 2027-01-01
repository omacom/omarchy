# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Su Omarchy gaunate trisdešimt gražių temų. Jas galite pasirinkti Omarchy meniu (`Super + Space`) per _Appearance > Theme > Choose_ arba iš karto atverti temų parinkiklį paspaudę `Super + Ctrl + T`.

Kiekviena tema formuoja darbalaukio, terminalo, Neovim, Activity Monitor (btop), jūsų naršyklės (Chrome, Chromium, Edge arba Brave) ir visos Omarchy aplinkos stilių: viršutinę juostą, meniu, pranešimus, garsumo ir ryškumo iššokančius langus bei užrakinimo ekraną. Obsidian programoje Omarchy temą turite rankiniu būdu pasirinkti per _Appearance > Themes_ pačioje programoje.

Temos turi fonų paveikslėlių rinkinį, iš kurio galite rinktis paspaudę `Super + Ctrl + W`. Kaip pridėti savų, žiūrėkite [fonus](40-backgrounds.md).

_Vintage Machines_ pabaigoje yra atskira kortelė. Paspauskite `Enter`, kad ją atvertumėte ir pasirinktumėte iš _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ir _Omac OS X_, kurios visą darbalaukį paverčia kitu kompiuteriu su savomis piktogramomis, žymekliais, antraščių juostomis, juosta, ekrano užsklanda ir užrakinimo ekranu. `Escape` grąžina atgal.

Paskutinė kortelė, _More themes_, atveria bendruomenės sukurtas temas [themes.omarchy.org](https://themes.omarchy.org) svetainėje. Rašykite, kad ieškotumėte, ir paspauskite `Enter`, kad įdiegtumėte pasirinktą temą ir perjungtumėte į ją. _Appearance > Theme > Update_ gauna naujausias jų versijas. Taip pat galite [susikurti savo temą](43-making-your-own-theme.md).

### Pelės žymekliai

Atverkite _Appearance > Cursors > Choose_, kad peržiūrėtumėte rinkinius dabartinėmis spalvomis. **Kite**, numatytasis, turi sulankstytą rodyklę ir besisukantį žiedą. **Arcade** derina laiptuotas briaunas ir pikselių smėlio laikrodį su Arcade piktogramomis. **Monolith** yra santūrusis: pleištas be uodegos, tiesios briaunos ir aštrūs kampai visur, o laukimui – blokų žiedas. Visi trys prisitaiko prie jūsų spalvų keičiant temas. Pasirinkite **Adwaita**, kad grįžtumėte prie standartinio žymeklio.

Žymeklių temos, kurias įdiegiate patys, iš paketo arba į `~/.local/share/icons`, rodomos tame pačiame parinkiklyje su savo peržiūra. Jos išlaiko savo spalvas.

Taip pat galite paleisti `omarchy cursors list`, `omarchy cursors current` ir `omarchy cursors set Kite`. Įdiekite rinkinį iš Git saugyklos per _Appearance > Cursors > Install_ arba su `omarchy cursors install <git-url>`. Norėdami pašalinti, naudokite _Appearance > Cursors > Remove_ arba `omarchy cursors remove <name>`. Pašalinus aktyvų rinkinį, grįžta Kite.

Darbalaukio rodyklė pasikeičia iš karto. Jei lange vis dar rodoma ankstesnė rodyklė, uždarykite programą ir vėl ją atverkite iš paleidyklės. Qt, Electron, XWayland ir Flatpak programos gali išlaikyti žymeklį, kurį įkėlė paleidimo metu. Jau atidarytas terminalas gali perduoti ankstesnį pasirinkimą savo antriniams procesams.

### Programų piktogramos

Programų paleidyklėje ir doke esančios piktogramos piešiamos jūsų temos spalvomis, todėl keičiasi kartu su ja. Jos yra iš piktogramų rinkinio, kurį pasirenkate atskirai nuo temos per _Appearance > Icons > Choose_, iš kiekvieno rinkinio peržiūrų, taip pat, kaip renkate temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programos, žinomos iš savo logotipo, kaip Chrome, HEY ar YouTube, išlaiko jo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programas piešia kaip 8 bitų pikselių grafiką, kaip senoje žaidimų konsolėje.
- _Cutout_ jas piešia kaip ryškius ranka iškirptus spaudus su popieriaus briauna. Tai rinkinys, su kuriuo ateina _Bound_.
- _Original_ rodo kiekvieną programą su piktograma, kurią jai davė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Piktogramų rinkinį, kurį sukūrė kažkas kitas, galite įdiegti per _Appearance > Icons > Install_ (arba `omarchy icons install <git url>`), ir vėl pašalinti per _Appearance > Icons > Remove_. _Appearance > Icons > Update_ atsisiunčia naujausią įdiegtų rinkinių versiją.

Norėdami susikurti savo, sudėkite piktogramas į `~/.config/omarchy/icons/<name>/`, vieną failą kiekvienai programai, pavadintą pagal programos `.desktop` failo (jos paleidyklės įrašo) eilutę `Icon=`:

- Failas, besibaigiantis `.svg`, rodomas toks, koks yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}` ten, kur turi būti spalva.
- Pridėkite `preview.png`, kad rinkinys būtų rodomas parinkiklyje. Be jo Omarchy nupiešia peržiūrą iš jūsų piktogramų.

Numatytasis rinkinys `/usr/share/omarchy/icons/papercraft/` yra gera vieta pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įdėkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Paleidimas ir prisijungimas

Ekranas, kuris paleidžiant kompiuterį prašo disko slaptažodžio, ir prisijungimo ekranas taip pat seka temą. Kiekvieną kartą keičiant temas, jie perima jos foną, teksto, akcento ir raudonas spalvas bei, jei tema turi, savo paveikslėlį vietoje Omarchy logotipo, todėl nėra atskiro atrakinimo dizaino, kurį reikėtų rinktis. Tema taip pat gali turėti paveikslėlį išjungimo ekranui. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia tema būtų.

![Disko slaptažodžio ekranas trijose temose, kiekvienoje Omarchy logotipas ir slaptažodžio laukas tos temos spalvomis](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
