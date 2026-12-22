# Programu za Wavuti

Programu ya wavuti ni tovuti katika dirisha lake lisilo na fremu, ikiwa na ingizo lake katika menyu ya Omarchy na gridi ya programu na, ukipenda, kitufe chake cha mkato. Inahisi kama programu, lakini chini yake ni kivinjari chako. Omarchy huja na seti ya programu hizo, na unaweza kuongeza tovuti yoyote.

## Kuongeza zako mwenyewe

Ongeza programu ya wavuti kwa kutumia _Sakinisha > Programu ya Wavuti_ katika menyu ya Omarchy (`Super + Space`). Itakuuliza jina la programu, URL ya programu, na URL ya ikoni, ikiwa haiwezi kupata ikoni kutoka kwenye tovuti yenyewe. Unaweza kupata ikoni bora za PNG za programu nyingi maarufu za wavuti kwenye [Dashboard Icons](https://dashboardicons.com).

Kisha itapatikana kupitia menyu ya Omarchy (`Super + Space`). Ili kuipa kitufe cha mkato, au kubadilisha kimoja cha vilivyopo, nenda kwenye _Usanidi > Kibodi > Viunganisho vya Vitufe_.

Ikiwa unataka kuondoa programu ya wavuti, nenda tu kwenye _Ondoa > Programu ya Wavuti_ katika menyu ya Omarchy.

Mambo mawili ya kujua:

- Ni bora kuingia katika akaunti zako zote kwa kutumia kivinjari cha kawaida kabla ya kutumia programu za wavuti. Dirisha lisilo na fremu halifanyi kazi vizuri na 1Password, kwa hiyo ni rahisi zaidi kuwa umeingia tayari.
- Ukiwa katika programu ya wavuti, unaweza kunakili URL ya sasa kwenye ubao wa kunakili kwa kutumia `Alt + Shift + L`.

## Programu za wavuti zinazokuja zikiwa zimesakinishwa

| Programu ya wavuti | Kitufe cha mkato | Ni nini |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Barua pepe | `Super + Shift + E` (`Super + Shift + Alt + E` kwa barua pepe mpya) | Huduma ya barua pepe ambayo ni mbadala mzuri kwa watu waliochoka na Gmail, Outlook, au Apple Mail. Imetengenezwa na [37signals](https://37signals.com/), ambako Omarchy ilianzia |
| HEY Calendar | `Super + Shift + C` | Kalenda inayokuja na HEY |
| [Basecamp](https://basecamp.com/) | Menyu ya Omarchy | Huduma ya usimamizi wa miradi inayosaidia timu ndogo kusonga mbele haraka, ikiwa na kila kitu mahali pamoja badala ya mchanganyiko wa Trello, Slack, Asana, Notion, au chochote kile. Pia imetengenezwa na 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Roboti ya soga ya AI maarufu zaidi duniani |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Roboti ya soga ya xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Moja ya huduma za kutuma ujumbe maarufu zaidi duniani. Hufunguka na kiendelezi cha WhatsApp Slim cha Omarchy, kinachoifanya ifuate mandhari yako na kukunja orodha ya soga wakati dirisha ni jembamba |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menyu ya Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` kwa chapisho jipya) | Ambapo habari hutokea kwanza |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Jukwaa la video maarufu zaidi duniani |
| [Netflix](https://www.netflix.com/) | Menyu ya Omarchy | Imejumuishwa kwenye usakinishaji mpya |
| [Zoom](https://zoom.us/) | Menyu ya Omarchy | Mfumo wa soga ya video maarufu zaidi unaotumiwa nchini Marekani. Omarchy hufunika mteja wa wavuti wa Zoom, na viungo vya mikutano ya Zoom hufunguka moja kwa moja ndani yake. Mikutano ya dakika 40 inaweza kufanyika bila akaunti ya kulipia |
| [Discord](https://discord.com/) | Menyu ya Omarchy | Ambapo jumuiya nyingi za michezo ya video na programu huria hukutana, ikiwa ni pamoja na [ya Omarchy yenyewe](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) pia ni programu ya wavuti, kwenye `Super + Shift + M`. Toleo la China hubadilisha huduma zisizofanya kazi katika China bara na huduma za ndani; angalia [kuzindua programu](10-hotkeys.md#launching-apps).

## Programu za Microsoft

Chagua _Sakinisha > Huduma > Microsoft_ ili kuongeza Outlook, Word, Excel, PowerPoint, Teams, na OneDrive kama programu za wavuti. Kila programu ina kizindua chake na hufunguka moja kwa moja, kwa kutumia URL za kibiashara za Microsoft 365 na wasifu wako wa kivinjari uliopo. Hufunguka katika madirisha yale yale yasiyo na fremu kama programu nyingine za wavuti za Omarchy; hazisakinishi mteja tofauti wa Teams for Linux.

Ondoa kifurushi kwa kutumia _Ondoa > Huduma > Microsoft_, au ondoa programu moja moja kwa kutumia _Ondoa > Programu ya Wavuti_. Unaweza pia kusakinisha programu unazotaka tu kupitia _Sakinisha > Programu ya Wavuti_.

### Wingu nyingine za Microsoft na wasifu wa kazini

Kwa wingu la serikali au la taifa, hariri URL kwenye mstari wa `Exec=` katika kizindua husika chini ya `~/.local/share/applications/`, kama vile `Microsoft Teams.desktop`, kwa kutumia URL iliyotolewa na shirika lako. Andika `%` yoyote halisi katika mstari huo kama `%%`. Mabadiliko hutumika katika uzinduaji unaofuata. Kuendesha kisakinishi cha kifurushi tena hubadilisha vizindua vyake na URL chaguomsingi.

Ili kuweka uingiaji wa kazini kuwa tofauti, ongeza saraka ya data ya kivinjari kwenye mstari wa `Exec=` wa kila kizindua:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Badilisha saraka ya mfano na njia kamili unayoichagua na utumie njia hiyo hiyo kwa vizindua vyote sita ili kushiriki uingiaji wa kazini kati yao. Programu za wavuti hutumia kivinjari kinachoauniwa kilichochaguliwa na Omarchy, na kurudi kwenye Chrome, kisha Chromium, wakati kivinjari chaguomsingi hakiauniwi.
