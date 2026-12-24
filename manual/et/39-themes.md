# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kakskümmend kolm kaunist teemat. Nende vahel saad valida Omarchy menüüs _Välimus > Teema_ (`Super + Space`) või hüpata otse teemavalijasse klahvidega `Super + Ctrl + T`.

Iga teema kujundab töölauda, terminali, Neovimi, Activity Monitori (btop), sinu brauserit (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemist riba, menüüd, teateid, helitugevuse ja heleduse hüpikaknaid ning lukustuskuva. Obsidianis pead Omarchy teema valima käsitsi rakendusesiseselt valiku _Välimus > Teemad_ kaudu.

Teemadel on hulk taustapilte, mille vahel saad valida klahvidega `Super + Ctrl + W`. Oma piltide lisamise kohta vaata [taustapilte](40-backgrounds.md).

Veel teemasid leiad [lisateemade lehelt](https://omarchy.org/themes/) või saad isegi [oma teema teha](43-making-your-own-theme.md).

### Rakenduste ikoonid

Rakenduste käivitaja ja doki ikoonid on joonistatud sinu teema värvides, seega muutuvad need koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi jaotises _Välimus > Ikoonid_, iga komplekti eelvaadete seast, samamoodi nagu valid teemat:

- _Papercraft_ on vaikekomplekt: kõik, mis tuleb paigaldatuna kaasa, on joonistatud ühes stiilis. Logoga tuntud rakendused, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad omaks teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikselkunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust ikooniga, mille selle looja sellele andis.

#### Ikoonikomplektide paigaldamine ja tegemine

Kellegi teise tehtud ikoonikomplekti saad paigaldada valiku _Paigalda > Stiil > Ikoonid_ kaudu (või käsuga `omarchy icons install <git url>`) ja selle uuesti eemaldada jaotises _Eemalda > Ikoonid_. _Värskenda > Lisaikoonid_ toob sinu paigaldatud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitaja kirje) `Icon=` rea järgi:

- `.svg` lõpuga faili näidatakse sellisena, nagu see on.
- `.svg.tpl` lõpuga fail joonistatakse teema värvides: kirjuta `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}` sinna, kuhu värv kuulub.
- Lisa `preview.png`, et sinu komplekti valijas näidataks. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea koht, kust alustada. Vaikekomplekti ühe ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Käivitamine ja sisselogimine

Ekraan, mis küsib arvuti käivitumisel sinu ketta parooli, ja sisselogimiskuva järgivad samuti teemat. Iga kord, kui teemat vahetad, võtavad need üle selle tausta-, teksti-, aktsent- ja punased värvid, nii et eraldi avamiskujundust pole vaja valida. Apple Silicon Macidel säilitab ketta parooli kuva Omarchy vaikeilme olenemata teemast.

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
