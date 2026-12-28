# Savas tēmas izveide

Tēma ir mape mapē `~/.config/omarchy/themes`. Tās sirds ir viens krāsu fails `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, ko tas noformē. Kamēr tava tēma atrodas šajā mapē, tā ir iekļauta tēmu izvēles izvēlnē.

To var izveidot trīs veidos:

- **Ar aģentu.** Aģentu panelī izvēlies _Vibe Studios > Theme_, lietotņu palaidējā atver Theme Studio vai palaid `omarchy studio theme` un apraksti izskatu, noskaņu vai vietu. Theme Studio zīmē tēmu kā darbvirsmu, kamēr tavs aģents pie tās strādā. Noklikšķini uz darbvirsmas, lai redzētu izvēlni un paneļus, un vēlreiz, lai redzētu tikai fona attēlu, pats nomaini jebkuru krāsu vai fona attēlu un nospied _Apply theme_, kad tev patīk. Atzīmē _A full theme_, lai iegūtu tēmu ar visu, ko tēma var saturēt: gaišo un tumšo režīmu, logu stūrus, atstarpes un apmales, animācijas, caurspīdīgus termināļus, izvēlnes, kursorus un logotipus. _In this theme_ parāda, kas tēmai ir, un pievieno to, kā tai trūkst, tāpēc vienkārša tēma vēlāk var izaugt.
- **Ar roku.** Nokopē kādu no esošajām tēmām par pamatu (skaties mapē `/usr/share/omarchy/themes`), pēc tam pielāgo pēc patikas.
- **Ar Aether.** Iekļautā lietotne Aether ļauj izveidot jaunu tēmu, izmantojot jauku GUI, kur spēlēties ar krāsām un meklēt fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Ko noformē `colors.toml`

Galvenais fails, kas tev jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto konfigurāciju ģenerēšanai:

- Visai Omarchy videi (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas izvēlnei
- Tastatūras izgaismojumam
- Vairākiem MI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma tēmu, `colors.toml` augšpusē iestati `mode = "light"`. Tad tā visām lietotnēm automātiski tiks savienota ar gaišo režīmu. (Darbojas arī tukša faila ar nosaukumu `light.mode` nomešana tēmas saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu tavas tēmas `accent` krāsā uz tās `background`, ar paroles lauku tās `foreground` krāsā un `red` nepareizai parolei. Tiem nekas papildu nav jāpiegādā, bet tēma var: `splash/unlock.png` ieņem logotipa vietu, bet `splash/shutdown.png` — izslēgšanas ekrāna ikonu. Zīmē tos kā pikseļu mākslu līdz 320 reiz 200 pikseļiem un 16 krāsām. Lielāki tiek samazināti līdz šim izmēram. `unlock.png` vai `preview-unlock.png` blakus `colors.toml` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Starta skaņa

Tēma var tevi sveicināt ar skaņu, kad piesakies. Pievieno tēmas saknei aptuveni divu sekunžu garu `startup.mp3`, `startup.ogg` vai `startup.wav`; viss pēc divarpus sekundēm tiek nogriezts. Starta skaņas ir izslēgtas, līdz tās ieslēdz sadaļā _Appearance > Sounds > Startup_, kas arī atskaņo pašreizējās tēmas skaņu, lai tu varētu to dzirdēt. Lai to dzirdētu vēlreiz, palaid `omarchy theme startup sound play`.

### Ikonas, kursori, ekrānsaudzētājs un fonti

Tēma var pārsniegt krāsas un atnest savas ikonas, kursorus, ekrānsaudzētāju un fontus. Tie parādās, kamēr tava tēma ir ieslēgta, un ar nākamo tēmu atgriežas tas, ko cilvēki bija izvēlējušies paši:

- `icons/` satur lietotņu ikonas, kas izkārtotas kā [ikonu kopa](39-themes.md).
- `cursors/` satur peles kursorus, kas izkārtoti kā kursoru kopa.
- `screensaver/` satur `screensaver.mp4`, kas atkārtojas ciklā, vai `screensaver.frag` šeideri, ko zīmē grafiskā karte.
- `fonts/` satur fontus joslai, izvēlnēm un paziņojumiem. `family` — fonta nosaukums — un `file` — tā fails mapē — izvēlas vienu: sadaļā `[font]` failā `shell.toml` tēmai ar `colors.toml` vai sadaļā `[shell.font]` tēmai ar `theme.toml`, kas satur visu tēmu un ieņem `colors.toml` vietu. Terminālis saglabā fontu, ko cilvēki izvēlējušies, ja vien `theme.toml` sadaļā `[terminal]` nav `font`.

### Lietotņu noformēšana, kuras Omarchy neaptver

Ja izmanto lietotni, kas nav iepriekš minētajā sarakstā, vari pats iemācīt Omarchy to noformēt ar veidni. Met failu mapē `~/.config/omarchy/themed/` ar nosaukumu pēc konfigurācijas, ko tas ģenerē, plus paplašinājumu `.tpl`, un raksti konfigurāciju ar vietturiem `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti. Katru reizi, kad pārslēdz tēmas, fails tiek ģenerēts no jauna ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā uzskaitīts katrs mainīgais, ko vari izmantot, kā arī modifikatori `_strip` un `_rgb` lietotnēm, kuras vēlas krāsas bez `#` vai kā decimālus RGB. Tavām veidnēm ir prioritāte pār paša Omarchy veidnēm, tāpēc vari to izmantot arī, lai pārrakstītu, kā tiek noformēta iebūvēta lietotne.

