# Sava motīva izveide

Motīvs ir mape direktorijā `~/.config/omarchy/themes`. Tā sirds ir viens krāsu fails `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, kurai tas veido motīvu. Kamēr tavs motīvs atrodas šajā mapē, tas ir iekļauts motīvu izvēles izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Aģentu panelī izvēlies _Vibe Studios > Theme_, lietotņu palaidējā atver Theme Studio vai palaid `omarchy studio theme` un apraksti izskatu, noskaņu vai vietu. Theme Studio uzzīmē motīvu kā darbvirsmu, kamēr tavs aģents pie tā strādā. Noklikšķini uz darbvirsmas, lai redzētu fona attēlu bez logiem, pats maini jebkuru krāsu vai fona attēlu un nospied _Apply theme_, kad tev patīk rezultāts.
- **Ar rokām.** Nokopē kādu no esošajiem motīviem kā pamatu (skaties `/usr/share/omarchy/themes`) un pēc tam pielāgo pēc sirds patikas.
- **Ar Aether.** Iekļautā Aether lietotne ļauj izveidot jaunu motīvu ar jauku GUI, kur spēlēties ar krāsām un meklēt fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Ko veido `colors.toml`

Galvenais fails, kas jāpielāgo, ir `colors.toml`. Tas definē krāsu kopu, ko izmanto konfigurāciju ģenerēšanai tālāk norādītajam:

- Visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas izvēlei
- Tastatūras izgaismojumam
- Vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma motīvu, `colors.toml` augšā iestati `mode = "light"`. Tad tas automātiski tiks savienots ar gaišo režīmu visām lietotnēm. (Der arī tukša faila ar nosaukumu `light.mode` nomešana motīva saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu tava motīva `accent` krāsā uz tā `background`, ar paroles lauku tā `foreground` krāsā un `red` krāsu nepareizai parolei. Tiem nav nekā papildu, ko piegādāt, un motīva `unlock.png` vai `preview-unlock.png` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no motīva.

### Startēšanas skaņa

Motīvs var tevi sveicināt ar skaņu, kad piesakies. Motīva saknē pievieno aptuveni divu sekunžu garu `startup.mp3`, `startup.ogg` vai `startup.wav`; viss, kas pārsniedz divas ar pusi sekundes, tiek nogriezts. Startēšanas skaņas ir izslēgtas, līdz tās ieslēdz sadaļā _Appearance > Sounds > Startup_, kur tiek atskaņota arī pašreizējā motīva skaņa, lai tu to varētu dzirdēt. Lai dzirdētu to vēlreiz, palaid `omarchy theme startup sound play`.

### Lietotņu motīvu veidošana, ko Omarchy neaptver

Ja izmanto lietotni, kas nav iepriekš minētajā sarakstā, vari pats iemācīt Omarchy veidot tai motīvu ar veidni. Nomet failu direktorijā `~/.config/omarchy/themed/` ar nosaukumu pēc konfigurācijas, ko tas ģenerē, plus paplašinājumu `.tpl`, un raksti konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdz motīvus, fails tiek pārģenerēts ar attiecīgā motīva krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā ir uzskaitīts katrs mainīgais, ko vari izmantot, kā arī modifikatori `_strip` un `_rgb` lietotnēm, kas vēlas savas krāsas bez `#` vai kā decimālas RGB vērtības. Tavām veidnēm ir prioritāte pār paša Omarchy veidnēm, tāpēc vari to izmantot arī, lai ignorētu to, kā iebūvēta lietotne iegūst motīvu.

### Sava motīva izplatīšana

Lai kopīgotu savu motīvu, ievieto to publiskā git serverī, piemēram, GitHub. Tad cilvēki to var instalēt, Omarchy izvēlnē (`Super + Space`) izmantojot _Appearance > Theme > Install_ ar šo URL.

Nosauc repozitoriju `omarchy-[themename]-theme`, un pēc instalēšanas motīvs motīvu izvēles izvēlnē pareizi parādīsies vienkārši kā `[themename]`. Šis `[themename]` kļūst par motīva direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti tev tiek pārveidoti par mazajiem burtiem.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tātad `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas bez problēmām.

Vari panākt, ka tavs motīvs tiek pievienots [papildu motīvu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēts motīvs

Cita motīva instalēšanai vajadzētu mainīt to, kā darbvirsma izskatās, nevis to, ko tā palaiž. Tāpēc Omarchy pret abiem motīvu veidiem izturas atšķirīgi:

- **Motīvs, ko pats raksti** direktorijā `~/.config/omarchy/themes`, var saturēt visu, ko vēlies. Tā ir tava mašīna un tavs fails, un Omarchy piemēro to visu.
- **Motīvs, kas instalēts no kāda cita repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsas, un zaudē tos nedaudzos failus, kas tavā mašīnā palaistu kodu.

Kas tiek atmests no instalēta motīva un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Motīva `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācijā ir norādīta programma, ko tavs terminālis startē |
| `vscode.json` | Tas norāda instalējamu VSCode paplašinājumu |

Ja vien motīvam nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā motīva autors to ir uzrakstījis: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni un priekšskatījumi visi tiek saglabāti. Tikai tas, kas tika atmests, tavā mašīnā tiek pārģenerēts no `colors.toml`. Tāpēc, ja izplati motīvu, nebūvē to ap šiem failiem. Tā vietā ievieto tādu pašu izskatu `theme.toml`, un tie darbosies visiem, kas to instalē.

Omarchy abus veidus atšķir pēc tā, vai motīvam iekšā ir savs git repozitorijs, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.

## Viens fails visam motīvam

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas un animācijas, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā About. Tad tikai attēli atrodas tam blakus, un vecākie faili tiek ignorēti. Tas var saturēt arī motīva gaišo un tumšo versiju:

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
