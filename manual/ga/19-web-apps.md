# Aipeanna Gréasáin

Aip ghréasáin is ea suíomh gréasáin ina fhuinneog féin gan fráma, lena iontráil féin i roghchlár Omarchy agus sa ghreille aipeanna agus, más mian leat, a eochair aicearra féin. Mothaíonn sé mar aip, ach is é do bhrabhsálaí atá faoi. Tagann sraith díobh le Omarchy, agus is féidir leat aon suíomh a chur leis.

## Do cheann féin a chur leis

Cuir aip ghréasáin leis trí _Install > Web App_ a úsáid i roghchlár Omarchy (`Super + Space`). Iarrfaidh sé ainm na haipe ort, URL na haipe, agus URL na deilbhe, mura féidir leis an deilbhín a fháil ón suíomh féin. Is féidir deilbhíní PNG iontacha a fháil do go leor aipeanna gréasáin a bhfuil an-tóir orthu ar [Dashboard Icons](https://dashboardicons.com).

Beidh sé inrochtana ansin trí roghchlár Omarchy (`Super + Space`). Chun eochair aicearra a thabhairt dó, nó ceann de na cinn atá ann cheana a athrú, téigh go _Setup > Keyboard > Keybindings_.

Más mian leat aip ghréasáin a bhaint, níl le déanamh ach dul go _Remove > Web App_ i roghchlár Omarchy.

Dhá rud is ceart a bheith ar eolas agat:

- Is fearr logáil isteach i do chuntais go léir le brabhsálaí rialta sula n-úsáideann tú na haipeanna gréasáin. Ní oibríonn an fhuinneog gan fráma go maith le 1Password, mar sin is fusa a bheith logáilte isteach cheana féin.
- Nuair atá tú in aip ghréasáin, is féidir leat an URL reatha a chóipeáil chuig an ngearrthaisce le `Alt + Shift + L`.

## Na haipeanna gréasáin a thagann suiteáilte

| Aip ghréasáin | Eochair aicearra | Cad é |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` le haghaidh ríomhphoist nua) | Seirbhís ríomhphoist atá ina rogha iontach do dhaoine atá tuirseach de Gmail, Outlook, nó Apple Mail. Is é [37signals](https://37signals.com/) a dhéanann é, áit ar tháinig Omarchy ar an saol |
| HEY Calendar | `Super + Shift + C` | An féilire a thagann le HEY |
| [Basecamp](https://basecamp.com/) | Roghchlár Omarchy | Seirbhís bainistíochta tionscadal a chabhraíonn le foirne beaga bogadh níos tapúla, le gach rud in aon áit amháin in ionad meascán mearaí de Trello, Slack, Asana, Notion, nó cibé rud. Arna dhéanamh ag 37signals freisin |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | An bota comhrá AI is mó tóir ar domhan |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Bota comhrá xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Ceann de na seirbhísí teachtaireachtaí is mó tóir ar domhan. Osclaíonn sé le síntéiseán WhatsApp Slim Omarchy, a fhágann go leanann sé do théama agus a laghdaíonn an liosta comhráite nuair atá an fhuinneog cúng |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Roghchlár Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` le haghaidh postála nua) | Áit a mbriseann an nuacht |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | An t-ardán físeán is mó tóir ar domhan |
| [Netflix](https://www.netflix.com/) | Roghchlár Omarchy | San áireamh ar shuiteálacha nua |
| [Zoom](https://zoom.us/) | Roghchlár Omarchy | An córas comhrá físe is mó tóir a úsáidtear sna SA. Fillteann Omarchy cliant gréasáin Zoom, agus osclaíonn naisc chruinnithe Zoom díreach isteach ann. Is féidir cruinnithe 40 nóiméad a reáchtáil gan cuntas íoctha |
| [Discord](https://discord.com/) | Roghchlár Omarchy | Áit a mbíonn an chuid is mó de phobail chearrbhachais agus pobail foinse oscailte, lena n-áirítear [pobal Omarchy féin](https://discord.gg/tXFUdasqhY) |

Is aip ghréasáin é [Spotify](22-commercial-apps-services.md#spotify) freisin, ar `Super + Shift + M`. Malartaíonn eagrán na Síne na seirbhísí nach n-oibríonn i mórthír na Síne le cinn áitiúla; féach [aipeanna a sheoladh](10-hotkeys.md#launching-apps).

## Aipeanna Microsoft

Roghnaigh _Install > Service > Microsoft_ chun Outlook, Word, Excel, PowerPoint, Teams, agus OneDrive a chur leis mar aipeanna gréasáin. Tá a tosaitheoir féin ag gach aip agus osclaíonn sé go díreach, ag úsáid URLanna tráchtála Microsoft 365 agus do phróifíl bhrabhsálaí atá ann cheana. Osclaíonn siad sna fuinneoga céanna gan fráma le haipeanna gréasáin eile Omarchy; ní shuiteálann siad an cliant ar leith Teams for Linux.

Bain an beart le _Remove > Services > Microsoft_, nó bain aipeanna aonair le _Remove > Web App_. Is féidir leat na haipeanna atá uait amháin a shuiteáil freisin trí _Install > Web App_.

### Néalacha Microsoft eile agus próifílí oibre

Le haghaidh néil rialtais nó néil cheannasaigh, cuir an URL in eagar ar an líne `Exec=` sa tosaitheoir ábhartha faoi `~/.local/share/applications/`, amhail `Microsoft Teams.desktop`, ag úsáid an URL a sholáthraíonn d'eagraíocht. Scríobh aon `%` litriúil sa líne sin mar `%%`. Tiocfaidh athruithe i bhfeidhm ag an gcéad seoladh eile. Má ritheann tú suiteálaí an bhearta arís, cuirfidh sé na URLanna réamhshocraithe in ionad a tosaitheoirí.

Chun logálacha isteach oibre a choinneáil ar leithligh, cuir eolaire sonraí brabhsálaí i gceangal le líne `Exec=` gach tosaitheora:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Cuir cosán absalóideach de do rogha féin in ionad an eolaire shamplaigh agus bain úsáid as an gcosán céanna do na sé thosaitheoir go léir chun logálacha isteach oibre a roinnt eatarthu. Úsáideann na haipeanna gréasáin an brabhsálaí tacaithe atá roghnaithe ag Omarchy, ag titim siar go Chrome, ansin Chromium, nuair nach dtacaítear leis an mbrabhsálaí réamhshocraithe.
