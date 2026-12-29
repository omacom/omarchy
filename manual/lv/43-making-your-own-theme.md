# Savas tēmas izveide

Tēma ir mape mapē `~/.config/omarchy/themes`. Tās sirds ir viens krāsu fails, `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, kurai tā veido tēmu. Kamēr jūsu tēma atrodas šajā mapē, tā ir iekļauta tēmu izvēles izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Izvēlieties _Vibe Studios > Theme_ aģentu panelī, atveriet Theme Studio no lietotņu palaidēja vai palaidiet `omarchy studio theme` un aprakstiet izskatu, noskaņu vai vietu. Theme Studio zīmē tēmu kā darbvirsmu, kamēr jūsu aģents pie tās strādā. Noklikšķiniet uz darbvirsmas, lai redzētu izvēlni un paneļus, un vēlreiz, lai redzētu tikai fona attēlu, pats mainiet jebkuru krāsu vai fona attēlu un nospiediet _Apply theme_, kad jums patīk. Atzīmējiet _A full theme_, lai iegūtu tēmu ar visu, ko tēma var saturēt: gaišo un tumšo, logu stūrus, atstarpes un apmales, animācijas, caurspīdīgus termināļus, izvēlnes, kursorus un logotipus. _In this theme_ parāda, kas tēmai ir, un pievieno to, kā tai trūkst, tāpēc vienkārša tēma vēlāk var izaugt.
- **Ar roku.** Nokopējiet kādu no esošajām tēmām kā pamatu (skatieties `/usr/share/omarchy/themes`), pēc tam pielāgojiet pēc sirds patikas.
- **Ar Aether.** Komplektā iekļautā lietotne Aether ļauj izveidot jaunu tēmu, izmantojot patīkamu GUI, lai spēlētos ar krāsām un meklētu fonus. Palaidiet to no lietotņu režģa ar `Super + Alt + Space`.

### Kam colors.toml veido tēmu

Galvenais fails, kas jums jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas:

- Visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas izvēlei
- Tastatūras apgaismojumam
- Vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veidojat gaišā režīma tēmu, `colors.toml` augšpusē iestatiet `mode = "light"`. Tad tā tiks automātiski savienota pārī ar gaišo režīmu visām lietotnēm. (Darbojas arī tukša faila ar nosaukumu `light.mode` iemešana jūsu tēmas saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu jūsu tēmas `accent` krāsā uz tās `background`, ar paroles lauku tās `foreground` krāsā un `red` nepareizai parolei. Tiem nekas papildu nav jāpievieno, bet tēma var: `splash/unlock.png` ieņem logotipa vietu, un `splash/shutdown.png` — izslēgšanas ekrāna ikonas vietu. Mazus attēlus līdz 320 reiz 200 pikseļiem apstrādā kā pikseļu mākslu un palielina veselos soļos; lielāki attēli tiek attēloti vienmērīgi pilnā izšķirtspējā (līdz 1920 reiz 1200 atbloķēšanai un 960 reiz 540 izslēgšanai). `unlock.png` vai `preview-unlock.png` blakus `colors.toml` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Startēšanas skaņa

Tēma var jūs sveicināt ar skaņu, kad piesakāties. Pievienojiet aptuveni divu sekunžu garu `startup.mp3`, `startup.ogg` vai `startup.wav` savas tēmas saknē; viss, kas pārsniedz divarpus sekundes, tiek nogriezts. Startēšanas skaņas ir izslēgtas, līdz tās ieslēdzat sadaļā _Appearance > Sounds > Startup_, kur tiek atskaņota arī pašreizējās tēmas skaņa, lai jūs varētu to dzirdēt. Lai dzirdētu to vēlreiz, palaidiet `omarchy theme startup sound play`.

### Ikonas, kursori, ekrānsaudzētājs un fonti

Tēma var iet tālāk par krāsām un katrā no šīm lietām atnest savu versiju. Tās rādās, kamēr jūsu tēma ir aktīva, un tas, ko cilvēki bija izvēlējušies paši, atgriežas līdz ar nākamo tēmu:

- `icons/` glabā lietotņu ikonas, izkārtotas kā [ikonu kopa](39-themes.md).
- `cursors/` glabā peles kursorus, izkārtotus kā kursoru kopa.
- `screensaver/` glabā `screensaver.mp4`, kas atkārtojas ciklā, vai `screensaver.frag` ēnotāju, ko zīmē grafiskā karte.
- `fonts/` glabā fontus joslai, izvēlnēm un paziņojumiem. `family`, fonta nosaukums, un `file`, tā fails mapē, izvēlas vienu: zem `[font]` failā `shell.toml` tēmai ar `colors.toml` vai zem `[shell.font]` tēmai ar `theme.toml`, kas satur visu tēmu un ieņem `colors.toml` vietu. Terminālis saglabā fontu, ko cilvēki izvēlējās, ja vien `theme.toml` zem `[terminal]` nav `font`.

### Tēmu veidošana lietotnēm, kuras Omarchy neaptver

Ja izmantojat lietotni, kuras nav iepriekš minētajā sarakstā, varat pats iemācīt Omarchy veidot tai tēmu ar veidni. Iemetiet failu mapē `~/.config/omarchy/themed/`, nosauktu pēc konfigurācijas, ko tas ģenerē, plus `.tpl` paplašinājumu, un ierakstiet konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdzat tēmas, fails tiek atkārtoti ģenerēts ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā ir uzskaitīti visi mainīgie, kurus varat izmantot, plus `_strip` un `_rgb` pārveidotāji lietotnēm, kuras vēlas savas krāsas bez `#` vai kā decimālus RGB. Jūsu veidnēm ir priekšroka pār Omarchy pašas veidnēm, tāpēc varat to izmantot arī, lai mainītu veidu, kā tiek veidota tēma iebūvētai lietotnei.

