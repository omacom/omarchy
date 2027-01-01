# Vefforrit

Vefforrit er vefsíða í sínum eigin rammalausa glugga, með sína eigin færslu í Omarchy-valmyndinni og forritayfirlitinu og, ef þú vilt, sinn eigin flýtilykil. Það líður eins og forrit, en undir niðri er það vafrinn þinn. Omarchy fylgir með safn af þeim og þú getur bætt við hvaða vefsíðu sem er.

## Að bæta við þínum eigin

Bættu við vefforriti með _Install > Web App_ í Omarchy-valmyndinni (`Super + Space`). Það mun biðja þig um nafn forritsins, vefslóð forritsins og vefslóð táknsins, ef það getur ekki sótt táknið af vefnum sjálfum. Þú getur fengið frábær PNG-tákn fyrir mörg vinsæl vefforrit á [Dashboard Icons](https://dashboardicons.com).

Það verður síðan aðgengilegt í gegnum Omarchy-valmyndina (`Super + Space`). Til að gefa því flýtilykil, eða breyta einum af þeim sem þegar eru til, farðu í _Setup > Keyboard > Keybindings_.

Ef þú vilt fjarlægja vefforrit skaltu bara fara í _Remove > Web App_ í Omarchy-valmyndinni.

Tvö atriði sem gott er að vita:

- Best er að skrá þig inn á alla reikningana þína með venjulegum vafra áður en þú notar vefforritin. Rammalausi glugginn virkar ekki vel með 1Password, svo það er auðveldara að vera þegar skráður inn.
- Þegar þú ert í vefforriti geturðu afritað núverandi vefslóð á klippiborðið með `Alt + Shift + L`.

## Vefforritin sem fylgja með

| Vefforrit | Flýtilykill | Hvað það er |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` fyrir nýjan tölvupóst) | Tölvupóstþjónusta sem er frábær valkostur fyrir fólk sem er orðið þreytt á Gmail, Outlook eða Apple Mail. Hún er gerð af [37signals](https://37signals.com/), þar sem Omarchy á uppruna sinn |
| HEY Calendar | `Super + Shift + C` | Dagatalið sem fylgir HEY |
| [Basecamp](https://basecamp.com/) | Omarchy-valmynd | Verkefnastjórnunarþjónusta sem hjálpar litlum teymum að vinna hraðar, með allt á einum stað í stað grauts af Trello, Slack, Asana, Notion eða hverju sem er. Einnig gerð af 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Vinsælasta gervigreindarspjallmenni heims |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Spjallmenni xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Ein vinsælasta skilaboðaþjónusta heims. Hún opnast með WhatsApp Slim-viðbót Omarchy, sem lætur hana fylgja þemanu þínu og fellir saman spjalllistann þegar glugginn er mjór |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` fyrir nýja færslu) | Þar sem fréttirnar berast fyrst |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Vinsælasta myndskeiðaveita heims |
| [Netflix](https://www.netflix.com/) | Omarchy-valmynd | Fylgir með í nýjum uppsetningum |
| [Zoom](https://zoom.us/) | Omarchy-valmynd | Vinsælasta myndspjallskerfið sem notað er í Bandaríkjunum. Omarchy pakkar inn vefbiðlara Zoom og Zoom-fundatenglar opnast beint í honum. Hægt er að halda 40 mínútna fundi án þess að vera með greiddan reikning |
| [Discord](https://discord.com/) | Omarchy-valmynd | Þar sem flest leikja- og opins hugbúnaðar samfélög halda til, þar á meðal [eigið samfélag Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) er líka vefforrit, á `Super + Shift + M`. Kínverska útgáfan skiptir þjónustunum sem virka ekki á meginlandi Kína út fyrir staðbundnar; sjá [að ræsa forrit](10-hotkeys.md#launching-apps).

## Google-forrit

Nýjar uppsetningar fylgja með _Google Services_ ræsiforriti í Omarchy-valmyndinni. Opnaðu það og í staðinn koma vefforritin hér að neðan.

Veldu _Install > Service > Google_ til að bæta Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets og Slides við sem vefforritum. Fjarlægðu pakkann með _Remove > Service > Google_, eða fjarlægðu einstök forrit með _Remove > Web App_. _Remove > Preinstalls_ skilur pakkann eftir óhreyfðan.

Tvö þeirra eru með flýtilykla sem opna vefinn hvort sem þú hefur sett pakkann upp eða ekki: `Super + Shift + Ctrl + G` fyrir Messages og `Super + Shift + P` fyrir Photos.

## Microsoft-forrit

Veldu _Install > Service > Microsoft_ til að bæta Outlook, Word, Excel, PowerPoint, Teams og OneDrive við sem vefforritum. Hvert forrit er með sinn eigin ræsiforrit og opnast beint, með viðskiptavænum Microsoft 365-vefslóðum og núverandi vafrasniði þínu. Þau opnast í sömu rammalausu gluggunum og önnur vefforrit Omarchy; þau setja ekki upp sérstaka Teams for Linux-biðlarann.

Fjarlægðu pakkann með _Remove > Service > Microsoft_, eða fjarlægðu einstök forrit með _Remove > Web App_. Þú getur líka sett upp bara þau forrit sem þú vilt í gegnum _Install > Web App_.

### Önnur Microsoft-ský og vinnusnið

Fyrir opinbert ský eða fullvelda ský skaltu breyta vefslóðinni á `Exec=`-línunni í viðkomandi ræsiforriti undir `~/.local/share/applications/`, svo sem `Microsoft Teams.desktop`, og nota vefslóðina sem stofnunin þín gefur upp. Skrifaðu hvert bókstaflegt `%` í þeirri línu sem `%%`. Breytingarnar taka gildi við næstu ræsingu. Ef þú keyrir uppsetningarforrit pakkans aftur skiptir það ræsiforritum hans út fyrir sjálfgefnu vefslóðirnar.

Til að halda innskráningum í vinnunni aðskildum skaltu bæta vafragagnamöppu við `Exec=`-línu hvers ræsiforrits:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Skiptu dæmamöppunni út fyrir algera slóð að eigin vali og notaðu sömu slóðina fyrir öll sex ræsiforritin til að deila innskráningum í vinnunni á milli þeirra. Vefforritin nota valinn studdan vafra Omarchy og víkja til Chrome, síðan Chromium, þegar sjálfgefni vafrinn er ekki studdur.
