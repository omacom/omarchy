# Dotfiles

Cumraítear Omarchy go príomha trí na dotfiles mar a thugtar orthu a chónaíonn in `~/.config`. Breathnaítear orthu sin mar do chomhaid féin le haghaidh do chuid athruithe. Baineann na comhaid a chónaíonn in `/usr/share/omarchy` le Omarchy féin, agus níor chóir duit a bheith ag cur isteach orthu. Má chaithfidh tú rud ar bith in `/usr/share/omarchy` a athrú, ba chóir duit an luach a shárú in `~/.config` ina ionad.

Is féidir na príomhchumraíochtaí a chur in eagar díreach ó roghchlár Omarchy (`Super + Space`), cosúil le _Socrú > Méarchlár > Ceangail Eochrach_, _Socrú > Ionchur_, agus _Socrú > Cumraíocht > [file]_. Nuair a dhéanann tú ar an mbealach seo é, atosófar go huathoibríoch aon phróiseas a chaithfear a atosú tar éis eagarthóireachtaí cumraíochta tar éis duit an t-eagarthóir a dhúnadh (Plain ar shuiteálacha nua, Neovim ar mheaisíní a suiteáladh roimh 4.6; athraigh é trí _Socrú > Réamhshocruithe > Eagarthóir_).

Seo liosta de na príomhchomhaid in `~/.config` agus a rialaíonn siad:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | An phríomhchumraíocht Hyprland. Lódálann sé réamhshocruithe Omarchy móide do chomhaid sáraithe thíos. [Foghlaim tuilleadh faoi chumraíochtaí Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Do cheangail eochrach féin agus sáruithe ar na réamhshocruithe. |
| `~/.config/hypr/monitors.lua` | Socruithe monatóra nach gclúdaíonn an painéal monatóra, cosúil le rothlú, modhanna breise, nó monatóir a choinneáil múchta. |
| `~/.config/hypr/input.lua` | Rialaíonn sé leagan amach do mhéarchláir, do luch, agus socruithe do thaipéid rian. |
| `~/.config/hypr/looknfeel.lua` | Rialaíonn sé bearnaí, imill, beochana, agus an chuid eile den chuma. |
| `~/.config/hypr/autostart.lua` | Rialaíonn sé próisis bhreise a thosaítear leis an seisiún. |
| `~/.config/omarchy/shell.json` | Rialaíonn sé sliogán Omarchy: suíomh an bharra, an leagan amach, agus giuirléidí, móide amanna an spárálaí scáileáin, an ghlais, agus an díomhaointis. |
| `~/.config/foot/foot.ini` | Rialaíonn sé do theirminéal (is é foot an réamhshocrú). |
| `~/.XCompose` | Sainmhíníonn sé d'emoji mear-rochtana agus d'uathchríochnú ainm/ríomhphoist. Bí cinnte `omarchy-restart-xcompose` a rith tar éis athruithe a dhéanamh. |

Má dhéanann tú go leor athruithe sa deireadh chun do shocrú féin a mhionathrú, is smaoineamh maith é cúltaca a dhéanamh de na dotfiles seo go léir. [Is bealach iontach é Stow chun é sin a dhéanamh](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Ag tosú d'fheidhmchláir féin leis an seisiún

Más mian leat rud éigin a rith gach uair a logálann tú isteach — deamhan sioncronaithe, feidhmchlár comhrá, do script féin — cuir in `~/.config/hypr/autostart.lua` é:

```lua
o.launch_on_start("my-service")
```

Tosaíonn sé sin an t-ordú mar chuid den seisiún, agus mar sin glantar suas i gceart é nuair a logálann tú amach arís.

### Scripteanna a rith ar imeachtaí córais

Lámhachann Omarchy crúcaí ag roinnt chuimhneacháin, agus is féidir leat do scripteanna féin a chrochadh orthu. Cónaíonn siad in `~/.config/omarchy/hooks/<event>.d/`, eolaire amháin in aghaidh an imeachta, agus ritheann gach comhad ann nach gcríochnaíonn le `.sample` le bash nuair a tharlaíonn an imeacht:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Díreach tar éis don deasc a bheith tosaithe |
| `post-update` | Gar do dheireadh `omarchy update`, tar éis pacáistí, aistrithe, agus atosuithe seirbhíse, roimh uirlisí mise a nuashonrú |
| `pre-refresh-pacman` | Tar éis do `omarchy refresh pacman` an chumraíocht pacáistí a athshioncronú, roimh dó pacáistí a nuashonrú; ritheann athrú cainéil é le linn na céime athnuachana céanna sin |
| `theme-set` | Tar éis athrú téama (ainm an téama in `$1`) |
| `font-set` | Tar éis athrú cló (ainm an chló in `$1`) |
| `battery-low` | Nuair a éiríonn an ceallraí íseal (céatadán in `$1`) |

Is sa chrúca `pre-refresh-pacman` a bhaineann stórtha saincheaptha nó línte `IgnorePkg`, ós rud é go ritheann sé roimh an idirbheart pacáistí. Ritheann an dá cheann mar d'úsáideoir. Ritheann `post-update` fad is atá údarú sudo `omarchy update` fós úr, mar sin ní iarrfaidh crúca a úsáideann `sudo` d'fhocal faire arís ort; ritheann `pre-refresh-pacman` díreach tar éis do `omarchy refresh pacman` sudo a úsáid é féin.

Tá comhad `.sample` i ngach ceann de na heolairí sin cheana féin a thaispeánann cruth crúca — bain an `.sample` den ainm chun é a chur ag obair. Chun script atá scríofa agat in áit eile a shuiteáil, úsáid `omarchy hook install post-boot ~/my-hook`, a chóipeálann isteach é agus a dhéanann inrite é.

### Do iontrálacha roghchláir féin a chur leis

Is féidir roghchlár Omarchy (`Super + Space`) a leathnú le do shraitheanna féin trí `~/.config/omarchy/extensions/omarchy-menu.jsonc` a chur in eagar. Tá iontrálacha eochraithe le haitheantas poncaithe, agus is é an t-aitheantas a chuireann sa chrann iad, mar sin taispeántar `personal` ar an roghchlár fréimhe agus taispeántar `personal.notes` laistigh de:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Athúsáid aitheantas atá ann cheana agus sáróidh tú an tsraith sin in ionad ceann nua a chur leis. Tagann an comhad leis na réimsí go léir atá ar fáil doiciméadaithe mar nótaí tráchta.

### D'easpórtálacha sliogáin, feidhmeanna, agus ailiasanna féin a chur leis

Tagann Omarchy le roinnt ailiasanna eirgeanamaíochta agus feidhmeanna cabhracha, ach is an-choitianta é do chuid féin a bheith uait a chur leis. Ba chóir duit ailiasanna, feidhmeanna, agus easpórtálacha araon a chur in `~/.bashrc`. Ní shárófar an comhad seo ar nuashonruithe. Más mian leat aon cheann de réamhshocruithe Omarchy a athrú, is féidir leat iad a chur anseo go sábháilte freisin.

### Athróga timpeallachta a shocrú don deasc

Baineann easpórtálacha seisiúin deisce le `~/.config/uwsm/env.d/`. Ritheann na comhaid seo sula dtosaíonn do deasc, mar sin is féidir le hearráid sliogáin tú a sheoladh ar ais chuig an scáileán logála isteach. Coinnigh teirminéal atá ag obair ar oscailt fad a chuireann tú in eagar iad. Chun sárú a dhíchumasú, bog amach as `env.d` é. Féach [aisghabháil logála isteach](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) má chuireann athrú cosc ar logáil isteach.

### Comhaid inmheánacha Omarchy a athrú

Féach, is do ríomhaire féin é seo. Is féidir leat cibé rud is mian leat a dhéanamh leis, ach mholfainn duit gan athruithe a dhéanamh ar na comhaid in `/usr/share/omarchy` go díreach. Baineann siad le pacáiste pacman Omarchy, mar sin sárófar do chuid athruithe go simplí ar an gcéad nuashonrú eile. B'fhearr duit go mór aon réamhluachanna nach dtaitníonn leat a shárú san fhillteán `~/.config/*` ina ionad.

Is féidir leat beagnach gach rud a athrú ar an mbealach sin, cosúil leis na ceangail eochrach réamhshocraithe. Ní gá ach `~/.config/hypr/bindings.lua` a chur in eagar chun, abair, [Obsidian](https://obsidian.md/) a mhalartú le [Joplin](https://joplinapp.org/) (suiteáil le `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

Baineann `o.rebind` an ceangal atá ann cheana sula gcuireann sé a athsholáthar leis. Glacann sé na hargóintí céanna le `o.bind`, lena n-áirítear cabhróirí seolta agus roghanna ceangail. Úsáid `o.bind` chun ceangal a chur leis, nó `hl.unbind` chun ceann a bhaint gan é a athsholáthar.

Má éilíonn tú a bheith ag hacáil ar chomhaid inmheánacha Omarchy, aistrigh chuig an gcainéal dev trí _Nuashonrú > Cainéal > Dev_. Nascann sé sin Omarchy le seiceáil amach git den chód foinse in `~/omarchy`, a bhfuil saoirse agat a athrú mar is mian le do chroí. Níl aon duine anseo chun a rá leat cad ba cheart duit a dhéanamh!

### Aon athruithe a athshocrú

Má dhéanann tú praiseach de na cumraíochtaí sa deireadh, is féidir leat iad a chur ar ais chuig na réamhshocruithe i gcónaí trí _Nuashonrú > Cumraíocht_ i roghchlár Omarchy. Nó trí `omarchy reinstall configs` a rith chun gach rud a athshocrú.
