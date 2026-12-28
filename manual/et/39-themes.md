# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kakskümmend kolm kaunist teemat. Saad nende vahel valida Omarchy menüüs (`Super + Space`) _Välimus > Teema > Vali_ kaudu või hüpata otse teemavalijasse klahvikombinatsiooniga `Super + Ctrl + T`.

Iga teema kujundab töölaua, terminali, Neovimi, Activity Monitori (btop), sinu brauseri (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemise riba, menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Obsidiani puhul pead Omarchy teema käsitsi valima rakendusesiseselt _Välimus > Teemad_ kaudu.

Teemadel on hulk taustapilte, mille vahel saad valida klahvikombinatsiooniga `Super + Ctrl + W`. Oma piltide lisamise kohta vaata [taustapilte](40-backgrounds.md).

Viimane kaart _Veel teemasid_ avab kogukonna loodud teemad saidil [themes.omarchy.org](https://themes.omarchy.org). Otsimiseks kirjuta ja vajuta `Enter`, et valitud teema installida ja sellele lülituda. _Välimus > Teema > Värskenda_ toob nende uusimad versioonid. Saad ka [oma teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Välimus > Kursorid > Vali_, et komplekte oma praegustes värvides eelvaadata. **Kite**, vaikesäte, on volditud osutiga ja keerleva rõngaga. **Arcade** ühendab astmelised servad ja piksel-liivakella Arcade'i ikoonidega. **Monolith** on see kainem: sabata kiil, läbivalt sirged servad ja teravad nurgad ning ootamiseks plokkidest rõngas. Kõik kolm järgivad teemat vahetades sinu värve. Vali **Adwaita**, et standardkursorile tagasi minna.

Ise installitud kursoriteemad, paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need hoiavad oma värve.

Saad ka käivitada `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Installi komplekt Giti hoidlast _Välimus > Kursorid > Installi_ alt või käsuga `omarchy cursors install <git-url>`. Eemaldamiseks kasuta _Välimus > Kursorid > Eemalda_ või `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob Kite tagasi.

Töölaua osuti muutub kohe. Kui aken näitab ikka eelmist osutit, sulge rakendus ja ava see käivitajast uuesti. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad alles hoida kursori, mille nad käivitumisel laadisid. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduse ikoonid

Rakenduste käivitaja ja doki ikoonid on joonistatud sinu teema värvides, nii et need muutuvad koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi _Välimus > Ikoonid > Vali_ alt iga komplekti eelvaadete hulgast samamoodi, nagu valid teema:

- _Papercraft_ on vaikesäte: kõik, mis tuleb kaasa installituna, joonistatud ühes stiilis. Logoga tuntud rakendused nagu Chrome, HEY või YouTube säilitavad oma kuju ja võtavad teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikselkunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust ikooniga, mille selle tegija sellele andis.

#### Ikoonikomplektide installimine ja tegemine

Saad installida kellegi teise tehtud ikoonikomplekti _Välimus > Ikoonid > Installi_ alt (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada _Välimus > Ikoonid > Eemalda_ alt. _Välimus > Ikoonid > Värskenda_ toob sinu installitud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitajakirje) rea `Icon=` järgi:

- Faili lõpuga `.svg` kuvatakse sellisena, nagu see on.
- Faili lõpuga `.svg.tpl` joonistatakse teema värvides: kirjuta `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}` sinna, kuhu värv läheb.
- Lisa `preview.png`, et oma komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea lähtekoht. Vaikekomplekti üksiku ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitus ja sisselogimine

Ekraan, mis küsib arvuti käivitumisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta, teksti-, aktsendi- ja punased värvid ning Omarchy logo asemele selle oma pildi, kui sellel selline on, nii et eraldi avamiskujundust valida pole vaja. Teemal võib olla ka pilt sulgemiskuva jaoks. Apple Silicon Macidel hoiab ketta parooli ekraan Omarchy vaikekujundust olenemata teemast.

![Ketta parooli ekraan kolmes teemas, igas Omarchy logo ja parooliväli selle teema värvides](images/themes-login.webp)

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
