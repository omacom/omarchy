# Crearea propriei tale teme

O temă este un folder în `~/.config/omarchy/themes`. Inima ei este un fișier de culori, `colors.toml`, pe care Omarchy îl transformă în configurații potrivite pentru fiecare aplicație căreia îi aplică tema. Atâta timp cât tema ta se află în acel folder, ea este inclusă în meniul de selectare a temelor.

Există trei moduri de a crea una:

- **Cu un agent.** Alege _Vibe Studios > Theme_ în panoul de agenți, deschide Theme Studio din lansatorul de aplicații sau rulează `omarchy studio theme` și descrie un aspect, o stare sau un loc. Theme Studio desenează tema ca un desktop în timp ce agentul tău lucrează la ea. Dă clic pe desktop ca să vezi meniul și panourile și încă o dată ca să vezi doar imaginea de fundal, schimbă singur orice culoare sau imagine de fundal și apasă _Apply theme_ când îți place. Bifează _A full theme_ ca să obții una cu tot ce poate conține o temă: mod luminos și întunecat, colțuri ale ferestrelor, spații și margini, animații, terminale transparente, meniuri, cursoare și logo-uri. _In this theme_ arată ce are o temă și adaugă ce îi lipsește, așa că una simplă poate crește mai târziu.
- **De mână.** Copiază una dintre temele existente ca bază (uită-te în `/usr/share/omarchy/themes`), apoi ajusteaz-o după pofta inimii.
- **Cu Aether.** Aplicația Aether inclusă îți permite să creezi o temă nouă folosind o interfață grafică plăcută, ca să te joci cu culorile și să cauți imagini de fundal. Pornește-o din grila de aplicații cu `Super + Alt + Space`.

### Ce acoperă colors.toml

Principalul fișier pe care trebuie să îl ajustezi este `colors.toml`. El definește setul de culori folosit pentru generarea configurațiilor pentru:

- Întregul shell Omarchy (bara de sus, meniul, notificările, OSD și ecranul de blocare) și Hyprland
- Terminalul (Foot/Alacritty/Ghostty/Kitty) și btop
- Chrome și alte browsere Chromium
- Neovim, Helix, VSCode și Obsidian
- Aplicațiile Qt, pictogramele aplicațiilor, metoda de introducere și selectorul pentru partajarea ecranului
- Iluminarea de fundal a tastaturii
- Mai multe instrumente AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modul luminos

Dacă faci o temă cu mod luminos, setează `mode = "light"` la începutul fișierului `colors.toml`. Apoi va fi asociată automat cu modul luminos pentru toate aplicațiile. (Funcționează și dacă pui un fișier gol numit `light.mode` în rădăcina temei tale.)

### Ecranele de pornire și de autentificare

Ecranul care cere parola discului la pornire și ecranul de autentificare desenează logo-ul Omarchy în culoarea `accent` a temei tale, pe `background`-ul ei, cu câmpul pentru parolă în `foreground` și `red` pentru o parolă greșită. Nu trebuie să incluzi nimic în plus pentru ele, dar o temă poate: un `splash/unlock.png` ia locul logo-ului, iar un `splash/shutdown.png` ia locul pictogramei de pe ecranul de închidere. Imaginile mici, de până la 320 pe 200 de pixeli, sunt tratate ca pixel art și mărite în pași întregi; imaginile mai mari sunt redate lin, la rezoluție completă (până la 1920 pe 1200 pentru deblocare și 960 pe 540 pentru închidere). Ca să faci una să se miște, adaugă cadrele următoare lângă ea, ca `unlock-2.png`, `unlock-3.png` și așa mai departe (sau `shutdown-2.png`), până la 16, de aceeași dimensiune: imaginea de deblocare se redă în timp ce discul se deblochează, iar imaginea de închidere până când mașina se oprește. Un `unlock.png` sau `preview-unlock.png` lângă `colors.toml` nu este folosit. Pe Mac-urile cu Apple Silicon, ecranul pentru parola discului păstrează aspectul implicit Omarchy, indiferent de temă.

### Sunetul de pornire

O temă te poate întâmpina cu un sunet când te autentifici. Adaugă un `startup.mp3`, `startup.ogg` sau `startup.wav` de aproximativ două secunde în rădăcina temei tale; tot ce depășește două secunde și jumătate este tăiat. Sunetele de pornire sunt dezactivate până când le activezi din _Appearance > Sounds > Startup_, unde se redă și sunetul temei curente, ca să îl poți auzi. Ca să îl auzi din nou, rulează `omarchy theme startup sound play`.

### Pictograme, cursoare, un screensaver și fonturi

O temă poate merge dincolo de culori și poate aduce propriile elemente de fiecare fel. Ele se afișează cât timp tema ta este activă, iar ce își aleseseră oamenii singuri revine odată cu următoarea temă:

