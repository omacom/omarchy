# Vefforrit

Vefforrit er vefsíða í sínum eigin rammalausa glugga, með sína eigin færslu í Omarchy valmyndinni og forritayfirlitinu og, ef þú vilt, sinn eigin flýtilykil. Það líður eins og forrit, en það er vafrinn þinn undir yfirborðinu. Omarchy kemur með safn af þeim og þú getur bætt við hvaða síðu sem er.

## Að bæta við þínum eigin

Bættu við vefforriti með _Install > Web App_ í Omarchy valmyndinni (`Super + Space`). Það mun biðja þig um nafn forritsins, vefslóð forritsins og vefslóð táknsins, ef það getur ekki sótt táknið frá síðunni sjálfri. Þú getur fengið frábær PNG tákn fyrir mörg vinsæl vefforrit á [Dashboard Icons](https://dashboardicons.com).

Það verður þá aðgengilegt í gegnum Omarchy valmyndina (`Super + Space`). Til að gefa því flýtilykil, eða breyta einum af þeim sem fyrir eru, farðu í _Setup > Keyboard > Keybindings_.

Ef þú vilt fjarlægja vefforrit skaltu bara fara í _Remove > Web App_ í Omarchy valmyndinni.

Tvennt sem gott er að vita:

- Best er að skrá þig inn á alla reikningana þína með venjulegum vafra áður en þú notar vefforritin. Rammalausi glugginn virkar ekki vel með 1Password, svo það er auðveldara að vera þegar innskráður.
- Þegar þú ert í vefforriti geturðu afritað núverandi vefslóð á klippiborðið með `Alt + Shift + L`.

## Vefforritin sem fylgja með

| Vefforrit | Flýtilykill | Hvað það er |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` fyrir nýjan tölvupóst) | Tölvupóstþjónusta sem er frábær valkostur fyrir fólk sem er orðið þreytt á Gmail, Outlook eða Apple Mail. Hún er gerð af [37signals](https://37signals.com/), þar sem Omarchy á uppruna sinn |
| HEY Calendar | `Super + Shift + C` | Dagatalið sem fylgir HEY |
| [Basecamp](https://basecamp.com/) | Omarchy valmynd | Verkefnastjórnunarþjónusta sem hjálpar litlum teymum að vinna hraðar, með allt á einum stað í staðinn fyrir samsuðu af Trello, Slack, Asana, Notion eða hverju sem er. Einnig gert af 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Vinsælasta AI spjallmennið í heiminum |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Spjallmenni xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Ein vinsælasta skilaboðaþjónustan í heiminum. Hún opnast með WhatsApp Slim viðbót Omarchy, sem lætur hana fylgja þemanu þínu og fellur saman spjallalistann þegar glugginn er mjór |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy valmynd | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` fyrir nýja færslu) | Þar sem fréttirnar berast fyrst |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Vinsælasta myndbandsvettvangurinn í heiminum |
| [Netflix](https://www.netflix.com/) | Omarchy valmynd | Innifalið í nýjum uppsetningum |
| [Zoom](https://zoom.us/) | Omarchy valmynd | Vinsælasta myndspjallskerfið sem notað er í Bandaríkjunum. Omarchy vefur vefbiðlara Zoom inn og Zoom fundartenglar opnast beint í honum. Hægt er að halda 40 mínútna fundi án greidds aðgangs |
| [Discord](https://discord.com/) | Omarchy valmynd | Þar sem flest leikja- og opins hugbúnaðar samfélög hanga, þar á meðal [eigið samfélag Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) er líka vefforrit, á `Super + Shift + M`. Kínverska útgáfan skiptir út þjónustunum sem virka ekki á meginlandi Kína fyrir staðbundnar; sjá [að ræsa forrit](10-hotkeys.md#launching-apps).

## Microsoft forrit

Veldu _Install > Service > Microsoft_ til að bæta við Outlook, Word, Excel, PowerPoint, Teams og OneDrive sem vefforritum. Hvert forrit hefur sinn eigin ræsara og opnast beint, með viðskiptalegum Microsoft 365 vefslóðum og núverandi vafrasniði þínu. Þau opnast í sömu rammalausu gluggunum og önnur vefforrit Omarchy; þau setja ekki upp sérstaka Teams for Linux biðlarann.

Fjarlægðu pakkann með _Remove > Services > Microsoft_, eða fjarlægðu einstök forrit með _Remove > Web App_. Þú getur líka sett upp bara þau forrit sem þú vilt í gegnum _Install > Web App_.

### Önnur Microsoft ský og vinnusnið

Fyrir stjórnvalds- eða fullveldiský skaltu breyta vefslóðinni á `Exec=` línunni í viðeigandi ræsara undir `~/.local/share/applications/`, svo sem `Microsoft Teams.desktop`, með vefslóðinni sem stofnunin þín veitir. Skrifaðu hvert bókstaflegt `%` í þeirri línu sem `%%`. Breytingar taka gildi við næstu ræsingu. Að keyra pakkauppsetningarforritið aftur skiptir ræsurum þess út fyrir sjálfgefnu vefslóðirnar.

Til að halda vinnuinnskráningum aðskildum skaltu bæta vafragagnamöppu við `Exec=` línu hvers ræsara:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Skiptu út dæmamöppunni fyrir algilda slóð að eigin vali og notaðu sömu slóð fyrir alla sex ræsarana til að deila vinnuinnskráningum á milli þeirra. Vefforritin nota valinn studdan vafra Omarchy og falla til baka í Chrome, síðan Chromium, þegar sjálfgefni vafrinn er ekki studdur.
