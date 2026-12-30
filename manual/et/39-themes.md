# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kakskümmend üheksa ilusat teemat. Saad nende vahel valida Omarchy menüüst (`Super + Space`) valikuga _Appearance > Theme > Choose_ või hüpata otse teemavalijasse klahvidega `Super + Ctrl + T`.

Iga teema kujundab töölaua, terminali, Neovimi, Activity Monitori (btop), sinu brauseri (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemise riba, menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Obsidianis pead Omarchy teema käsitsi valima rakendusesiseselt valikuga _Appearance > Themes_.

Teemadel on hulk taustapilte, mille vahel saad valida klahvidega `Super + Ctrl + W`. Enda piltide lisamise kohta vaata jaotist [taustapildid](40-backgrounds.md).

_Vintage Machines_ on omaette kaart lõpu pool. Vajuta selle avamiseks `Enter` ja vali _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ja _Omac OS X_ vahel, mis muudavad kogu töölaua teiseks arvutiks koos oma ikoonide, kursorite, tiitliribade, riba, ekraanisäästja ja lukustuskuvaga. `Escape` viib tagasi.

Viimane kaart _More themes_ avab kogukonna tehtud teemad aadressil [themes.omarchy.org](https://themes.omarchy.org). Otsimiseks kirjuta ja vajuta valitud teema installimiseks ja sellele lülitumiseks `Enter`. _Appearance > Theme > Update_ toob nende uusimad versioonid. Saad ka [ise teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Appearance > Cursors > Choose_, et komplekte oma praegustes värvides eelvaadata. **Kite**, vaikekomplekt, sisaldab volditud osutit ja pöörlevat rõngast. **Arcade** ühendab astmelised servad ja pikslitest liivakella Arcade'i ikoonidega. **Monolith** on kainem: sabata kiil, sirged servad ja teravad nurgad kõikjal ning ootamiseks klotsidest rõngas. Kõik kolm järgivad sinu värve, kui teemat vahetad. Tavalise kursori juurde naasmiseks vali **Adwaita**.

Kursoriteemad, mille ise installid, paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need säilitavad oma värvid.

Võid ka käivitada käsud `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Installi komplekt Giti hoidlast valikuga _Appearance > Cursors > Install_ või käsuga `omarchy cursors install <git-url>`. Selle eemaldamiseks kasuta valikut _Appearance > Cursors > Remove_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob Kite tagasi.

Töölaua osuti muutub kohe. Kui aken näitab ikka eelmist osutit, sulge rakendus ja ava see uuesti käivitajast. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad säilitada kursori, mille nad käivitamisel laadisid. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitajas ja dokis olevad ikoonid on joonistatud sinu teema värvides, seega muutuvad nad koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi valikuga _Appearance > Icons > Choose_ iga komplekti eelvaadete seast samamoodi, nagu valid teemat:

- _Papercraft_ on vaikekomplekt: kõik, mis on installitud, on joonistatud ühes stiilis. Rakendused, mida tuntakse nende logo järgi, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikslikunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust ikooniga, mille selle looja on sellele andnud.

#### Ikoonikomplektide installimine ja tegemine

Kellegi teise tehtud ikoonikomplekti saad installida valikuga _Appearance > Icons > Install_ (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada valikuga _Appearance > Icons > Remove_. _Appearance > Icons > Update_ toob sinu installitud komplektide uusima versiooni.

Enda komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitaja kirje) rea `Icon=` järgi:

- Lõpuga `.svg` faili näidatakse sellisena, nagu see on.
- Lõpuga `.svg.tpl` fail joonistatakse teema värvides: kirjuta `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}` sinna, kuhu värv kuulub.
- Lisa `preview.png`, et sinu komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea lähtekoht. Vaikekomplekti ühe ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Kuva, mis küsib arvuti käivitamisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad nad üle selle tausta, teksti, aktsentvärvi ja punase värvi ning oma pildi Omarchy logo asemel, kui teemal see on, nii et eraldi avamiskujundust pole vaja valida. Teemal võib olla ka pilt väljalülituskuva jaoks. Apple Silicon Macidel säilitab kettaparooli kuva Omarchy vaikeilme olenemata teemast.

![Kettaparooli kuva kolmes teemas, igaühes Omarchy logo ja parooliväli selle teema värvides](images/themes-login.webp)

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
