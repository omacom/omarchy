# Vefforrit

Vefforrit er vefsíða í eigin rammalausum glugga, með eigin færslu í Omarchy valmyndinni og forritayfirlitinu og, ef þú vilt, eigin flýtilykli. Það líður eins og forrit, en undir niðri er vafrinn þinn. Omarchy fylgir safn af þeim, og þú getur bætt við hvaða síðu sem er.

## Að bæta við þínum eigin

Bættu við vefforriti með _Setja upp > Vefforrit_ í Omarchy valmyndinni (`Super + Space`). Það mun biðja þig um nafn forritsins, vefslóð forritsins og vefslóð táknsins, ef það getur ekki sótt táknið frá síðunni sjálfri. Þú getur fengið frábær PNG tákn fyrir mörg vinsæl vefforrit á [Dashboard Icons](https://dashboardicons.com).

Það verður síðan aðgengilegt í gegnum Omarchy valmyndina (`Super + Space`). Til að gefa því flýtilykil, eða breyta einum af þeim sem fyrir eru, farðu í _Uppsetning > Lyklaborð > Lyklabindingar_.

Ef þú vilt fjarlægja vefforrit skaltu bara fara í _Fjarlægja > Vefforrit_ í Omarchy valmyndinni.

Tvennt sem gott er að vita:

- Best er að skrá þig inn á alla reikningana þína í venjulegum vafra áður en þú notar vefforritin. Rammalausi glugginn virkar ekki vel með 1Password, svo það er auðveldara að vera þegar innskráður.
- Þegar þú ert í vefforriti geturðu afritað núverandi vefslóð á klippiborðið með `Alt + Shift + L`.

## Vefforritin sem fylgja uppsett

| Vefforrit | Flýtilykill | Hvað það er |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` fyrir nýjan tölvupóst) | Tölvupóstþjónusta sem er frábær valkostur fyrir fólk sem er þreytt á Gmail, Outlook eða Apple Mail. Hún er gerð af [37signals](https://37signals.com/), þar sem Omarchy á uppruna sinn |
| HEY Calendar | `Super + Shift + C` | Dagatalið sem fylgir HEY |
| [Basecamp](https://basecamp.com/) | Omarchy valmynd | Verkefnastjórnunarþjónusta sem hjálpar litlum teymum að vinna hraðar, með öllu á einum stað í stað hrærigrauts af Trello, Slack, Asana, Notion eða hverju sem er. Einnig gerð af 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Vinsælasta gervigreindarspjallmennið í heiminum |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Spjallmenni xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Ein af vinsælustu skilaboðaþjónustum heims. Hún opnast með WhatsApp Slim viðbót Omarchy, sem lætur hana fylgja þemanu þínu og fellir spjallalistann saman þegar glugginn er mjór |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy valmynd | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` fyrir nýja færslu) | Þar sem fréttirnar berast fyrst |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Vinsælasta myndbandaveitan í heiminum |
| [Netflix](https://www.netflix.com/) | Omarchy valmynd | Fylgir með á nýjum uppsetningum |
| [Zoom](https://zoom.us/) | Omarchy valmynd | Vinsælasta myndfundakerfið sem notað er í Bandaríkjunum. Omarchy pakkar vefbiðlara Zoom, og Zoom fundartenglar opnast beint í hann. Hægt er að halda 40 mínútna fundi án greidds reiknings |
| [Discord](https://discord.com/) | Omarchy valmynd | Þar sem flest leikja- og opins hugbúnaðar-samfélög hanga, þar á meðal [eigið samfélag Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) er líka vefforrit, á `Super + Shift + M`. Kínaútgáfan skiptir þjónustunum sem virka ekki á meginlandi Kína út fyrir staðbundnar þjónustur; sjá [að ræsa forrit](10-hotkeys.md#launching-apps).

## Microsoft forrit

Veldu _Setja upp > Þjónusta > Microsoft_ til að bæta Outlook, Word, Excel, PowerPoint, Teams og OneDrive við sem vefforritum. Hvert forrit hefur sinn eigin ræsi og opnast beint, með viðskiptalegum Microsoft 365 vefslóðum og núverandi vafrasniði þínu. Þau opnast í sömu rammalausu gluggum og önnur vefforrit Omarchy; þau setja ekki upp aðskilda Teams for Linux biðlarann.

Fjarlægðu pakkann með _Fjarlægja > Þjónusta > Microsoft_, eða fjarlægðu einstök forrit með _Fjarlægja > Vefforrit_. Þú getur líka sett upp bara þau forrit sem þú vilt í gegnum _Setja upp > Vefforrit_.

### Önnur Microsoft ský og vinnusnið

Fyrir stjórnvalds- eða fullvalda ský skaltu breyta vefslóðinni á `Exec=` línunni í viðkomandi ræsi undir `~/.local/share/applications/`, svo sem `Microsoft Teams.desktop`, og nota vefslóðina sem stofnunin þín veitir. Skrifaðu hvert bókstaflegt `%` í þeirri línu sem `%%`. Breytingar taka gildi við næstu ræsingu. Ef pakkauppsetningarforritið er keyrt aftur skiptir það ræsum þess út fyrir sjálfgefnu vefslóðirnar.

Til að halda vinnuinnskráningum aðskildum skaltu bæta vafragagnamöppu við `Exec=` línu hvers ræsis:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Skiptu dæmamöppunni út fyrir algera slóð að eigin vali og notaðu sömu slóð fyrir alla sex ræsana til að deila vinnuinnskráningum á milli þeirra. Vefforritin nota valinn studdan vafra Omarchy og grípa til Chrome, síðan Chromium, þegar sjálfgefni vafrinn er ekki studdur.
