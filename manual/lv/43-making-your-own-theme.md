# Savas tēmas izveide

Tēma ir mape mapē `~/.config/omarchy/themes`. Tās sirds ir viens krāsu fails, `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, kurai tā piemēro tēmu. Kamēr tava tēma atrodas šajā mapē, tā ir iekļauta tēmu izvēles izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Izvēlies _Vibe Studios > Theme_ aģentu panelī, atver Theme Studio no lietotņu palaišanas rīka vai palaid `omarchy studio theme` un apraksti izskatu, noskaņu vai vietu. Theme Studio zīmē tēmu kā darbvirsmu, kamēr tavs aģents pie tās strādā. Noklikšķini uz darbvirsmas, lai redzētu izvēlni un paneļus, un vēlreiz, lai redzētu tikai fona tapeti, pats nomaini jebkuru krāsu vai fona tapeti un nospied _Apply theme_, kad tev patīk. Atzīmē _A full theme_, lai iegūtu tēmu ar visu, ko tēma var saturēt: gaišo un tumšo režīmu, logu stūrus, atstarpes un apmales, animācijas, caurspīdīgus termināļus, izvēlnes, kursorus un logotipus. _In this theme_ parāda, kas tēmai ir, un pievieno to, kā tai trūkst, tāpēc vienkārša tēma vēlāk var izaugt.
- **Ar rokām.** Nokopē kādu no esošajām tēmām kā pamatu (skaties `/usr/share/omarchy/themes`), pēc tam pielāgo pēc sirds patikas.
- **Ar Aether.** Iekļautā Aether lietotne ļauj izveidot jaunu tēmu, izmantojot jauku GUI, lai paspēlētos ar krāsām un meklētu fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Ko tēmo `colors.toml`

Galvenais fails, kas tev jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto konfigurāciju ģenerēšanai šādām lietām:

- Viss Omarchy apvalks (augšējā josla, izvēlne, paziņojumi, OSD un bloķēšanas ekrāns) un Hyprland
- Terminālis (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citi Chromium pārlūki
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnes, lietotņu ikonas, ievades metode un ekrāna kopīgošanas izvēles rīks
- Tastatūras fona apgaismojums
- Vairāki MI rīki (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma tēmu, iestati `mode = "light"` faila `colors.toml` augšā. Pēc tam tā automātiski tiks savienota ar gaišo režīmu visām lietotnēm. (Darbojas arī tukša faila ar nosaukumu `light.mode` iemešana tēmas saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu tavas tēmas krāsā `accent` uz tās `background`, ar paroles lauku tās `foreground` krāsā un `red` nepareizai parolei. Tiem nekas papildu nav jāpiegādā, taču tēma var: `splash/unlock.png` ieņem logotipa vietu, bet `splash/shutdown.png` — izslēgšanas ekrāna ikonas vietu. Mazus attēlus līdz 320 reiz 200 pikseļiem apstrādā kā pikseļu mākslu un palielina veselos soļos; lielāki attēli tiek attēloti gludi pilnā izšķirtspējā (līdz 1920 reiz 1200 atbloķēšanai un 960 reiz 540 izslēgšanai). Lai attēls kustētos, pievieno tā nākamos kadrus tam blakus kā `unlock-2.png`, `unlock-3.png` utt. (vai `shutdown-2.png`), līdz 16 vienāda izmēra attēliem: atbloķēšanas attēls tiek atskaņots, kamēr disks tiek atbloķēts, bet izslēgšanas attēls — līdz iekārta ir izslēgta. `unlock.png` vai `preview-unlock.png` blakus `colors.toml` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Starta skaņa

Tēma var tevi sveicināt ar skaņu, kad piesakies. Pievieno tēmas saknei `startup.mp3`, `startup.ogg` vai `startup.wav`, kas ir apmēram divas sekundes garš; viss pēc divarpus sekundēm tiek nogriezts. Starta skaņas ir izslēgtas, līdz tās ieslēdz sadaļā _Appearance > Sounds > Startup_, kur tiek atskaņota arī pašreizējās tēmas skaņa, lai tu varētu to dzirdēt. Lai to dzirdētu vēlreiz, palaid `omarchy theme startup sound play`.

### Ikonas, kursori, ekrānsaudzētājs un fonti

Tēma var sniegt vairāk nekā tikai krāsas un atnest pati savus katru no šīm lietām. Tie ir redzami, kamēr tava tēma ir ieslēgta, un tas, ko cilvēki bija izvēlējušies paši, atgriežas ar nākamo tēmu:

- `icons/` satur lietotņu ikonas, kas izkārtotas kā [ikonu kopa](39-themes.md). Lai izmantotu kopu, kas Omarchy jau ir, tā vietā nosauc to `theme.toml`: `name = "Cutout"` zem `[icons]`.
- `cursors/` satur peles kursorus, kas izkārtoti kā kursoru kopa.
- `screensaver/` satur `screensaver.mp4`, kas atkārtojas ciklā, vai `screensaver.frag` ēnotāju, ko zīmē grafikas karte.
- `fonts/` satur fontus joslai, izvēlnēm un paziņojumiem. `family`, fonta nosaukums, un `file`, tā fails mapē, izvēlas vienu: zem `[font]` failā `shell.toml` tēmai ar `colors.toml` vai zem `[shell.font]` tēmai ar `theme.toml`, kas satur visu tēmu un ieņem `colors.toml` vietu. Terminālis saglabā fontu, ko cilvēki izvēlējās, ja vien `theme.toml` zem `[terminal]` nav `font`.

### To lietotņu tēmošana, kuras Omarchy neaptver

Ja izmanto lietotni, kuras nav iepriekš minētajā sarakstā, vari pats iemācīt Omarchy tai piemērot tēmu ar veidni. Iemet failu mapē `~/.config/omarchy/themed/`, nosaucot to konfigurācijas vārdā, ko tā ģenerē, plus paplašinājumu `.tpl`, un raksti konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdz tēmas, fails tiek ģenerēts no jauna ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā ir uzskaitīts katrs mainīgais, ko vari izmantot, kā arī modifikatori `_strip` un `_rgb` lietotnēm, kuras vēlas savas krāsas bez `#` vai kā decimālus RGB. Tavām veidnēm ir prioritāte pār Omarchy paša veidnēm, tāpēc vari to izmantot arī, lai ignorētu, kā iebūvēta lietotne tiek tēmota.

