# Cum îți creezi propria temă

O temă este un folder în `~/.config/omarchy/themes`. Inima ei este un singur fișier de culori, `colors.toml`, pe care Omarchy îl transformă în configurații potrivite pentru fiecare aplicație pe care o tematizează. Atâta timp cât tema ta se află în acel folder, ea este inclusă în meniul de selectare a temelor.

Există trei modalități prin care poți crea una:

- **Cu un agent.** Alege _Vibe Studios > Theme_ în panoul de agenți, deschide Theme Studio din lansatorul de aplicații sau rulează `omarchy studio theme` și descrie un aspect, o stare de spirit sau un loc. Theme Studio desenează tema ca un desktop în timp ce agentul tău lucrează la ea. Comut-o între ferestre, meniu și panouri și doar tapet, schimbă singur orice culoare sau tapet și apasă _Apply theme_ când îți place. Alege _Full theme_ ca să obții una cu tot ce poate conține o temă: modul luminos și cel întunecat, colțurile ferestrelor, spațiile și marginile, animațiile, terminalele transparente, meniurile, cursoarele și logourile. _Add to this theme_ adaugă ceea ce îi lipsește unei teme, așa că una simplă poate crește mai târziu.
- **Manual.** Copiază una dintre temele existente ca bază (uită-te în `/usr/share/omarchy/themes`), apoi ajusteaz-o după bunul plac.
- **Cu Aether.** Aplicația Aether inclusă îți permite să creezi o temă nouă folosind o interfață grafică plăcută ca să te joci cu culorile și să cauți fundaluri. Pornește-o din grila de aplicații cu `Super + Alt + Space`.

### Ce tematizează colors.toml

Principalul fișier pe care trebuie să îl modifici este `colors.toml`. El definește setul de culori folosit pentru a genera configurații pentru:

- Întregul shell Omarchy (bara de sus, meniu, notificări, OSD și ecranul de blocare) și Hyprland
- Terminalul (Foot/Alacritty/Ghostty/Kitty) și btop
- Chrome și alte browsere Chromium
- Neovim, Helix, VSCode și Obsidian
- Aplicații Qt, pictogramele aplicațiilor, metoda de introducere și selectorul pentru partajarea ecranului
- Iluminarea de fundal a tastaturii
- Mai multe instrumente AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modul luminos

Dacă faci o temă cu mod luminos, setează `mode = "light"` la începutul fișierului tău `colors.toml`. Apoi va fi asociată automat cu modul luminos pentru toate aplicațiile. (Funcționează și dacă lași un fișier gol numit `light.mode` în rădăcina temei tale.)

### Ecranele de pornire și de autentificare

Ecranul care cere parola unității la pornire și ecranul de autentificare desenează logoul Omarchy în culoarea `accent` a temei tale pe `background`-ul ei, cu câmpul pentru parolă în `foreground` și `red` pentru o parolă greșită. Nu trebuie să furnizezi nimic în plus pentru ele, dar o temă poate: un `splash/unlock.png` ia locul logoului, iar un `splash/shutdown.png` ia locul pictogramei de pe ecranul de închidere. Imaginile mici, de până la 320 pe 200 de pixeli, sunt tratate ca pixel art și mărite în pași întregi; imaginile mai mari sunt redate fluid la rezoluție completă (până la 1920 pe 1200 pentru deblocare și 960 pe 540 pentru închidere). Ca să faci una să se miște, adaugă cadrele următoare lângă ea ca `unlock-2.png`, `unlock-3.png` și așa mai departe (sau `shutdown-2.png`), până la 16 de aceeași dimensiune: imaginea de deblocare se redă în timp ce unitatea se deblochează, iar imaginea de închidere până când computerul se oprește. Un `unlock.png` sau `preview-unlock.png` lângă `colors.toml` nu este folosit. Pe Mac-urile cu Apple Silicon, ecranul pentru parola unității păstrează aspectul implicit Omarchy indiferent de temă.

### Sunetul de pornire

O temă te poate întâmpina cu un sunet când te autentifici. Adaugă un `startup.mp3`, `startup.ogg` sau `startup.wav` de aproximativ două secunde în rădăcina temei tale; orice depășește două secunde și jumătate este tăiat. Sunetele de pornire sunt dezactivate până când le activezi din _Appearance > Sounds > Startup_, unde se redă și sunetul temei curente ca să îl poți auzi. Ca să îl auzi din nou, rulează `omarchy theme startup sound play`.

### Pictograme, cursoare, un screensaver și fonturi

O temă poate depăși culorile și poate aduce propriile elemente de fiecare fel. Ele se afișează cât timp tema ta este activă, iar ceea ce oamenii își aleseseră singuri revine odată cu următoarea:

