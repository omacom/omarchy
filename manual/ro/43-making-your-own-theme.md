# Crearea propriei tale teme

O temă este un folder în `~/.config/omarchy/themes`. Inima ei este un singur fișier de culori, `colors.toml`, pe care Omarchy îl transformă în configurații potrivite pentru fiecare aplicație pe care o tematizează. Atâta timp cât tema ta se află în acel folder, ea este inclusă în meniul de selectare a temelor.

Există trei modalități de a crea una:

- **Cu un agent.** Alege _Vibe Studios > Temă_ în panoul agenților, deschide Theme Studio din lansatorul de aplicații sau execută `omarchy studio theme` și descrie un aspect, o stare de spirit sau un loc. Theme Studio desenează tema ca un desktop în timp ce agentul tău lucrează la ea. Fă clic pe desktop pentru a vedea meniul și panourile și fă clic din nou pentru a vedea doar imaginea de fundal, schimbă singur orice culoare sau imagine de fundal și apasă _Aplică tema_ când îți place. Bifează _O temă completă_ pentru a obține una cu tot ce poate conține o temă: mod luminos și întunecat, colțuri ale ferestrelor, spații și margini, animații, terminale transparente, meniuri, cursoare și logo-uri. _În această temă_ arată ce are o temă și adaugă ce îi lipsește, astfel încât una simplă poate crește mai târziu.
- **De mână.** Copiază una dintre temele existente ca bază (uită-te în `/usr/share/omarchy/themes`), apoi ajusteaz-o după pofta inimii.
- **Cu Aether.** Aplicația Aether inclusă îți permite să creezi o temă nouă folosind o interfață grafică plăcută pentru a te juca cu culorile și a căuta imagini de fundal. Pornește-o din grila de aplicații cu `Super + Alt + Space`.

### Ce colorează colors.toml

Fișierul principal pe care trebuie să-l ajustezi este `colors.toml`. El definește setul de culori folosit pentru a genera configurații pentru:

- Întregul shell Omarchy (bara superioară, meniul, notificările, OSD și ecranul de blocare) și Hyprland
- Terminalul (Foot/Alacritty/Ghostty/Kitty) și btop
- Chrome și alte browsere Chromium
- Neovim, Helix, VSCode și Obsidian
- Aplicațiile Qt, pictogramele aplicațiilor, metoda de introducere și selectorul de partajare a ecranului
- Iluminarea de fundal a tastaturii
- Mai multe instrumente AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Modul luminos

Dacă creezi o temă în mod luminos, setează `mode = "light"` la începutul fișierului tău `colors.toml`. Apoi va fi asociată automat cu modul luminos pentru toate aplicațiile. (Funcționează și dacă pui un fișier gol numit `light.mode` în rădăcina temei tale.)

### Ecranele de pornire și de autentificare

Ecranul care cere parola unității la pornire și ecranul de autentificare desenează logo-ul Omarchy în culoarea `accent` a temei tale pe `background`-ul ei, cu câmpul pentru parolă în `foreground` și `red` pentru o parolă greșită. Nu trebuie să furnizezi nimic în plus pentru ele, dar o temă poate: un `splash/unlock.png` ia locul logo-ului, iar un `splash/shutdown.png` ia locul pictogramei ecranului de oprire. Imaginile mici, de până la 320 pe 200 de pixeli, sunt tratate ca pixel art și mărite în pași întregi; imaginile mai mari sunt redate lin la rezoluție completă (până la 1920 pe 1200 pentru deblocare și 960 pe 540 pentru oprire). Pentru a face una să se miște, adaugă cadrele următoare lângă ea ca `unlock-2.png`, `unlock-3.png` și așa mai departe (sau `shutdown-2.png`), până la 16 de aceeași dimensiune: imaginea de deblocare se redă în timp ce unitatea se deblochează, iar imaginea de oprire până când mașina este oprită. Un `unlock.png` sau `preview-unlock.png` lângă `colors.toml` nu este folosit. Pe Mac-urile cu Apple Silicon, ecranul pentru parola unității păstrează aspectul implicit Omarchy, indiferent de temă.

### Sunetul de pornire

O temă te poate întâmpina cu un sunet când te autentifici. Adaugă un `startup.mp3`, `startup.ogg` sau `startup.wav` de aproximativ două secunde în rădăcina temei tale; orice depășește două secunde și jumătate este tăiat. Sunetele de pornire sunt dezactivate până când le activezi din _Aspect > Sunete > Pornire_, unde se redă și sunetul temei curente, ca să-l poți auzi. Pentru a-l auzi din nou, execută `omarchy theme startup sound play`.

### Pictograme, cursoare, un protector de ecran și fonturi

O temă poate merge dincolo de culori și își poate aduce propriile elemente din fiecare categorie. Ele se afișează cât timp tema ta este activă, iar ceea ce oamenii aleseseră singuri revine odată cu următoarea:

