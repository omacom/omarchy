# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy pateikiama su trisdešimčia gražių temų. Jas galite pasirinkti per _Išvaizda > Tema > Pasirinkti_ Omarchy meniu (`Super + Space`) arba pereiti tiesiai į temų pasirinkimą naudodami `Super + Ctrl + T`.

Kiekviena tema formuoja darbalaukio, terminalo, Neovim, Activity Monitor (btop), jūsų naršyklės (Chrome, Chromium, Edge arba Brave) ir visos Omarchy aplinkos stilių: viršutinę juostą, meniu, pranešimus, garsumo ir ryškumo iššokančiuosius langus bei užrakinimo ekraną. Obsidian programoje Omarchy temą turite pasirinkti rankiniu būdu per _Išvaizda > Temos_ pačioje programoje.

Temos turi foninių paveikslėlių rinkinį, iš kurio galite rinktis naudodami `Super + Ctrl + W`. Kaip pridėti savų, žr. [fonus](40-backgrounds.md).

_Vintage Machines_ yra atskira kortelė netoli pabaigos. Paspauskite `Enter`, kad ją atidarytumėte ir pasirinktumėte iš _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ir _Omac OS X_, kurios visą darbalaukį paverčia kitu kompiuteriu, su savo piktogramomis, žymekliais, antraščių juostomis, juosta, ekrano užsklanda ir užrakinimo ekranu. `Escape` grąžina atgal.

Paskutinė kortelė, _More themes_, atidaro bendruomenės sukurtas temas svetainėje [themes.omarchy.org](https://themes.omarchy.org). Rašykite, kad ieškotumėte, ir paspauskite `Enter`, kad įdiegtumėte pasirinktą temą ir įjungtumėte ją. _Išvaizda > Tema > Atnaujinti_ gauna naujausias jų versijas. Taip pat galite [sukurti savo temą](43-making-your-own-theme.md).

### Pelės žymekliai

Atidarykite _Išvaizda > Žymekliai > Pasirinkti_, kad peržiūrėtumėte rinkinius dabartinėmis savo spalvomis. **Kite**, numatytasis, turi sulankstytą žymeklį ir besisukantį žiedą. **Arcade** derina laiptuotus kraštus ir pikselių smėlio laikrodį su Arcade piktogramomis. **Monolith** yra santūrusis: pleištas be uodegėlės, tiesūs kraštai ir kieti kampai visur, o laukimui skirtas kvadratai išdėstyti ratu. Visi trys prisitaiko prie jūsų spalvų, kai keičiate temas. Pasirinkite **Adwaita**, kad grįžtumėte prie standartinio žymeklio.

Žymeklių temos, kurias įdiegiate patys, iš paketo arba į `~/.local/share/icons`, rodomos tame pačiame pasirinkime su savo peržiūra. Jos išlaiko savo spalvas.

Taip pat galite paleisti `omarchy cursors list`, `omarchy cursors current` ir `omarchy cursors set Kite`. Įdiekite rinkinį iš Git saugyklos per _Išvaizda > Žymekliai > Įdiegti_ arba su `omarchy cursors install <git-url>`. Kad jį pašalintumėte, naudokite _Išvaizda > Žymekliai > Pašalinti_ arba `omarchy cursors remove <name>`. Pašalinus aktyvų rinkinį grąžinamas Kite.

Darbalaukio žymeklis pasikeičia iš karto. Jei lange vis dar rodomas ankstesnis žymeklis, uždarykite programą ir vėl ją atidarykite iš paleidyklės. Qt, Electron, XWayland ir Flatpak programos gali išlaikyti žymeklį, kurį įkėlė paleidimo metu. Jau atidarytas terminalas gali perduoti ankstesnį pasirinkimą savo vaikiniams procesams.

### Programų piktogramos

Programų paleidyklėje ir doke esančios piktogramos piešiamos jūsų temos spalvomis, todėl keičiasi kartu su ja. Jos gaunamos iš piktogramų rinkinio, kurį pasirenkate atskirai nuo temos per _Išvaizda > Piktogramos > Pasirinkti_, iš kiekvieno rinkinio peržiūrų, taip pat, kaip renkate temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programos, atpažįstamos iš logotipo, pavyzdžiui, Chrome, HEY arba YouTube, išlaiko jo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programas piešia kaip 8 bitų pikselių meną, kaip būtų dariusi sena žaidimų konsolė.
- _Original_ kiekvieną programą rodo su piktograma, kurią jai suteikė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Kito žmogaus sukurtą piktogramų rinkinį galite įdiegti per _Išvaizda > Piktogramos > Įdiegti_ (arba `omarchy icons install <git url>`) ir vėl jį pašalinti per _Išvaizda > Piktogramos > Pašalinti_. _Išvaizda > Piktogramos > Atnaujinti_ gauna naujausią jūsų įdiegtų rinkinių versiją.

Kad sukurtumėte savo rinkinį, įdėkite piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programai, pavadintą pagal programos `.desktop` failo (jos paleidyklės įrašo) eilutę `Icon=`:

- Failas, besibaigiantis `.svg`, rodomas toks, koks yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}` ten, kur turi būti spalva.
- Pridėkite `preview.png`, kad jūsų rinkinys būtų rodomas pasirinkyklėje. Be jo Omarchy nupiešia peržiūrą iš jūsų piktogramų.

Numatytasis rinkinys `/usr/share/omarchy/icons/papercraft/` yra gera vieta pradėti. Kad pakeistumėte vieną numatytojo rinkinio piktogramą, įdėkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Įkrova ir prisijungimas

Ekranas, kuriame kompiuteriui paleidžiantis prašoma jūsų disko slaptažodžio, ir prisijungimo ekranas taip pat prisitaiko prie temos. Kiekvieną kartą, kai perjungiate temas, jie perima jos foną, teksto, akcento ir raudoną spalvas, o jei ji turi savo paveikslėlį, jį vietoje Omarchy logotipo, todėl nereikia rinktis atskiro atrakinimo dizaino. Tema taip pat gali turėti paveikslėlį išjungimo ekranui. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
