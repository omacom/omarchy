# Savas tēmas veidošana

Tēma ir mape `~/.config/omarchy/themes` mapē. Tās sirds ir viens krāsu fails, `colors.toml`, ko Omarchy pārveido pieskaņotās konfigurācijās katrai lietotnei, kurai tas veido tēmu. Kamēr tava tēma atrodas šajā mapē, tā ir iekļauta tēmu izvēles izvēlnē.

Ir trīs veidi, kā tādu izgatavot:

- **Ar aģentu.** Aģentu panelī izvēlies _Vibe Studios > Theme_, atver Theme Studio no lietotņu palaidēja vai palaid `omarchy studio theme` un apraksti izskatu, noskaņu vai vietu. Theme Studio zīmē tēmu kā darbvirsmu, kamēr tavs aģents pie tās strādā. Noklikšķini uz darbvirsmas, lai redzētu izvēlni un paneļus, un vēlreiz, lai redzētu tikai fona tapeti, pats nomaini jebkuru krāsu vai fona tapeti un nospied _Apply theme_, kad tev patīk. Atzīmē _A full theme_, lai iegūtu tēmu ar visu, ko tēma var saturēt: gaišo un tumšo, logu stūrus, atstarpes un apmales, animācijas, caurspīdīgus termināļus, izvēlnes, kursorus un logotipus. _In this theme_ parāda, kas tēmai ir, un pievieno, kā tai trūkst, tāpēc vienkārša tēma vēlāk var izaugt.
- **Ar rokām.** Nokopē kādu no esošajām tēmām kā pamatu (skaties `/usr/share/omarchy/themes`), pēc tam pielāgo pēc sirds patikas.
- **Ar Aether.** Iekļautā Aether lietotne ļauj izveidot jaunu tēmu, izmantojot jauku GUI, lai paspēlētos ar krāsām un meklētu fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Kam colors.toml veido tēmu

Galvenais fails, kas tev jāpielāgo, ir `colors.toml`. Tas definē krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas:

- Visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas izvēlētājam
- Tastatūras izgaismojumam
- Vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma tēmu, sava `colors.toml` augšpusē iestati `mode = "light"`. Tad tas automātiski tiks saskaņots ar gaišo režīmu visām lietotnēm. (Der arī tas, ja tēmas saknē iemet tukšu failu ar nosaukumu `light.mode`.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu tavas tēmas `accent` krāsā uz tās `background`, ar paroles lauku tās `foreground` krāsā un `red` krāsu nepareizai parolei. Tiem nekas papildu nav jāpiegādā, bet tēma var: `splash/unlock.png` ieņem logotipa vietu, bet `splash/shutdown.png` — izslēgšanas ekrāna ikonas vietu. Mazus attēlus līdz 320 reiz 200 pikseļiem apstrādā kā pikseļu mākslu un palielina veselos soļos; lielāki attēli tiek attēloti gludi pilnā izšķirtspējā (līdz 1920 reiz 1200 atbloķēšanai un 960 reiz 540 izslēgšanai). Lai liktu kādam kustēties, blakus pievieno tā nākamos kadrus kā `unlock-2.png`, `unlock-3.png` un tā tālāk (vai `shutdown-2.png`), līdz 16 tāda paša izmēra: atbloķēšanas attēls atskaņojas, kamēr disks atbloķējas, bet izslēgšanas attēls — līdz dators ir izslēgts. `unlock.png` vai `preview-unlock.png` blakus `colors.toml` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Startēšanas skaņa

Tēma var tevi sveicināt ar skaņu, kad pieraksties. Pievieno apmēram divu sekunžu garu `startup.mp3`, `startup.ogg` vai `startup.wav` tēmas saknei; viss, kas garāks par divarpus sekundēm, tiek nogriezts. Startēšanas skaņas ir izslēgtas, līdz tās ieslēdz sadaļā _Appearance > Sounds > Startup_, kas arī atskaņo pašreizējās tēmas skaņu, lai tu varētu to dzirdēt. Lai dzirdētu vēlreiz, palaid `omarchy theme startup sound play`.

### Ikonas, kursori, ekrānsaudzētājs un fonti

Tēma var sniegties tālāk par krāsām un atnest pati savus katru no tiem. Tie rādās, kamēr tava tēma ir ieslēgta, un tas, ko cilvēki bija izvēlējušies paši, atgriežas pie nākamās:

- `icons/` satur lietotņu ikonas, izkārtotas kā [ikonu kopa](39-themes.md). Lai izmantotu kopu, kas Omarchy jau ir, tā vietā pieraksti tās nosaukumu failā `theme.toml`: `name = "Cutout"` zem `[icons]`. Ja ir abas, tavas ikonas liekas pāri šai kopai.
- `cursors/` satur peles kursorus, izkārtotus kā kursoru kopa.
- `screensaver/` satur `screensaver.mp4`, kas atkārtojas ciklā, vai `screensaver.frag` šeideri, ko uzzīmē grafikas karte.
- `fonts/` satur fontus joslai, izvēlnēm un paziņojumiem. `family`, fonta nosaukums, un `file`, tā fails mapē, izvēlas vienu: zem `[font]` failā `shell.toml` tēmai ar `colors.toml` vai zem `[shell.font]` tēmai ar `theme.toml`, kas satur visu tēmu un ieņem `colors.toml` vietu. Terminālis saglabā fontu, ko cilvēki izvēlējās paši, ja vien `theme.toml` nav `font` zem `[terminal]`.

### Tēmu veidošana lietotnēm, ko Omarchy neaptver

Ja izmanto lietotni, kas nav iepriekšējā sarakstā, vari iemācīt Omarchy pašrocīgi tai veidot tēmu ar veidni. Iemet failu `~/.config/omarchy/themed/` ar nosaukumu pēc konfigurācijas, ko tas ģenerē, plus `.tpl` paplašinājumu, un raksti konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdz tēmas, fails tiek pārģenerēts ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tas uzskaita katru mainīgo, ko vari izmantot, plus `_strip` un `_rgb` modifikatorus lietotnēm, kas vēlas savas krāsas bez `#` vai kā decimālus RGB. Tavām veidnēm ir priekšroka pirms Omarchy paša veidnēm, tāpēc šo vari izmantot arī, lai pārrakstītu, kā iebūvēta lietotne iegūst tēmu.

### Tavas tēmas izplatīšana

Lai kopīgotu savu tēmu, ievieto to publiskā git serverī, piemēram, GitHub. Pēc tam cilvēki to var instalēt, izmantojot _Appearance > Theme > Install_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Nodēvē repo `omarchy-[themename]-theme`, un tēma pēc instalēšanas tēmu izvēles izvēlnē pareizi parādās vienkārši kā `[themename]`. Šis `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējais var saturēt burtus, ciparus, `.`, `_`, `+` un `-`.
- Lielie burti tev tiek pārvērsti mazajos burtos.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas labi.

Savu tēmu vari pievienot [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repo](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēta tēma

Kādas citas tēmas instalēšanai vajadzētu mainīt to, kā tava darbvirsma izskatās, nevis to, ko tā palaiž. Tāpēc Omarchy pret abiem tēmu veidiem izturas atšķirīgi:

- **Tēma, ko uzraksti pats** mapē `~/.config/omarchy/themes`, var saturēt, ko vien vēlies. Tā ir tava iekārta un tavs fails, un Omarchy piemēro visu.
- **Tēma, kas instalēta no kāda cita repo** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē saujiņu failu, kas tavā iekārtā palaistu kodu.

Kas no instalētas tēmas tiek atmests un kāpēc:

| Fails | Kāpēc to atmet |
| --- | --- |
| Jebkurš `.lua` fails | Tēmas `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pierakstīšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko tavs terminālis startē |
| `vscode.json` | Tas nosauc instalējamu VSCode paplašinājumu |

Ja vien tēmai nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā tēmas autors to uzrakstīja: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni, priekšskatījumi un jebkuras ikonas, kursori, ekrānsaudzētājs un fonti — tie visi tiek saglabāti. Tikai atmestais tiek pārģenerēts no `colors.toml` tavā iekārtā. Tāpēc, ja izplati tēmu, nebūvē to ap šiem failiem. Tā vietā ieliec to pašu izskatu `theme.toml`, un tas darbosies ikvienam, kas to instalē.

Omarchy atšķir abus veidus pēc tā, vai tēmai iekšpusē ir savs git repo, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.

## Viens fails visai tēmai

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas, animācijas, virsrakstjoslas un attēlu rāmjus, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā About. Tas var arī izkārtot joslu, doku un ikonas uz darbvirsmas, un tavējie ir atpakaļ, kad pārslēdzies uz citu tēmu. Tad blakus atrodas tikai attēli, un vecākie faili tiek ignorēti. Tajā var būt arī tēmas gaišā un tumšā versija:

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