- `icons/` conține pictograme pentru aplicații, organizate ca [un set de pictograme](39-themes.md). Pentru a folosi un set pe care Omarchy îl are deja, numește-l în schimb în `theme.toml`: `name = "Cutout"` sub `[icons]`.
- `cursors/` conține cursoare de mouse, organizate ca un set de cursoare.
- `screensaver/` conține un `screensaver.mp4` care se repetă în buclă sau un shader `screensaver.frag` pe care să-l deseneze placa grafică.
- `fonts/` conține fonturi pentru bară, meniuri și notificări. `family`, numele fontului, și `file`, fișierul lui din folder, aleg unul: sub `[font]` în `shell.toml` pentru o temă cu un `colors.toml` sau sub `[shell.font]` pentru una cu un `theme.toml`, care conține întreaga temă și ia locul lui `colors.toml`. Terminalul păstrează fontul ales de oameni, cu excepția cazului în care un `theme.toml` are un `font` sub `[terminal]`.

### Tematizarea aplicațiilor pe care Omarchy nu le acoperă

Dacă folosești o aplicație care nu se află în lista de mai sus, poți învăța singur Omarchy să o tematizeze cu un șablon. Pune un fișier în `~/.config/omarchy/themed/` numit după configurația pe care o generează plus extensia `.tpl` și scrie configurația cu `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` până la `{{ color15 }}` și restul paletei ca substituenți. La fiecare schimbare a temei, fișierul este regenerat cu culorile acelei teme.

Există un `alacritty.toml.tpl.sample` complet comentat în acel folder, din care poți copia. El enumeră fiecare variabilă pe care o poți folosi, plus modificatorii `_strip` și `_rgb` pentru aplicațiile care își vor culorile fără `#` sau ca RGB zecimal. Șabloanele tale au prioritate față de cele proprii ale Omarchy, astfel încât poți folosi acest lucru și pentru a suprascrie modul în care o aplicație încorporată primește tema.

### Distribuirea temei tale

Pentru a-ți partaja tema, pune-o pe un server git public, precum GitHub. Apoi oamenii o pot instala folosind _Aspect > Temă > Instalare_ în meniul Omarchy (`Super + Space`) cu acel URL.

Numește depozitul `omarchy-[themename]-theme`, iar tema se afișează corect ca doar `[themename]` în meniul de selectare a temelor după instalare. Acel `[themename]` devine numele directorului temei, deci există reguli pentru el:

- Trebuie să înceapă cu o literă, o cifră sau un caracter de subliniere.
- Restul poate conține litere, cifre, `.`, `_`, `+` și `-`.
- Majusculele sunt transformate în minuscule pentru tine.
- Orice altceva, cum ar fi un spațiu, un ghilimele sau un caracter non-englez, este refuzat în momentul instalării.

Astfel, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` și `omarchy-c++-theme` se instalează toate fără probleme.

Îți poți adăuga tema pe [pagina cu teme suplimentare](https://omarchy.org/themes/) trimițând un pull request către [depozitul omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce poate conține o temă instalată

Instalarea temei cuiva ar trebui să schimbe cum arată desktopul tău, niciodată ce rulează el. Așa că Omarchy tratează cele două tipuri de teme diferit:

- **O temă pe care o scrii singur** în `~/.config/omarchy/themes` poate conține orice îți place. Este mașina ta și fișierul tău, iar Omarchy aplică tot.
- **O temă instalată din depozitul altcuiva** cu `omarchy theme install` păstrează tot ce ține de culoare și pierde câteva fișiere care ar rula cod pe mașina ta.

Ce este eliminat dintr-o temă instalată și de ce:

| Fișier | De ce este eliminat |
| --- | --- |
| Orice fișier `.lua` | Un `hyprland.lua` al unei teme este Lua pe care compozitorul tău îl rulează la autentificare |
| Configurațiile terminalului (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | O configurație de terminal numește programul pe care îl pornește terminalul tău |
| `vscode.json` | Numește o extensie VSCode de instalat |

Dacă tema nu are un `theme.toml`, orice altceva funcționează în continuare exact așa cum a scris autorul temei: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, imaginile de fundal, previzualizările și orice pictograme, cursoare, protector de ecran și fonturi sunt păstrate toate. Doar ce a fost eliminat este regenerat din `colors.toml` pe mașina ta. Așa că, dacă distribui o temă, nu o construi în jurul acelor fișiere. Pune aceleași aspecte într-un `theme.toml` în schimb, și ele funcționează pentru toți cei care o instalează.

Omarchy distinge cele două tipuri după dacă tema are propriul depozit git în interiorul ei, ceea ce lasă în urmă `omarchy theme install` atunci când clonează.

## Un singur fișier pentru întreaga temă

Un `theme.toml` poate conține totul: culorile, cât de transparente sunt terminalele, aspectul ferestrelor, spațiile, colțurile, umbrele, animațiile, barele de titlu și ramele imaginilor, bara, meniul și panourile, cursoarele mouse-ului și logo-ul din Despre. De asemenea, poate aranja bara, dock-ul și pictogramele de pe desktop, iar ale tale revin când treci la altă temă. Apoi doar imaginile stau lângă el, iar fișierele mai vechi sunt ignorate. Poate conține și o versiune luminoasă și una întunecată a temei:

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

Treci între ele cu `omarchy theme mode light` și `omarchy theme mode dark`. [Fiecare setare este enumerată aici](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
