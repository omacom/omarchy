# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy turi dvidešimt devynias gražias temas. Jas galite pasirinkti per _Išvaizda > Tema > Pasirinkti_ Omarchy meniu (`Super + Space`) arba pereiti tiesiai į temų pasirinkimą naudodami `Super + Ctrl + T`.

Kiekviena tema formuoja darbalaukį, terminalą, Neovim, Activity Monitor (btop), jūsų naršyklę (Chrome, Chromium, Edge arba Brave) ir visą Omarchy apvalkalą: viršutinę juostą, meniu, pranešimus, garso ir ryškumo iššokančius langus bei užrakinimo ekraną. Obsidian programoje Omarchy temą turite rankiniu būdu pasirinkti per _Išvaizda > Temos_ programos viduje.

Temose yra foninių vaizdų rinkinys, iš kurio galite rinktis naudodami `Super + Ctrl + W`. Žr. [fonus](40-backgrounds.md), kaip pridėti savų.

_Vintage Machines_ yra atskira kortelė netoli pabaigos. Paspauskite `Enter`, kad ją atidarytumėte ir pasirinktumėte iš _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ir _Omac OS X_, kurios visą darbalaukį paverčia kitu kompiuteriu, su savo piktogramomis, žymekliais, pavadinimų juostomis, juosta, ekrano užsklanda ir užrakinimo ekranu. `Escape` grįžta atgal.

Paskutinė kortelė, _Daugiau temų_, atidaro bendruomenės sukurtas temas [themes.omarchy.org](https://themes.omarchy.org). Įveskite tekstą, kad ieškotumėte, ir paspauskite `Enter`, kad įdiegtumėte pasirinktą temą ir perjungtumėte į ją. _Išvaizda > Tema > Atnaujinti_ gauna naujausias jų versijas. Taip pat galite [sukurti savo temą](43-making-your-own-theme.md).

### Pelės žymekliai

Atidarykite _Išvaizda > Žymekliai > Pasirinkti_, kad peržiūrėtumėte rinkinius dabartinėmis spalvomis. **Kite**, numatytasis, turi sulankstytą rodyklę ir besisukantį žiedą. **Arcade** derina laiptuotas briaunas ir pikselių smėlio laikrodį su Arcade piktogramomis. **Monolith** yra santūrusis: pleištas be uodegos, tiesios briaunos ir aštrūs kampai visur, o laukimui – blokų žiedas. Visi trys prisitaiko prie jūsų spalvų, kai keičiate temas. Pasirinkite **Adwaita**, kad grįžtumėte prie standartinio žymeklio.

Žymeklių temos, kurias įdiegiate patys, iš paketo arba į `~/.local/share/icons`, rodomos tame pačiame pasirinkime su savo peržiūra. Jos išlaiko savo spalvas.

Taip pat galite paleisti `omarchy cursors list`, `omarchy cursors current` ir `omarchy cursors set Kite`. Rinkinį iš Git saugyklos įdiekite per _Išvaizda > Žymekliai > Įdiegti_ arba naudodami `omarchy cursors install <git-url>`. Norėdami pašalinti, naudokite _Išvaizda > Žymekliai > Pašalinti_ arba `omarchy cursors remove <name>`. Pašalinus aktyvų rinkinį, grįžta Kite.

Darbalaukio rodyklė pasikeičia iš karto. Jei lange vis dar rodoma ankstesnė rodyklė, uždarykite ir iš naujo atidarykite programą iš paleidyklės. Qt, Electron, XWayland ir Flatpak programos gali išlaikyti žymeklį, kurį įkėlė paleidimo metu. Jau atidarytas terminalas gali perduoti ankstesnį pasirinkimą savo antriniams procesams.

### Programų piktogramos

Programų paleidyklėje ir doke esančios piktogramos piešiamos jūsų temos spalvomis, todėl keičiasi kartu su ja. Jos gaunamos iš piktogramų rinkinio, kurį pasirenkate atskirai nuo temos per _Išvaizda > Piktogramos > Pasirinkti_, iš kiekvieno rinkinio peržiūrų, taip pat, kaip renkate temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programos, žinomos pagal savo logotipą, pavyzdžiui, Chrome, HEY arba YouTube, išlaiko savo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programas piešia kaip 8 bitų pikselių grafiką, kaip senoje žaidimų konsolėje.
- _Original_ rodo kiekvieną programą su piktograma, kurią jai suteikė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Galite įdiegti kito sukurtą piktogramų rinkinį per _Išvaizda > Piktogramos > Įdiegti_ (arba `omarchy icons install <git url>`), o pašalinti jį vėl per _Išvaizda > Piktogramos > Pašalinti_. _Išvaizda > Piktogramos > Atnaujinti_ gauna naujausią jūsų įdiegtų rinkinių versiją.

Norėdami sukurti savo, įdėkite piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programai, pavadintą pagal programos `.desktop` failo (jos paleidyklės įrašo) eilutę `Icon=`:

- Failas, besibaigiantis `.svg`, rodomas toks, koks jis yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: ten, kur turi būti spalva, rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}`.
- Pridėkite `preview.png`, kad jūsų rinkinys būtų rodomas pasirinkime. Be jo Omarchy nupiešia peržiūrą iš jūsų piktogramų.

Numatytasis rinkinys `/usr/share/omarchy/icons/papercraft/` yra gera vieta pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įdėkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Paleidimas ir prisijungimas

Ekranas, kuris prašo jūsų disko slaptažodžio, kai kompiuteris paleidžiamas, ir prisijungimo ekranas taip pat atitinka temą. Kiekvieną kartą, kai perjungiate temas, jie perima jos foną, teksto, akcento ir raudonas spalvas bei jos pačios paveikslėlį vietoje Omarchy logotipo, jei ji tokį turi, todėl nereikia rinktis atskiro atrakinimo dizaino. Tema taip pat gali turėti paveikslėlį išjungimo ekranui. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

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
