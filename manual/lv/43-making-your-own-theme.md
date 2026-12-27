# Sava motīva izveide

Motīvs ir mape mapē `~/.config/omarchy/themes`. Tā sirds ir viens krāsu fails `colors.toml`, ko Omarchy pārvērš atbilstošās konfigurācijās katrai lietotnei, kurai tā veido motīvu. Kamēr jūsu motīvs atrodas šajā mapē, tas ir iekļauts motīvu atlases izvēlnē.

Ir trīs veidi, kā tādu izveidot:

- **Ar aģentu.** Aģentu panelī izvēlieties _Vibe Studios > Motīvs_, no lietotņu palaidēja atveriet Theme Studio vai palaidiet `omarchy studio theme` un aprakstiet izskatu, noskaņu vai vietu. Theme Studio zīmē motīvu kā darbvirsmu, kamēr jūsu aģents pie tā strādā. Noklikšķiniet uz darbvirsmas, lai redzētu izvēlni un paneļus, un vēlreiz, lai redzētu tikai fona attēlu, mainiet jebkuru krāsu vai fona attēlu paši un nospiediet _Lietot motīvu_, kad jums patīk. Atzīmējiet _Pilns motīvs_, lai iegūtu tādu, kurā ir viss, ko motīvs var saturēt: gaišs un tumšs, logu stūri, atstarpes un apmales, animācijas, caurspīdīgi termināļi, izvēlnes, kursori un logotipi. _Šajā motīvā_ parāda, kas motīvam ir, un pievieno to, kā tam trūkst, tāpēc vienkāršs motīvs vēlāk var augt.
- **Ar rokām.** Nokopējiet kādu no esošajiem motīviem par pamatu (skatieties `/usr/share/omarchy/themes`), pēc tam pielāgojiet pēc sirds patikas.
- **Ar Aether.** Komplektā iekļautā lietotne Aether ļauj izveidot jaunu motīvu, izmantojot patīkamu GUI, lai spēlētos ar krāsām un meklētu fonus. Palaidiet to no lietotņu režģa ar `Super + Alt + Space`.

### Ko motīvo colors.toml

Galvenais fails, kas jums jāpielāgo, ir `colors.toml`. Tas nosaka krāsu kopu, ko izmanto, lai ģenerētu konfigurācijas šiem:

- Visai Omarchy čaulai (augšējai joslai, izvēlnei, paziņojumiem, OSD un bloķēšanas ekrānam) un Hyprland
- Terminālim (Foot/Alacritty/Ghostty/Kitty) un btop
- Chrome un citām Chromium pārlūkprogrammām
- Neovim, Helix, VSCode un Obsidian
- Qt lietotnēm, lietotņu ikonām, ievades metodei un ekrāna kopīgošanas atlasītājam
- Klaviatūras fona apgaismojumam
- Vairākiem MI rīkiem (Claude, Pi, Hermes, T3 Code, Herdr)

### Gaišais režīms

Ja veidojat gaišā režīma motīvu, `colors.toml` augšā iestatiet `mode = "light"`. Tad tas automātiski tiks savienots ar gaišo režīmu visām lietotnēm. (Der arī tukša faila ar nosaukumu `light.mode` nomešana jūsu motīva saknē.)

### Sāknēšanas un pieteikšanās ekrāni

Ekrāns, kas sāknēšanas laikā prasa diska paroli, un pieteikšanās ekrāns zīmē Omarchy logotipu jūsu motīva `accent` krāsā uz tā `background`, ar paroles lauku tā `foreground` krāsā un `red` nepareizai parolei. Nav nekā papildu, ko tiem piegādāt, bet motīvs var: `splash/unlock.png` ieņem logotipa vietu, bet `splash/shutdown.png` — izslēgšanas ekrāna ikonas vietu. Zīmējiet tos kā pikseļu mākslu līdz 320 reiz 200 pikseļiem un 16 krāsām. Lielāki tiek samazināti līdz šim izmēram. `unlock.png` vai `preview-unlock.png` blakus `colors.toml` netiek izmantots. Apple Silicon Mac datoros diska paroles ekrāns saglabā Omarchy noklusējuma izskatu neatkarīgi no motīva.

### Startēšanas skaņa

Motīvs var jūs sveicināt ar skaņu, kad piesakāties. Motīva saknei pievienojiet aptuveni divas sekundes garu `startup.mp3`, `startup.ogg` vai `startup.wav`; viss, kas garāks par divarpus sekundēm, tiek nogriezts. Startēšanas skaņas ir izslēgtas, līdz tās ieslēdzat sadaļā _Izskats > Skaņas > Startēšana_, kas arī atskaņo pašreizējā motīva skaņu, lai jūs to varētu dzirdēt. Lai to dzirdētu vēlreiz, palaidiet `omarchy theme startup sound play`.

### Ikoni, kursori, ekrānsaudzētājs un fonti

Motīvs var sniegties tālāk par krāsām un atnest savus katrai no šīm lietām. Tie rādās, kamēr jūsu motīvs ir ieslēgts, un tas, ko cilvēki bija izvēlējušies paši, atgriežas ar nākamo:

