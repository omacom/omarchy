# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kolmkümmend kaunist teemat. Neid saad valida Omarchy menüüs (`Super + Space`) valiku _Appearance > Theme > Choose_ kaudu või hüpata otse teemavalijasse klahvidega `Super + Ctrl + T`.

Iga teema kujundab töölaua, terminali, Neovimi, Activity Monitori (btop), sinu brauseri (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülariba, menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Obsidianis pead Omarchy teema valima käsitsi rakendusesiseselt valiku _Appearance > Themes_ kaudu.

Teemadel on hulk taustapilte, mille vahel saad valida klahvidega `Super + Ctrl + W`. Oma piltide lisamise kohta vaata jaotist [taustapildid](40-backgrounds.md).

_Vintage Machines_ on lõpu lähedal omaette kaart. Vajuta selle avamiseks `Enter` ja vali _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ ja _Omarchy XP_ vahel, mis muudavad kogu töölaua teiseks arvutiks koos oma ikoonide, kursorite, tiitliribade, riba, ekraanisäästja ja lukustuskuvaga. `Escape` viib tagasi.

Viimane kaart _More themes_ avab kogukonna tehtud teemad aadressil [themes.omarchy.org](https://themes.omarchy.org). Otsimiseks hakka trükkima ja vajuta `Enter`, et valitud teema installida ja sellele lülituda. _Appearance > Theme > Update_ toob nende uusimad versioonid. Saad ka [oma teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Appearance > Cursors > Choose_, et komplekte oma praegustes värvides eelvaadata. Vaikekomplektil **Kite** on volditud kursor ja pöörlev rõngas. **Arcade** ühendab astmelised servad ja pikslitest liivakella Arcade'i ikoonidega. **Monolith** on tagasihoidlik: sabata kiil, sirged servad ja teravad nurgad kõikjal ning ootamiseks klotsidest rõngas. Kõik kolm järgivad teemat vahetades sinu värve. Standardkursorile naasmiseks vali **Adwaita**.

Kursoriteemad, mille ise installid, kas paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need hoiavad oma värve.

Võid ka käitada käsud `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Komplekti installimiseks Git repositooriumist kasuta valikut _Appearance > Cursors > Install_ või käsku `omarchy cursors install <git-url>`. Eemaldamiseks kasuta valikut _Appearance > Cursors > Remove_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob Kite'i tagasi.

Töölaua kursor muutub kohe. Kui aken näitab endiselt eelmist kursorit, sulge rakendus ja ava see käivitajast uuesti. Qt, Electroni, XWaylandi ja Flatpaki rakendused võivad säilitada kursori, mille nad käivitamisel laadisid. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitaja ja doki ikoonid on joonistatud sinu teema värvides, seega muutuvad need koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi valiku _Appearance > Icons > Choose_ alt iga komplekti eelvaadete järgi, samamoodi nagu teemat valid:

- _Papercraft_ on vaikekomplekt: kõik installituga kaasa tulev, ühes stiilis joonistatud. Rakendused, mida tuntakse logo järgi, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikslikunstina, nagu vana mängukonsool teeks.
- _Cutout_ joonistab need julgete käsitsi lõigatud trükistena, millel on paberiserv. See on komplekt, millega _Bound_ kaasa tuleb.
- _Original_ näitab iga rakendust ikooniga, mille selle tegija sellele andis.

#### Ikoonikomplektide installimine ja tegemine

Teise tehtud ikoonikomplekti saad installida valikuga _Appearance > Icons > Install_ (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada valiku _Appearance > Icons > Remove_ alt. _Appearance > Icons > Update_ toob installitud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitajakirje) `Icon=` rea järgi:

- Lõpuga `.svg` faili näidatakse nii, nagu see on.
- Lõpuga `.svg.tpl` fail joonistatakse teema värvides: kirjuta värvi kohale `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}`.
- Lisa `preview.png`, et komplekti valijas näidata. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea lähtekoht. Vaikekomplekti üksiku ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Kuva, mis küsib arvuti käivitamisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta-, teksti-, aktsent- ja punased värvid ning oma pildi Omarchy logo asemel, kui teemal selline on, nii et eraldi avamiskujundust pole vaja valida. Teemal võib olla ka pilt väljalülituskuva jaoks. Apple Siliconiga Macidel säilitab ketta parooli kuva Omarchy vaikeilme olenemata teemast.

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
