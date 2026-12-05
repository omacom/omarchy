# Savas tēmas izveide

Savas tēmas vari pievienot mapē `~/.config/omarchy/themes`. Vienkārši nokopē kādu no esošajām tēmām par pamatu (skaties mapē `/usr/share/omarchy/themes`) un pēc tam pielāgo pēc sirds patikas. Kamēr tava tēma atrodas šajā mapē, tā tiks iekļauta tēmu izvēles izvēlnē.

Galvenais fails, kas jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, no kuras pēc tam tiek ģenerētas konfigurācijas terminālim (Foot/Alacritty/Ghostty/Kitty), btop, Chrome un citām Chromium pārlūkprogrammām, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt lietotnēm, tastatūras apgaismojumam, ievades metodei, ekrāna kopīgošanas izvēlnei, lietotņu ikonām, vairākiem AI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr) un visam Omarchy apvalkam (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam).

Jaunas tēmas izveidei vari izmantot arī iekļauto lietotni Aether ar patīkamu GUI saskarni, kurā vari rotaļāties ar krāsām un meklēt fonus. Vienkārši palaid to no lietotņu režģa ar `Super + Alt + Space`.

### Ko drīkst saturēt instalēta tēma

Tēma, ko pats uzraksti mapē `~/.config/omarchy/themes`, var saturēt, ko vien vēlies — tas ir tavs dators un tavs fails, un Omarchy pielieto visu.

Tēma, ko instalē no kāda cita repozitorija ar `omarchy theme install`, saglabā visu, kas ir krāsa, un zaudē tos nedaudzos failus, kas tavā datorā palaistu kodu: jebkuru `.lua` failu, termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) un `vscode.json`. Tēmas `hyprland.lua` ir Lua, ko tavs kompozitors palaiž pieteikšanās laikā, termināļa konfigurācija nosauc programmu, ko palaiž tavs terminālis, un `vscode.json` nosauc instalējamo VSCode paplašinājumu. Kādas tēmas instalēšanai vajadzētu mainīt to, kā izskatās tava darbvirsma, nekad ne to, ko tā palaiž.

Viss pārējais joprojām darbojas tieši tā, kā tēmas autors to uzrakstījis — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni un priekšskatījumi tiek saglabāti visi. No jauna tavā datorā no `colors.toml` tiek ģenerēts tikai tas, kas tika atmests.

Omarchy abus atšķir pēc tā, vai tēmai iekšpusē ir savs git repozitorijs — tieši to `omarchy theme install` atstāj aiz sevis, kad klonē. Tāpēc tēma, ko uzrakstīji pats, paliek tava, bet tēma, ko paņēmi no interneta, paliek tikai krāsas.

### Gaišais režīms

Ja veido gaišā režīma tēmu, sava `colors.toml` augšpusē iestati `mode = "light"`. Tad tā visām lietotnēm automātiski tiks savienota pārī ar gaišo režīmu. (Vecais veids — iemest tukšu failu ar nosaukumu `light.mode` tēmas saknē — arī joprojām darbojas.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns Omarchy logo zīmē tavas tēmas `accent` krāsā uz tās `background`, paroles lauku tās `foreground` krāsā un `red` krāsā nepareizai parolei. Tiem nekas papildu nav jāpiegādā: Omarchy vairs neizmanto tēmas `unlock.png` vai `preview-unlock.png`. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no tēmas.

### Kā piemērot tēmu lietotnēm, ko Omarchy neaptver

Ja izmanto lietotni, kas nav šajā sarakstā, vari pats iemācīt Omarchy piemērot tai tēmu ar šablonu. Iemet failu mapē `~/.config/omarchy/themed/`, nosauc to konfigurācijas, ko tas ģenerē, vārdā, pievienojot paplašinājumu `.tpl`, un raksti konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdz tēmas, fails tiek ģenerēts no jauna ar attiecīgās tēmas krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kura kopēt — tajā uzskaitīti visi izmantojamie mainīgie, kā arī modifikatori `_strip` un `_rgb` lietotnēm, kurām krāsas vajag bez `#` vai kā decimālus RGB. Taviem šabloniem ir prioritāte pār Omarchy pašas šabloniem, tāpēc šādi vari arī pārrakstīt to, kā tēma tiek piemērota iebūvētai lietotnei.

### Tēmas izplatīšana

Ja vēlies izplatīt savu tēmu, lai to varētu izmantot arī citi, tā jāievieto publiskā git serverī, piemēram, GitHub. Tad cilvēki to varēs instalēt, Omarchy izvēlnē izmantojot _Instalēt > Stils > Tēma_ un norādot šo URL. Ieteicams ievērot nosaukumu konvenciju `omarchy-[themename]-theme`, jo pēc instalēšanas tēma tēmu izvēles izvēlnē pareizi parādīsies vienkārši kā `[themename]`.

Atlikušais `[themename]` kļūst par tēmas direktorija nosaukumu, tāpēc tam jābūt tādam, ko Omarchy var droši nodot tālāk: tam jāsākas ar burtu, ciparu vai pasvītrojumu, bet pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`. Lielie burti tev tiks pārveidoti par mazajiem, bet viss pārējais — atstarpe, pēdiņa, rakstzīme, kas nav angļu valodā, — instalēšanas laikā tiek noraidīts, nevis pārvērsts par direktorija nosaukumu. Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visas instalējas bez problēmām.

Ņem vērā: tiklīdz tēma ir instalēta no repozitorija, jebkurš `.lua`, termināļa konfigurācija vai `vscode.json`, ko tā piegādā, tiek atmests, tāpēc nebūvē tēmu ap tiem.

Savu tēmu vari pievienot [papildu tēmu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repozitoriju](https://github.com/omacom-io/omarchy-site).
