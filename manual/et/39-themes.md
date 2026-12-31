# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kolmkümmend ilusat teemat. Neid saad valida Omarchy menüüs (`Super + Space`) valiku _Välimus > Teema > Vali_ kaudu või hüpata otse teemavalijasse klahvikombinatsiooniga `Super + Ctrl + T`.

Iga teema kujundab töölauda, terminali, Neovimi, Activity Monitori (btop), sinu brauserit (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemist riba, menüüd, teateid, helitugevuse ja heleduse hüpikaknaid ning lukustuskuva. Obsidianis pead Omarchy teema valima käsitsi rakenduse sees valiku _Välimus > Teemad_ kaudu.

Teemadel on hulk taustapilte, mille vahel saad valida klahvikombinatsiooniga `Super + Ctrl + W`. Oma piltide lisamise kohta vaata jaotist [taustapildid](40-backgrounds.md).

_Vintage Machines_ on omaette kaart lõpu lähedal. Vajuta selle avamiseks `Enter` ja vali _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ja _Omac OS X_ vahel, mis muudavad kogu töölaua teiseks arvutiks koos oma ikoonide, kursorite, tiitliribade, riba, ekraanisäästja ja lukustuskuvaga. `Escape` viib tagasi.

Viimane kaart _More themes_ avab kogukonna tehtud teemad aadressil [themes.omarchy.org](https://themes.omarchy.org). Otsimiseks kirjuta ja vajuta valitud teema installimiseks ja sellele lülitumiseks `Enter`. _Välimus > Teema > Värskenda_ toob nende uusimad versioonid. Saad ka [oma teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Välimus > Kursorid > Vali_, et näha komplekte oma praegustes värvides. **Kite**, vaikimisi valik, on volditud osuti ja pöörleva rõngaga. **Arcade** ühendab astmelised servad ja pikselliivakella Arcade'i ikoonidega. **Monolith** on kainem valik: sabata kiil, sirged servad ja teravad nurgad kõikjal ning ootamiseks klotsidest rõngas. Kõik kolm järgivad teemat vahetades sinu värve. Standardkursorile naasmiseks vali **Adwaita**.

Enda installitud kursoriteemad, paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse koos oma eelvaatega. Need säilitavad oma värvid.

Saad ka käivitada käsud `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Installi komplekt Giti hoidlast valiku _Välimus > Kursorid > Installi_ kaudu või käsuga `omarchy cursors install <git-url>`. Selle eemaldamiseks kasuta valikut _Välimus > Kursorid > Eemalda_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob Kite'i tagasi.

Töölaua osuti muutub kohe. Kui aken näitab endiselt eelmist osutit, sulge rakendus ja ava see uuesti käivitajast. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad säilitada käivitamisel laaditud kursori. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitaja ja doki ikoonid on joonistatud sinu teema värvides, seega muutuvad need koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi valiku _Välimus > Ikoonid > Vali_ kaudu iga komplekti eelvaadete seast samamoodi, nagu valid teemat:

- _Papercraft_ on vaikimisi valik: kõik kaasasolev on joonistatud ühes stiilis. Rakendused, mida tuntakse nende logo järgi, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad omaks teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikslikunstina, nagu vana mängukonsool teeks.
- _Cutout_ joonistab need julgete käsitsi lõigatud trükistena, millel on paberiserv. See on komplekt, mis on kaasas teemaga _Bound_.
- _Original_ näitab iga rakendust ikooniga, mille selle looja sellele andis.

#### Ikoonikomplektide installimine ja tegemine

Teise tehtud ikoonikomplekti saad installida valiku _Välimus > Ikoonid > Installi_ kaudu (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada valiku _Välimus > Ikoonid > Eemalda_ kaudu. _Välimus > Ikoonid > Värskenda_ toob installitud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitaja kirje) rea `Icon=` järgi:

- Faili lõpuga `.svg` näidatakse sellisena, nagu see on.
- Faili lõpuga `.svg.tpl` joonistatakse teema värvides: kirjuta `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}` sinna, kuhu värv kuulub.
- Lisa `preview.png`, et oma komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea koht alustamiseks. Vaikekomplekti ühe ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Kuva, mis küsib arvuti käivitumisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta-, teksti-, aktsendi- ja punased värvid ning oma pildi Omarchy logo asemel, kui sellel selline on, nii et eraldi avamiskujundust pole vaja valida. Teemal võib olla ka pilt väljalülitamiskuva jaoks. Apple Siliconiga Macidel säilitab ketta parooli kuva teemast sõltumata Omarchy vaikimisi välimuse.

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