### Tēmas izplatīšana

Lai dalītos ar savu tēmu, ievieto to publiskā git serverī, piemēram, GitHub. Pēc tam cilvēki to var instalēt, izmantojot _Appearance > Theme > Install_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Nosauc repozitoriju `omarchy-[themename]-theme`, un tēma pēc instalēšanas tēmu izvēles izvēlnē tiek pareizi rādīta vienkārši kā `[themename]`. Šis `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti tev tiek pārveidoti par mazajiem burtiem.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas bez problēmām.

Tu vari panākt, ka tava tēma tiek pievienota [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēta tēma

Cita cilvēka tēmas instalēšanai vajadzētu mainīt to, kā izskatās tava darbvirsma, nekad to, ko tā palaiž. Tāpēc Omarchy pret abiem tēmu veidiem izturas atšķirīgi:

- **Tēma, ko raksti pats** mapē `~/.config/omarchy/themes`, var saturēt visu, ko vien vēlies. Tā ir tava iekārta un tavs fails, un Omarchy piemēro to visu.
- **Tēma, kas instalēta no kāda cita repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē nedaudzos failus, kas tavā iekārtā palaistu kodu.

Kas tiek atmests no instalētas tēmas un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Tēmas `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pie pieteikšanās |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko tavs terminālis startē |
| `vscode.json` | Tas nosauc instalējamo VSCode paplašinājumu |

Ja vien tēmai nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā tēmas autors to uzrakstīja: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni, priekšskatījumi un visas ikonas, kursori, ekrānsaudzētājs un fonti tiek saglabāti. Tikai tas, kas tika atmests, tavā iekārtā tiek ģenerēts no jauna no `colors.toml`. Tāpēc, ja izplati tēmu, nebūvē to ap šiem failiem. Tā vietā ievieto to pašu izskatu `theme.toml`, un tas darbosies visiem, kas to instalē.

Omarchy atšķir abus veidus pēc tā, vai tēmai iekšpusē ir savs git repozitorijs, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.

## Viens fails visai tēmai

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas, animācijas, virsrakstjoslas un attēlu rāmjus, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā About. Tas var arī sakārtot joslu, doku un ikonas uz darbvirsmas, un tavi iestatījumi ir atpakaļ, kad pārslēdzies uz citu tēmu. Pēc tam tam blakus atrodas tikai attēli, un vecākie faili tiek ignorēti. Tajā var būt arī tēmas gaišā un tumšā versija:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Pārslēdzies starp tām ar `omarchy theme mode light` un `omarchy theme mode dark`. [Katrs iestatījums ir uzskaitīts šeit](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
