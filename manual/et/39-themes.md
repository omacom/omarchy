# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kakskümmend kolm kaunist teemat. Saad nende vahel valida Omarchy menüüs (`Super + Space`) valiku _Välimus > Teema_ kaudu või hüpata otse teemavalijasse klahvidega `Super + Ctrl + T`.

Iga teema kujundab töölauda, terminali, Neovimi, Activity Monitori (btop), sinu brauserit (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemist riba, menüüd, teateid, helitugevuse ja heleduse hüpikaknaid ning lukustuskuva. Obsidiani puhul pead Omarchy teema käsitsi valima rakendusesiseselt valiku _Välimus > Teemad_ kaudu.

Teemadel on hulk taustapilte, mille vahel saad valida klahvidega `Super + Ctrl + W`. Oma piltide lisamise kohta vaata [taustapilte](40-backgrounds.md).

Veelgi rohkem teemasid leiad [lisa teemade lehelt](https://omarchy.org/themes/) või saad isegi [oma teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Välimus > Kursorid_, et eelvaadata komplekte oma praegustes värvides. **Kite** puhul on volditud osuti ja keerlev rõngas. **Arcade** ühendab astmelised servad ja piksel-liivakella Arcade'i ikoonidega. Mõlemad järgivad sinu värve, kui teemasid vahetad. Standardkursorile naasmiseks vali **Adwaita**.

Kursoriteemad, mille paigaldad ise, paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need säilitavad oma värvid.

Võid ka käivitada käsud `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Paigalda komplekt Git'i hoidlast valiku _Paigalda > Stiil > Kursorid_ kaudu või käsuga `omarchy cursors install <git-url>`. Eemaldamiseks kasuta valikut _Eemalda > Kursorid_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob tagasi Adwaita.

Töölauaosuti muutub kohe. Kui aken näitab endiselt eelmist osutit, sulge rakendus ja ava see uuesti käivitajast. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad säilitada kursori, mille nad käivitamisel laadisid. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitajas ja dokis olevad ikoonid on joonistatud sinu teema värvides, nii et need muutuvad koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi valiku _Välimus > Ikoonid_ alt, iga komplekti eelvaadete põhjal, samamoodi nagu valid teemat:

- _Papercraft_ on vaikekomplekt: kõik paigaldatu, joonistatud ühes stiilis. Rakendused, mida tuntakse nende logo järgi, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad omaks teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikselkunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust ikooniga, mille selle tegija sellele andis.

#### Ikoonikomplektide paigaldamine ja tegemine

Saad paigaldada kellegi teise tehtud ikoonikomplekti valiku _Paigalda > Stiil > Ikoonid_ kaudu (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada valiku _Eemalda > Ikoonid_ alt. _Värskenda > Lisaikoonid_ toob sinu paigaldatud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, iga rakenduse kohta üks fail, mis on nimetatud rakenduse `.desktop` faili (selle käivituskirje) rea `Icon=` järgi:

- `.svg` lõpuga faili näidatakse sellisena, nagu see on.
- `.svg.tpl` lõpuga fail joonistatakse teema värvides: kirjuta värvi kohale `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}`.
- Lisa `preview.png`, et oma komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea koht alustamiseks. Vaikekomplekti üksiku ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Kuva, mis küsib arvuti käivitamisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta-, teksti-, aktsendi- ja punased värvid, nii et eraldi avamiskujundust pole vaja valida. Apple Silicon Macidel säilitab ketta parooli kuva Omarchy vaikekujunduse, olenemata teemast.

![Ketta parooli kuva kolmes teemas, igaühes Omarchy logo ja parooliväli selle teema värvides](images/themes-login.webp)

### Teemad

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
