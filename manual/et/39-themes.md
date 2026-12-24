# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kakskümmend kolm ilusat teemat. Saad nende vahel valida Omarchy menüü valiku _Välimus > Teema_ kaudu (`Super + Space`) või hüpata otse teemavalijasse klahvikombinatsiooniga `Super + Ctrl + T`.

Iga teema kujundab töölaua, terminali, Neovimi, Activity Monitori (btop), sinu brauseri (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemise riba, menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Obsidianis pead Omarchy teema valima käsitsi rakenduse seest valiku _Välimus > Teemad_ kaudu.

Teemadega on kaasas hulk taustapilte, mille vahel saad valida klahvikombinatsiooniga `Super + Ctrl + W`. Oma piltide lisamise kohta vaata [taustapilte](40-backgrounds.md).

Veel rohkem teemasid leiad [lisateemade lehelt](https://omarchy.org/themes/) või saad isegi [oma teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Välimus > Kursorid_, et komplekte oma praegustes värvides eelvaadata. **Kite**, vaikekursor, on volditud osuti ja pöörleva rõngaga. **Arcade** ühendab astmelised servad ja piksel-liivakella Arcade'i ikoonidega. Mõlemad järgivad sinu värve, kui teemasid vahetad. Standardkursorile naasmiseks vali **Adwaita**.

Kursoriteemad, mille installid ise paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need säilitavad oma värvid.

Samuti saad käivitada käsud `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Installi komplekt Giti repositooriumist valiku _Installimine > Stiil > Kursorid_ kaudu või käsuga `omarchy cursors install <git-url>`. Selle eemaldamiseks kasuta valikut _Eemaldamine > Kursorid_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob Kite tagasi.

Töölaua osuti muutub kohe. Kui aken näitab endiselt eelmist osutit, sulge rakendus ja ava see uuesti käivitajast. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad säilitada kursori, mille nad käivitamisel laadisid. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitaja ja doki ikoonid on joonistatud sinu teema värvides, nii et need muutuvad koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi valiku _Välimus > Ikoonid_ alt iga komplekti eelvaadete põhjal, samamoodi nagu valid teema:

- _Papercraft_ on vaikekomplekt: kõik, mis on installitud, on joonistatud ühes stiilis. Rakendused, mida tuntakse nende logo järgi, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikselkunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust ikooniga, mille selle tegija sellele andis.

#### Ikoonikomplektide installimine ja tegemine

Saad installida kellegi teise tehtud ikoonikomplekti valiku _Installimine > Stiil > Ikoonid_ kaudu (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada valiku _Eemaldamine > Ikoonid_ alt. _Uuendamine > Lisaikoonid_ toob sinu installitud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, iga rakenduse kohta üks fail, mis on nimetatud rakenduse `.desktop` faili (selle käivituskirje) rea `Icon=` järgi:

- `.svg`-ga lõppevat faili näidatakse sellisena, nagu see on.
- `.svg.tpl`-ga lõppev fail joonistatakse teema värvides: kirjuta värvi kohale `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}`.
- Lisa fail `preview.png`, et oma komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Hea koht alustamiseks on vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/`. Vaikekomplekti ühe ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Kuva, mis küsib arvuti käivitumisel sinu kettaparooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta-, teksti-, aktsent- ja punased värvid, nii et eraldi avamiskujundust pole vaja valida. Apple Siliconiga Macidel säilitab kettaparooli kuva Omarchy vaikeilme olenemata teemast.

![Kettaparooli kuva kolmes teemas, igas Omarchy logo ja parooliväli selle teema värvides](images/themes-login.webp)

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
