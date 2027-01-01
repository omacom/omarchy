# Sava motīva izveide

Motīvs ir mape direktorijā `~/.config/omarchy/themes`. Tā kodols ir viens krāsu fails `colors.toml`, kuru Omarchy pārvērš saskaņotās konfigurācijās katrai lietotnei, kurai tā veido motīvus. Kamēr tavs motīvs atrodas šajā mapē, tas ir iekļauts motīvu izvēles izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Izvēlies _Vibe Studios > Theme_ aģentu panelī, atver Theme Studio no lietotņu palaišanas rīka vai palaid `omarchy studio theme` un apraksti izskatu, noskaņu vai vietu. Theme Studio zīmē motīvu kā darbvirsmu, kamēr tavs aģents pie tā strādā. Pārslēdz to starp logiem, izvēlni un paneļiem un tikai fonu, pats maini jebkuru krāsu vai fonu un nospied _Apply theme_, kad tev patīk. Izvēlies _Full theme_, lai iegūtu motīvu ar visu, ko motīvs var saturēt: gaišo un tumšo režīmu, logu stūrus, atstarpes un apmales, animācijas, caurspīdīgus termināļus, izvēlnes, kursorus un logotipus. _Add to this theme_ pievieno to, kā motīvam trūkst, tāpēc vienkāršs motīvs vēlāk var izaugt.
- **Manuāli.** Nokopē kādu no esošajiem motīviem kā pamatu (skaties `/usr/share/omarchy/themes`), pēc tam pielāgo pēc sirds patikas.
- **Ar Aether.** Iekļautā Aether lietotne ļauj izveidot jaunu motīvu, izmantojot patīkamu GUI, lai spēlētos ar krāsām un meklētu fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Kam `colors.toml` veido motīvu

Galvenais fails, kas tev jāpielāgo, ir `colors.toml`. Tas definē krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas:

