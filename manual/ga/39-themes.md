# Téamaí

Socraíonn téama dathanna agus cúlra an chórais ar fad ag an am céanna. Tagann fiche ocht téama álainn le Omarchy. Is féidir leat roghnú eatarthu trí _Dealramh > Téama > Roghnaigh_ i roghchlár Omarchy (`Super + Space`) nó léim díreach chuig an roghnóir téamaí le `Super + Ctrl + T`.

Tugann gach téama stíl don deasc, don teirminéal, do Neovim, don Activity Monitor (btop), do do bhrabhsálaí (Chrome, Chromium, Edge nó Brave), agus do bhlaosc iomlán Omarchy: an barra ar bharr, an roghchlár, fógraí, míreanna aníos na fuaime agus na gile, agus an scáileán glais. I gcás Obsidian, caithfidh tú téama Omarchy a roghnú de láimh trí _Dealramh > Téamaí_ laistigh den aip.

Tá sraith íomhánna cúlra ag téamaí ar féidir leat roghnú eatarthu le `Super + Ctrl + W`. Féach [cúlraí](40-backgrounds.md) chun do chinn féin a chur leis.

Is cárta leis féin é _Vintage Machines_ i dtreo an deiridh. Brúigh `Enter` chun é a oscailt agus roghnaigh ó _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ agus _Omac OS X_, a iompaíonn an deasc ar fad ina ríomhaire eile, lena ndeilbhíní, pointeoirí, barraí teidil, barra, spárálaí scáileáin agus scáileán glais féin. Téann `Escape` ar ais.

Osclaíonn an cárta deireanach, _More themes_, na téamaí atá déanta ag an bpobal ar [themes.omarchy.org](https://themes.omarchy.org). Clóscríobh chun cuardach a dhéanamh, agus brúigh `Enter` chun an ceann atá roghnaithe agat a shuiteáil agus athrú chuige. Faigheann _Dealramh > Téama > Nuashonrú_ na leaganacha is nuaí acu. Is féidir leat [do théama féin a dhéanamh](43-making-your-own-theme.md) freisin.

### Cúrsóirí luiche

Oscail _Dealramh > Cúrsóirí > Roghnaigh_ chun réamhamharc a fháil ar na tacair i do dhathanna reatha. Tá pointeoir fillte agus fáinne rothlach ag **Kite**, an réamhshocrú. In **Arcade** bíonn imill chéimneacha agus uaireadóir gainimh picteilíne mar aon le deilbhíní Arcade. Is é **Monolith** an ceann sollúnta: ding gan eireaball, imill dhíreacha agus coirnéil chrua ar fud, agus fáinne blocanna le haghaidh feithimh. Leanann an triúr ar fad do dhathanna nuair a athraíonn tú téamaí. Roghnaigh **Adwaita** chun filleadh ar an gcúrsóir caighdeánach.

Tagann téamaí cúrsóra a shuiteálann tú féin, ó phacáiste nó isteach i `~/.local/share/icons`, chun solais sa roghnóir céanna lena réamhamharc féin. Coinníonn siad a ndathanna féin.

Is féidir leat `omarchy cursors list`, `omarchy cursors current` agus `omarchy cursors set Kite` a rith freisin. Suiteáil tacar ó stór Git faoi _Dealramh > Cúrsóirí > Suiteáil_ nó le `omarchy cursors install <git-url>`. Chun ceann a bhaint, bain úsáid as _Dealramh > Cúrsóirí > Bain_ nó `omarchy cursors remove <name>`. Má bhaintear an tacar gníomhach, tagann Kite ar ais.

Athraíonn pointeoir na deisce láithreach. Má tá an pointeoir roimhe sin á thaispeáint ag fuinneog go fóill, scoir den aip agus athoscail ón lainseálaí í. Is féidir le haipeanna Qt, Electron, XWayland agus Flatpak an cúrsóir a lódáil siad ag an am tosaithe a choinneáil. Is féidir le teirminéal a bhí oscailte agat cheana an rogha roimhe sin a chur ar aghaidh chuig a pháistí.

### Deilbhíní aipeanna

Línítear na deilbhíní sa lainseálaí aipeanna agus sa duga i ndathanna do théama, mar sin athraíonn siad in éineacht leis. Tagann siad ó thacar deilbhíní, a roghnaíonn tú ar leithligh ón téama faoi _Dealramh > Deilbhíní > Roghnaigh_, ó réamhamhairc ar gach tacar, ar an mbealach céanna a roghnaíonn tú téama:

- Is é _Papercraft_ an réamhshocrú: gach rud a thagann suiteáilte, líníte i stíl amháin. Coinníonn aipeanna a aithnítear lena lógó, cosúil le Chrome, HEY, nó YouTube, a gcruth agus glacann siad dathanna an téama.
- Líníonn _Arcade_ na haipeanna céanna mar ealaín picteilín 8-giotán, mar a dhéanfadh sean-chonsól cluiche.
- Taispeánann _Original_ gach aip leis an deilbhín a thug a déantóir di.

#### Tacair deilbhíní a shuiteáil agus a dhéanamh

Is féidir leat tacar deilbhíní atá déanta ag duine eile a shuiteáil le _Dealramh > Deilbhíní > Suiteáil_ (nó `omarchy icons install <git url>`), agus é a bhaint arís faoi _Dealramh > Deilbhíní > Bain_. Faigheann _Dealramh > Deilbhíní > Nuashonrú_ an leagan is déanaí de na tacair atá suiteáilte agat.

Chun do thacar féin a dhéanamh, cuir do dheilbhíní i `~/.config/omarchy/icons/<name>/`, comhad amháin in aghaidh na haipe, ainmnithe i ndiaidh líne `Icon=` chomhad `.desktop` na haipe (a hiontráil lainseálaí):

- Taispeántar comhad dar críoch `.svg` mar atá sé.
- Línítear comhad dar críoch `.svg.tpl` i ndathanna an téama: scríobh `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nó `{{ icon_orange }}` san áit a dtéann dath.
- Cuir `preview.png` leis chun do thacar a thaispeáint sa roghnóir. Gan ceann, líníonn Omarchy réamhamharc ó do dheilbhíní.

Is áit mhaith é an tacar réamhshocraithe in `/usr/share/omarchy/icons/papercraft/` chun tosú uaidh. Chun deilbhín amháin den tacar réamhshocraithe a athrú, cuir do leagan i `~/.config/omarchy/icons/papercraft/`.

### Tosú agus logáil isteach

Leanann an téama an scáileán a iarrann pasfhocal do thiomántáin nuair a thosaíonn an ríomhaire, agus an scáileán logála isteach, freisin. Gach uair a athraíonn tú téamaí, glacann siad a chúlra, a théacs, a dhath aicsint agus a dhathanna dearga, agus a phictiúr féin in áit lógó Omarchy má tá ceann aige, mar sin níl aon dearadh díghlasála ar leith le roghnú. Is féidir pictiúr don scáileán múchta a bheith ag téama freisin. Ar Apple Silicon Macs, coinníonn scáileán pasfhocail an tiomántáin cuma réamhshocraithe Omarchy is cuma cén téama é.

![An scáileán pasfhocail tiomántáin i dtrí théama, gach ceann le lógó Omarchy agus réimse pasfhocail i ndathanna an téama sin](images/themes-login.webp)

### Na téamaí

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
