# Téamaí

Socraíonn téama dathanna agus cúlra an chórais iomláin in éineacht. Tagann tríocha téama álainn le Omarchy. Is féidir leat roghnú eatarthu trí _Dealramh > Téama > Roghnaigh_ i roghchlár Omarchy (`Super + Space`) nó léim díreach chuig an roghnóir téamaí le `Super + Ctrl + T`.

Stílíonn gach téama an deasc, an teirminéal, Neovim, Activity Monitor (btop), do bhrabhsálaí (Chrome, Chromium, Edge nó Brave), agus blaosc iomlán Omarchy: an barra uachtarach, an roghchlár, fógraí, míreanna aníos toirte agus gile, agus an scáileán glais. Maidir le Obsidian, caithfidh tú téama Omarchy a roghnú de láimh trí _Dealramh > Téamaí_ laistigh den aip.

Tá sraith íomhánna cúlra ag téamaí ar féidir leat roghnú eatarthu le `Super + Ctrl + W`. Féach [cúlraí](40-backgrounds.md) chun do chinn féin a chur leis.

Is cárta dá chuid féin é _Vintage Machines_ gar don deireadh. Brúigh `Enter` chun é a oscailt agus roghnú as _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ agus _Omarchy XP_, a dhéanann ríomhaire eile den deasc ar fad, lena ndeilbhíní féin, lena bpointéirí féin, lena mbarraí teidil féin, lena mbarra féin, lena sábhálaí scáileáin féin agus lena scáileán glais féin. Téann `Escape` ar ais.

Osclaíonn an cárta deireanach, _Tuilleadh téamaí_, na téamaí a rinne an pobal ar [themes.omarchy.org](https://themes.omarchy.org). Clóscríobh chun cuardach a dhéanamh, agus brúigh `Enter` chun an ceann atá roghnaithe agat a shuiteáil agus athrú chuige. Faigheann _Dealramh > Téama > Nuashonraigh_ na leaganacha is nuaí uathu. Is féidir leat [do théama féin a dhéanamh](43-making-your-own-theme.md) freisin.

### Cúrsóirí luiche

Oscail _Dealramh > Cúrsóirí > Roghnaigh_ chun na sraitheanna a réamhamharc i do dhathanna reatha. Tá pointéir fillte agus fáinne sníomhach ag **Kite**, an réamhshocrú. Péireálann **Arcade** imill chéimneacha agus uaireadóir gainimh picteilín leis na deilbhíní Arcade. Is é **Monolith** an ceann sóbartha: ding gan eireaball, imill dhíreacha agus coirnéil chrua ar fud na háite, agus fáinne blocanna le haghaidh feithimh. Leanann an triúr acu do dhathanna nuair a athraíonn tú téamaí. Roghnaigh **Adwaita** chun filleadh ar an gcúrsóir caighdeánach.

Taispeántar téamaí cúrsóra a shuiteálann tú féin, ó phacáiste nó isteach i `~/.local/share/icons`, sa roghnóir céanna lena réamhamharc féin. Coinníonn siad a ndathanna féin.

Is féidir leat `omarchy cursors list`, `omarchy cursors current` agus `omarchy cursors set Kite` a rith freisin. Suiteáil sraith ó stór Git faoi _Dealramh > Cúrsóirí > Suiteáil_ nó le `omarchy cursors install <git-url>`. Chun ceann a bhaint, bain úsáid as _Dealramh > Cúrsóirí > Bain_ nó `omarchy cursors remove <name>`. Tugann baint na sraithe gníomhaí Kite ar ais.

Athraíonn pointéir na deisce láithreach. Má thaispeánann fuinneog an pointéir roimhe seo fós, fág an aip agus athoscail ón lainseálaí í. Is féidir le haipeanna Qt, Electron, XWayland agus Flatpak an cúrsóir a lódáil siad ag an am tosaithe a choinneáil. Is féidir le teirminéal a bhí oscailte agat cheana an rogha roimhe seo a thabhairt ar aghaidh dá pháistí.

### Deilbhíní aipeanna

Tarraingítear na deilbhíní sa lainseálaí aipeanna agus sa duga i ndathanna do théama, mar sin athraíonn siad in éineacht leis. Tagann siad ó shraith deilbhíní, a roghnaíonn tú ar leith ón téama faoi _Dealramh > Deilbhíní > Roghnaigh_, ó réamhamhairc ar gach sraith, ar an mbealach céanna a roghnaíonn tú téama:

- Is é _Papercraft_ an réamhshocrú: gach rud a thagann suiteáilte, tarraingthe i stíl amháin. Coinníonn aipeanna a aithnítear lena lógó, cosúil le Chrome, HEY, nó YouTube, a gcruth agus glacann siad dathanna an téama chucu.
- Tarraingíonn _Arcade_ na haipeanna céanna mar ealaín picteilín 8-giotán, mar a dhéanfadh seanchonsól cluichí.
- Tarraingíonn _Cutout_ iad mar chlónna troma gearrtha de láimh le himeall páipéir. Is é an tsraith a thagann le _Bound_ é.
- Taispeánann _Original_ gach aip leis an deilbhín a thug a déantóir di.

#### Sraitheanna deilbhíní a shuiteáil agus a dhéanamh

Is féidir leat sraith deilbhíní a rinne duine eile a shuiteáil le _Dealramh > Deilbhíní > Suiteáil_ (nó `omarchy icons install <git url>`), agus í a bhaint arís faoi _Dealramh > Deilbhíní > Bain_. Faigheann _Dealramh > Deilbhíní > Nuashonraigh_ an leagan is déanaí de na sraitheanna atá suiteáilte agat.

Chun do cheann féin a dhéanamh, cuir do dheilbhíní i `~/.config/omarchy/icons/<name>/`, comhad amháin in aghaidh na haipe, ainmnithe i ndiaidh líne `Icon=` chomhad `.desktop` na haipe (a hiontráil lainseálaí):

- Taispeántar comhad dar críoch `.svg` mar atá sé.
- Tarraingítear comhad dar críoch `.svg.tpl` i ndathanna an téama: scríobh `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` nó `{{ icon_orange }}` nuair a théann dath.
- Cuir `preview.png` leis chun do shraith a thaispeáint sa roghnóir. Gan ceann, tarraingíonn Omarchy réamhamharc ó do dheilbhíní.

Is áit mhaith í an tsraith réamhshocraithe in `/usr/share/omarchy/icons/papercraft/` chun tosú aisti. Chun deilbhín aonair den tsraith réamhshocraithe a athrú, cuir do leagan i `~/.config/omarchy/icons/papercraft/`.

### Tosú agus logáil isteach

Leanann an scáileán a iarrann pasfhocal do dhiosca nuair a thosaíonn an ríomhaire, agus an scáileán logála isteach, an téama freisin. Gach uair a athraíonn tú téamaí, glacann siad a chúlra, a théacs, a dhath blas agus a dhathanna dearga chucu, agus a phictiúr féin in áit lógó Omarchy má tá ceann aige, mar sin níl aon dearadh díghlasála ar leith le roghnú. Is féidir pictiúr don scáileán múchta a bheith ag téama freisin. Ar Apple Silicon Macs, coinníonn an scáileán pasfhocail diosca cuma réamhshocraithe Omarchy is cuma cén téama é.

![An scáileán pasfhocail diosca i dtrí théama, gach ceann le lógó Omarchy agus réimse an phasfhocail i ndathanna an téama sin](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
