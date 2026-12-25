# Programu za Wavuti

Programu ya wavuti ni tovuti iliyo katika dirisha lake lisilo na fremu, ikiwa na ingizo lake katika menyu ya Omarchy na gridi ya programu na, ukipenda, hotkey yake yenyewe. Inahisi kama programu, lakini chini yake ni kivinjari chako. Omarchy huja na seti ya programu hizo, na unaweza kuongeza tovuti yoyote.

## Kuongeza yako mwenyewe

Ongeza programu ya wavuti kwa kutumia _Install > Web App_ katika menyu ya Omarchy (`Super + Space`). Itakuuliza jina la programu, URL ya programu, na URL ya ikoni, ikiwa haiwezi kupata ikoni kutoka kwenye tovuti yenyewe. Unaweza kupata ikoni nzuri za PNG kwa programu nyingi maarufu za wavuti kwenye [Dashboard Icons](https://dashboardicons.com).

Kisha itapatikana kupitia menyu ya Omarchy (`Super + Space`). Ili kuipa hotkey, au kubadilisha moja ya zilizopo, nenda kwenye _Setup > Keyboard > Keybindings_.

Ukitaka kuondoa programu ya wavuti, nenda tu kwenye _Remove > Web App_ katika menyu ya Omarchy.

Mambo mawili ya kujua:

- Ni bora kuingia katika akaunti zako zote kwa kutumia kivinjari cha kawaida kabla ya kutumia programu za wavuti. Dirisha lisilo na fremu halifanyi kazi vizuri na 1Password, kwa hivyo ni rahisi zaidi kuwa umeingia tayari.
- Ukiwa katika programu ya wavuti, unaweza kunakili URL ya sasa kwenye ubao wa kunakili kwa kutumia `Alt + Shift + L`.

## Programu za wavuti zinazokuja zikiwa zimesakinishwa

| Programu ya wavuti | Hotkey | Ni nini |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Barua pepe | `Super + Shift + E` (`Super + Shift + Alt + E` kwa barua pepe mpya) | Huduma ya barua pepe ambayo ni mbadala mzuri kwa watu waliochoshwa na Gmail, Outlook, au Apple Mail. Imetengenezwa na [37signals](https://37signals.com/), ambapo Omarchy ilianzia |
| HEY Calendar | `Super + Shift + C` | Kalenda inayokuja na HEY |
| [Basecamp](https://basecamp.com/) | Menyu ya Omarchy | Huduma ya usimamizi wa miradi inayosaidia timu ndogo kusonga haraka zaidi, ikiwa na kila kitu mahali pamoja badala ya mchanganyiko wa Trello, Slack, Asana, Notion, au chochote kile. Pia imetengenezwa na 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Bot ya gumzo ya AI maarufu zaidi duniani |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Bot ya gumzo ya xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Mojawapo ya huduma maarufu zaidi za utumaji ujumbe duniani. Hufunguka na kiendelezi cha Omarchy cha WhatsApp Slim, ambacho huifanya ifuate mandhari yako na kukunja orodha ya gumzo dirisha linapokuwa jembamba |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menyu ya Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` kwa chapisho jipya) | Mahali habari zinapoibuka kwanza |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Jukwaa maarufu zaidi la video duniani |
| [Netflix](https://www.netflix.com/) | Menyu ya Omarchy | Imejumuishwa kwenye usakinishaji mpya |
| [Zoom](https://zoom.us/) | Menyu ya Omarchy | Mfumo maarufu zaidi wa gumzo la video unaotumika nchini US. Omarchy hufunga mteja wa wavuti wa Zoom, na viungo vya mikutano ya Zoom hufunguka moja kwa moja ndani yake. Mikutano ya dakika 40 inaweza kufanywa bila akaunti ya kulipia |
| [Discord](https://discord.com/) | Menyu ya Omarchy | Mahali jumuiya nyingi za michezo na open source hukusanyika, ikiwemo [ya Omarchy yenyewe](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) pia ni programu ya wavuti, kwenye `Super + Shift + M`. Toleo la China hubadilisha huduma zisizofanya kazi katika China bara na huduma za ndani; angalia [kuzindua programu](10-hotkeys.md#launching-apps).

## Programu za Microsoft

Chagua _Install > Service > Microsoft_ ili kuongeza Outlook, Word, Excel, PowerPoint, Teams, na OneDrive kama programu za wavuti. Kila programu ina kizindua chake na hufunguka moja kwa moja, kwa kutumia URL za kibiashara za Microsoft 365 na wasifu wako wa kivinjari uliopo. Hufunguka katika madirisha yale yale yasiyo na fremu kama programu nyingine za wavuti za Omarchy; hazisakinishi mteja tofauti wa Teams for Linux.

Ondoa kifurushi kwa _Remove > Service > Microsoft_, au ondoa programu moja moja kwa _Remove > Web App_. Unaweza pia kusakinisha programu unazotaka tu kupitia _Install > Web App_.

### Wingu nyingine za Microsoft na wasifu wa kazi

Kwa wingu la serikali au la uhuru, hariri URL kwenye mstari wa `Exec=` katika kizindua husika chini ya `~/.local/share/applications/`, kama vile `Microsoft Teams.desktop`, kwa kutumia URL iliyotolewa na shirika lako. Andika `%` yoyote halisi katika mstari huo kama `%%`. Mabadiliko hutumika kwenye uzinduzi unaofuata. Kuendesha kisakinishi cha kifurushi tena hubadilisha vizindua vyake na URL chaguo-msingi.

Ili kuweka uingiaji wa kazi tofauti, ongeza saraka ya data ya kivinjari kwenye mstari wa `Exec=` wa kila kizindua:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Badilisha saraka ya mfano na njia kamili unayoichagua na utumie njia hiyo hiyo kwa vizindua vyote sita ili kushiriki uingiaji wa kazi kati yao. Programu za wavuti hutumia kivinjari kinachotumika kilichochaguliwa na Omarchy, zikirudi kwa Chrome, kisha Chromium, wakati kivinjari chaguo-msingi hakitumiki.
