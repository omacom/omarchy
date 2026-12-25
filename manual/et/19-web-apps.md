# Veebirakendused

Veebirakendus on veebisait oma raamita aknas, oma kirje Omarchy menüüs ja rakenduste ruudustikus ning soovi korral oma kiirklahviga. See tundub nagu rakendus, kuid selle all on sinu brauser. Omarchy sisaldab komplekti selliseid rakendusi ja sa saad lisada mis tahes saidi.

## Enda oma lisamine

Lisa veebirakendus Omarchy menüüs valiku _Install > Web App_ kaudu (`Super + Space`). See küsib sinult rakenduse nime, rakenduse URL-i ja ikooni URL-i, kui see ei saa ikooni saidilt endalt kätte. Paljude populaarsete veebirakenduste jaoks saad suurepäraseid PNG-ikoone saidilt [Dashboard Icons](https://dashboardicons.com).

Seejärel pääsed sellele juurde Omarchy menüü kaudu (`Super + Space`). Sellele kiirklahvi andmiseks või olemasoleva muutmiseks mine valiku _Setup > Keyboard > Keybindings_ juurde.

Kui soovid veebirakenduse eemaldada, mine lihtsalt Omarchy menüüs valiku _Remove > Web App_ juurde.

Tea kahte asja:

- Parim on logida kõigile oma kontodele sisse tavalise brauseriga enne veebirakenduste kasutamist. Raamita aken ei tööta 1Passwordiga hästi, nii et lihtsam on olla juba sisse logitud.
- Kui oled veebirakenduses, saad kopeerida praeguse URL-i lõikelauale klahvikombinatsiooniga `Alt + Shift + L`.

## Kaasasolevad veebirakendused

| Veebirakendus | Kiirklahv | Mis see on |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` uue e-kirja jaoks) | E-posti teenus, mis on suurepärane alternatiiv inimestele, kellel on Gmailist, Outlookist või Apple Mailist kõrini. Selle on teinud [37signals](https://37signals.com/), kust Omarchy pärineb |
| HEY Calendar | `Super + Shift + C` | Kalender, mis HEYga kaasa tuleb |
| [Basecamp](https://basecamp.com/) | Omarchy menüü | Projektijuhtimise teenus, mis aitab väikestel meeskondadel kiiremini edasi liikuda, hoides kõik ühes kohas Trello, Slacki, Asana, Notioni või mille iganes segapudru asemel. Samuti 37signalsi tehtud |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Maailma populaarseim AI-vestlusrobot |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI vestlusrobot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Üks maailma populaarsemaid sõnumiteenuseid. See avaneb Omarchy WhatsApp Slim laiendusega, mis paneb selle järgima sinu teemat ja ahendab vestluste loendi, kui aken on kitsas |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menüü | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` uue postituse jaoks) | Kus uudised esimesena välja tulevad |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Maailma populaarseim videoplatvorm |
| [Netflix](https://www.netflix.com/) | Omarchy menüü | Sisaldub uutes installides |
| [Zoom](https://zoom.us/) | Omarchy menüü | USA-s kasutatav populaarseim videovestlussüsteem. Omarchy pakendab Zoomi veebikliendi ja Zoomi koosolekulink avaneb otse sellesse. 40-minutilisi koosolekuid saab pidada ilma tasulise kontota |
| [Discord](https://discord.com/) | Omarchy menüü | Kus enamik mängu- ja avatud lähtekoodiga kogukondi koos käib, sealhulgas [Omarchy oma](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) on samuti veebirakendus, klahvikombinatsioonil `Super + Shift + M`. Hiina väljaanne vahetab teenused, mis Mandri-Hiinas ei tööta, kohalike vastu; vt [rakenduste käivitamine](10-hotkeys.md#launching-apps).

## Microsofti rakendused

Vali _Install > Service > Microsoft_, et lisada Outlook, Word, Excel, PowerPoint, Teams ja OneDrive veebirakendustena. Igal rakendusel on oma käivitaja ja see avaneb otse, kasutades kommerts Microsoft 365 URL-e ja sinu olemasolevat brauseriprofiili. Need avanevad samades raamita akendes nagu Omarchy teised veebirakendused; need ei installi eraldi Teams for Linux klienti.

Eemalda pakett valikuga _Remove > Service > Microsoft_ või eemalda üksikud rakendused valikuga _Remove > Web App_. Saad ka installida ainult soovitud rakendused valiku _Install > Web App_ kaudu.

### Muud Microsofti pilved ja tööprofiilid

Valitsuse või suveräänse pilve puhul muuda URL-i `Exec=` real asjakohases käivitajas kataloogi `~/.local/share/applications/` all, näiteks `Microsoft Teams.desktop`, kasutades sinu organisatsiooni antud URL-i. Kirjuta sellel real iga sõnasõnaline `%` kujul `%%`. Muudatused rakenduvad järgmisel käivitamisel. Paketipaigaldaja uuesti käivitamine asendab selle käivitajad vaike-URL-idega.

Et hoida töö sisselogimised lahus, lisa iga käivitaja `Exec=` reale brauseri andmekataloog:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Asenda näidiskataloog enda valitud absoluutse teega ja kasuta kõigi kuue käivitaja puhul sama teed, et jagada nende vahel töö sisselogimisi. Veebirakendused kasutavad Omarchy valitud toetatud brauserit, kasutades varuvariandina Chrome'i ja seejärel Chromiumit, kui vaikebrauserit ei toetata.
