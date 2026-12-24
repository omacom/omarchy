# Savu tēmu veidošana

Tēma ir mape `~/.config/omarchy/themes` mapē. Tās sirds ir viens krāsu fails `colors.toml`, no kura Omarchy izveido atbilstošas konfigurācijas katrai lietotnei, kurai tas piemēro tēmu. Kamēr tava tēma atrodas šajā mapē, tā tiek iekļauta tēmu izvēles izvēlnē.

Ir divi veidi, kā tādu izveidot:

- **Ar rokām.** Nokopē kādu no esošajām tēmām kā pamatu (skaties `/usr/share/omarchy/themes`) un pēc tam pielāgo to pēc sirds patikas.
- **Ar Aether.** Komplektā iekļautā Aether lietotne ļauj izveidot jaunu tēmu, izmantojot patīkamu GUI, kurā var spēlēties ar krāsām un meklēt fonus. Palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Kam `colors.toml` nosaka tēmu

Galvenais fails, kas tev jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas:

- Visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas izvēlnei
- Tastatūras izgaismojumam
- Vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veido gaišā režīma tēmu, `colors.toml` augšdaļā iestati `mode = "light"`. Tad tā automātiski tiks savienota ar gaišo režīmu visās lietotnēs. (Darbojas arī tukša faila ar nosaukumu `light.mode` nomešana tēmas saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns attēlo Omarchy logotipu tavas tēmas `accent` krāsā uz tās `background`, ar paroles lauku tās `foreground` krāsā un `red` nepareizai parolei. Tiem nav nekas papildu jāpiegādā, un tēmas `unlock.png` vai `preview-unlock.png` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Lietotņu tematizēšana, ko Omarchy neaptver

Ja izmanto lietotni, kas nav iepriekšējā sarakstā, vari pats iemācīt Omarchy tai piemērot tēmu ar veidni. Nomet failu `~/.config/omarchy/themed/` mapē, nosauktu ģenerējamās konfigurācijas vārdā, pievienojot paplašinājumu `.tpl`, un raksti konfigurāciju, izmantojot `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturus. Katru reizi, kad pārslēdz tēmas, fails tiek pārģenerēts ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā ir uzskaitīts katrs mainīgais, ko vari izmantot, kā arī `_strip` un `_rgb` modifikatori lietotnēm, kas vēlas savas krāsas bez `#` vai kā decimālus RGB. Tavām veidnēm ir prioritāte pār Omarchy paša veidnēm, tāpēc vari to izmantot arī, lai pārrakstītu, kā tēma tiek piemērota iebūvētai lietotnei.

### Tēmas izplatīšana

Lai kopīgotu savu tēmu, ievieto to publiskā git serverī, piemēram, GitHub. Tad cilvēki varēs to instalēt, izmantojot _Install > Style > Theme_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Nosauc repozitoriju `omarchy-[themename]-theme`, un tēma pēc instalēšanas tēmu izvēles izvēlnē pareizi parādīsies vienkārši kā `[themename]`. Šis `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti tavā vietā tiek pārvērsti mazajos burtos.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visas instalējas bez problēmām.

Savu tēmu vari pievienot [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko drīkst saturēt instalēta tēma

Cita cilvēka tēmas instalēšanai vajadzētu mainīt to, kā izskatās tava darbvirsma, nekad — to, ko tā palaiž. Tāpēc Omarchy pret abiem tēmu veidiem izturas atšķirīgi:

- **Tēma, ko pats raksti** mapē `~/.config/omarchy/themes`, var saturēt visu, ko vien vēlies. Tas ir tavs dators un tavs fails, un Omarchy piemēro to visu.
- **Tēma, kas instalēta no kāda cita repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē to nedaudzo failu, kas tavā datorā palaistu kodu.

Kas no instalētas tēmas tiek atmests un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Tēmas `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pieteikšanās brīdī |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko tavs terminālis startē |
| `vscode.json` | Tas nosauc instalējamo VSCode paplašinājumu |

Viss pārējais joprojām darbojas tieši tā, kā tēmas autors to ir uzrakstījis: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni un priekšskatījumi — viss tiek saglabāts. Tikai atmestais tiek pārģenerēts no `colors.toml` tavā datorā. Tāpēc, ja izplati tēmu, nebūvē to ap šiem failiem.

Omarchy atšķir abus veidus pēc tā, vai tēmai iekšpusē ir savs git repozitorijs, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.