- `icons/` conține pictograme pentru aplicații, organizate ca [un set de pictograme](39-themes.md). Ca să folosești un set pe care Omarchy îl are deja, numește-l în schimb în `theme.toml`: `name = "Cutout"` sub `[icons]`. Dacă le ai pe amândouă, pictogramele tale se așază peste acel set.
- `cursors/` conține cursoare pentru mouse, organizate ca un set de cursoare.
- `screensaver/` conține un `screensaver.mp4` care se redă în buclă sau un shader `screensaver.frag` pe care placa grafică să îl deseneze.
- `fonts/` conține fonturi pentru bară, meniuri și notificări. `family`, numele fontului, și `file`, fișierul lui din folder, aleg unul: sub `[font]` în `shell.toml` pentru o temă cu un `colors.toml` sau sub `[shell.font]` pentru una cu un `theme.toml`, care conține întreaga temă și ia locul lui `colors.toml`. Terminalul păstrează fontul pe care oamenii și l-au ales, cu excepția cazului în care un `theme.toml` are un `font` sub `[terminal]`.

### Personalizarea aplicațiilor pe care Omarchy nu le acoperă

Dacă folosești o aplicație care nu este în lista de mai sus, poți învăța singur Omarchy să îi aplice tema, cu ajutorul unui șablon. Pune un fișier în `~/.config/omarchy/themed/` numit după configurația pe care o generează, plus o extensie `.tpl`, și scrie configurația cu `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` până la `{{ color15 }}` și restul paletei ca substituenți. De fiecare dată când schimbi temele, fișierul este regenerat cu culorile acelei teme.

În acel folder există un `alacritty.toml.tpl.sample` complet comentat, din care poți copia. El listează fiecare variabilă pe care o poți folosi, plus modificatorii `_strip` și `_rgb` pentru aplicațiile care își vor culorile fără `#` sau ca RGB zecimal. Șabloanele tale au prioritate față de cele ale Omarchy, așa că poți folosi asta și ca să înlocuiești modul în care o aplicație integrată primește tema.

### Distribuirea temei tale

Ca să îți partajezi tema, pune-o pe un server git public, cum ar fi GitHub. Apoi oamenii o pot instala folosind _Appearance > Theme > Install_ din meniul Omarchy (`Super + Space`), cu acel URL.

Numește repo-ul `omarchy-[themename]-theme`, iar tema se va afișa corect ca doar `[themename]` în meniul de selectare a temelor după instalare. Acel `[themename]` devine numele directorului temei, așa că există reguli pentru el:

- Trebuie să înceapă cu o literă, o cifră sau un underscore.
- Restul poate conține litere, cifre, `.`, `_`, `+` și `-`.
- Majusculele sunt transformate în minuscule pentru tine.
- Orice altceva, cum ar fi un spațiu, un ghilimele sau un caracter din afara limbii engleze, este refuzat la instalare.

Așadar, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` și `omarchy-c++-theme` se instalează toate fără probleme.

Poți face ca tema ta să fie adăugată pe [pagina cu teme suplimentare](https://omarchy.org/themes/) trimițând un pull request către [repo-ul omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce poate conține o temă instalată

Instalarea temei cuiva ar trebui să schimbe cum arată desktopul tău, niciodată ce rulează el. Așa că Omarchy tratează cele două feluri de teme diferit:

- **O temă pe care o scrii singur** în `~/.config/omarchy/themes` poate conține orice vrei tu. E mașina ta și fișierul tău, iar Omarchy aplică tot.
- **O temă instalată din repo-ul altcuiva** cu `omarchy theme install` păstrează tot ce ține de culoare și pierde puținele fișiere care ar rula cod pe mașina ta.

Ce este eliminat dintr-o temă instalată și de ce:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Cu excepția cazului în care tema are un `theme.toml`, tot restul funcționează exact cum a scris autorul temei: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, imaginile de fundal, previzualizările și orice pictograme, cursoare, screensaver și fonturi sunt păstrate toate. Doar ce a fost eliminat este regenerat din `colors.toml` pe mașina ta. Așa că, dacă distribui o temă, nu o construi în jurul acelor fișiere. Pune aceleași aspecte într-un `theme.toml` în schimb, și vor funcționa pentru toți cei care o instalează.

Omarchy deosebește cele două feluri după dacă tema are propriul ei repo git în interior, ceea ce `omarchy theme install` lasă în urmă când clonează.

## Un singur fișier pentru întreaga temă

Un `theme.toml` poate conține totul: culorile, cât de transparente sunt terminalele, aspectul ferestrelor, spațiile, colțurile, umbrele, animațiile, barele de titlu și ramele pentru imagini, bara, meniul și panourile, cursoarele mouse-ului și logo-ul din About. De asemenea, poate aranja bara, dock-ul și pictogramele de pe desktop, iar ale tale revin când treci la altă temă. Apoi doar imaginile stau lângă el, iar fișierele mai vechi sunt ignorate. Poate conține și o versiune luminoasă și una întunecată a temei:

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
