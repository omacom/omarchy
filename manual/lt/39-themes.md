# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy turi trisdešimt gražių temų. Jas galite pasirinkti per _Appearance > Theme > Choose_ Omarchy meniu (`Super + Space`) arba tiesiai pereiti prie temų pasirinkimo naudodami `Super + Ctrl + T`.

Kiekviena tema pakeičia darbalaukio, terminalo, Neovim, Activity Monitor (btop), jūsų naršyklės (Chrome, Chromium, Edge arba Brave) ir visos Omarchy aplinkos išvaizdą: viršutinę juostą, meniu, pranešimus, garsumo ir ryškumo iššokančiuosius langus bei užrakinimo ekraną. Obsidian programoje Omarchy temą turite rankiniu būdu pasirinkti per _Appearance > Themes_ pačioje programoje.

Temos turi foninių paveikslėlių rinkinį, iš kurio galite rinktis naudodami `Super + Ctrl + W`. Kaip pridėti savų, žiūrėkite [fonus](40-backgrounds.md).

_Vintage Machines_ yra atskira kortelė netoli pabaigos. Paspauskite `Enter`, kad ją atidarytumėte ir pasirinktumėte iš _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ ir _Omarchy XP_, kurie visą darbalaukį paverčia kitu kompiuteriu su savo piktogramomis, rodyklėmis, antraščių juostomis, juosta, ekrano užsklanda ir užrakinimo ekranu. `Escape` grąžina atgal.

Paskutinė kortelė, _More themes_, atidaro bendruomenės sukurtas temas svetainėje [themes.omarchy.org](https://themes.omarchy.org). Įveskite tekstą, kad ieškotumėte, ir paspauskite `Enter`, kad įdiegtumėte pasirinktąją ir perjungtumėte į ją. _Appearance > Theme > Update_ gauna naujausias jų versijas. Taip pat galite [susikurti savo temą](43-making-your-own-theme.md).

### Pelės žymekliai

Atidarykite _Appearance > Cursors > Choose_, kad peržiūrėtumėte rinkinius dabartinėmis savo spalvomis. **Kite**, numatytasis, turi sulankstytą rodyklę ir besisukantį žiedą. **Arcade** derina laiptuotas briaunas ir pikselinį smėlio laikrodį su Arcade piktogramomis. **Monolith** yra santūrusis: pleištas be uodegos, tiesios briaunos ir aštrūs kampai visur, o laukimui skirtas blokų žiedas. Visi trys prisitaiko prie jūsų spalvų, kai keičiate temas. Pasirinkite **Adwaita**, kad grįžtumėte prie standartinio žymeklio.

Žymeklių temos, kurias įdiegiate patys, iš paketo arba į `~/.local/share/icons`, rodomos tame pačiame parinkiklyje su savo peržiūra. Jos išlaiko savo spalvas.

Taip pat galite paleisti `omarchy cursors list`, `omarchy cursors current` ir `omarchy cursors set Kite`. Įdiekite rinkinį iš Git saugyklos per _Appearance > Cursors > Install_ arba naudodami `omarchy cursors install <git-url>`. Norėdami pašalinti rinkinį, naudokite _Appearance > Cursors > Remove_ arba `omarchy cursors remove <name>`. Pašalinus aktyvų rinkinį, grąžinamas Kite.

Darbalaukio rodyklė pasikeičia iš karto. Jei langas vis dar rodo ankstesnę rodyklę, uždarykite programą ir vėl ją atidarykite iš paleidyklės. Qt, Electron, XWayland ir Flatpak programos gali išlaikyti žymeklį, kurį įkėlė paleidimo metu. Jau atidarytas terminalas gali perduoti ankstesnį pasirinkimą savo antriniams procesams.

### Programų piktogramos

Programų paleidyklėje ir doke esančios piktogramos piešiamos jūsų temos spalvomis, todėl keičiasi kartu su ja. Jos gaunamos iš piktogramų rinkinio, kurį pasirenkate atskirai nuo temos per _Appearance > Icons > Choose_, iš kiekvieno rinkinio peržiūrų, taip pat, kaip renkate temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programos, atpažįstamos iš savo logotipo, pavyzdžiui, Chrome, HEY ar YouTube, išlaiko jo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programas piešia kaip 8 bitų pikselių grafiką, kaip būtų dariusi sena žaidimų konsolė.
- _Cutout_ piešia jas kaip ryškius ranka kirptus atspaudus su popieriaus kraštu. Tai rinkinys, su kuriuo pateikiama _Bound_.
- _Original_ kiekvieną programą rodo su piktograma, kurią jai davė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Galite įdiegti kieno nors kito sukurtą piktogramų rinkinį per _Appearance > Icons > Install_ (arba `omarchy icons install <git url>`) ir vėl jį pašalinti per _Appearance > Icons > Remove_. _Appearance > Icons > Update_ parsiunčia naujausią jūsų įdiegtų rinkinių versiją.

Norėdami sukurti savo, įdėkite savo piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programai, pavadintą pagal programos `.desktop` failo (jos paleidyklės įrašo) eilutę `Icon=`:

- Failas, besibaigiantis `.svg`, rodomas toks, koks yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: ten, kur turi būti spalva, rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}`.
- Pridėkite `preview.png`, kad jūsų rinkinys būtų rodomas parinkiklyje. Be jo Omarchy nupieš peržiūrą iš jūsų piktogramų.

Numatytasis rinkinys, esantis `/usr/share/omarchy/icons/papercraft/`, yra gera vieta pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įdėkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Paleidimas ir prisijungimas

Ekranas, kuris paleidžiant kompiuterį prašo jūsų disko slaptažodžio, ir prisijungimo ekranas taip pat paklūsta temai. Kiekvieną kartą, kai perjungiate temas, jie perima jos foną, teksto, akcento ir raudonas spalvas bei jos nuosavą paveikslėlį vietoje Omarchy logotipo, jei tokį turi, todėl nereikia atskirai rinktis jokio atrakinimo dizaino. Tema taip pat gali turėti paveikslėlį išsijungimo ekranui. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

![Disko slaptažodžio ekranas trijose temose, kiekvienoje Omarchy logotipas ir slaptažodžio laukas nuspalvinti tos temos spalvomis](images/themes-login.webp)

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