- `icons/` conține pictograme pentru aplicații, aranjate ca [un set de pictograme](39-themes.md). Ca să folosești un set pe care Omarchy îl are deja, numește-l în `theme.toml` în schimb: `name = "Cutout"` sub `[icons]`. Dacă le ai pe amândouă, pictogramele tale se suprapun peste acel set.
- `cursors/` conține cursoare de mouse, aranjate ca un set de cursoare.
- `screensaver/` conține un `screensaver.mp4` care se redă în buclă sau un shader `screensaver.frag` pe care placa grafică să îl deseneze.
- `fonts/` conține fonturi pentru bară, meniuri și notificări. `family`, numele fontului, și `file`, fișierul lui din folder, aleg unul: sub `[font]` în `shell.toml` pentru o temă cu un `colors.toml` sau sub `[shell.font]` pentru una cu un `theme.toml`, care conține întreaga temă și ia locul lui `colors.toml`. Terminalul păstrează fontul ales de oameni, cu excepția cazului în care un `theme.toml` are un `font` sub `[terminal]`.

### Tematizarea aplicațiilor pe care Omarchy nu le acoperă

Dacă folosești o aplicație care nu este în lista de mai sus, poți învăța singur Omarchy să o tematizeze cu un șablon. Lasă un fișier în `~/.config/omarchy/themed/` numit după configurația pe care o generează plus o extensie `.tpl` și scrie configurația cu `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` până la `{{ color15 }}` și restul paletei ca substituenți. De fiecare dată când schimbi temele, fișierul este regenerat cu culorile temei respective.

Există un `alacritty.toml.tpl.sample` complet comentat în acel folder din care poți copia. El enumeră fiecare variabilă pe care o poți folosi, plus modificatorii `_strip` și `_rgb` pentru aplicațiile care își vor culorile fără `#` sau ca RGB zecimal. Șabloanele tale au prioritate față de cele proprii ale Omarchy, așa că poți folosi asta și ca să înlocuiești modul în care o aplicație integrată este tematizată.

### Distribuirea temei tale

Ca să îți partajezi tema, pune-o pe un server git public, cum ar fi GitHub. Apoi oamenii o pot instala folosind _Appearance > Theme > Install_ din meniul Omarchy (`Super + Space`) cu acel URL.

Denumește repo-ul `omarchy-[themename]-theme`, iar tema se afișează corect ca doar `[themename]` în meniul de selectare a temelor după instalare. Acel `[themename]` devine numele directorului temei, așa că există reguli pentru el:

- Trebuie să înceapă cu o literă, o cifră sau un underscore.
- Restul poate conține litere, cifre, `.`, `_`, `+` și `-`.
- Majusculele sunt transformate în minuscule pentru tine.
- Orice altceva, ca un spațiu, un semn de citare sau un caracter non-englez, este refuzat în momentul instalării.

Așa că `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` și `omarchy-c++-theme` se instalează toate fără probleme.

Poți face ca tema ta să fie adăugată pe [pagina cu teme suplimentare](https://omarchy.org/themes/) trimițând un pull request către [repo-ul omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce poate conține o temă instalată

Instalarea temei cuiva ar trebui să schimbe cum arată desktopul tău, niciodată ce rulează el. Așa că Omarchy tratează cele două tipuri de teme diferit:

- **O temă pe care o scrii singur** în `~/.config/omarchy/themes` poate conține orice vrei. Este computerul tău și fișierul tău, iar Omarchy aplică totul.
- **O temă instalată din repo-ul altcuiva** cu `omarchy theme install` păstrează tot ce ține de culoare și pierde puținele fișiere care ar rula cod pe computerul tău.

Ce este eliminat dintr-o temă instalată și de ce:

| Fișier | De ce este eliminat |
| --- | --- |
| Orice fișier `.lua` | Un `hyprland.lua` al unei teme este Lua pe care compozitorul tău îl rulează la autentificare |
| Configurațiile terminalului (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | O configurație de terminal numește programul pe care terminalul tău îl pornește |
| `vscode.json` | Numește o extensie VSCode de instalat |

Cu excepția cazului în care tema are un `theme.toml`, orice altceva funcționează în continuare exact cum a scris autorul temei: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fundalurile, previzualizările și orice pictograme, cursoare, screensaver și fonturi sunt toate păstrate. Doar ceea ce a fost eliminat este regenerat din `colors.toml` pe computerul tău. Așa că, dacă distribui o temă, nu o construi în jurul acelor fișiere. Pune aceleași aspecte într-un `theme.toml` în schimb, și ele funcționează pentru toți cei care o instalează.

Omarchy deosebește cele două tipuri după dacă tema are propriul repo git în interiorul ei, ceea ce lasă în urmă `omarchy theme install` când clonează.

## Un singur fișier pentru întreaga temă

Un `theme.toml` poate conține totul: culorile, cât de transparente sunt terminalele, aspectul ferestrelor, spațiile, colțurile, umbrele, animațiile, barele de titlu și ramele pentru imagini, bara, meniul și panourile, cursoarele de mouse și logoul din About. Poate, de asemenea, aranja bara, dock-ul și pictogramele de pe desktop, iar ale tale revin când treci la altă temă. Atunci doar imaginile stau lângă el, iar fișierele mai vechi sunt ignorate. Poate conține și o versiune luminoasă și una întunecată a temei:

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

Comută între ele cu `omarchy theme mode light` și `omarchy theme mode dark`. [Fiecare setare este listată aici](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
