# Sava motīva izveide

Motīvs ir mape mapē `~/.config/omarchy/themes`. Tā sirds ir viens krāsu fails `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, kurai tas veido motīvu. Kamēr tavs motīvs atrodas šajā mapē, tas ir iekļauts motīvu izvēles izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Izvēlies _Vibe Studios > Theme_ aģentu panelī, atver Theme Studio no lietotņu palaidēja vai palaid `omarchy studio theme` un apraksti izskatu, noskaņu vai vietu. Theme Studio zīmē motīvu kā darbvirsmu, kamēr tavs aģents pie tā strādā. Noklikšķini uz darbvirsmas, lai redzētu tapeti bez logiem, pats maini jebkuru krāsu vai tapeti un nospied _Apply theme_, kad tev patīk.
- **Ar rokām.** Nokopē vienu no esošajiem motīviem kā pamatu (meklē mapē `/usr/share/omarchy/themes`), pēc tam pielāgo pēc patikas.
- **Ar Aether.** Iekļautā lietotne Aether ļauj tev izveidot jaunu motīvu, izmantojot jauku GUI, lai spēlētos ar krāsām un meklētu fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Kam colors.toml veido motīvu

Galvenais fails, kas tev jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas:

- Visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas atlasītājam
- Tastatūras izgaismojumam
- Vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma motīvu, iestati `mode = "light"` sava `colors.toml` augšpusē. Tad tas automātiski tiks savienots pārī ar gaišo režīmu visām lietotnēm. (Der arī tukša faila ar nosaukumu `light.mode` nomešana tava motīva saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu tava motīva `accent` krāsā uz tā `background`, ar paroles lauku tā `foreground` krāsā un `red` nepareizai parolei. Tiem nekas papildu nav jāpievieno, un motīva `unlock.png` vai `preview-unlock.png` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no motīva.

### Motīvu veidošana lietotnēm, ko Omarchy neaptver

Ja izmanto lietotni, kas nav iepriekšējā sarakstā, vari pats iemācīt Omarchy veidot tai motīvu ar veidni. Nomet failu mapē `~/.config/omarchy/themed/`, nosauc to ģenerējamās konfigurācijas vārdā, pievienojot paplašinājumu `.tpl`, un raksti konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdz motīvus, fails tiek ģenerēts no jauna ar attiecīgā motīva krāsām.

Tajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tas uzskaita katru mainīgo, ko vari izmantot, kā arī `_strip` un `_rgb` modifikatorus lietotnēm, kas vēlas savas krāsas bez `#` vai kā decimālus RGB. Tavām veidnēm ir prioritāte pār Omarchy paša veidnēm, tāpēc vari to izmantot arī, lai mainītu to, kā iebūvētai lietotnei tiek veidots motīvs.

### Motīva izplatīšana

Lai kopīgotu savu motīvu, novieto to publiskā git serverī, piemēram, GitHub. Tad cilvēki var to instalēt, izmantojot _Appearance > Theme > Install_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Nosauc repozitoriju `omarchy-[themename]-theme`, un motīvs pēc instalēšanas motīvu izvēles izvēlnē pareizi parādīsies vienkārši kā `[themename]`. Šis `[themename]` kļūst par motīva direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti tiek pārvērsti mazajos tavā vietā.
- Viss cits, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visas instalējas bez problēmām.

Vari panākt, ka tavs motīvs tiek pievienots [papildu motīvu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēts motīvs

Kādas personas motīva instalēšanai vajadzētu mainīt to, kā tava darbvirsma izskatās, nekad to, ko tā palaiž. Tāpēc Omarchy pret abiem motīvu veidiem izturas atšķirīgi:

- **Motīvs, ko raksti pats** mapē `~/.config/omarchy/themes`, var saturēt, ko vien vēlies. Tas ir tavs dators un tavs fails, un Omarchy piemēro to visu.
- **Motīvs, kas instalēts no kāda cita repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē saujiņu failu, kas tavā datorā palaistu kodu.

Kas no instalēta motīva tiek atmests un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Motīva `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pie pieteikšanās |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko tavs terminālis startē |
| `vscode.json` | Tas nosauc instalējamu VSCode paplašinājumu |

Viss pārējais joprojām darbojas tieši tā, kā motīva autors to uzrakstīja: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni un priekšskatījumi — tie visi tiek saglabāti. Tikai atmestais tiek no jauna ģenerēts no `colors.toml` tavā datorā. Tāpēc, ja izplati motīvu, nebalsti to uz šiem failiem.

Omarchy atšķir abus veidus pēc tā, vai motīvam iekšpusē ir savs git repozitorijs, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.
