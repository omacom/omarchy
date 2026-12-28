# Téamaí

Socraíonn téama dathanna agus cúlra an chórais uile ag an am céanna. Tagann trí théama is fiche áille le Omarchy. Is féidir leat roghnú eatarthu trí _Dealramh > Téama > Roghnaigh_ i roghchlár Omarchy (`Super + Space`) nó léim go díreach chuig an roghnóir téama le `Super + Ctrl + T`.

Cuireann gach téama stíl ar an deasc, ar an teirminéal, ar Neovim, ar Activity Monitor (btop), ar do bhrabhsálaí (Chrome, Chromium, Edge nó Brave), agus ar bhlaosc iomlán Omarchy: an barra uachtarach, an roghchlár, na fógraí, na preabfhuinneoga fuaime agus gile, agus an scáileán glais. Maidir le Obsidian, caithfidh tú téama Omarchy a roghnú de láimh trí _Dealramh > Téamaí_ laistigh den aip.

Tá tacar íomhánna cúlra ag téamaí ar féidir leat roghnú eatarthu le `Super + Ctrl + W`. Féach [cúlraí](40-backgrounds.md) chun do chuid féin a chur leis.

Is féidir leat tuilleadh téamaí fós a fháil ar [an leathanach téamaí breise](https://omarchy.org/themes/) nó fiú [do théama féin a dhéanamh](43-making-your-own-theme.md).

### Cúrsóirí luiche

Oscail _Dealramh > Cúrsóirí > Roghnaigh_ chun réamhamharc a fháil ar na tacair i do dhathanna reatha. Tá pointeoir fillte agus fáinne sníomhach ag **Kite**, an réamhshocrú. Péireálann **Arcade** imill chéimneacha agus orláiste picteilín leis na deilbhíní Arcade. Is é **Monolith** an ceann staidéartha: ding gan eireaball, imill dhíreacha agus coirnéil chrua ar fud na háite, agus fáinne blocanna le haghaidh feithimh. Leanann an triúr acu do dhathanna nuair a athraíonn tú téamaí. Roghnaigh **Adwaita** chun filleadh ar an gcúrsóir caighdeánach.

Taispeántar téamaí cúrsóra a shuiteálann tú féin, ó phacáiste nó isteach in `~/.local/share/icons`, sa roghnóir céanna lena réamhamharc féin. Coinníonn siad a ndathanna féin.

Is féidir leat `omarchy cursors list`, `omarchy cursors current` agus `omarchy cursors set Kite` a rith freisin. Suiteáil tacar ó stór Git faoi _Dealramh > Cúrsóirí > Suiteáil_ nó le `omarchy cursors install <git-url>`. Chun ceann a bhaint, úsáid _Dealramh > Cúrsóirí > Bain_ nó `omarchy cursors remove <name>`. Má bhaintear an tacar gníomhach, tagann Kite ar ais.

Athraíonn pointeoir na deisce láithreach. Má thaispeánann fuinneog an pointeoir roimhe seo fós, scoir den aip agus oscail ón lainseálaí arís í. Is féidir le haipeanna Qt, Electron, XWayland agus Flatpak an cúrsóir a lódáil siad ag an tosú a choinneáil. Is féidir le teirminéal a bhí oscailte agat cheana an rogha roimhe seo a thabhairt ar aghaidh chuig a phróisis pháiste.

### Deilbhíní aipeanna

Tarraingítear na deilbhíní sa lainseálaí aipeanna agus sa doca i ndathanna do théama, mar sin athraíonn siad in éineacht leis. Tagann siad ó thacar deilbhíní, a roghnaíonn tú ar leithligh ón téama faoi _Dealramh > Deilbhíní > Roghnaigh_, ó réamhamhairc ar gach tacar, ar an mbealach céanna a roghnaíonn tú téama:

- Is é _Papercraft_ an réamhshocrú: gach rud a thagann suiteáilte, tarraingthe in aon stíl amháin. Coinníonn aipeanna a aithnítear lena lógó, ar nós Chrome, HEY, nó YouTube, a gcruth agus glacann siad dathanna an téama orthu féin.
- Tarraingíonn _Arcade_ na haipeanna céanna mar ealaín picteilín 8-giotán, mar a dhéanfadh sean-chonsól cluiche.
- Taispeánann _Original_ gach aip leis an deilbhín a thug a déantóir di.

#### Tacair deilbhíní a shuiteáil agus a dhéanamh

Is féidir leat tacar deilbhíní a rinne duine eile a shuiteáil le _Dealramh > Deilbhíní > Suiteáil_ (nó `omarchy icons install <git url>`), agus é a bhaint arís faoi _Dealramh > Deilbhíní > Bain_. Faigheann _Dealramh > Deilbhíní > Nuashonraigh_ an leagan is déanaí de na tacair atá suiteáilte agat.

Chun do cheann féin a dhéanamh, cuir do dheilbhíní in `~/.config/omarchy/icons/<name>/`, comhad amháin in aghaidh na haipe, ainmnithe i ndiaidh líne `Icon=` i gcomhad `.desktop` na haipe (a hiontráil lainseálaí):

- Taispeántar comhad dar críoch `.svg` mar atá sé.
- Tarraingítear comhad dar críoch `.svg.tpl` i ndathanna an téama: scríobh `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nó `{{ icon_orange }}` san áit a dtéann dath.
- Cuir `preview.png` leis chun do thacar a thaispeáint sa roghnóir. Gan ceann, tarraingíonn Omarchy réamhamharc ó do dheilbhíní.

Is áit mhaith é an tacar réamhshocraithe in `/usr/share/omarchy/icons/papercraft/` le tosú as. Chun deilbhín aonair den tacar réamhshocraithe a athrú, cuir do leagan in `~/.config/omarchy/icons/papercraft/`.

### Tosú agus logáil isteach

Leanann an scáileán a iarrann pasfhocal do dhiosca nuair a thosaíonn an ríomhaire, agus an scáileán logála isteach, an téama freisin. Gach uair a athraíonn tú téamaí, glacann siad a chúlra, a théacs, a dhathanna blas agus dearga, agus a phictiúr féin in áit lógó Omarchy má tá ceann aige, mar sin níl aon dearadh díghlasála ar leith le roghnú. Is féidir pictiúr don scáileán múchta a bheith ag téama freisin. Ar Apple Silicon Macs, coinníonn scáileán pasfhocail an diosca cuma réamhshocraithe Omarchy is cuma cén téama atá ann.

![Scáileán pasfhocail an diosca i dtrí théama, gach ceann le lógó Omarchy agus réimse pasfhocail i ndathanna an téama sin](images/themes-login.webp)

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
