# Sava motīva izveide

Motīvs ir mape mapē `~/.config/omarchy/themes`. Tā sirds ir viens krāsu fails, `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, ko tas noformē. Kamēr tavs motīvs ir šajā mapē, tas ir iekļauts motīvu atlases izvēlnē.

Ir trīs veidi, kā to izveidot:

- **Ar aģentu.** Izvēlies _Vibe Studios > Motīvs_ aģentu panelī, atver Theme Studio no lietotņu palaišanas programmas vai palaid `omarchy studio theme` un apraksti izskatu, noskaņu vai vietu. Theme Studio zīmē motīvu kā darbvirsmu, kamēr tavs aģents pie tā strādā. Noklikšķini uz darbvirsmas, lai redzētu izvēlni un paneļus, un vēlreiz, lai redzētu tikai fona attēlu, pats maini jebkuru krāsu vai fona attēlu un nospied _Lietot motīvu_, kad tev patīk. Atzīmē _Pilns motīvs_, lai iegūtu motīvu ar visu, ko motīvs var saturēt: gaišo un tumšo, logu stūrus, atstarpes un apmales, animācijas, caurspīdīgus termināļus, izvēlnes, kursorus un logotipus. _Šajā motīvā_ parāda, kas motīvam ir, un pievieno to, kā tam trūkst, tāpēc vienkāršs motīvs vēlāk var izaugt.
- **Ar roku.** Nokopē vienu no esošajiem motīviem kā pamatu (skaties `/usr/share/omarchy/themes`), pēc tam pielāgo pēc sirds patikas.
- **Ar Aether.** Iekļautā lietotne Aether ļauj izveidot jaunu motīvu, izmantojot jauku GUI, lai spēlētos ar krāsām un meklētu fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Ko noformē colors.toml

Galvenais fails, kas tev jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas šādiem elementiem:

- Visa Omarchy čaula (augšējā josla, izvēlne, paziņojumi, OSD un bloķēšanas ekrāns) un Hyprland
- Terminālis (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citi Chromium pārlūki
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnes, lietotņu ikonas, ievades metode un ekrāna kopīgošanas atlasītājs
- Tastatūras apgaismojums
- Vairāki AI rīki (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma motīvu, iestati `mode = "light"` sava `colors.toml` augšpusē. Pēc tam tas automātiski tiks savienots ar gaišo režīmu visām lietotnēm. (Arī tukša faila ar nosaukumu `light.mode` ievietošana motīva saknē darbojas tāpat.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu tava motīva `accent` krāsā uz tā `background`, ar paroles lauku tā `foreground` krāsā un `red` nepareizai parolei. Tiem nekas papildu nav jāpiegādā, un motīva `unlock.png` vai `preview-unlock.png` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no motīva.

### Startēšanas skaņa

Motīvs var tevi sveicināt ar skaņu, kad piesakies. Pievieno apmēram divu sekunžu `startup.mp3`, `startup.ogg` vai `startup.wav` motīva saknē; viss, kas pārsniedz divas ar pusi sekundes, tiek nogriezts. Startēšanas skaņas ir izslēgtas, līdz tās ieslēdz sadaļā _Izskats > Skaņas > Startēšana_, kur tiek atskaņota arī pašreizējā motīva skaņa, lai tu varētu to dzirdēt. Lai to dzirdētu vēlreiz, palaid `omarchy theme startup sound play`.

### Kā noformēt lietotnes, kuras Omarchy neaptver

Ja izmanto lietotni, kas nav iepriekšējā sarakstā, tu vari pats iemācīt Omarchy to noformēt ar veidni. Ievieto failu mapē `~/.config/omarchy/themed/` ar nosaukumu pēc tās konfigurācijas, ko tas ģenerē, plus paplašinājumu `.tpl`, un raksti konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdz motīvus, fails tiek ģenerēts no jauna ar attiecīgā motīva krāsām.

Tajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tas uzskaita katru mainīgo, ko vari izmantot, plus `_strip` un `_rgb` modifikatorus lietotnēm, kuras vēlas savas krāsas bez `#` vai kā decimālus RGB. Tavām veidnēm ir prioritāte pār Omarchy paša veidnēm, tāpēc tu vari to izmantot arī, lai pārdefinētu, kā tiek noformēta iebūvēta lietotne.

### Motīva izplatīšana

Lai kopīgotu savu motīvu, ievieto to publiskā git serverī, piemēram, GitHub. Pēc tam cilvēki to var instalēt, izmantojot _Izskats > Motīvs > Instalēt_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Nosauc repozitoriju `omarchy-[themename]-theme`, un motīvs pēc instalēšanas motīvu atlases izvēlnē pareizi parādīsies vienkārši kā `[themename]`. Šis `[themename]` kļūst par motīva direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti tev tiek pārveidoti par mazajiem burtiem.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas bez problēmām.

Tu vari panākt, ka tavs motīvs tiek pievienots [papildu motīvu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko drīkst saturēt instalēts motīvs

Kādas personas motīva instalēšanai vajadzētu mainīt to, kā izskatās tava darbvirsma, nekad to, ko tā palaiž. Tāpēc Omarchy pret abiem motīvu veidiem izturas atšķirīgi:

- **Motīvs, ko pats raksti** mapē `~/.config/omarchy/themes`, var saturēt, ko vien vēlies. Tā ir tava mašīna un tavs fails, un Omarchy lieto visu no tā.
- **Motīvs, kas instalēts no kādas citas personas repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē to nedaudzo failu, kas palaistu kodu tavā mašīnā.

Kas tiek atmests no instalēta motīva un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Motīva `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko tavs terminālis startē |
| `vscode.json` | Tas nosauc instalējamu VSCode paplašinājumu |

Ja vien motīvam nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā motīva autors to uzrakstīja: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni un priekšskatījumi tiek saglabāti visi. Tikai tas, kas tika atmests, tavā mašīnā tiek ģenerēts no jauna no `colors.toml`. Tāpēc, ja izplati motīvu, nebūvē to ap šiem failiem. Tā vietā ievieto tādu pašu izskatu `theme.toml`, un tie darbosies ikvienam, kas to instalē.

Omarchy abus veidus atšķir pēc tā, vai motīvam iekšā ir savs git repozitorijs, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.

## Viens fails visam motīvam

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas un animācijas, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā About. Pēc tam tam blakus atrodas tikai attēli, un vecākie faili tiek ignorēti. Tas var saturēt arī motīva gaišo un tumšo versiju:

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

Pārslēdzies starp tiem ar `omarchy theme mode light` un `omarchy theme mode dark`. [Visi iestatījumi ir uzskaitīti šeit](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
