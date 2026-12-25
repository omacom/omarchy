# Žiniatinklio programos

Žiniatinklio programa yra svetainė atskirame lange be rėmelio, su atskiru įrašu Omarchy meniu ir programų tinklelyje ir, jei norite, su savo sparčiuoju klavišu. Ji atrodo kaip programa, bet po apačia veikia jūsų naršyklė. Omarchy pateikiama su tokių programų rinkiniu, o jūs galite pridėti bet kurią svetainę.

## Kaip pridėti savo

Pridėkite žiniatinklio programą naudodami _Install > Web App_ Omarchy meniu (`Super + Space`). Ji paprašys programos pavadinimo, programos URL ir piktogramos URL, jei negalės gauti piktogramos iš pačios svetainės. Puikių PNG piktogramų daugeliui populiarių žiniatinklio programų galite rasti [Dashboard Icons](https://dashboardicons.com).

Tada ji bus pasiekiama per Omarchy meniu (`Super + Space`). Kad suteiktumėte jai spartųjį klavišą arba pakeistumėte kurį nors esamą, eikite į _Setup > Keyboard > Keybindings_.

Jei norite pašalinti žiniatinklio programą, tiesiog eikite į _Remove > Web App_ Omarchy meniu.

Du dalykai, kuriuos reikia žinoti:

- Geriausia į visas savo paskyras prisijungti naudojant įprastą naršyklę prieš pradedant naudotis žiniatinklio programomis. Langas be rėmelio nelabai gerai veikia su 1Password, todėl lengviau, kai jau esate prisijungę.
- Kai esate žiniatinklio programoje, dabartinį URL į iškarpinę galite nukopijuoti naudodami `Alt + Shift + L`.

## Įdiegtos žiniatinklio programos

| Žiniatinklio programa | Spartusis klavišas | Kas tai |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` naujam el. laiškui) | El. pašto paslauga, kuri yra puiki alternatyva žmonėms, pavargusiems nuo Gmail, Outlook ar Apple Mail. Ją sukūrė [37signals](https://37signals.com/), kur ir atsirado Omarchy |
| HEY Calendar | `Super + Shift + C` | Kalendorius, pateikiamas kartu su HEY |
| [Basecamp](https://basecamp.com/) | Omarchy menu | Projektų valdymo paslauga, padedanti mažoms komandoms dirbti greičiau, kai viskas yra vienoje vietoje, o ne Trello, Slack, Asana, Notion ar dar ko nors mišrainėje. Taip pat sukurta 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Populiariausias AI pokalbių botas pasaulyje |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI pokalbių botas |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Viena populiariausių susirašinėjimo paslaugų pasaulyje. Ji atsidaro su Omarchy plėtiniu WhatsApp Slim, dėl kurio ji naudoja jūsų temą ir sutraukia pokalbių sąrašą, kai langas yra siauras |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menu | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` naujam įrašui) | Vieta, kur pirmiausia pasirodo naujienos |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Populiariausia vaizdo įrašų platforma pasaulyje |
| [Netflix](https://www.netflix.com/) | Omarchy menu | Pateikiama naujuose diegimuose |
| [Zoom](https://zoom.us/) | Omarchy menu | Populiariausia vaizdo pokalbių sistema, naudojama JAV. Omarchy apgaubia Zoom žiniatinklio klientą, o Zoom susitikimų nuorodos atsidaro tiesiai jame. 40 minučių susitikimus galima rengti be mokamos paskyros |
| [Discord](https://discord.com/) | Omarchy menu | Kur renkasi dauguma žaidimų ir atvirojo kodo bendruomenių, įskaitant [pačią Omarchy bendruomenę](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) taip pat yra žiniatinklio programa, paleidžiama `Super + Shift + M`. Kinijai skirtoje versijoje paslaugos, neveikiančios žemyninėje Kinijoje, pakeičiamos vietinėmis; žr. [programų paleidimas](10-hotkeys.md#launching-apps).

## Microsoft programos

Pasirinkite _Install > Service > Microsoft_, kad pridėtumėte Outlook, Word, Excel, PowerPoint, Teams ir OneDrive kaip žiniatinklio programas. Kiekviena programa turi savo paleidikį ir atsidaro tiesiogiai, naudodama komercinius Microsoft 365 URL ir jūsų esamą naršyklės profilį. Jos atsidaro tuose pačiuose languose be rėmelio kaip ir kitos Omarchy žiniatinklio programos; jos neįdiegia atskiro Teams for Linux kliento.

Pašalinkite rinkinį naudodami _Remove > Service > Microsoft_ arba pašalinkite atskiras programas naudodami _Remove > Web App_. Taip pat galite įdiegti tik norimas programas naudodami _Install > Web App_.

### Kitos Microsoft debesų aplinkos ir darbo profiliai

Vyriausybinei arba suvereniai debesų aplinkai redaguokite URL eilutėje `Exec=` atitinkamame paleidikyje, esančiame `~/.local/share/applications/`, pavyzdžiui, `Microsoft Teams.desktop`, naudodami jūsų organizacijos pateiktą URL. Bet kurį tiesioginį `%` toje eilutėje rašykite kaip `%%`. Pakeitimai įsigalios kitą kartą paleidus. Dar kartą paleidus rinkinio diegimo programą, jos paleidikiai bus pakeisti numatytaisiais URL.

Kad darbo prisijungimai liktų atskirti, prie kiekvieno paleidikio eilutės `Exec=` pridėkite naršyklės duomenų katalogą:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Pakeiskite pavyzdinį katalogą pasirinktu absoliučiu keliu ir naudokite tą patį kelią visiems šešiems paleidikiams, kad darbo prisijungimai būtų bendrinami tarp jų. Žiniatinklio programos naudoja Omarchy pasirinktą palaikomą naršyklę, o kai numatytoji naršyklė nepalaikoma, grįžta prie Chrome, tada prie Chromium.
