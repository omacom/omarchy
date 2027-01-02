# Ajustări obișnuite

Acestea sunt micile modificări pe care oamenii le fac cel mai des în Omarchy. Pentru unde se află fișierele de configurare și cum funcționează ele, vezi [fișierele de configurare](44-dotfiles.md).

Ocazional, o actualizare de sistem trebuie să readucă un fișier de configurare la starea lui inițială. Dacă se întâmplă asta, modificările tale nu se pierd, ci sunt puse într-un fișier `.bak.<timestamp>` lângă cel original.

Dacă strici ceva, poți restaura un fișier de configurare individual prin _Update > Config_ în meniul Omarchy (`Super + Space`). Dacă _chiar_ strici totul, vezi [resetarea la valorile implicite](44-dotfiles.md#resetting-to-the-defaults).

### Afișează mereu toate pictogramele din tavă

În mod implicit, pictogramele din tavă, cum ar fi Dropbox, 1Password sau Steam, sunt ascunse în spatele săgeții de extindere a tăvii din bara de sus, care le dezvăluie când treci cu mouse-ul peste ea. Dacă vrei să fie expuse tot timpul, dă clic dreapta pe săgeata de extindere ca să deschizi managerul de pictograme din tavă, apoi fixează pictogramele pe care vrei să le păstrezi vizibile. Le poți ascunde și pe cele pe care nu vrei să le vezi niciodată.

### Colțuri rotunjite ale ferestrelor

Designul implicit al Omarchy are colțuri pătrate, dar dacă vrei să-l mai îndulcești puțin, alege _Appearance > Windows > Corners > Rounded_ în meniul Omarchy sau rulează `omarchy hyprland corners rounded`. _Theme_ revine la ce folosește tema.

Ca să-ți alegi propria rază, rămâi pe _Theme_ (`omarchy hyprland corners theme`), fiindcă Rounded și Sharp se încarcă după configurația ta și o suprascriu. Apoi decomentează rounding în `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Elimină spațiile dintre ferestre

Pe ecranele de laptop, unii oameni preferă să nu irosească niciun pixel pe spațiile dintre ferestre (sau chiar pe o bară de sus, pe care o poți dezactiva cu `Super + Shift + Space`). Dezactivează toate spațiile și marginile cu _Appearance > Windows > Gaps Off_ în meniul Omarchy sau cu `Super + Shift + Backspace`. Rămân dezactivate până le reactivezi.

### Cum faci lucrurile mai ușor de văzut

Omarchy are câteva setări pentru atunci când ecranul e greu de citit sau prea încărcat:

- **Mărește tot ecranul.** `Super + Ctrl + Z` mărește zona unde se află pointerul, iar vederea urmează pointerul pe măsură ce te miști. Apasă din nou pentru mai mult și `Super + Ctrl + Alt + Z` ca să revii complet la normal.
- **Text mai mare peste tot.** Panoul de afișare din bara de sus are o setare pentru dimensiunea textului care scalează textul în meniurile și panourile proprii Omarchy, în aplicații și în terminale, fără să mărească și restul. `omarchy display text size 16` face asta dintr-un terminal, iar `omarchy display text size reset` revine la normal.
- **Totul mai mare.** `Super + /` crește scalarea afișajului pas cu pas, iar `Super + Alt + /` o scade. Vezi [monitoare](34-monitors.md).
- **Fără mișcare.** _Appearance > Animations Off_ în meniul Omarchy dezactivează animațiile, blur-ul și umbrele.
- **Ferestre opace.** _Appearance > Windows > Opacity > Opaque_ împiedică orice să se vadă prin spatele a ceea ce citești.
- **Dictare în loc de tastare.** Ține apăsat `Right Alt` și vorbește. Vezi [dictare](15-text-extraction-dictation.md).

Omarchy nu vine cu un cititor de ecran, o tastatură pe ecran sau taste lipicioase.

### Limbă și regiune

Omarchy vorbește 50 de limbi, același set ca omarchy.org, iar engleza e limba implicită. Ca să schimbi, deschide meniul Omarchy și mergi la _Setup > Region > Language_ sau rulează `omarchy language <code>` într-un terminal (`omarchy language list` arată codurile). Meniul, desktopul și notificările proprii Omarchy își schimbă limba imediat, iar fiecare aplicație pe care o deschizi după aceea face la fel. Aplicațiile care erau deja deschise se schimbă după ce le repornești.

![Meniul Omarchy comutând între engleză, catalană, greacă, poloneză și singaleză](images/language-menu.webp)

Ca să păstrezi limba, dar să scrii datele, orele, numerele, banii, unitățile și dimensiunile hârtiei așa cum o face altă regiune (engleză cu date europene și ceas de 24 de ore, de exemplu), alege o regiune la _Setup > Region > Formats_, unde fiecare alegere arată un exemplu, sau rulează `omarchy region formats <code>` (`omarchy region formats list` arată codurile). _Same as language_ revine la formatele proprii limbii. Ca și schimbarea limbii, ajunge la aplicațiile pe care le deschizi după aceea.

Omarchy vine în două ediții. Ediția China are oglinzile China ale Omarchy (serverele de pe care se descarcă actualizările) și aplicații care funcționează în China continentală în locul celor blocate, cu scurtăturile lor. Ediția globală e tot restul. Programul de instalare alege ediția China în funcție de un fus orar din China continentală.

Ca să schimbi, alege _China_ sau _Global_ la _Setup > Region > Edition_ sau rulează `omarchy region set cn` sau `omarchy region set global`. Adaugă imediat aplicațiile și scurtăturile ediției și actualizează sistemul de pe oglinzile ei; instrumentele pentru dezvoltatori, cum ar fi npm, pip și Go, urmează după următoarea ta repornire.
