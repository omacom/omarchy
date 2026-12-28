# Paša tēmas izveide

Tēma ir mape mapē `~/.config/omarchy/themes`. Tās sirds ir viens krāsu fails `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, kurai tā veido tēmu. Kamēr tava tēma atrodas šajā mapē, tā ir iekļauta tēmu izvēles izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Aģentu panelī izvēlies _Vibe Studios > Theme_, atver Theme Studio no lietotņu palaidēja vai palaid `omarchy studio theme` un apraksti izskatu, noskaņu vai vietu. Theme Studio zīmē tēmu kā darbvirsmu, kamēr tavs aģents pie tās strādā. Noklikšķini uz darbvirsmas, lai redzētu izvēlni un paneļus, un vēlreiz, lai redzētu tikai fona attēlu, pats nomaini jebkuru krāsu vai fona attēlu un nospied _Apply theme_, kad tev patīk. Atzīmē _A full theme_, lai iegūtu tēmu ar visu, ko tēma var saturēt: gaišo un tumšo, logu stūrus, atstarpes un apmales, animācijas, caurspīdīgus termināļus, izvēlnes, kursorus un logotipus. _In this theme_ parāda, kas tēmai ir, un pievieno to, kā tai trūkst, tāpēc vienkārša tēma vēlāk var izaugt.
- **Ar rokām.** Nokopē kādu no esošajām tēmām par pamatu (skaties `/usr/share/omarchy/themes`), pēc tam pielāgo pēc sirds patikas.
- **Ar Aether.** Iekļautā lietotne Aether ļauj tev izveidot jaunu tēmu, izmantojot jauku GUI, ar ko spēlēties ar krāsām un meklēt fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Kam colors.toml veido tēmu

Galvenais fails, kas tev jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas:

- Visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas izvēlnei
- Tastatūras izgaismojumam
- Vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma tēmu, `colors.toml` augšā iestati `mode = "light"`. Tad tā visām lietotnēm automātiski tiks savienota ar gaišo režīmu. (Darbojas arī tukša faila ar nosaukumu `light.mode` iemešana tavas tēmas saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu tavas tēmas `accent` krāsā uz tās `background`, ar paroles lauku tās `foreground` krāsā un `red` nepareizai parolei. Tiem nekas papildu nav jāpiegādā, bet tēma var: `splash/unlock.png` ieņem logotipa vietu, bet `splash/shutdown.png` — izslēgšanas ekrāna ikonas vietu. Uzzīmē tos kā pikseļu mākslu līdz 320 reiz 200 pikseļiem un 16 krāsām. Lielāki tiek samazināti līdz šim izmēram. `unlock.png` vai `preview-unlock.png` blakus `colors.toml` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Startēšanas skaņa

Tēma var tevi sveicināt ar skaņu, kad piesakies. Pievieno savas tēmas saknei apmēram divas sekundes garu `startup.mp3`, `startup.ogg` vai `startup.wav`; viss, kas pārsniedz divas ar pusi sekundes, tiek nogriezts. Startēšanas skaņas ir izslēgtas, līdz tās ieslēdz sadaļā _Appearance > Sounds > Startup_, kas arī atskaņo pašreizējās tēmas skaņu, lai tu to varētu dzirdēt. Lai dzirdētu to vēlreiz, palaid `omarchy theme startup sound play`.

### Ikonas, kursori, ekrānsaudzētājs un fonti

Tēma var sniegties tālāk par krāsām un atnest savu katru no tiem. Tie rādās, kamēr tava tēma ir ieslēgta, un tas, ko cilvēki bija izvēlējušies paši, atgriežas ar nākamo tēmu:

- `icons/` satur lietotņu ikonas, kas izkārtotas kā [ikona kopa](39-themes.md).
- `cursors/` satur peles kursorus, kas izkārtoti kā kursoru kopa.
- `screensaver/` satur `screensaver.mp4`, kas atkārtojas ciklā, vai `screensaver.frag` šeideri, ko zīmēt grafiskajai kartei.
- `fonts/` satur fontus joslai, izvēlnēm un paziņojumiem. `family`, fonta nosaukums, un `file`, tā fails mapē, izvēlas vienu: sadaļā `[font]` failā `shell.toml` tēmai ar `colors.toml` vai sadaļā `[shell.font]` tēmai ar `theme.toml`, kas satur visu tēmu un ieņem `colors.toml` vietu. Terminālis saglabā fontu, ko cilvēki izvēlējušies.

### Tēmu veidošana lietotnēm, ko Omarchy neaptver

Ja lieto lietotni, kuras nav iepriekšējā sarakstā, vari pats iemācīt Omarchy veidot tai tēmu ar veidni. Iemet failu mapē `~/.config/omarchy/themed/`, nosauc to ģenerējamās konfigurācijas vārdā, pievienojot paplašinājumu `.tpl`, un raksti konfigurāciju, izmantojot `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturus. Katru reizi, kad pārslēdz tēmas, fails tiek ģenerēts no jauna ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā uzskaitīts katrs mainīgais, ko vari izmantot, kā arī `_strip` un `_rgb` modifikatori lietotnēm, kas vēlas savas krāsas bez `#` vai kā decimālus RGB. Tavām veidnēm ir prioritāte pār Omarchy paša veidnēm, tāpēc šo vari izmantot arī, lai pārdefinētu to, kā tiek veidota tēma iebūvētai lietotnei.

