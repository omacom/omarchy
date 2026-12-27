# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga tuleb kaasa kakskümmend kolm ilusat teemat. Neid saad valida Omarchy menüüs (`Super + Space`) jaotuses _Välimus > Teema > Vali_ või hüpata otse teemavalijasse klahvidega `Super + Ctrl + T`.

Iga teema kujundab töölauda, terminali, Neovimi, Activity Monitori (btop), sinu brauserit (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemist riba, menüüd, teatisi, helitugevuse ja heleduse hüpikaknaid ning lukustuskuva. Obsidianis pead Omarchy teema käsitsi valima rakenduse jaotuses _Välimus > Teemad_.

Teemadel on hulk taustapilte, mille vahel saad valida klahvidega `Super + Ctrl + W`. Oma piltide lisamise kohta vaata [taustapildid](40-backgrounds.md).

Veel teemasid leiad [lisateemade lehelt](https://omarchy.org/themes/) või saad isegi [oma teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Välimus > Kursorid > Vali_, et komplekte oma praegustes värvides eelvaadata. Vaikekomplektil **Kite** on volditud osuti ja pöörlev rõngas. **Arcade** ühendab astmelised servad ja pikslitest liivakella Arcade'i ikoonidega. **Monolith** on see kainem: sabata kiil, sirged servad ja teravad nurgad läbivalt ning ootamiseks klotsidest rõngas. Kõik kolm järgivad sinu värve, kui teemat vahetad. Standardkursori juurde naasmiseks vali **Adwaita**.

Kursoriteemad, mille installid ise paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need hoiavad oma värve.

Samuti saad käivitada käsud `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Installi komplekt Giti hoidlast jaotuses _Välimus > Kursorid > Installi_ või käsuga `omarchy cursors install <git-url>`. Komplekti eemaldamiseks kasuta jaotust _Välimus > Kursorid > Eemalda_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob Kite tagasi.

Töölauaosuti muutub kohe. Kui aken näitab endiselt eelmist osutit, sulge rakendus ja ava see käivitajast uuesti. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad hoida kursorit, mille nad käivitamisel laadisid. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitaja ja doki ikoonid on joonistatud sinu teema värvides, seega muutuvad need koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi jaotuses _Välimus > Ikoonid > Vali_ iga komplekti eelvaadete seast samamoodi, nagu valid teemat:

- _Papercraft_ on vaikekomplekt: kõik, mis tuleb installituna kaasa, on joonistatud ühes stiilis. Rakendused, mida tuntakse nende logo järgi, nagu Chrome, HEY või YouTube, hoiavad oma kuju ja võtavad teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikslikunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust ikooniga, mille selle tegija talle andis.

#### Ikoonikomplektide installimine ja tegemine

Kellegi teise tehtud ikoonikomplekti saad installida jaotuses _Välimus > Ikoonid > Installi_ (või käsuga `omarchy icons install <git url>`) ja selle jaotuses _Välimus > Ikoonid > Eemalda_ jälle eemaldada. _Välimus > Ikoonid > Värskenda_ toob sinu installitud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitajakirje) rea `Icon=` järgi:

- `.svg` lõpuga faili näidatakse sellisena, nagu see on.
- `.svg.tpl` lõpuga fail joonistatakse teema värvides: kirjuta värvi kohale `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}`.
- Lisa `preview.png`, et oma komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea koht alustamiseks. Vaikekomplekti ühe ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Kuva, mis küsib arvuti käivitamisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta-, teksti-, aktsendi- ja punased värvid, seega pole vaja eraldi avamiskujundust valida. Apple Siliconiga Macidel hoiab ketta parooli kuva Omarchy vaikekujundust, mis tahes teema puhul.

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
