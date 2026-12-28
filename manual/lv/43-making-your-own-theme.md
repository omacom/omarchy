# Savas tēmas izveide

Tēma ir mape mapē `~/.config/omarchy/themes`. Tās sirds ir viens krāsu fails `colors.toml`, ko Omarchy pārvērš saskaņotās konfigurācijās katrai lietotnei, kurai tā veido tēmu. Kamēr tava tēma atrodas šajā mapē, tā ir iekļauta tēmu atlases izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Aģentu panelī izvēlies _Vibe Studios > Theme_, no lietotņu palaišanas programmas atver Theme Studio vai palaid `omarchy studio theme` un apraksti izskatu, noskaņu vai vietu. Theme Studio zīmē tēmu kā darbvirsmu, kamēr tavs aģents pie tās strādā. Noklikšķini uz darbvirsmas, lai redzētu izvēlni un paneļus, un vēlreiz, lai redzētu tikai fona attēlu, pats nomaini jebkuru krāsu vai fona attēlu un nospied _Lietot tēmu_, kad tev patīk. Atzīmē _Pilna tēma_, lai iegūtu tēmu ar visu, ko tēma var saturēt: gaišo un tumšo režīmu, logu stūrus, atstarpes un apmales, animācijas, caurspīdīgus termināļus, izvēlnes, kursorus un logotipus. _Šajā tēmā_ parāda, kas tēmai ir, un pievieno to, kā tai trūkst, tāpēc vienkārša tēma vēlāk var izaugt.
- **Ar roku.** Nokopē kādu no esošajām tēmām par pamatu (skaties `/usr/share/omarchy/themes`), pēc tam pielāgo pēc sirds patikas.
- **Ar Aether.** Komplektā iekļautā lietotne Aether ļauj izveidot jaunu tēmu, izmantojot jauku GUI, lai spēlētos ar krāsām un meklētu fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Ko noformē colors.toml

Galvenais fails, kas tev jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas:

- Visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas atlasītājam
- Tastatūras izgaismojumam
- Vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma tēmu, `colors.toml` augšpusē iestati `mode = "light"`. Tad tā visām lietotnēm automātiski tiks saskaņota ar gaišo režīmu. (Darbojas arī tukša faila ar nosaukumu `light.mode` iemešana tēmas saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns uzzīmē Omarchy logotipu tavas tēmas `accent` krāsā uz tās `background`, ar paroles lauku tās `foreground` krāsā un `red` krāsu nepareizai parolei. Tiem nekas papildu nav jāpiegādā, bet tēma var: `splash/unlock.png` ieņem logotipa vietu, un `splash/shutdown.png` — izslēgšanas ekrāna ikonas vietu. Uzzīmē tos kā pikseļu grafiku līdz 320 reiz 200 pikseļiem un 16 krāsām. Lielāki tiek samazināti līdz šim izmēram. `unlock.png` vai `preview-unlock.png` blakus `colors.toml` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Startēšanas skaņa

Tēma var tevi sveicināt ar skaņu, kad piesakies. Tēmas saknei pievieno apmēram divu sekunžu garu `startup.mp3`, `startup.ogg` vai `startup.wav`; viss, kas garāks par divarpus sekundēm, tiek nogriezts. Startēšanas skaņas ir izslēgtas, līdz tās ieslēdz sadaļā _Izskats > Skaņas > Startēšana_, kur tiek atskaņota arī pašreizējās tēmas skaņa, lai tu varētu to dzirdēt. Lai dzirdētu to vēlreiz, palaid `omarchy theme startup sound play`.

### Ikonas, kursori, ekrānsaudzētājs un fonti

Tēma var iet tālāk par krāsām un atnest pa savam no katra. Tie rādās, kamēr tava tēma ir ieslēgta, un tas, ko cilvēki bija izvēlējušies paši, atgriežas līdz ar nākamo tēmu:

- `icons/` satur lietotņu ikonas, izkārtotas kā [ikonu kopa](39-themes.md).
- `cursors/` satur peles kursorus, izkārtotus kā kursoru kopa.
- `screensaver/` satur `screensaver.mp4`, kas atkārtojas ciklā, vai `screensaver.frag` ēnotāju, ko zīmē grafiskā karte.
- `fonts/` satur fontus joslai, izvēlnēm un paziņojumiem. `family`, fonta nosaukums, un `file`, tā fails mapē, izvēlas vienu: sadaļā `[font]` failā `shell.toml` tēmai ar `colors.toml` vai sadaļā `[shell.font]` tēmai ar `theme.toml`, kas satur visu tēmu un ieņem `colors.toml` vietu. Terminālis saglabā fontu, ko cilvēki izvēlējās, ja vien `theme.toml` sadaļā `[terminal]` nav `font`.

### Kā noformēt lietotnes, ko Omarchy neaptver

Ja izmanto lietotni, kas nav iepriekšējā sarakstā, vari pats iemācīt Omarchy tai veidot tēmu ar veidni. Iemet failu mapē `~/.config/omarchy/themed/`, nosauc to ģenerējamās konfigurācijas vārdā, pievienojot paplašinājumu `.tpl`, un raksti konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturus. Katru reizi, kad pārslēdz tēmas, fails tiek pārģenerēts ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tas uzskaita katru mainīgo, ko vari izmantot, kā arī `_strip` un `_rgb` pārveidotājus lietotnēm, kas vēlas savas krāsas bez `#` vai kā decimālus RGB. Tavas veidnes ir svarīgākas par pašas Omarchy veidnēm, tāpēc šo vari izmantot arī, lai pārdefinētu, kā iebūvēta lietotne tiek tematiski noformēta.

### Tēmas izplatīšana

Lai kopīgotu savu tēmu, ievieto to publiskā git serverī, piemēram, GitHub. Tad cilvēki to var instalēt, izmantojot Omarchy izvēlnes sadaļu _Izskats > Tēma > Instalēt_ (`Super + Space`) ar šo URL.

Nosauk krātuvi `omarchy-[themename]-theme`, un tēma pēc instalēšanas tēmu atlases izvēlnē pareizi rādās vienkārši kā `[themename]`. Šis `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti tev tiek pārveidoti par mazajiem burtiem.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tātad `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visas instalējas bez problēmām.

Tu vari panākt, ka tava tēma tiek pievienota [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site krātuvi](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēta tēma

Cita cilvēka tēmas instalēšanai vajadzētu mainīt to, kā tava darbvirsma izskatās, nekad — to, ko tā palaiž. Tāpēc Omarchy pret abiem tēmu veidiem izturas atšķirīgi:

- **Tēma, ko pats raksti** mapē `~/.config/omarchy/themes`, var saturēt visu, ko vēlies. Tā ir tava iekārta un tavs fails, un Omarchy to visu lieto.
- **Tēma, kas instalēta no kāda cita krātuves** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē tos nedaudzos failus, kas tavā iekārtā palaistu kodu.

Ko no instalētas tēmas izmet un kāpēc:

| Fails | Kāpēc tas tiek izmests |
| --- | --- |
| Jebkurš `.lua` fails | Tēmas `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko tavs terminālis startē |
| `vscode.json` | Tas nosauc instalējamo VSCode paplašinājumu |

Ja vien tēmai nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā tēmas autors to uzrakstīja: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni, priekšskatījumi un visas ikonas, kursori, ekrānsaudzētājs un fonti tiek saglabāti. Tikai tas, kas tika izmests, tavā iekārtā tiek pārģenerēts no `colors.toml`. Tāpēc, ja izplati tēmu, nebūvē to ap šiem failiem. Tā vietā ievieto to pašu izskatu `theme.toml`, un tas darbosies ikvienam, kas to instalē.

Omarchy atšķir abus veidus pēc tā, vai tēmas iekšpusē ir tās pašas git krātuve, ko `omarchy theme install` atstāj aiz sevis, kad tā klonē.

## Viens fails visai tēmai

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas, animācijas, virsrakstjoslas un attēlu rāmjus, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā Par. Tad blakus tam atrodas tikai attēli, un vecākie faili tiek ignorēti. Tas var saturēt arī tēmas gaišo un tumšo versiju:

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
