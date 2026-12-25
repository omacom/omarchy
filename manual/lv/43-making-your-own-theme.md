# Sava motīva izveide

Motīvs ir mape `~/.config/omarchy/themes`. Tā sirds ir viens krāsu fails `colors.toml`, ko Omarchy pārvērš saskaņotās konfigurācijās katrai lietotnei, kurai tas veido noformējumu. Kamēr jūsu motīvs atrodas šajā mapē, tas ir iekļauts motīvu izvēles izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Aģentu panelī izvēlieties _Radi kaut ko stilīgu > Motīvs_, lietotņu palaidējā atveriet Theme Studio vai palaidiet `omarchy studio theme` un aprakstiet izskatu, noskaņu vai vietu. Theme Studio zīmē motīvu kā darbvirsmu, kamēr jūsu aģents pie tā strādā. Noklikšķiniet uz darbvirsmas, lai redzētu tapeti bez logiem, paši mainiet jebkuru krāsu vai tapeti un nospiediet _Lietot motīvu_, kad jums patīk.
- **Ar roku.** Nokopējiet kādu no esošajiem motīviem kā pamatu (meklējiet `/usr/share/omarchy/themes`), tad pielāgojiet pēc sirds patikas.
- **Ar Aether.** Komplektā iekļautā Aether lietotne ļauj izveidot jaunu motīvu ar jauku GUI, spēlējoties ar krāsām un meklējot fonus. Palaidiet to no lietotņu režģa ar `Super + Alt + Space`.

### Ko noformē colors.toml

Galvenais fails, kas jums jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas:

- Visam Omarchy apvalkam (augšjoslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas atlasītājam
- Tastatūras apgaismojumam
- Vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veidojat gaišā režīma motīvu, `colors.toml` augšpusē iestatiet `mode = "light"`. Tad tas automātiski tiks saskaņots ar gaišo režīmu visām lietotnēm. (Darbojas arī tukša faila ar nosaukumu `light.mode` iemešana jūsu motīva saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu jūsu motīva `accent` krāsā uz tā `background`, ar paroles lauku tā `foreground` krāsā un `red` nepareizai parolei. Tiem nav nekā papildu, ko piegādāt, un motīva `unlock.png` vai `preview-unlock.png` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no motīva.

### Lietotņu noformēšana, ko Omarchy neaptver

Ja izmantojat lietotni, kas nav iepriekšējā sarakstā, varat iemācīt Omarchy to noformēt, izmantojot veidni. Iemetiet failu `~/.config/omarchy/themed/`, nosauktu tās konfigurācijas vārdā, ko tas ģenerē, pievienojot `.tpl` paplašinājumu, un rakstiet konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdzat motīvus, fails tiek pārģenerēts ar šī motīva krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt. Tajā ir uzskaitīts katrs mainīgais, ko varat izmantot, kā arī `_strip` un `_rgb` modifikatori lietotnēm, kuras vēlas savas krāsas bez `#` vai kā decimālus RGB. Jūsu veidnēm ir prioritāte pār Omarchy paša veidnēm, tāpēc varat to izmantot arī, lai pārrakstītu, kā tiek noformēta iebūvēta lietotne.

### Motīva izplatīšana

Lai kopīgotu savu motīvu, ievietojiet to publiskā git serverī, piemēram, GitHub. Tad cilvēki to var instalēt ar _Izskats > Motīvs > Instalēt_ Omarchy izvēlnē (`Super + Space`), izmantojot šo URL.

Nosaukiet repozitoriju `omarchy-[themename]-theme`, un motīvs pēc instalēšanas motīvu izvēles izvēlnē pareizi parādīsies tikai kā `[themename]`. Šis `[themename]` kļūst par motīva direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti jums tiek pārvērsti mazajos burtos.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai rakstzīme, kas nav angļu valodā, instalēšanas laikā tiek noraidīts.

Tātad `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas bez problēmām.

Savu motīvu varat pievienot [papildu motīvu lapai](https://omarchy.org/themes/), nosūtot pull pieprasījumu uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).

### Ko var saturēt instalēts motīvs

Kādas personas motīva instalēšanai vajadzētu mainīt to, kā jūsu darbvirsma izskatās, nekad to, ko tā palaiž. Tāpēc Omarchy pret abiem motīvu veidiem izturas atšķirīgi:

- **Motīvs, ko rakstāt pats** `~/.config/omarchy/themes`, var saturēt visu, ko vēlaties. Tā ir jūsu ierīce un jūsu fails, un Omarchy lieto to visu.
- **Motīvs, kas instalēts no kāda cita repozitorija** ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē tos nedaudzos failus, kas jūsu ierīcē palaistu kodu.

Kas tiek atmests no instalēta motīva un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Motīva `hyprland.lua` ir Lua, ko jūsu kompozitors palaiž pie pieteikšanās |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija nosauc programmu, ko jūsu terminālis startē |
| `vscode.json` | Tas nosauc instalējamu VSCode paplašinājumu |

Viss pārējais joprojām darbojas tieši tā, kā motīva autors to uzrakstīja: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni un priekšskatījumi visi tiek saglabāti. Tikai atmestais tiek pārģenerēts no `colors.toml` jūsu ierīcē. Tāpēc, ja izplatāt motīvu, nebūvējiet to ap šiem failiem.

Omarchy atšķir abus veidus pēc tā, vai motīvam iekšā ir savs git repozitorijs, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.