### Tēmas izplatīšana

Lai kopīgotu savu tēmu, ievieto to publiskā git serverī, piemēram, GitHub. Pēc tam cilvēki to var instalēt, Omarchy izvēlnē (`Super + Space`) izmantojot _Appearance > Theme > Install_ ar attiecīgo URL.

Nosauc repozitoriju `omarchy-[themename]-theme`, un pēc instalēšanas tēma tēmu izvēles izvēlnē pareizi parādīsies vienkārši kā `[themename]`. Šis `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti tev tiek pārveidoti par mazajiem.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav no angļu valodas, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas labi.

Vari panākt, ka tava tēma tiek pievienota [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko drīkst saturēt instalēta tēma

Cita tēmas instalēšanai vajadzētu mainīt to, kā izskatās tava darbvirsma, nekad to, ko tā palaiž. Tāpēc Omarchy pret abiem tēmu veidiem izturas atšķirīgi:

- **Tēma, ko raksti pats** mapē `~/.config/omarchy/themes`, var saturēt visu, ko vēlies. Tā ir tava mašīna un tavs fails, un Omarchy lieto visu.
- **Tēma, kas instalēta no kāda cita repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē saujiņu failu, kas tavā mašīnā palaistu kodu.

Kas no instalētas tēmas tiek atmests un kāpēc:

| File | Why it's dropped |
| --- | --- |
| Jebkurš `.lua` fails | Tēmas `hyprland.lua` ir Lua kods, ko tavs kompozitors palaiž pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija norāda programmu, ko tavs terminālis palaiž |
| `vscode.json` | Tas norāda instalējamu VSCode paplašinājumu |

Ja vien tēmai nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā tēmas autors to uzrakstījis: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni, priekšskatījumi un visas ikonas, kursori, ekrānsaudzētājs un fonti tiek saglabāti. Tikai atmestais tiek no jauna ģenerēts no `colors.toml` tavā mašīnā. Tāpēc, ja izplati tēmu, nebūvē to ap šiem failiem. Ievieto to pašu izskatu `theme.toml`, un tas darbosies ikvienam, kas to instalē.

Omarchy abus veidus atšķir pēc tā, vai tēmai iekšpusē ir savs git repozitorijs — tas ir tas, ko `omarchy theme install` atstāj aiz sevis, kad klonē.

## Viens fails visai tēmai

`theme.toml` var saturēt visu: krāsas, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas, animācijas, virsrakstjoslas un attēlu rāmjus, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā About. Tas var arī sakārtot joslu, doku un ikonas uz darbvirsmas, un, pārslēdzoties uz citu tēmu, tavējie atgriežas. Tad blakus atrodas tikai attēli, bet vecākie faili tiek ignorēti. Tas var saturēt arī tēmas gaišo un tumšo versiju:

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
