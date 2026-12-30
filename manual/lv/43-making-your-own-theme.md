# Kā izveidot savu tēmu

Tēma ir mape mapē `~/.config/omarchy/themes`. Tās kodols ir viens krāsu fails `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, ko tā tēmē. Kamēr jūsu tēma atrodas šajā mapē, tā ir iekļauta tēmu atlases izvēlnē.

To var izveidot trīs veidos:

- **Ar aģentu.** Aģentu panelī izvēlieties _Vibe Studios > Theme_, atveriet Theme Studio no lietotņu palaidēja vai palaidiet `omarchy studio theme` un aprakstiet izskatu, noskaņu vai vietu. Theme Studio zīmē tēmu kā darbvirsmu, kamēr jūsu aģents pie tās strādā. Noklikšķiniet uz darbvirsmas, lai redzētu izvēlni un paneļus, un vēlreiz, lai redzētu tikai fona attēlu, mainiet jebkuru krāsu vai fona attēlu paši un nospiediet _Lietot tēmu_, kad tas jums patīk. Atzīmējiet _Pilna tēma_, lai iegūtu tēmu ar visu, ko tēma var saturēt: gaišo un tumšo, logu stūrus, atstarpes un apmales, animācijas, caurspīdīgus termināļus, izvēlnes, kursorus un logotipus. _Šajā tēmā_ parāda, kas tēmai ir, un pievieno to, kā tai trūkst, tāpēc vienkārša tēma vēlāk var izaugt.
- **Ar rokām.** Nokopējiet kādu no esošajām tēmām par pamatu (meklējiet mapē `/usr/share/omarchy/themes`), pēc tam pielāgojiet pēc sirds patikas.
- **Ar Aether.** Iekļautā lietotne Aether ļauj izveidot jaunu tēmu, izmantojot jauku GUI, lai spēlētos ar krāsām un meklētu fonus. Palaidiet to no lietotņu režģa ar `Super + Alt + Space`.

### Ko tēmē colors.toml

Galvenais fails, kas jums jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas:

- Visa Omarchy čaula (augšējā josla, izvēlne, paziņojumi, OSD un bloķēšanas ekrāns) un Hyprland
- Terminālis (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citi Chromium pārlūki
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnes, lietotņu ikonas, ievades metode un ekrāna kopīgošanas izvēles rīks
- Tastatūras izgaismojums
- Vairāki AI rīki (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veidojat gaišā režīma tēmu, `colors.toml` augšā iestatiet `mode = "light"`. Tad tā tiks automātiski sasaistīta ar gaišo režīmu visās lietotnēs. (Der arī tukšs fails ar nosaukumu `light.mode`, kas ievietots jūsu tēmas saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu jūsu tēmas `accent` krāsā uz tās `background`, ar paroles lauku tās `foreground` krāsā un `red` nepareizai parolei. Tiem nav jāpiegādā nekas papildu, bet tēma var: `splash/unlock.png` ieņem logotipa vietu, bet `splash/shutdown.png` — izslēgšanas ekrāna ikonas vietu. Mazus attēlus līdz 320 pa 200 pikseļiem apstrādā kā pikseļu mākslu un palielina veselos soļos; lielāki attēli tiek attēloti vienmērīgi pilnā izšķirtspējā (līdz 1920 pa 1200 atbloķēšanai un 960 pa 540 izslēgšanai). Lai attēls kustētos, pievienojiet tam blakus nākamos kadrus kā `unlock-2.png`, `unlock-3.png` un tā tālāk (vai `shutdown-2.png`), līdz 16 tāda paša izmēra kadriem: atbloķēšanas attēls tiek atskaņots, kamēr disks tiek atbloķēts, bet izslēgšanas attēls — līdz dators ir izslēgts. `unlock.png` vai `preview-unlock.png` blakus `colors.toml` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Startēšanas skaņa

Tēma var jūs sveicināt ar skaņu, kad piesakāties. Tēmas saknei pievienojiet apmēram divas sekundes garu `startup.mp3`, `startup.ogg` vai `startup.wav`; viss, kas pārsniedz divarpus sekundes, tiek nogriezts. Startēšanas skaņas ir izslēgtas, līdz tās ieslēdzat sadaļā _Izskats > Skaņas > Startēšana_, kur tiek atskaņota arī pašreizējās tēmas skaņa, lai jūs to varētu dzirdēt. Lai to dzirdētu vēlreiz, palaidiet `omarchy theme startup sound play`.

### Ikonas, kursori, ekrānsaudzētājs un fonti

Tēma var neaprobežoties ar krāsām un atnest pati savas katru no šīm lietām. Tās ir redzamas, kamēr jūsu tēma ir ieslēgta, un tas, ko cilvēki bija izvēlējušies paši, atgriežas ar nākamo tēmu:

- `icons/` satur lietotņu ikonas, kas izkārtotas kā [ikonu kopa](39-themes.md).
- `cursors/` satur peles kursorus, kas izkārtoti kā kursoru kopa.
- `screensaver/` satur `screensaver.mp4`, kas atkārtojas ciklā, vai `screensaver.frag` ēnotāju, ko zīmē videokarte.
- `fonts/` satur fontus joslai, izvēlnēm un paziņojumiem. `family`, fonta nosaukums, un `file`, tā fails mapē, izvēlas vienu: sadaļā `[font]` failā `shell.toml` tēmai ar `colors.toml` vai sadaļā `[shell.font]` tēmai ar `theme.toml`, kas satur visu tēmu un ieņem `colors.toml` vietu. Terminālis saglabā fontu, ko cilvēki izvēlējušies, ja vien `theme.toml` sadaļā `[terminal]` nav `font`.

### Kā tēmēt lietotnes, ko Omarchy neaptver

Ja izmantojat lietotni, kas nav iepriekšējā sarakstā, varat iemācīt Omarchy to tēmēt paši, izmantojot veidni. Ievietojiet failu mapē `~/.config/omarchy/themed/` ar nosaukumu pēc konfigurācijas, ko tā ģenerē, plus `.tpl` paplašinājumu, un ierakstiet konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdzat tēmas, fails tiek ģenerēts no jauna ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā ir uzskaitīts katrs mainīgais, ko varat izmantot, kā arī `_strip` un `_rgb` modifikatori lietotnēm, kas vēlas savas krāsas bez `#` vai kā decimālus RGB. Jūsu veidnēm ir prioritāte pār Omarchy pašas veidnēm, tāpēc varat to izmantot arī, lai ignorētu to, kā tiek tēmēta iebūvēta lietotne.

