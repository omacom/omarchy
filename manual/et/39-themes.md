# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kakskümmend kaheksa kaunist teemat. Saad nende vahel valida Omarchy menüüs (`Super + Space`) valiku _Välimus > Teema > Vali_ kaudu või hüpata otse teemavalijasse klahvidega `Super + Ctrl + T`.

Iga teema kujundab töölaua, terminali, Neovimi, Activity Monitori (btop), su brauseri (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemise riba, menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Obsidiani puhul pead Omarchy teema valima käsitsi rakenduse sees valiku _Välimus > Teemad_ kaudu.

Teemadel on hulk taustapilte, mille vahel saad valida klahvidega `Super + Ctrl + W`. Enda piltide lisamise kohta vaata [taustapildid](40-backgrounds.md).

_Vintage Machines_ on lõpu lähedal omaette kaart. Vajuta selle avamiseks `Enter` ja vali _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ja _Omac OS X_ vahel, mis muudavad kogu töölaua teiseks arvutiks koos oma ikoonide, kursorite, tiitliribade, riba ja ekraanisäästjaga. `Escape` viib tagasi.

Viimane kaart _More themes_ avab kogukonna tehtud teemad saidil [themes.omarchy.org](https://themes.omarchy.org). Otsimiseks kirjuta ja vajuta `Enter`, et valitu installida ja sellele üle minna. _Välimus > Teema > Uuenda_ toob nende uusimad versioonid. Saad ka [ise teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Välimus > Kursorid > Vali_, et näha komplektide eelvaadet oma praegustes värvides. **Kite**, vaikekursor, on volditud osutiga ja pöörleva rõngaga. **Arcade** ühendab astmelised servad ja pikselliivakella Arcade'i ikoonidega. **Monolith** on kainem: sabata kiil, sirged servad ja teravad nurgad kõikjal ning ootamiseks klotsidest rõngas. Kõik kolm järgivad su värve, kui teemat vahetad. Standardkursori juurde naasmiseks vali **Adwaita**.

Kursoriteemad, mille installid ise paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need säilitavad oma värvid.

Saad käivitada ka käsud `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Installi komplekt Giti hoidlast valiku _Välimus > Kursorid > Installi_ alt või käsuga `omarchy cursors install <git-url>`. Eemaldamiseks kasuta valikut _Välimus > Kursorid > Eemalda_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob Kite'i tagasi.

Töölaua kursor muutub kohe. Kui aknas on endiselt eelmine kursor, sulge rakendus ja ava see uuesti käivitajast. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad säilitada kursori, mille nad käivitamisel laadisid. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitajas ja dokis olevad ikoonid on joonistatud su teema värvides, seega muutuvad need koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi valiku _Välimus > Ikoonid > Vali_ alt iga komplekti eelvaadete seast samamoodi, nagu valid teemat:

- _Papercraft_ on vaikekomplekt: kõik, mis on installitud, on joonistatud ühes stiilis. Rakendused, mida tuntakse logo järgi, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikslikunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust selle tegija antud ikooniga.

#### Ikoonikomplektide installimine ja tegemine

Kellegi teise tehtud ikoonikomplekti saad installida valikuga _Välimus > Ikoonid > Installi_ (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada valiku _Välimus > Ikoonid > Eemalda_ alt. _Välimus > Ikoonid > Uuenda_ toob installitud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop`-faili (selle käivitaja kirje) rea `Icon=` järgi:

- Fail, mille lõpp on `.svg`, kuvatakse sellisena, nagu see on.
- Fail, mille lõpp on `.svg.tpl`, joonistatakse teema värvides: kirjuta värvi kohale `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}`.
- Lisa `preview.png`, et oma komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate su ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea lähtekoht. Vaikekomplekti ühe ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitus ja sisselogimine

Kuva, mis küsib arvuti käivitumisel su draivi parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta, teksti, aktsendi ja punased värvid ning oma pildi Omarchy logo asemel, kui sellel selline on, nii et pole eraldi avamiskujundust, mida valida. Teemal võib olla ka pilt väljalülituskuva jaoks. Apple Siliconiga Macidel säilitab draivi parooli kuva Omarchy vaikekuju sõltumata teemast.

![Draivi parooli kuva kolmes teemas, igaühes Omarchy logo ja parooliväli selle teema värvides](images/themes-login.webp)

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
