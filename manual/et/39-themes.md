# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kakskümmend kolm ilusat teemat. Saad nende vahel valida Omarchy menüüs (`Super + Space`) valiku _Appearance > Theme > Choose_ kaudu või hüpata otse teemavalijasse klahvikombinatsiooniga `Super + Ctrl + T`.

Iga teema kujundab töölaua, terminali, Neovimi, Activity Monitori (btop), sinu brauseri (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemise riba, menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Obsidianis pead Omarchy teema käsitsi valima rakendusesiseselt valiku _Appearance > Themes_ kaudu.

Teemadel on hulk taustapilte, mille vahel saad valida klahvikombinatsiooniga `Super + Ctrl + W`. Oma piltide lisamise kohta vaata jaotist [taustapildid](40-backgrounds.md).

Veel rohkem teemasid leiad [lisa teemade lehelt](https://omarchy.org/themes/) või saad isegi [oma teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Appearance > Cursors > Choose_, et komplekte oma praegustes värvides eelvaadata. **Kite**, vaikekomplekt, on volditud osuti ja pöörleva rõngaga. **Arcade** ühendab astmelised servad ja pikslitest liivakella Arcade'i ikoonidega. Mõlemad järgivad sinu värve, kui teemat vahetad. Tavalise kursori juurde naasmiseks vali **Adwaita**.

Kursoriteemad, mille installid ise paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need säilitavad oma värvid.

Võid ka käitada käske `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Installi komplekt Giti repositooriumist valiku _Appearance > Cursors > Install_ kaudu või käsuga `omarchy cursors install <git-url>`. Komplekti eemaldamiseks kasuta valikut _Appearance > Cursors > Remove_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob Kite tagasi.

Töölaua osuti muutub kohe. Kui aknas on endiselt eelmine osuti, sulge rakendus ja ava see uuesti käivitajast. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad säilitada kursori, mille nad käivitamisel laadisid. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitaja ja doki ikoonid on joonistatud sinu teema värvides, seega muutuvad need koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi valiku _Appearance > Icons > Choose_ kaudu iga komplekti eelvaadete seast samamoodi, nagu valid teemat:

- _Papercraft_ on vaikekomplekt: kõik installituna kaasa tulev on joonistatud ühes stiilis. Rakendused, mida tuntakse logo järgi, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad omaks teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikselkunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust ikooniga, mille selle tegija talle andis.

#### Ikoonikomplektide installimine ja loomine

Kellegi teise tehtud ikoonikomplekti saad installida valikuga _Appearance > Icons > Install_ (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada valiku _Appearance > Icons > Remove_ kaudu. _Appearance > Icons > Update_ toob ära sinu installitud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitaja kirje) rea `Icon=` järgi:

- `.svg` lõpuga faili näidatakse sellisena, nagu see on.
- `.svg.tpl` lõpuga fail joonistatakse teema värvides: kirjuta värvi kohale `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}`.
- Lisa `preview.png`, et sinu komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea lähtekoht. Vaikekomplekti ühe ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Kuva, mis küsib arvuti käivitumisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta-, teksti-, aktsent- ja punased värvid, nii et eraldi avamiskujundust pole vaja valida. Apple Siliconiga Macidel säilitab ketta parooli kuva Omarchy vaikekujunduse, ükskõik milline teema on valitud.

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