- `icons/` glabā lietotņu ikonas, izkārtotas kā [ikonu kopa](39-themes.md).
- `cursors/` glabā peles kursorus, izkārtotus kā kursoru kopa.
- `screensaver/` glabā `screensaver.mp4`, kas atkārtojas, vai `screensaver.frag` ēnotāju, ko zīmē grafikas karte.
- `fonts/` glabā fontus joslai, izvēlnēm un paziņojumiem. `family`, fonta nosaukums, un `file`, tā fails mapē, izvēlas vienu: sadaļā `[font]` failā `shell.toml` motīvam ar `colors.toml` vai sadaļā `[shell.font]` motīvam ar `theme.toml`, kas satur visu motīvu un ieņem `colors.toml` vietu. Terminālis patur fontu, ko cilvēki izvēlējušies paši.

### Lietotņu motīvi, ko Omarchy neaptver

Ja izmantojat lietotni, kas nav iepriekšējā sarakstā, varat Omarchy iemācīt veidot tai motīvu paši ar veidni. Nometiet failu mapē `~/.config/omarchy/themed/`, nosauktu pēc konfigurācijas, ko tas ģenerē, plus paplašinājumu `.tpl`, un rakstiet konfigurāciju ar `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` līdz `{{ color15 }}` un pārējo paleti kā vietturiem. Katru reizi, kad pārslēdzat motīvus, fails tiek ģenerēts no jauna ar šī motīva krāsām.

Šajā mapē ir pilnībā komentēts `alacritty.toml.tpl.sample`, no kā kopēt. Tajā ir uzskaitīts katrs mainīgais, ko varat izmantot, plus modifikatori `_strip` un `_rgb` lietotnēm, kas vēlas savas krāsas bez `#` vai kā decimālus RGB. Jūsu veidnēm ir priekšroka pār Omarchy pašas veidnēm, tāpēc varat to izmantot arī, lai ignorētu, kā iebūvēta lietotne iegūst motīvu.

### Motīva izplatīšana

Lai koplietotu savu motīvu, ievietojiet to publiskā git serverī, piemēram, GitHub. Tad cilvēki to var instalēt, izmantojot _Izskats > Motīvs > Instalēt_ Omarchy izvēlnē (`Super + Space`) ar šo URL.

Nosauciet repo `omarchy-[themename]-theme`, un motīvs pēc instalēšanas motīvu atlases izvēlnē pareizi rādīsies tikai kā `[themename]`. Šis `[themename]` kļūst par motīva direktorija nosaukumu, tāpēc tam ir noteikumi:

- Tam jāsākas ar burtu, ciparu vai pasvītrojumu.
- Pārējā daļā var būt burti, cipari, `.`, `_`, `+` un `-`.
- Lielie burti jums tiek pārvērsti mazajos.
- Viss pārējais, piemēram, atstarpe, pēdiņa vai neangļu rakstzīme, instalēšanas laikā tiek noraidīts.

Tāpēc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` un `omarchy-c++-theme` visi instalējas labi.

Varat panākt, ka jūsu motīvs tiek pievienots [papildu motīvu lapai](https://omarchy.org/themes/), nosūtot pull request uz [omarchy-site repo](https://github.com/omacom-io/omarchy-site).

### Ko instalēts motīvs drīkst saturēt

Kāda motīva instalēšanai vajadzētu mainīt to, kā izskatās jūsu darbvirsma, nekad to, ko tā palaiž. Tāpēc Omarchy pret abiem motīvu veidiem izturas atšķirīgi:

- **Motīvs, ko rakstāt paši** mapē `~/.config/omarchy/themes`, var saturēt, ko vien vēlaties. Tā ir jūsu mašīna un jūsu fails, un Omarchy lieto visu no tā.
- **Motīvs, kas instalēts no kāda cita repo** ar `omarchy theme install`, patur visu, kas ir krāsa, un zaudē to nedaudzo failu, kas jūsu mašīnā palaistu kodu.

Kas tiek atmests no instalēta motīva un kāpēc:

| Fails | Kāpēc tas tiek atmests |
| --- | --- |
| Jebkurš `.lua` fails | Motīva `hyprland.lua` ir Lua, ko jūsu kompozitors palaiž pieteikšanās laikā |
| Termināļa konfigurācijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Termināļa konfigurācija norāda programmu, ko jūsu terminālis startē |
| `vscode.json` | Tas norāda instalējamu VSCode paplašinājumu |

Ja vien motīvam nav `theme.toml`, viss pārējais joprojām darbojas tieši tā, kā motīva autors to uzrakstījis: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, foni, priekšskatījumi un jebkuri ikoni, kursori, ekrānsaudzētājs un fonti — tie visi tiek paturēti. Tikai atmestais tiek no jauna ģenerēts no `colors.toml` jūsu mašīnā. Tāpēc, ja izplatāt motīvu, nebūvējiet to ap šiem failiem. Tā vietā ielieciet to pašu izskatu `theme.toml`, un tie darbosies visiem, kas to instalē.

Omarchy abus veidus atšķir pēc tā, vai motīvam iekšā ir savs git repo, ko `omarchy theme install` atstāj aiz sevis, kad tas klonē.

## Viens fails visam motīvam

`theme.toml` var saturēt visu: krāsas, to, cik caurspīdīgi ir termināļi, logu izkārtojumu, atstarpes, stūrus, ēnas un animācijas, joslu, izvēlni un paneļus, peles kursorus un logotipu sadaļā Par. Tad tikai attēli atrodas tam blakus, un vecākie faili tiek ignorēti. Tas var saturēt arī motīva gaišo un tumšo versiju:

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