### Savas tēmas izplatīšana

Lai kopīgotu savu tēmu, ievietojiet to publiskā git serverī, piemēram, GitHub. Pēc tam cilvēki to var instalēt, izmantojot _Izskats > Tēma > Instalēt_ Omarchy izvēlnē (`Super + Space`) ar attiecīgo URL.

Nosauciet repozitoriju `omarchy-[themename]-theme`, un pēc instalēšanas tēma tēmu atlases izvēlnē pareizi parādās vienkārši kā `[themename]`. Šis `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti jums tiek pārvērsti mazajos burtos.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas bez problēmām.

Varat panākt, ka jūsu tēma tiek pievienota [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko drīkst saturēt instalēta tēma

Citu cilvēku tēmas instalēšanai vajadzētu mainīt to, kā izskatās jūsu darbvirsma, nekad ne to, kas tajā darbojas. Tāpēc Omarchy pret abiem tēmu veidiem izturas atšķirīgi:

- **Tēma, ko rakstāt paši** mapē `~/.config/omarchy/themes`, var saturēt visu, ko vēlaties. Tas ir jūsu dators un jūsu fails, un Omarchy to visu lieto.
- **Tēma, kas instalēta no kāda cita repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē saujiņu failu, kas jūsu datorā palaistu kodu.

Kas tiek atmests no instalētas tēmas un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Tēmas `hyprland.lua` ir Lua, ko jūsu kompozitors palaiž pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko jūsu terminālis startē |
| `vscode.json` | Tas nosauc instalējamu VSCode paplašinājumu |

Ja vien tēmai nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā tēmas autors to uzrakstīja: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni, priekšskatījumi un visas ikonas, kursori, ekrānsaudzētājs un fonti tiek saglabāti. Tikai tas, kas tika atmests, jūsu datorā tiek ģenerēts no jauna no `colors.toml`. Tāpēc, ja izplatāt tēmu, neveidojiet to ap šiem failiem. Tā vietā ievietojiet to pašu izskatu `theme.toml`, un tas darbosies ikvienam, kas to instalē.

Omarchy abus veidus atšķir pēc tā, vai tēmai iekšpusē ir savs git repozitorijs, ko `omarchy theme install` atstāj pēc klonēšanas.

## Viens fails visai tēmai

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas, animācijas, virsrakstjoslas un attēlu rāmjus, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā Par. Tas var arī izkārtot joslu, doku un ikonas uz darbvirsmas, un jūsu izkārtojums ir atpakaļ, kad pārslēdzaties uz citu tēmu. Tad tam blakus atrodas tikai attēli, un vecākie faili tiek ignorēti. Tajā var būt arī tēmas gaišā un tumšā versija:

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

Pārslēdzieties starp tām ar `omarchy theme mode light` un `omarchy theme mode dark`. [Katrs iestatījums ir uzskaitīts šeit](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
