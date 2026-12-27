# Savas tēmas izveide

Tēma ir mape direktorijā `~/.config/omarchy/themes`. Tās sirds ir viens krāsu fails `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, ko tā tematizē. Kamēr tava tēma atrodas šajā mapē, tā tiek iekļauta tēmu izvēles izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Izvēlies _Vibe Studios > Theme_ aģentu panelī, atver Theme Studio no lietotņu palaišanas rīka vai palaid `omarchy studio theme` un apraksti izskatu, noskaņu vai vietu. Theme Studio uzzīmē tēmu kā darbvirsmu, kamēr tavs aģents pie tās strādā. Noklikšķini uz darbvirsmas, lai redzētu izvēlni un paneļus, un vēlreiz, lai redzētu tikai tapeti, pats nomaini jebkuru krāsu vai tapeti un nospied _Apply theme_, kad tev patīk. Atzīmē _A full theme_, lai iegūtu tēmu ar visu, ko tēma var saturēt: gaišo un tumšo režīmu, logu stūriem, atstarpēm un apmalēm, animācijām, caurspīdīgiem termināļiem, izvēlnēm, kursoriem un logotipiem. _In this theme_ parāda, kas tēmai ir, un pievieno to, kā tai trūkst, tāpēc vienkārša tēma vēlāk var izaugt.
- **Pašrocīgi.** Nokopē kādu no esošajām tēmām kā pamatu (skaties `/usr/share/omarchy/themes`), pēc tam pielāgo pēc sirds patikas.
- **Ar Aether.** Iekļautā lietotne Aether ļauj tev izveidot jaunu tēmu, izmantojot jauku GUI, lai spēlētos ar krāsām un meklētu fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Ko tematizē colors.toml

Galvenais fails, kas tev jāpielāgo, ir `colors.toml`. Tas definē krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas:

- Visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas izvēlnei
- Tastatūras izgaismojumam
- Vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma tēmu, iestati `mode = "light"` sava `colors.toml` augšpusē. Tad tā automātiski tiks sasaistīta ar gaišo režīmu visām lietotnēm. (Darbojas arī tukša faila ar nosaukumu `light.mode` ievietošana tēmas saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns attēlo Omarchy logotipu tavas tēmas `accent` krāsā uz tās `background`, ar paroles lauku tās `foreground` krāsā un `red` nepareizai parolei. Tiem nekas papildu nav jāpiegādā, un tēmas `unlock.png` vai `preview-unlock.png` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Startēšanas skaņa

Tēma var tevi sveicināt ar skaņu, kad piesakies. Pievieno apmēram divu sekunžu garu `startup.mp3`, `startup.ogg` vai `startup.wav` savas tēmas saknei; viss, kas pārsniedz divas ar pusi sekundes, tiek nogriezts. Startēšanas skaņas ir izslēgtas, līdz tu tās ieslēdz sadaļā _Appearance > Sounds > Startup_, kur tiek atskaņota arī pašreizējās tēmas skaņa, lai tu to varētu dzirdēt. Lai dzirdētu to vēlreiz, palaid `omarchy theme startup sound play`.

### Ikonas, kursori, ekrānsaudzētājs un fonti

Tēma var neaprobežoties tikai ar krāsām un atnest pati savas ikonas, kursorus, ekrānsaudzētāju un fontus. Tie rādās, kamēr tava tēma ir ieslēgta, un tas, ko cilvēki bija izvēlējušies paši, atgriežas ar nākamo tēmu:

- `icons/` satur lietotņu ikonas, kas izkārtotas kā [ikonu kopa](39-themes.md).
- `cursors/` satur peles kursorus, kas izkārtoti kā kursoru kopa.
- `screensaver/` satur `screensaver.mp4`, kas tiek atskaņots cilpā, vai `screensaver.frag` ēnotāju, ko zīmēt grafikas kartei.
- `fonts/` satur fontus joslai, izvēlnēm un paziņojumiem. `family`, fonta nosaukums, un `file`, tā fails mapē, izvēlas vienu: sadaļā `[font]` failā `shell.toml` tēmai ar `colors.toml` vai sadaļā `[shell.font]` tēmai ar `theme.toml`, kas satur visu tēmu un aizstāj `colors.toml`. Terminālis saglabā fontu, ko cilvēki bija izvēlējušies.

### Lietotņu tematizēšana, ko Omarchy nesedz

Ja izmanto lietotni, kas nav iepriekš minētajā sarakstā, vari pats iemācīt Omarchy to tematizēt ar veidni. Ievieto failu direktorijā `~/.config/omarchy/themed/`, nosaucot to konfigurācijas vārdā, ko tā ģenerē, plus paplašinājumu `.tpl`, un raksti konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdz tēmas, fails tiek atkārtoti ģenerēts ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā ir uzskaitīts katrs mainīgais, ko vari izmantot, kā arī `_strip` un `_rgb` pārveidotāji lietotnēm, kurām krāsas vajadzīgas bez `#` vai kā decimālus RGB. Tavām veidnēm ir prioritāte pār Omarchy paša veidnēm, tāpēc vari to izmantot arī, lai pārdefinētu, kā tiek tematizēta iebūvēta lietotne.

### Tavas tēmas izplatīšana

Lai kopīgotu savu tēmu, ievieto to publiskā git serverī, piemēram, GitHub. Tad cilvēki to var instalēt, izmantojot _Appearance > Theme > Install_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Nosauc repozitoriju `omarchy-[themename]-theme`, un pēc instalēšanas tēma tēmu izvēles izvēlnē pareizi parādīsies kā vienkārši `[themename]`. Šis `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti tev tiek pārveidoti par mazajiem burtiem.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai neangļu rakstzīme, instalēšanas laikā tiek noraidīts.

Tātad `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas bez problēmām.

Vari panākt, ka tava tēma tiek pievienota [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēta tēma

Kādas citas personas tēmas instalēšanai vajadzētu mainīt to, kā izskatās tava darbvirsma, nekad to, ko tā palaiž. Tāpēc Omarchy pret abiem tēmu veidiem izturas atšķirīgi:

- **Tēma, ko raksti pats** direktorijā `~/.config/omarchy/themes`, var saturēt, ko vien vēlies. Tā ir tava iekārta un tavs fails, un Omarchy piemēro to visu.
- **Tēma, kas instalēta no kāda cita repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē saujiņu failu, kas tavā iekārtā palaistu kodu.

Kas tiek atmests no instalētas tēmas un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Tēmas `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko tavs terminālis startē |
| `vscode.json` | Tas nosauc instalējamu VSCode paplašinājumu |

Ja vien tēmai nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā tēmas autors to uzrakstīja: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni, priekšskatījumi un jebkuras ikonas, kursori, ekrānsaudzētājs un fonti tiek saglabāti. Tikai tas, kas tika atmests, tavā iekārtā tiek atkārtoti ģenerēts no `colors.toml`. Tāpēc, ja izplati tēmu, neveido to ap šiem failiem. Tā vietā ievieto to pašu izskatu `theme.toml`, un tas darbosies ikvienam, kas to instalē.

Omarchy atšķir abus veidus pēc tā, vai tēmai iekšpusē ir savs git repozitorijs, ko `omarchy theme install` atstāj pēc klonēšanas.

## Viens fails visai tēmai

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas un animācijas, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā About. Tad blakus atrodas tikai attēli, un vecākie faili tiek ignorēti. Tas var saturēt arī tēmas gaišo un tumšo versiju:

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
