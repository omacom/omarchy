# Žiniatinklio programos

Žiniatinklio programa yra svetainė atskirame berėmiame lange, su atskiru įrašu Omarchy meniu ir programų tinklelyje ir, jei norite, su atskiru sparčiuoju klavišu. Ji atrodo kaip programa, bet po ja slepiasi jūsų naršyklė. Omarchy pateikiama su tokių programų rinkiniu, o jūs galite pridėti bet kurią svetainę.

## Pridėkite savų

Pridėkite žiniatinklio programą Omarchy meniu pasirinkę _Diegti > Žiniatinklio programa_ (`Super + Space`). Ji paprašys programos pavadinimo, programos URL ir piktogramos URL, jei negalės gauti piktogramos iš pačios svetainės. Daugelio populiarių žiniatinklio programų puikių PNG piktogramų galite rasti [Dashboard Icons](https://dashboardicons.com).

Tada ji bus pasiekiama per Omarchy meniu (`Super + Space`). Norėdami suteikti jai spartųjį klavišą arba pakeisti vieną iš esamų, eikite į _Sąranka > Klaviatūra > Klavišų priskyrimai_.

Jei norite pašalinti žiniatinklio programą, Omarchy meniu tiesiog eikite į _Šalinti > Žiniatinklio programa_.

Du dalykai, kuriuos verta žinoti:

- Geriausia prieš naudojant žiniatinklio programas prie visų savo paskyrų prisijungti naudojant įprastą naršyklę. Berėmis langas prastai veikia su 1Password, todėl lengviau, kai jau esate prisijungę.
- Būdami žiniatinklio programoje, dabartinį URL galite nukopijuoti į iškarpinę paspaudę `Alt + Shift + L`.

## Žiniatinklio programos, kurios įdiegiamos kartu

| Žiniatinklio programa | Spartusis klavišas | Kas tai yra |
| --- | --- | --- |
| [HEY](https://www.hey.com/) El. paštas | `Super + Shift + E` (`Super + Shift + Alt + E` naujam el. laiškui) | El. pašto paslauga, kuri yra puiki alternatyva žmonėms, pavargusiems nuo Gmail, Outlook ar Apple Mail. Ją sukūrė [37signals](https://37signals.com/), kur ir atsirado Omarchy |
| HEY Calendar | `Super + Shift + C` | Kalendorius, kuris pateikiamas kartu su HEY |
| [Basecamp](https://basecamp.com/) | Omarchy meniu | Projektų valdymo paslauga, padedanti mažoms komandoms judėti greičiau, kai viskas yra vienoje vietoje, o ne išmėtyta tarp Trello, Slack, Asana, Notion ar dar ko nors. Taip pat sukurta 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Populiariausias AI pokalbių robotas pasaulyje |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI pokalbių robotas |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Viena populiariausių susirašinėjimo paslaugų pasaulyje. Ji atidaroma su Omarchy WhatsApp Slim plėtiniu, dėl kurio prisitaiko prie jūsų temos ir suskleidžia pokalbių sąrašą, kai langas siauras |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy meniu | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` naujam įrašui) | Kur pirmiausia sklinda naujienos |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Populiariausia vaizdo įrašų platforma pasaulyje |
| [Netflix](https://www.netflix.com/) | Omarchy meniu | Įtraukta į naujus diegimus |
| [Zoom](https://zoom.us/) | Omarchy meniu | Populiariausia vaizdo pokalbių sistema, naudojama JAV. Omarchy apgaubia Zoom žiniatinklio klientą, o Zoom susitikimų nuorodos atidaromos tiesiai jame. 40 minučių susitikimus galima rengti be mokamos paskyros |
| [Discord](https://discord.com/) | Omarchy meniu | Kur renkasi dauguma žaidimų ir atvirojo kodo bendruomenių, įskaitant [pačią Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) irgi yra žiniatinklio programa, pasiekiama paspaudus `Super + Shift + M`. Kinijai skirtas leidimas paslaugas, kurios neveikia žemyninėje Kinijoje, pakeičia vietinėmis; žr. [programų paleidimas](10-hotkeys.md#launching-apps).

## Microsoft programos

Pasirinkite _Diegti > Paslauga > Microsoft_, kad Outlook, Word, Excel, PowerPoint, Teams ir OneDrive pridėtumėte kaip žiniatinklio programas. Kiekviena programa turi savo paleidiklį ir atidaroma tiesiogiai, naudodama komercinius Microsoft 365 URL ir jūsų esamą naršyklės profilį. Jos atidaromos tuose pačiuose berėmiuose languose kaip ir kitos Omarchy žiniatinklio programos; jos neįdiegia atskiro Teams for Linux kliento.

Pašalinkite rinkinį pasirinkę _Šalinti > Paslaugos > Microsoft_ arba pašalinkite atskiras programas pasirinkę _Šalinti > Žiniatinklio programa_. Taip pat galite įdiegti tik norimas programas per _Diegti > Žiniatinklio programa_.

### Kitos Microsoft debesijos ir darbo profiliai

Jei naudojate vyriausybinę ar suverenią debesiją, redaguokite URL atitinkamo paleidiklio eilutėje `Exec=` kataloge `~/.local/share/applications/`, pavyzdžiui, `Microsoft Teams.desktop`, naudodami jūsų organizacijos pateiktą URL. Bet kokį pažodinį `%` toje eilutėje rašykite kaip `%%`. Pakeitimai įsigalios kitą kartą paleidus. Dar kartą paleidus rinkinio diegimo programą, jos paleidikliai bus pakeisti numatytaisiais URL.

Kad darbo prisijungimai būtų atskirti, prie kiekvieno paleidiklio eilutės `Exec=` pridėkite naršyklės duomenų katalogą:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Pakeiskite pavyzdinį katalogą pasirinktu absoliučiu keliu ir naudokite tą patį kelią visiems šešiems paleidikliams, kad darbo prisijungimai būtų bendrinami tarp jų. Žiniatinklio programos naudoja Omarchy pasirinktą palaikomą naršyklę, o jei numatytoji naršyklė nepalaikoma, grįžta prie Chrome, tada prie Chromium.
