# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kolmkümmend ilusat teemat. Nende vahel saad valida Omarchy menüü (`Super + Space`) kaudu valikust _Appearance > Theme > Choose_ või liikuda otse teemavalijasse klahvikombinatsiooniga `Super + Ctrl + T`.

Iga teema kujundab töölaua, terminali, Neovimi, Activity Monitori (btop), sinu brauseri (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemise riba, menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Obsidianis pead Omarchy teema käsitsi valima rakendusesisest valikust _Appearance > Themes_.

Teemadel on hulk taustapilte, mille vahel saad valida klahvikombinatsiooniga `Super + Ctrl + W`. Oma piltide lisamise kohta vaata [taustapildid](40-backgrounds.md).

_Vintage Machines_ on omaette kaart üsna lõpus. Vajuta selle avamiseks `Enter` ja vali _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ja _Omac OS X_ vahel, mis muudavad kogu töölaua teiseks arvutiks koos oma ikoonide, kursorite, tiitliribade, riba, ekraanisäästja ja lukustuskuvaga. `Escape` viib tagasi.

Viimane kaart _More themes_ avab kogukonna loodud teemad saidil [themes.omarchy.org](https://themes.omarchy.org). Otsimiseks hakka kirjutama ja vajuta valitud teema installimiseks ja sellele lülitumiseks `Enter`. _Appearance > Theme > Update_ toob nende uusimad versioonid. Saad ka [oma teema luua](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Appearance > Cursors > Choose_, et komplekte oma praegustes värvides eelvaadata. **Kite**, vaikimisi komplekt, on volditud kursori ja pöörleva rõngaga. **Arcade** ühendab astmelised servad ja pikselse liivakella Arcade'i ikoonidega. **Monolith** on kainem valik: sabata kiil, sirged servad ja teravad nurgad kõikjal ning ootamiseks klotsidest rõngas. Kõik kolm järgivad teemat vahetades sinu värve. Standardkursorile naasmiseks vali **Adwaita**.

Ise installitud kursoriteemad, kas paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need säilitavad oma värvid.

Võid ka käitada käske `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Installi komplekt Giti hoidlast valiku _Appearance > Cursors > Install_ kaudu või käsuga `omarchy cursors install <git-url>`. Eemaldamiseks kasuta valikut _Appearance > Cursors > Remove_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob tagasi Kite'i.

Töölaua kursor muutub kohe. Kui aken näitab endiselt eelmist kursorit, sulge rakendus ja ava see uuesti käivitajast. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad säilitada käivitamisel laaditud kursori. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitajas ja dokis olevad ikoonid on joonistatud sinu teema värvides, nii et need muutuvad koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi valiku _Appearance > Icons > Choose_ alt iga komplekti eelvaadete hulgast samamoodi, nagu valid teemat:

- _Papercraft_ on vaikimisi komplekt: kõik kaasas olev on joonistatud ühes stiilis. Rakendused, mida tuntakse logo järgi, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad üle teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikselgraafikana, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust selle looja antud ikooniga.

#### Ikoonikomplektide installimine ja loomine

Teise loodud ikoonikomplekti saad installida valiku _Appearance > Icons > Install_ kaudu (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada valiku _Appearance > Icons > Remove_ alt. _Appearance > Icons > Update_ toob installitud komplektide uusima versiooni.

Oma komplekti loomiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitaja kirje) rea `Icon=` järgi:

- Faili, mille lõpus on `.svg`, näidatakse sellisena, nagu see on.
- Faili, mille lõpus on `.svg.tpl`, joonistatakse teema värvides: kirjuta värvi kohale `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}`.
- Lisa `preview.png`, et oma komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea lähtekoht. Vaikekomplekti ühe ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Kuva, mis küsib arvuti käivitumisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta, teksti, aktsendi ja punased värvid ning oma pildi Omarchy logo asemel, kui sellel selline on, nii et eraldi lukustuse avamise kujundust valida pole vaja. Teemal võib olla ka pilt väljalülituskuva jaoks. Apple Siliconiga Macidel säilitab ketta parooli kuva olenemata teemast Omarchy vaikimisi välimuse.

![Ketta parooli kuva kolmes teemas, igas Omarchy logo ja parooliväli selle teema värvides](images/themes-login.webp)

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
