# Veebirakendused

Veebirakendus on veebisait omaette raamita aknas, oma kirjega Omarchy menüüs ja rakenduste ruudustikus ning, kui soovid, oma kiirklahviga. See tundub nagu rakendus, aga selle all on sinu brauser. Omarchyga tuleb kaasa valik neist ja sa võid lisada ükskõik millise saidi.

## Oma rakenduse lisamine

Lisa veebirakendus Omarchy menüüs valikuga _Installi > Veebirakendus_ (`Super + Space`). See küsib sinult rakenduse nime, rakenduse URL-i ja ikooni URL-i, kui see ei saa ikooni saidilt endalt kätte. Paljude populaarsete veebirakenduste jaoks saad suurepäraseid PNG ikoone saidilt [Dashboard Icons](https://dashboardicons.com).

Seejärel on see kättesaadav Omarchy menüü (`Super + Space`) kaudu. Sellele kiirklahvi andmiseks või olemasoleva muutmiseks mine _Seadista > Klaviatuur > Klahviseosed_.

Kui soovid veebirakenduse eemaldada, mine lihtsalt Omarchy menüüs _Eemalda > Veebirakendus_.

Kaks asja, mida teada:

- Parim on logida kõigile oma kontodele sisse tavalise brauseriga enne veebirakenduste kasutamist. Raamita aken ei tööta hästi koos 1Passwordiga, nii et lihtsam on juba sisse logitud olla.
- Kui oled veebirakenduses, saad kopeerida praeguse URL-i lõikelauale klahvidega `Alt + Shift + L`.

## Kaasasolevad veebirakendused

| Veebirakendus | Kiirklahv | Mis see on |
| --- | --- | --- |
| [HEY](https://www.hey.com/) E-post | `Super + Shift + E` (`Super + Shift + Alt + E` uue e-kirja jaoks) | E-posti teenus, mis on suurepärane alternatiiv inimestele, kel on Gmailist, Outlookist või Apple Mailist kõrini. Selle on teinud [37signals](https://37signals.com/), kust Omarchy alguse sai |
| HEY Calendar | `Super + Shift + C` | Kalender, mis tuleb koos HEYga |
| [Basecamp](https://basecamp.com/) | Omarchy menüü | Projektijuhtimise teenus, mis aitab väikestel meeskondadel kiiremini edasi liikuda, kus kõik on ühes kohas, mitte segapudru Trellost, Slackist, Asanast, Notionist või millest iganes. Samuti 37signalsi tehtud |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Maailma populaarseim AI-vestlusrobot |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI vestlusrobot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Üks maailma populaarsemaid sõnumiteenuseid. See avaneb Omarchy WhatsApp Slim laiendusega, mis paneb selle järgima sinu teemat ja ahendab vestluste loendi, kui aken on kitsas |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menüü | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` uue postituse jaoks) | Kus uudised esimesena ilmuvad |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Maailma populaarseim videoplatvorm |
| [Netflix](https://www.netflix.com/) | Omarchy menüü | Kaasas uutel installidel |
| [Zoom](https://zoom.us/) | Omarchy menüü | USA-s enim kasutatav videovestluse süsteem. Omarchy ümbritseb Zoomi veebiklienti ja Zoomi koosolekulink avaneb otse sellesse. 40-minutilisi koosolekuid saab pidada ilma tasulise kontota |
| [Discord](https://discord.com/) | Omarchy menüü | Kus enamik mängu- ja avatud lähtekoodiga kogukondi koos käib, sealhulgas [Omarchy oma](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) on samuti veebirakendus, klahvidega `Super + Shift + M`. Hiina väljaanne vahetab teenused, mis Mandri-Hiinas ei tööta, kohalike vastu; vaata [rakenduste käivitamine](10-hotkeys.md#launching-apps).

## Microsofti rakendused

Vali _Installi > Teenus > Microsoft_, et lisada Outlook, Word, Excel, PowerPoint, Teams ja OneDrive veebirakendustena. Igal rakendusel on oma käivitaja ja see avaneb otse, kasutades kommertslikke Microsoft 365 URL-e ja sinu olemasolevat brauseri profiili. Need avanevad samades raamita akendes nagu Omarchy teised veebirakendused; need ei installi eraldi Teams for Linux klienti.

Eemalda pakett valikuga _Eemalda > Teenused > Microsoft_ või eemalda üksikud rakendused valikuga _Eemalda > Veebirakendus_. Sa võid installida ka ainult soovitud rakendused valiku _Installi > Veebirakendus_ kaudu.

### Muud Microsofti pilved ja tööprofiilid

Valitsuse või suveräänse pilve jaoks muuda URL-i `Exec=` real vastavas käivitajas kataloogis `~/.local/share/applications/`, näiteks `Microsoft Teams.desktop`, kasutades sinu organisatsiooni antud URL-i. Kirjuta sellel real iga sõnasõnaline `%` kujul `%%`. Muudatused rakenduvad järgmisel käivitamisel. Paketi installeri uuesti käivitamine asendab selle käivitajad vaike-URL-idega.

Töö sisselogimiste eraldi hoidmiseks lisa iga käivitaja `Exec=` reale brauseri andmekataloog:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Asenda näidiskataloog enda valitud absoluutse teega ja kasuta kõigi kuue käivitaja puhul sama teed, et töö sisselogimisi nende vahel jagada. Veebirakendused kasutavad Omarchy valitud toetatud brauserit, taandudes Chrome'ile, seejärel Chromiumile, kui vaikebrauserit ei toetata.
