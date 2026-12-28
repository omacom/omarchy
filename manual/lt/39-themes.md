# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy pateikiama su dvidešimt trimis gražiomis temomis. Galite pasirinkti vieną iš jų per _Appearance > Theme > Choose_ Omarchy meniu (`Super + Space`) arba pereiti tiesiai prie temų pasirinkimo naudodami `Super + Ctrl + T`.

Kiekviena tema formuoja darbalaukio, terminalo, Neovim, Activity Monitor (btop), jūsų naršyklės (Chrome, Chromium, Edge arba Brave) ir visos Omarchy aplinkos stilių: viršutinę juostą, meniu, pranešimus, garso ir ryškumo iššokančius langus bei užrakto ekraną. Obsidian programoje Omarchy temą turite rankiniu būdu pasirinkti per _Appearance > Themes_ pačioje programoje.

Temos turi fonų paveikslėlių rinkinį, iš kurio galite rinktis naudodami `Super + Ctrl + W`. Kaip pridėti savų, žr. [fonus](40-backgrounds.md).

Paskutinė kortelė, _More themes_, atveria bendruomenės sukurtas temas svetainėje [themes.omarchy.org](https://themes.omarchy.org). Rašykite, kad ieškotumėte, ir paspauskite `Enter`, kad įdiegtumėte pasirinktą temą ir perjungtumėte į ją. _Appearance > Theme > Update_ gauna naujausias jų versijas. Taip pat galite [sukurti savo temą](43-making-your-own-theme.md).

### Pelės žymekliai

Atidarykite _Appearance > Cursors > Choose_, kad peržiūrėtumėte rinkinius dabartinėmis savo spalvomis. **Kite**, numatytasis, turi sulenktą rodyklę ir besisukantį žiedą. **Arcade** derina laiptuotus kraštus ir pikselių smėlio laikrodį su Arcade piktogramomis. **Monolith** yra santūrusis: pleištas be uodegos, tiesūs kraštai ir aštrūs kampai visur, o laukimui — blokelių žiedas. Visi trys prisitaiko prie jūsų spalvų, kai keičiate temas. Pasirinkite **Adwaita**, kad grįžtumėte prie standartinio žymeklio.

Žymeklių temos, kurias įdiegiate patys, iš paketo arba į `~/.local/share/icons`, rodomos tame pačiame pasirinkime su savo pačių peržiūra. Jos išlaiko savo spalvas.

Taip pat galite paleisti `omarchy cursors list`, `omarchy cursors current` ir `omarchy cursors set Kite`. Įdiekite rinkinį iš Git saugyklos per _Appearance > Cursors > Install_ arba naudodami `omarchy cursors install <git-url>`. Norėdami pašalinti rinkinį, naudokite _Appearance > Cursors > Remove_ arba `omarchy cursors remove <name>`. Pašalinus aktyvų rinkinį, grįžta Kite.

Darbalaukio rodyklė pasikeičia iš karto. Jei lange vis dar rodoma ankstesnė rodyklė, uždarykite programą ir vėl atidarykite ją iš paleidimo programos. Qt, Electron, XWayland ir Flatpak programos gali išlaikyti žymeklį, kurį įkėlė paleidimo metu. Jau atidarytas terminalas gali perduoti ankstesnį pasirinkimą savo antriniams procesams.

### Programų piktogramos

Programų paleidimo programoje ir doke esančios piktogramos piešiamos jūsų temos spalvomis, todėl keičiasi kartu su ja. Jos gaunamos iš piktogramų rinkinio, kurį pasirenkate atskirai nuo temos per _Appearance > Icons > Choose_, iš kiekvieno rinkinio peržiūrų, taip pat, kaip pasirenkate temą:

- _Papercraft_ yra numatytasis: viskas, kas pateikiama įdiegta, nupiešta vienu stiliumi. Programos, atpažįstamos iš savo logotipo, pavyzdžiui, Chrome, HEY ar YouTube, išlaiko jo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programas piešia kaip 8 bitų pikselių grafiką, kaip tai darytų sena žaidimų konsolė.
- _Original_ kiekvieną programą rodo su piktograma, kurią jai suteikė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Galite įdiegti kieno nors kito sukurtą piktogramų rinkinį per _Appearance > Icons > Install_ (arba `omarchy icons install <git url>`) ir vėl jį pašalinti per _Appearance > Icons > Remove_. _Appearance > Icons > Update_ atsisiunčia naujausią jūsų įdiegtų rinkinių versiją.

Norėdami sukurti savąjį, įdėkite savo piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programai, pavadintą pagal programos `.desktop` failo (jos paleidimo įrašo) eilutę `Icon=`:

- Failas, besibaigiantis `.svg`, rodomas toks, koks yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: ten, kur turi būti spalva, rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}`.
- Pridėkite `preview.png`, kad jūsų rinkinys būtų rodomas pasirinkime. Be jo Omarchy nupieš peržiūrą iš jūsų piktogramų.

Numatytasis rinkinys, esantis `/usr/share/omarchy/icons/papercraft/`, yra gera vieta pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įdėkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Įkrova ir prisijungimas

Ekranas, kuris paleidžiant kompiuterį prašo jūsų disko slaptažodžio, ir prisijungimo ekranas taip pat atitinka temą. Kiekvieną kartą, kai perjungiate temas, jie perima jos fono, teksto, akcento ir raudonas spalvas bei jos pačios paveikslėlį vietoje Omarchy logotipo, jei tokį turi, todėl nereikia atskirai rinktis atrakinimo dizaino. Tema taip pat gali turėti paveikslėlį išjungimo ekranui. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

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
