# Téamaí

Socraíonn téama dathanna agus cúlra an chórais iomláin ag an am céanna. Tagann trí théama is fiche álainn le Omarchy. Is féidir leat roghnú eatarthu trí _Cuma > Téama > Roghnaigh_ i roghchlár Omarchy (`Super + Space`) nó dul díreach chuig roghnóir na dtéamaí le `Super + Ctrl + T`.

Cuireann gach téama stíl ar an deasc, ar an teirminéal, ar Neovim, ar an Monatóir Gníomhaíochta (btop), ar do bhrabhsálaí (Chrome, Chromium, Edge nó Brave), agus ar an bhlaosc Omarchy ar fad: an barra ar bharr, an roghchlár, fógraí, míreanna aníos an fhuaime agus na gile, agus an scáileán glasála. Maidir le Obsidian, caithfidh tú téama Omarchy a roghnú de láimh trí _Cuma > Téamaí_ taobh istigh den aip.

Tá sraith íomhánna cúlra ag téamaí ar féidir leat roghnú eatarthu le `Super + Ctrl + W`. Féach [cúlraí](40-backgrounds.md) le do chuid féin a chur leis.

Is féidir leat níos mó téamaí fós a fháil ar [leathanach na dtéamaí breise](https://omarchy.org/themes/) nó fiú [do théama féin a dhéanamh](43-making-your-own-theme.md).

### Cúrsóirí luiche

Oscail _Cuma > Cúrsóirí > Roghnaigh_ chun na sraitheanna a réamhamharc i do dhathanna reatha. Tá pointeoir fillte agus fáinne rothlaithe ag **Kite**, an réamhshocrú. Péireálann **Arcade** imill chéimneacha agus orláiste picteilín leis na deilbhíní Arcade. Leanann an dá cheann do dhathanna nuair a athraíonn tú téamaí. Roghnaigh **Adwaita** chun filleadh ar an gcúrsóir caighdeánach.

Taispeántar téamaí cúrsóra a shuiteálann tú féin, ó phacáiste nó isteach in `~/.local/share/icons`, sa roghnóir céanna lena réamhamharc féin. Coinníonn siad a ndathanna féin.

Is féidir leat `omarchy cursors list`, `omarchy cursors current` agus `omarchy cursors set Kite` a rith freisin. Suiteáil sraith ó stór Git faoi _Cuma > Cúrsóirí > Suiteáil_ nó le `omarchy cursors install <git-url>`. Chun ceann a bhaint, úsáid _Cuma > Cúrsóirí > Bain_ nó `omarchy cursors remove <name>`. Tugann baint na sraithe atá gníomhach Kite ar ais.

Athraíonn pointeoir na deisce láithreach. Má tá an pointeoir roimhe sin fós le feiceáil i bhfuinneog, éirigh as an aip agus oscail arís ón seoladóir í. Is féidir le haipeanna Qt, Electron, XWayland agus Flatpak an cúrsóir a lódáil siad ag an tosú a choinneáil. Is féidir le teirminéal a bhí oscailte agat cheana an rogha roimhe sin a chur ar aghaidh chuig a pháistí.

### Deilbhíní aipeanna

Tarraingítear na deilbhíní sa seoladóir aipeanna agus sa doc i ndathanna do théama, mar sin athraíonn siad in éineacht leis. Tagann siad ó shraith deilbhíní, a roghnaíonn tú ar leithligh ón téama faoi _Cuma > Deilbhíní > Roghnaigh_, ó réamhamhairc ar gach sraith, ar an mbealach céanna a roghnaíonn tú téama:

- Is é _Papercraft_ an réamhshocrú: gach rud a thagann suiteáilte, tarraingthe i stíl amháin. Coinníonn aipeanna atá aitheanta as a lógó, cosúil le Chrome, HEY, nó YouTube, a gcruth agus glacann siad dathanna an téama orthu féin.
- Tarraingíonn _Arcade_ na haipeanna céanna mar ealaín picteilín 8-giotán, mar a dhéanfadh sean-chonsól cluichí.
- Taispeánann _Original_ gach aip leis an deilbhín a thug a déantóir di.

#### Sraitheanna deilbhíní a shuiteáil agus a dhéanamh

Is féidir leat sraith deilbhíní atá déanta ag duine eile a shuiteáil le _Cuma > Deilbhíní > Suiteáil_ (nó `omarchy icons install <git url>`), agus í a bhaint arís faoi _Cuma > Deilbhíní > Bain_. Faigheann _Cuma > Deilbhíní > Nuashonraigh_ an leagan is déanaí de na sraitheanna atá suiteáilte agat.

Chun do cheann féin a dhéanamh, cuir do dheilbhíní in `~/.config/omarchy/icons/<name>/`, comhad amháin in aghaidh na haipe, ainmnithe i ndiaidh líne `Icon=` chomhad `.desktop` na haipe (a hiontráil seoladóra):

- Taispeántar comhad dar críoch `.svg` mar atá sé.
- Tarraingítear comhad dar críoch `.svg.tpl` i ndathanna an téama: scríobh `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nó `{{ icon_orange }}` san áit a dtéann dath.
- Cuir `preview.png` leis chun do shraith a thaispeáint sa roghnóir. Gan ceann, tarraingíonn Omarchy réamhamharc ó do dheilbhíní.

Is áit mhaith í an tsraith réamhshocraithe in `/usr/share/omarchy/icons/papercraft/` le tosú aisti. Chun deilbhín aonair den tsraith réamhshocraithe a athrú, cuir do leagan in `~/.config/omarchy/icons/papercraft/`.

### Tosú agus logáil isteach

Leanann an scáileán a iarrann pasfhocal do thiomántáin nuair a thosaíonn an ríomhaire, agus an scáileán logála isteach, an téama freisin. Gach uair a athraíonn tú téamaí, glacann siad a chúlra, a théacs, a dhath béime, agus a dhathanna dearga, mar sin níl dearadh ar leith le roghnú chun é a dhíghlasáil. Ar ríomhairí Mac Apple Silicon, coinníonn scáileán pasfhocail an thiomántáin cuma réamhshocraithe Omarchy is cuma cén téama atá ann.

![Scáileán pasfhocail an thiomántáin i dtrí théama, gach ceann le lógó Omarchy agus réimse pasfhocail i ndathanna an téama sin](images/themes-login.webp)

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