### Savas tēmas izplatīšana

Lai kopīgotu savu tēmu, ievietojiet to publiskā git serverī, piemēram, GitHub. Pēc tam cilvēki to var instalēt, izmantojot _Appearance > Theme > Install_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Repozitoriju nosauciet `omarchy-[themename]-theme`, un pēc instalēšanas tēma tēmu izvēles izvēlnē pareizi rādīsies tikai kā `[themename]`. Šis `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti jums tiek pārvērsti par mazajiem burtiem.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tātad `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas bez problēmām.

Jūs varat panākt, ka jūsu tēma tiek pievienota [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēta tēma

Cita cilvēka tēmas instalēšanai vajadzētu mainīt to, kā jūsu darbvirsma izskatās, nekad to, ko tā palaiž. Tāpēc Omarchy pret abiem tēmu veidiem izturas atšķirīgi:

- **Paša rakstīta tēma** mapē `~/.config/omarchy/themes` var saturēt visu, ko vēlaties. Tā ir jūsu mašīna un jūsu fails, un Omarchy to visu piemēro.
- **Tēma, kas instalēta no kāda cita repozitorija** ar `omarchy theme install`, saglabā visu, kas attiecas uz krāsām, un zaudē to nedaudzo failu, kuri palaistu kodu jūsu datorā.

Kas tiek atmests no instalētas tēmas un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Tēmas `hyprland.lua` ir Lua, ko jūsu kompozitors palaiž pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko jūsu terminālis startē |
| `vscode.json` | Tas nosauc instalējamu VSCode paplašinājumu |

Ja tēmai nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā tēmas autors to uzrakstīja: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni, priekšskatījumi un jebkuras ikonas, kursori, ekrānsaudzētājs un fonti tiek saglabāti. Tikai tas, kas tika atmests, jūsu datorā tiek atkārtoti ģenerēts no `colors.toml`. Tāpēc, ja izplatāt tēmu, neveidojiet to ap šiem failiem. Tā vietā ievietojiet to pašu izskatu `theme.toml`, un tas darbosies ikvienam, kurš to instalēs.

Omarchy abus veidus atšķir pēc tā, vai tēmai iekšpusē ir savs git repozitorijs, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.

## Viens fails visai tēmai

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas, animācijas, virsrakstjoslas un attēlu rāmjus, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā About. Tas var arī sakārtot joslu, doku un ikonas uz darbvirsmas, un jūsu izkārtojums atgriežas, kad pārslēdzaties uz citu tēmu. Tad blakus atrodas tikai attēli, un vecākie faili tiek ignorēti. Tas var saturēt arī tēmas gaišo un tumšo versiju:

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

Pārslēdzieties starp tiem ar `omarchy theme mode light` un `omarchy theme mode dark`. [Visi iestatījumi ir uzskaitīti šeit](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
