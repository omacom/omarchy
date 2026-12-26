# Žiniatinklio programos

Žiniatinklio programa – tai svetainė atskirame berėmiame lange, su atskiru įrašu Omarchy meniu ir programų tinklelyje ir, jei norite, su atskiru sparčiuoju klavišu. Ji atrodo kaip programa, bet po ja slypi jūsų naršyklė. Omarchy pateikiama su jų rinkiniu, o jūs galite pridėti bet kurią svetainę.

## Kaip pridėti savo

Pridėkite žiniatinklio programą naudodami _Install > Web App_ Omarchy meniu (`Super + Space`). Ji paprašys programos pavadinimo, programos URL ir piktogramos URL, jei negalės gauti piktogramos iš pačios svetainės. Puikių PNG piktogramų daugeliui populiarių žiniatinklio programų galite rasti [Dashboard Icons](https://dashboardicons.com).

Tada ji bus pasiekiama per Omarchy meniu (`Super + Space`). Jei norite jai suteikti spartųjį klavišą arba pakeisti vieną iš esamų, eikite į _Setup > Keyboard > Keybindings_.

Jei norite pašalinti žiniatinklio programą, tiesiog eikite į _Remove > Web App_ Omarchy meniu.

Du dalykai, kuriuos verta žinoti:

- Geriausia į visas savo paskyras prisijungti įprasta naršykle dar prieš naudojant žiniatinklio programas. Berėmis langas prastai veikia su 1Password, todėl paprasčiau, kai jau esate prisijungę.
- Būdami žiniatinklio programoje, dabartinį URL galite nukopijuoti į iškarpinę naudodami `Alt + Shift + L`.

## Įdiegtos žiniatinklio programos

| Žiniatinklio programa | Spartusis klavišas | Kas tai |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` naujam el. laiškui) | El. pašto paslauga, kuri yra puiki alternatyva žmonėms, pavargusiems nuo Gmail, Outlook ar Apple Mail. Ją sukūrė [37signals](https://37signals.com/), kur ir atsirado Omarchy |
| HEY Calendar | `Super + Shift + C` | Kalendorius, pateikiamas su HEY |
| [Basecamp](https://basecamp.com/) | Omarchy meniu | Projektų valdymo paslauga, padedanti mažoms komandoms judėti greičiau, kai viskas yra vienoje vietoje, o ne Trello, Slack, Asana, Notion ir viso kito kratinyje. Taip pat sukurta 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Populiariausias dirbtinio intelekto pokalbių robotas pasaulyje |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI pokalbių robotas |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Viena populiariausių susirašinėjimo paslaugų pasaulyje. Ji atidaroma su Omarchy plėtiniu WhatsApp Slim, dėl kurio ji prisitaiko prie jūsų temos ir suskleidžia pokalbių sąrašą, kai langas siauras |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` naujam įrašui) | Kur pirmiausia pasirodo naujienos |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Populiariausia vaizdo įrašų platforma pasaulyje |
| [Netflix](https://www.netflix.com/) | Omarchy meniu | Įtraukta naujuose įdiegimuose |
| [Zoom](https://zoom.us/) | Omarchy meniu | Populiariausia vaizdo pokalbių sistema, naudojama JAV. Omarchy apgaubia Zoom žiniatinklio klientą, o Zoom susitikimų nuorodos atidaromos tiesiai jame. 40 minučių susitikimus galima rengti be mokamos paskyros |
| [Discord](https://discord.com/) | Omarchy meniu | Kur renkasi dauguma žaidimų ir atvirojo kodo bendruomenių, įskaitant [pačią Omarchy bendruomenę](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) taip pat yra žiniatinklio programa, pasiekiama `Super + Shift + M`. Kinijos leidime paslaugos, neveikiančios žemyninėje Kinijoje, pakeičiamos vietinėmis; žr. [programų paleidimas](10-hotkeys.md#launching-apps).

## Google programos

Naujuose įdiegimuose Omarchy meniu yra _Google Services_ paleidyklė. Ją atidarius, ji pakeičiama toliau išvardytomis žiniatinklio programomis.

Pasirinkite _Install > Service > Google_, kad pridėtumėte Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets ir Slides kaip žiniatinklio programas. Pašalinkite rinkinį naudodami _Remove > Service > Google_ arba pašalinkite atskiras programas naudodami _Remove > Web App_. _Remove > Preinstalls_ palieka rinkinį vietoje.

Dvi iš jų turi sparčiuosius klavišus, kurie atidaro svetainę nepriklausomai nuo to, ar įdiegėte rinkinį: `Super + Shift + Ctrl + G` – Messages, o `Super + Shift + P` – Photos.

## Microsoft programos

Pasirinkite _Install > Service > Microsoft_, kad pridėtumėte Outlook, Word, Excel, PowerPoint, Teams ir OneDrive kaip žiniatinklio programas. Kiekviena programa turi savo paleidyklę ir atidaroma tiesiogiai, naudodama komercinius Microsoft 365 URL ir jūsų esamą naršyklės profilį. Jos atidaromos tuose pačiuose berėmiuose languose kaip ir kitos Omarchy žiniatinklio programos; jos neįdiegia atskiro Teams for Linux kliento.

Pašalinkite rinkinį naudodami _Remove > Service > Microsoft_ arba pašalinkite atskiras programas naudodami _Remove > Web App_. Per _Install > Web App_ taip pat galite įdiegti tik tas programas, kurių norite.

### Kiti Microsoft debesys ir darbo profiliai

Jei naudojate vyriausybinį ar suverenų debesį, redaguokite URL eilutėje `Exec=` atitinkamoje paleidyklėje kataloge `~/.local/share/applications/`, pavyzdžiui, `Microsoft Teams.desktop`, naudodami jūsų organizacijos pateiktą URL. Kiekvieną pažodinį `%` toje eilutėje rašykite kaip `%%`. Pakeitimai įsigalioja kitą kartą paleidus. Dar kartą paleidus rinkinio diegimo programą, jos paleidyklės pakeičiamos numatytaisiais URL.

Kad darbo prisijungimai būtų atskirti, prie kiekvienos paleidyklės eilutės `Exec=` pridėkite naršyklės duomenų katalogą:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Pavyzdinį katalogą pakeiskite pasirinktu absoliučiu keliu ir naudokite tą patį kelią visoms šešioms paleidyklėms, kad darbo prisijungimai būtų bendrinami tarp jų. Žiniatinklio programos naudoja Omarchy pasirinktą palaikomą naršyklę, o kai numatytoji naršyklė nepalaikoma, pereina prie Chrome, tada prie Chromium.
