# Savas tēmas izveide

Tēma ir mape direktorijā `~/.config/omarchy/themes`. Tās kodols ir viens krāsu fails `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, kuru tas tēmo. Kamēr jūsu tēma atrodas šajā mapē, tā ir iekļauta tēmu izvēles izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Aģentu panelī izvēlieties _Make something cool > Theme_, no lietotņu palaidēja atveriet Theme Studio vai palaidiet `omarchy studio theme` un aprakstiet izskatu, noskaņu vai vietu. Theme Studio zīmē tēmu kā darbvirsmu, kamēr jūsu aģents pie tās strādā. Noklikšķiniet uz darbvirsmas, lai redzētu fona attēlu bez logiem, pats mainiet jebkuru krāsu vai fona attēlu un nospiediet _Apply theme_, kad jums patīk rezultāts.
- **Ar rokām.** Nokopējiet kādu no esošajām tēmām kā pamatu (meklējiet `/usr/share/omarchy/themes`), pēc tam pielāgojiet pēc sirds patikas.
- **Ar Aether.** Komplektā iekļautā lietotne Aether ļauj izveidot jaunu tēmu, izmantojot patīkamu GUI, lai spēlētos ar krāsām un meklētu fonus. Palaidiet to no lietotņu režģa ar `Super + Alt + Space`.

### Ko tēmo colors.toml

Galvenais fails, kas jums jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto konfigurāciju ģenerēšanai tālāk norādītajam:

- visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas izvēlei
- tastatūras fona apgaismojumam
- vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veidojat gaišā režīma tēmu, `colors.toml` augšpusē iestatiet `mode = "light"`. Tad tas automātiski tiks savienots ar gaišo režīmu visās lietotnēs. (Darbojas arī tukša faila ar nosaukumu `light.mode` iemešana tēmas saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu jūsu tēmas `accent` krāsā uz tās `background`, ar paroles lauku tās `foreground` krāsā un `red` nepareizai parolei. Tiem nav jāpievieno nekas papildu, un tēmas `unlock.png` vai `preview-unlock.png` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Lietotņu tēmošana, uz kurām Omarchy neattiecas

Ja izmantojat lietotni, kuras nav iepriekšējā sarakstā, varat iemācīt Omarchy to tēmot pats ar veidni. Iemetiet failu direktorijā `~/.config/omarchy/themed/` ar nosaukumu pēc konfigurācijas, ko tas ģenerē, plus paplašinājumu `.tpl`, un rakstiet konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdzat tēmas, fails tiek ģenerēts no jauna ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā ir uzskaitīts katrs mainīgais, ko varat izmantot, kā arī modifikatori `_strip` un `_rgb` lietotnēm, kurām krāsas vajag bez `#` vai kā decimālus RGB. Jūsu veidnēm ir prioritāte pār Omarchy paša veidnēm, tāpēc varat šo izmantot arī, lai ignorētu, kā tiek tēmota iebūvēta lietotne.

### Tēmas izplatīšana

Lai koplietotu savu tēmu, ievietojiet to publiskā git serverī, piemēram, GitHub. Tad cilvēki to var instalēt, izmantojot _Install > Style > Theme_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Nosauciet repozitoriju `omarchy-[themename]-theme`, un pēc instalēšanas tēma tēmu izvēles izvēlnē pareizi parādīsies tikai kā `[themename]`. Šis `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti jums tiek pārvērsti mazajos.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tātad `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas bez problēmām.

Savai tēmai varat panākt pievienošanu [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko drīkst saturēt instalēta tēma

Cita cilvēka tēmas instalēšanai vajadzētu mainīt to, kā jūsu darbvirsma izskatās, nevis to, ko tā palaiž. Tāpēc Omarchy pret abiem tēmu veidiem izturas atšķirīgi:

- **Paša rakstīta tēma** direktorijā `~/.config/omarchy/themes` var saturēt visu, ko vēlaties. Tā ir jūsu mašīna un jūsu fails, un Omarchy to visu piemēro.
- **Tēma, kas instalēta no cita cilvēka repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē saujiņu failu, kas jūsu mašīnā palaistu kodu.

Kas no instalētas tēmas tiek atmests un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Tēmas `hyprland.lua` ir Lua, ko jūsu kompozitors palaiž pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija norāda programmu, ko jūsu terminālis startē |
| `vscode.json` | Tas norāda instalējamo VSCode paplašinājumu |

Viss pārējais joprojām darbojas tieši tā, kā tēmas autors to uzrakstīja: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni un priekšskatījumi tiek saglabāti visi. Tikai tas, kas tika atmests, jūsu mašīnā tiek ģenerēts no jauna no `colors.toml`. Tāpēc, ja izplatāt tēmu, nebūvējiet to ap šiem failiem.

Omarchy abus veidus atšķir pēc tā, vai tēmai iekšpusē ir savs git repozitorijs, ko `omarchy theme install` atstāj aiz sevis klonēšanas laikā.
