# Temos

Tema vienu metu nustato visos sistemos spalvas ir foną. Omarchy turi dvidešimt aštuonias gražias temas. Jas galite pasirinkti Omarchy meniu per _Išvaizda > Tema > Pasirinkti_ (`Super + Space`) arba iškart pereiti prie temų pasirinkimo, naudodami `Super + Ctrl + T`.

Kiekviena tema formuoja darbalaukio, terminalo, Neovim, Activity Monitor (btop), jūsų naršyklės (Chrome, Chromium, Edge arba Brave) ir visos Omarchy aplinkos stilių: viršutinės juostos, meniu, pranešimų, garso ir ryškumo iššokančiųjų langelių bei užrakinimo ekrano. Obsidian programoje Omarchy temą turite patys pasirinkti programos viduje per _Išvaizda > Temos_.

Temos turi fonų paveikslėlių rinkinį, iš kurio galite pasirinkti naudodami `Super + Ctrl + W`. Kaip pridėti savų, žr. [fonus](40-backgrounds.md).

_Vintage Machines_ yra atskira kortelė netoli pabaigos. Paspauskite `Enter`, kad ją atidarytumėte, ir pasirinkite iš _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ir _Omac OS X_, kurios visą darbalaukį paverčia kitu kompiuteriu, su savo piktogramomis, rodyklėmis, pavadinimo juostomis, juosta ir ekrano užsklanda. `Escape` grąžina atgal.

Paskutinė kortelė _More themes_ atidaro bendruomenės sukurtas temas svetainėje [themes.omarchy.org](https://themes.omarchy.org). Įveskite tekstą, kad ieškotumėte, ir paspauskite `Enter`, kad įdiegtumėte pasirinktą temą ir į ją perjungtumėte. _Išvaizda > Tema > Atnaujinti_ gauna naujausias jų versijas. Taip pat galite [sukurti savo temą](43-making-your-own-theme.md).

### Pelės žymekliai

Atidarykite _Išvaizda > Žymekliai > Pasirinkti_, kad peržiūrėtumėte rinkinius dabartinėmis spalvomis. **Kite**, numatytasis, turi sulankstytą rodyklę ir besisukantį žiedą. **Arcade** laiptuotas briaunas ir pikselių smėlio laikrodį derina su Arcade piktogramomis. **Monolith** yra santūrusis: pleištas be uodegos, tiesios briaunos ir aštrūs kampai visur, o laukimui skirtas blokų žiedas. Visi trys prisitaiko prie jūsų spalvų, kai keičiate temas. Pasirinkite **Adwaita**, kad grįžtumėte prie standartinio žymeklio.

Žymeklių temos, kurias įdiegiate patys, iš paketo arba į `~/.local/share/icons`, rodomos tame pačiame pasirinkimo lange su savo peržiūra. Jos išlaiko savo spalvas.

Taip pat galite paleisti `omarchy cursors list`, `omarchy cursors current` ir `omarchy cursors set Kite`. Įdiekite rinkinį iš Git saugyklos per _Išvaizda > Žymekliai > Įdiegti_ arba su `omarchy cursors install <git-url>`. Norėdami jį pašalinti, naudokite _Išvaizda > Žymekliai > Pašalinti_ arba `omarchy cursors remove <name>`. Pašalinus aktyvų rinkinį, grįžta Kite.

Darbalaukio rodyklė pasikeičia iškart. Jei lange vis dar rodoma ankstesnė rodyklė, uždarykite programą ir vėl ją atidarykite iš paleidyklės. Qt, Electron, XWayland ir Flatpak programos gali išlaikyti žymeklį, kurį įkėlė paleidimo metu. Jau atidarytas terminalas gali perduoti ankstesnį pasirinkimą savo antriniams procesams.

### Programų piktogramos

Programų paleidyklėje ir doke esančios piktogramos piešiamos jūsų temos spalvomis, todėl keičiasi kartu su ja. Jos gaunamos iš piktogramų rinkinio, kurį pasirenkate atskirai nuo temos per _Išvaizda > Piktogramos > Pasirinkti_, iš kiekvieno rinkinio peržiūrų, taip pat, kaip pasirenkate temą:

- _Papercraft_ yra numatytasis: viskas, kas įdiegta, nupiešta vienu stiliumi. Programos, žinomos iš savo logotipo, pavyzdžiui, Chrome, HEY ar YouTube, išlaiko savo formą ir įgauna temos spalvas.
- _Arcade_ tas pačias programas piešia kaip 8 bitų pikselių piešinius, kaip senoje žaidimų konsolėje.
- _Original_ kiekvieną programą rodo su piktograma, kurią jai suteikė jos kūrėjas.

#### Piktogramų rinkinių diegimas ir kūrimas

Kito sukurto piktogramų rinkinį galite įdiegti per _Išvaizda > Piktogramos > Įdiegti_ (arba `omarchy icons install <git url>`), o pašalinti jį vėl galite per _Išvaizda > Piktogramos > Pašalinti_. _Išvaizda > Piktogramos > Atnaujinti_ atsisiunčia naujausią įdiegtų rinkinių versiją.

Norėdami sukurti savą, įdėkite piktogramas į `~/.config/omarchy/icons/<name>/`, po vieną failą kiekvienai programai, pavadintą pagal programos `.desktop` failo (jos paleidyklės įrašo) eilutę `Icon=`:

- Failas, besibaigiantis `.svg`, rodomas toks, koks yra.
- Failas, besibaigiantis `.svg.tpl`, piešiamas temos spalvomis: ten, kur turi būti spalva, rašykite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` arba `{{ icon_orange }}`.
- Pridėkite `preview.png`, kad jūsų rinkinys būtų rodomas pasirinkimo lange. Be jo Omarchy nupiešia peržiūrą iš jūsų piktogramų.

Numatytasis rinkinys, esantis `/usr/share/omarchy/icons/papercraft/`, yra gera vieta, nuo kurios galima pradėti. Norėdami pakeisti vieną numatytojo rinkinio piktogramą, įdėkite savo versiją į `~/.config/omarchy/icons/papercraft/`.

### Paleidimas ir prisijungimas

Ekranas, kuriame kompiuteriui įsijungiant prašoma jūsų disko slaptažodžio, ir prisijungimo ekranas taip pat paklūsta temai. Kaskart perjungę temas, jie perima jos foną, teksto, akcento ir raudonas spalvas bei jos pačios paveikslėlį vietoje Omarchy logotipo, jei ji tokį turi, todėl nėra jokio atskiro atrakinimo dizaino, kurį reikėtų pasirinkti. Tema taip pat gali turėti paveikslėlį išjungimo ekranui. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąjį Omarchy vaizdą, kad ir kokia būtų tema.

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
