# Teemad

Teema määrab korraga kogu süsteemi värvid ja tausta. Omarchyga on kaasas kakskümmend kolm kaunist teemat. Nende vahel saad valida Omarchy menüüs (`Super + Space`) valiku _Välimus > Teema > Vali_ kaudu või hüpata otse teemavalijasse klahvidega `Super + Ctrl + T`.

Iga teema kujundab töölaua, terminali, Neovimi, Tegevusmonitori (btop), sinu brauseri (Chrome, Chromium, Edge või Brave) ja kogu Omarchy kesta: ülemise riba, menüü, teavitused, helitugevuse ja heleduse hüpikaknad ning lukustuskuva. Obsidianis pead Omarchy teema valima käsitsi rakenduse sees valiku _Välimus > Teemad_ kaudu.

Teemadel on hulk taustapilte, mille vahel saad valida klahvidega `Super + Ctrl + W`. Enda piltide lisamise kohta vaata [taustapilte](40-backgrounds.md).

Veel rohkem teemasid leiad [lisateemade lehelt](https://omarchy.org/themes/) või saad isegi [oma teema teha](43-making-your-own-theme.md).

### Hiirekursorid

Ava _Välimus > Kursorid > Vali_, et näha komplektide eelvaadet oma praegustes värvides. **Kite**, vaikekomplekt, on volditud osuti ja pöörleva rõngaga. **Arcade** ühendab astmelised servad ja pikslitest liivakella Arcade'i ikoonidega. **Monolith** on kainem valik: sabata kiil, sirged servad ja teravad nurgad läbivalt ning ootamiseks klotsidest rõngas. Kõik kolm järgivad teemat vahetades sinu värve. Vali **Adwaita**, et naasta tavakursori juurde.

Ise installitud kursoriteemad, kas paketist või kausta `~/.local/share/icons`, ilmuvad samasse valijasse oma eelvaatega. Need hoiavad oma värve.

Saad ka käivitada käsud `omarchy cursors list`, `omarchy cursors current` ja `omarchy cursors set Kite`. Installi komplekt Git repositooriumist valiku _Välimus > Kursorid > Installi_ kaudu või käsuga `omarchy cursors install <git-url>`. Eemaldamiseks kasuta valikut _Välimus > Kursorid > Eemalda_ või käsku `omarchy cursors remove <name>`. Aktiivse komplekti eemaldamine toob Kite tagasi.

Töölaua osuti muutub kohe. Kui aken näitab endiselt eelmist osutit, sulge rakendus ja ava see käivitajast uuesti. Qt, Electron, XWayland ja Flatpak rakendused võivad säilitada kursori, mille nad käivitumisel laadisid. Juba avatud terminal võib eelmise valiku oma alamprotsessidele edasi anda.

### Rakenduste ikoonid

Rakenduste käivitaja ja doki ikoonid on joonistatud sinu teema värvides, nii et need muutuvad koos teemaga. Need pärinevad ikoonikomplektist, mille valid teemast eraldi valiku _Välimus > Ikoonid > Vali_ alt iga komplekti eelvaadete seast samamoodi, nagu valid teemat:

- _Papercraft_ on vaikekomplekt: kõik installituga kaasas olev on joonistatud ühes stiilis. Rakendused, mida tuntakse logo järgi, nagu Chrome, HEY või YouTube, säilitavad oma kuju ja võtavad teema värvid.
- _Arcade_ joonistab samad rakendused 8-bitise pikslikunstina, nagu vana mängukonsool teeks.
- _Original_ näitab iga rakendust ikooniga, mille selle tegija sellele andis.

#### Ikoonikomplektide installimine ja tegemine

Saad installida kellegi teise tehtud ikoonikomplekti valikuga _Välimus > Ikoonid > Installi_ (või käsuga `omarchy icons install <git url>`) ja eemaldada selle taas valiku _Välimus > Ikoonid > Eemalda_ alt. _Välimus > Ikoonid > Värskenda_ toob installitud komplektide uusima versiooni.

Oma komplekti tegemiseks pane ikoonid kausta `~/.config/omarchy/icons/<name>/`, üks fail iga rakenduse kohta, nimega rakenduse `.desktop` faili (selle käivitaja kirje) rea `Icon=` järgi:

- `.svg`-ga lõppev fail kuvatakse sellisena, nagu see on.
- `.svg.tpl`-ga lõppevat faili joonistatakse teema värvides: kirjuta värvi kohale `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` või `{{ icon_orange }}`.
- Lisa `preview.png`, et näidata oma komplekti valijas. Ilma selleta joonistab Omarchy eelvaate sinu ikoonidest.

Vaikekomplekt kaustas `/usr/share/omarchy/icons/papercraft/` on hea koht alustamiseks. Vaikekomplekti üksiku ikooni muutmiseks pane oma versioon kausta `~/.config/omarchy/icons/papercraft/`.

### Alglaadimine ja sisselogimine

Ekraan, mis küsib arvuti käivitumisel sinu ketta parooli, ja sisselogimisekraan järgivad samuti teemat. Iga kord, kui vahetad teemat, võtavad need üle teema tausta-, teksti-, aktsendi- ja punased värvid ning teema oma pildi Omarchy logo asemel, kui sellel selline on, nii et eraldi avamiskujundust valida pole vaja. Teemal võib olla ka pilt väljalülitamisekraani jaoks. Apple Silicon Macidel säilitab ketta parooli ekraan Omarchy vaikeilme olenemata teemast.

![Ketta parooli ekraan kolmes teemas, igas Omarchy logo ja parooli väli selle teema värvides](images/themes-login.webp)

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
