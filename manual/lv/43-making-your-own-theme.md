# Sava motīva izveide

Motīvs ir mape direktorijā `~/.config/omarchy/themes`. Tā kodols ir viens krāsu fails `colors.toml`, kuru Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, kurai tas piemēro motīvu. Kamēr jūsu motīvs atrodas šajā mapē, tas ir iekļauts motīvu izvēles izvēlnē.

To var izveidot trīs veidos:

- **Ar aģentu.** Aģentu panelī izvēlieties _Vibe Studios > Motīvs_, palaidiet Theme Studio no lietotņu palaidēja vai izpildiet `omarchy studio theme` un aprakstiet izskatu, noskaņu vai vietu. Theme Studio zīmē motīvu kā darbvirsmu, kamēr jūsu aģents pie tā strādā. Noklikšķiniet uz darbvirsmas, lai redzētu fona attēlu bez logiem, paši mainiet jebkuru krāsu vai fona attēlu un nospiediet _Piemērot motīvu_, kad tas jums patīk.
- **Manuāli.** Nokopējiet kādu no esošajiem motīviem par pamatu (meklējiet `/usr/share/omarchy/themes`), pēc tam pielāgojiet pēc sirds patikas.
- **Ar Aether.** Komplektā iekļautā lietotne Aether ļauj izveidot jaunu motīvu, izmantojot patīkamu GUI, lai spēlētos ar krāsām un meklētu fonus. Palaidiet to no lietotņu režģa ar `Super + Alt + Space`.

### Kam `colors.toml` piemēro motīvu

Galvenais fails, kas jums jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto konfigurāciju ģenerēšanai tālāk norādītajam:

- Visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas izvēlnei
- Tastatūras izgaismojumam
- Vairākiem MI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veidojat gaišā režīma motīvu, sava `colors.toml` augšpusē iestatiet `mode = "light"`. Tad tas automātiski tiks savienots ar gaišo režīmu visām lietotnēm. (Der arī tukša faila ar nosaukumu `light.mode` ievietošana motīva saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu jūsu motīva `accent` krāsā uz tā `background`, ar paroles lauku tā `foreground` krāsā un `red` krāsu nepareizai parolei. Tiem nekas papildu nav jāpievieno, un motīva `unlock.png` vai `preview-unlock.png` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no motīva.

### Motīva piemērošana lietotnēm, kuras Omarchy neaptver

Ja izmantojat lietotni, kuras nav iepriekš minētajā sarakstā, varat iemācīt Omarchy piemērot tai motīvu paši ar veidni. Ievietojiet failu direktorijā `~/.config/omarchy/themed/` ar tās konfigurācijas nosaukumu, kuru tas ģenerē, plus paplašinājumu `.tpl` un rakstiet konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdzat motīvus, fails tiek ģenerēts no jauna ar attiecīgā motīva krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā ir uzskaitīts katrs mainīgais, ko varat izmantot, kā arī modifikatori `_strip` un `_rgb` lietotnēm, kurām krāsas vajadzīgas bez `#` vai kā decimālus RGB. Jūsu veidnēm ir prioritāte pār Omarchy paša veidnēm, tāpēc varat to izmantot arī, lai ignorētu to, kā motīvs tiek piemērots iebūvētai lietotnei.

### Motīva izplatīšana

Lai kopīgotu savu motīvu, novietojiet to publiskā git serverī, piemēram, GitHub. Pēc tam cilvēki to var instalēt, izmantojot _Izskats > Motīvs > Instalēt_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Nosauciet repozitoriju `omarchy-[themename]-theme`, un pēc instalēšanas motīvs motīvu izvēles izvēlnē pareizi tiks rādīts vienkārši kā `[themename]`. Šis `[themename]` kļūst par motīva direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti jums tiek pārveidoti par mazajiem burtiem.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas bez problēmām.

Savu motīvu varat pievienot [papildu motīvu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēts motīvs

Cita motīva instalēšanai jāmaina jūsu darbvirsmas izskats, nekad ne tas, ko tā izpilda. Tāpēc Omarchy pret abiem motīvu veidiem izturas atšķirīgi:

- **Motīvs, ko rakstāt paši** direktorijā `~/.config/omarchy/themes`, var saturēt visu, ko vēlaties. Tā ir jūsu ierīce un jūsu fails, un Omarchy piemēro to visu.
- **Motīvs, kas instalēts no kāda cita repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē tos nedaudzos failus, kas jūsu ierīcē izpildītu kodu.

Kas tiek atmests no instalēta motīva un kāpēc:

| File | Why it's dropped |
| --- | --- |
| Jebkurš `.lua` fails | Motīva `hyprland.lua` ir Lua, ko jūsu kompozitors izpilda pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko jūsu terminālis palaiž |
| `vscode.json` | Tas nosauc instalējamo VSCode paplašinājumu |

Ja vien motīvam nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā motīva autors to ir uzrakstījis: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni un priekšskatījumi tiek saglabāti visi. Tikai atmestais tiek no jauna ģenerēts no `colors.toml` jūsu ierīcē. Tāpēc, ja izplatāt motīvu, neveidojiet to ap šiem failiem. Tā vietā ievietojiet tādu pašu izskatu `theme.toml`, un tas darbosies visiem, kas to instalēs.

Omarchy abus veidus atšķir pēc tā, vai motīvam iekšpusē ir savs git repozitorijs, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.

## Viens fails visam motīvam

`theme.toml` var saturēt visu: krāsas, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas un animācijas, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā About. Tad blakus atrodas tikai attēli, un vecākie faili tiek ignorēti. Tajā var būt arī motīva gaišā un tumšā versija:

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

Pārslēdzieties starp tiem ar `omarchy theme mode light` un `omarchy theme mode dark`. [Katrs iestatījums ir uzskaitīts šeit](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