### Tēmas izplatīšana

Lai kopīgotu savu tēmu, publicē to publiskā git serverī, piemēram, GitHub. Tad cilvēki to var instalēt ar attiecīgo URL, izmantojot _Appearance > Theme > Install_ Omarchy izvēlnē (`Super + Space`).

Nosauk krātuvi `omarchy-[themename]-theme`, un pēc instalēšanas tēma tēmu izvēles izvēlnē pareizi parādīsies vienkārši kā `[themename]`. Šis `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļa var saturēt burtus, ciparus, `.`, `_`, `+` un `-`.
- Lielie burti tev tiek pārveidoti par mazajiem.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas bez problēmām.

Tu vari panākt, ka tava tēma tiek pievienota [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site krātuvi](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēta tēma

Cita tēmas instalēšanai vajadzētu mainīt to, kā izskatās tava darbvirsma, nekad ne to, ko tā palaiž. Tāpēc Omarchy pret abiem tēmu veidiem izturas atšķirīgi:

- **Tēma, ko tu pats raksti** mapē `~/.config/omarchy/themes`, var saturēt, ko vien vēlies. Tā ir tava mašīna un tavs fails, un Omarchy piemēro to visu.
- **Tēma, kas instalēta no kāda cita krātuves** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē saujiņu failu, kas tavā mašīnā palaistu kodu.

Kas tiek atmests no instalētas tēmas un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Tēmas `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pieteikšanās brīdī |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko tavs terminālis palaiž |
| `vscode.json` | Tas nosauc instalējamo VSCode paplašinājumu |

Ja vien tēmai nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā tēmas autors to uzrakstījis: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni, priekšskatījumi un visas ikonas, kursori, ekrānsaudzētājs un fonti tiek saglabāti. Tikai atmestais tiek no jauna ģenerēts no `colors.toml` tavā mašīnā. Tāpēc, ja izplati tēmu, neveido to ap šiem failiem. Tā vietā ieliec to pašu izskatu `theme.toml`, un tie darbosies ikvienam, kas to instalē.

Omarchy atšķir abus veidus pēc tā, vai tēmai iekšā ir sava git krātuve, ko `omarchy theme install` atstāj pēc klonēšanas.

## Viens fails visai tēmai

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas, animācijas, virsrakstjoslas un attēlu rāmjus, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā About. Tad blakus atrodas tikai attēli, un vecākie faili tiek ignorēti. Tas var saturēt arī tēmas gaišo un tumšo versiju:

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