- Visai Omarchy čaulai (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas izvēlnei
- Tastatūras apgaismojumam
- Vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma motīvu, iestati `mode = "light"` sava `colors.toml` augšpusē. Tad tas automātiski tiks sasaistīts ar gaišo režīmu visās lietotnēs. (Der arī tukša faila ar nosaukumu `light.mode` ievietošana motīva saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu tava motīva `accent` krāsā uz tā `background`, ar paroles lauku tā `foreground` krāsā un `red` krāsu nepareizai parolei. Tiem nekas papildu nav jāpiegādā, bet motīvs var: `splash/unlock.png` aizņem logotipa vietu, bet `splash/shutdown.png` — izslēgšanas ekrāna ikonas vietu. Mazus attēlus līdz 320 reiz 200 pikseļiem apstrādā kā pikseļu mākslu un palielina veselos soļos; lielākus attēlus attēlo gludi pilnā izšķirtspējā (līdz 1920 reiz 1200 atbloķēšanai un 960 reiz 540 izslēgšanai). Lai attēls kustētos, pievieno tam blakus nākamos kadrus kā `unlock-2.png`, `unlock-3.png` un tā tālāk (vai `shutdown-2.png`), līdz 16 vienāda izmēra kadriem: atbloķēšanas attēls atskaņojas, kamēr disks tiek atbloķēts, bet izslēgšanas attēls — līdz dators ir izslēgts. `unlock.png` vai `preview-unlock.png` blakus `colors.toml` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no motīva.

### Startēšanas skaņa

Motīvs var tevi sveicināt ar skaņu, kad piesakies. Pievieno apmēram divas sekundes garu `startup.mp3`, `startup.ogg` vai `startup.wav` sava motīva saknē; viss, kas pārsniedz divarpus sekundes, tiek nogriezts. Startēšanas skaņas ir izslēgtas, līdz tās ieslēdz sadaļā _Appearance > Sounds > Startup_, kur arī tiek atskaņota pašreizējā motīva skaņa, lai tu to varētu dzirdēt. Lai to dzirdētu vēlreiz, palaid `omarchy theme startup sound play`.

### Ikonas, kursori, ekrānsaudzētājs un fonti

Motīvs var sniegties tālāk par krāsām un atnest savus katru no tiem. Tie parādās, kamēr tavs motīvs ir ieslēgts, un tas, ko cilvēki bija izvēlējušies paši, atgriežas ar nākamo motīvu:

- `icons/` satur lietotņu ikonas, kas izkārtotas kā [ikonu kopa](39-themes.md). Lai izmantotu kopu, kas Omarchy jau ir, tā vietā nosauc to `theme.toml` failā: `name = "Cutout"` zem `[icons]`. Ja ir abi, tavas ikonas tiek liktas virs šīs kopas.
- `cursors/` satur peles kursorus, kas izkārtoti kā kursoru kopa.
- `screensaver/` satur `screensaver.mp4`, kas atkārtojas ciklā, vai `screensaver.frag` ēnotāju, ko zīmē grafikas karte.
- `fonts/` satur fontus joslai, izvēlnēm un paziņojumiem. `family` — fonta nosaukums — un `file` — tā fails mapē — izvēlas vienu: zem `[font]` failā `shell.toml` motīvam ar `colors.toml` vai zem `[shell.font]` motīvam ar `theme.toml`, kas satur visu motīvu un aizņem `colors.toml` vietu. Terminālis saglabā fontu, ko cilvēki izvēlējušies, ja vien `theme.toml` failā zem `[terminal]` nav `font`.

### Motīvu veidošana lietotnēm, kuras Omarchy neaptver

Ja izmanto lietotni, kuras nav iepriekšējā sarakstā, vari pats iemācīt Omarchy tai veidot motīvu ar veidni. Ievieto failu `~/.config/omarchy/themed/` ar nosaukumu pēc konfigurācijas, ko tas ģenerē, plus `.tpl` paplašinājumu, un raksti konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdz motīvus, fails tiek atkārtoti ģenerēts ar attiecīgā motīva krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tas uzskaita katru mainīgo, ko vari izmantot, kā arī `_strip` un `_rgb` modifikatorus lietotnēm, kuras vēlas krāsas bez `#` vai kā decimālus RGB. Tavām veidnēm ir prioritāte pār Omarchy paša veidnēm, tāpēc ar to vari arī aizstāt to, kā motīvs tiek veidots iebūvētai lietotnei.

### Tava motīva izplatīšana

Lai kopīgotu savu motīvu, ievieto to publiskā git serverī, piemēram, GitHub. Pēc tam cilvēki to var instalēt, izmantojot _Appearance > Theme > Install_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Nosauc repozitoriju `omarchy-[themename]-theme`, un motīvs pēc instalēšanas motīvu izvēles izvēlnē pareizi parādīsies tikai kā `[themename]`. Šis `[themename]` kļūst par motīva direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļa var saturēt burtus, ciparus, `.`, `_`, `+` un `-`.
- Lielie burti tev tiek pārveidoti par mazajiem.
- Viss cits, piemēram, atstarpe, pēdiņa vai rakstzīme ārpus angļu valodas, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi veiksmīgi instalējas.

Savu motīvu vari pievienot [papildu motīvu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēts motīvs

Kādas personas motīva instalēšanai vajadzētu mainīt to, kā izskatās tava darbvirsma, nekad to, ko tā palaiž. Tāpēc Omarchy pret diviem motīvu veidiem izturas atšķirīgi:

- **Motīvs, ko pats raksti** mapē `~/.config/omarchy/themes`, var saturēt visu, ko vēlies. Tas ir tavs dators un tavs fails, un Omarchy piemēro to visu.
- **Motīvs, kas instalēts no kādas citas personas repozitorija** ar `omarchy theme install`, saglabā visu, kas saistīts ar krāsām, un zaudē saujiņu failu, kas tavā datorā palaistu kodu.

Kas no instalēta motīva tiek atmests un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Motīva `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko tavs terminālis palaiž |
| `vscode.json` | Tas nosauc instalējamu VSCode paplašinājumu |

Ja vien motīvam nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā motīva autors to uzrakstījis: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni, priekšskatījumi un visas ikonas, kursori, ekrānsaudzētājs un fonti ir saglabāti. Tikai atmestais tiek atkārtoti ģenerēts no `colors.toml` tavā datorā. Tāpēc, ja izplati motīvu, nebūvē to ap šiem failiem. Tā vietā ievieto to pašu izskatu `theme.toml` failā, un tas darbosies visiem, kas to instalē.

Omarchy atšķir abus veidus pēc tā, vai motīvam iekšā ir savs git repozitorijs, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.

## Viens fails visam motīvam

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas, animācijas, virsrakstjoslas un attēlu rāmjus, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā About. Tas var arī sakārtot joslu, doku un ikonas uz darbvirsmas, un tavējie ir atpakaļ, kad pārslēdzies uz citu motīvu. Tad blakus tam atrodas tikai attēli, un vecākie faili tiek ignorēti. Tas var saturēt arī motīva gaišo un tumšo versiju:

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
