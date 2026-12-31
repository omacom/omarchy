# Veebirakendused

Veebirakendus on veebisait omaenda raamita aknas, omaenda kirjega Omarchy menüüs ja rakenduste ruudustikus ning, kui soovid, omaenda kiirklahviga. See tundub nagu rakendus, kuid selle all on sinu brauser. Omarchy tuleb koos mitmega neist, ja lisada saad iga saidi.

## Oma rakenduse lisamine

Lisa veebirakendus Omarchy menüüs (`Super + Space`) valiku _Install > Web App_ kaudu. See küsib sinult rakenduse nime, rakenduse URL-i ja ikooni URL-i, kui see ei saa ikooni saidilt endalt kätte. Paljude populaarsete veebirakenduste jaoks leiad suurepäraseid PNG ikoone saidilt [Dashboard Icons](https://dashboardicons.com).

Seejärel on see kättesaadav Omarchy menüü (`Super + Space`) kaudu. Kui tahad sellele kiirklahvi anda või mõnda olemasolevat muuta, mine valikule _Setup > Keyboard > Keybindings_.

Kui soovid veebirakenduse eemaldada, mine lihtsalt Omarchy menüüs valikule _Remove > Web App_.

Kaks asja, mida teada:

- Parim on enne veebirakenduste kasutamist kõigile oma kontodele tavalise brauseriga sisse logida. Raamita aken ei tööta 1Passwordiga hästi, nii et lihtsam on olla juba sisse logitud.
- Kui oled veebirakenduses, saad praeguse URL-i lõikelauale kopeerida klahvidega `Alt + Shift + L`.

## Kaasasolevad veebirakendused

| Veebirakendus | Kiirklahv | Mis see on |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` uue e-kirja jaoks) | E-posti teenus, mis on suurepärane alternatiiv neile, kes on tüdinenud Gmailist, Outlookist või Apple Mailist. Selle on teinud [37signals](https://37signals.com/), kust Omarchy alguse sai |
| HEY Calendar | `Super + Shift + C` | Kalender, mis tuleb koos HEYga |
| [Basecamp](https://basecamp.com/) | Omarchy menüü | Projektijuhtimise teenus, mis aitab väikestel meeskondadel kiiremini edasi liikuda, nii et kõik on ühes kohas, mitte segapudru Trellost, Slackist, Asanast, Notionist või millest iganes. Samuti 37signalsi tehtud |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Maailma populaarseim tehisintellekti vestlusrobot |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI vestlusrobot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Üks maailma populaarsemaid sõnumiteenuseid. See avaneb Omarchy WhatsApp Slim laiendusega, mis paneb selle järgima sinu teemat ja tõmbab vestlusloendi kokku, kui aken on kitsas |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` uue postituse jaoks) | Kus uudised esimesena ilmuvad |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Maailma populaarseim videoplatvorm |
| [Netflix](https://www.netflix.com/) | Omarchy menüü | Kaasas uutel paigaldustel |
| [Zoom](https://zoom.us/) | Omarchy menüü | Kõige populaarsem videovestluse süsteem, mida USA-s kasutatakse. Omarchy käivitab selle kaudu Zoomi veebikliendi ja Zoomi koosolekulingid avanevad otse selles. 40-minutilisi koosolekuid saab pidada ka ilma tasulise kontota |
| [Discord](https://discord.com/) | Omarchy menüü | Kus enamik mängu- ja avatud lähtekoodiga kogukondi koos käib, sealhulgas [Omarchy oma](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) on samuti veebirakendus, klahvidega `Super + Shift + M`. Hiina väljaanne vahetab teenused, mis Mandri-Hiinas ei tööta, kohalike vastu; vt [rakenduste käivitamine](10-hotkeys.md#launching-apps).

## Google'i rakendused

Uutel paigaldustel on Omarchy menüüs _Google Services_ käivitaja. Ava see ja see asendatakse allolevate veebirakendustega.

Vali _Install > Service > Google_, et lisada Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets ja Slides veebirakendustena. Eemalda pakett valikuga _Remove > Service > Google_ või eemalda üksikud rakendused valikuga _Remove > Web App_. _Remove > Preinstalls_ jätab paketi alles.

Kahel neist on kiirklahvid, mis avavad saidi olenemata sellest, kas oled paketi paigaldanud või mitte: `Super + Shift + Ctrl + G` rakenduse Messages jaoks ja `Super + Shift + P` rakenduse Photos jaoks.

## Microsofti rakendused

Vali _Install > Service > Microsoft_, et lisada Outlook, Word, Excel, PowerPoint, Teams ja OneDrive veebirakendustena. Igal rakendusel on oma käivitaja ja see avaneb otse, kasutades kaubanduslikke Microsoft 365 URL-e ja sinu olemasolevat brauseriprofiili. Need avanevad samades raamita akendes nagu Omarchy teised veebirakendused; need ei paigalda eraldi Teams for Linux klienti.

Eemalda pakett valikuga _Remove > Service > Microsoft_ või eemalda üksikud rakendused valikuga _Remove > Web App_. Võid ka paigaldada ainult soovitud rakendused valiku _Install > Web App_ kaudu.

### Muud Microsofti pilved ja tööprofiilid

Valitsuse või suveräänse pilve jaoks muuda URL-i `Exec=` real asjakohases käivitajas kataloogis `~/.local/share/applications/`, näiteks failis `Microsoft Teams.desktop`, kasutades sinu organisatsiooni antud URL-i. Kirjuta sellel real iga sõnasõnaline `%` kujul `%%`. Muudatused rakenduvad järgmisel käivitamisel. Paketi paigaldaja uuesti käivitamine asendab selle käivitajad vaike-URL-idega.

Et hoida töösisselogimised lahus, lisa iga käivitaja `Exec=` reale brauseri andmete kataloog:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Asenda näidiskataloog omal valikul absoluutse teega ja kasuta kõigi kuue käivitaja puhul sama teed, et jagada nende vahel töösisselogimisi. Veebirakendused kasutavad Omarchy valitud toetatud brauserit, langedes tagasi Chrome'ile ja seejärel Chromiumile, kui vaikebrauser ei ole toetatud.
