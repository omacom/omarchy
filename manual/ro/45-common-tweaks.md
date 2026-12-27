# Modificări frecvente

Acestea sunt micile modificări pe care oamenii le fac cel mai des la aspectul Omarchy. Pentru locul în care se află fișierele de configurare și modul în care funcționează ele, consultă [fișierele de configurare](44-dotfiles.md).

Din când în când, o actualizare de sistem trebuie să readucă o configurație la starea ei inițială. Dacă se întâmplă asta, modificările tale nu se pierd, ci sunt puse într-un fișier `.bak.<timestamp>` lângă cel original.

Dacă strici ceva, poți restaura o singură configurație prin _Update > Config_ în meniul Omarchy (`Super + Space`). Dacă strici _cu adevărat_ totul, consultă [revenirea la valorile implicite](44-dotfiles.md#resetting-to-the-defaults).

### Afișează permanent toate pictogramele din tray

În mod implicit, pictogramele din tray, precum Dropbox, 1Password sau Steam, sunt ascunse în spatele săgeții de extindere a tray-ului din bara de sus, care le dezvăluie atunci când treci cu indicatorul peste ea. Dacă vrei să fie expuse tot timpul, fă clic dreapta pe săgeata de extindere pentru a deschide managerul de pictograme din tray, apoi fixează pictogramele pe care vrei să le păstrezi vizibile. Le poți ascunde și pe cele pe care nu vrei să le vezi niciodată.

### Colțuri rotunjite ale ferestrelor

Designul implicit al Omarchy este unul cu colțuri pătrate, dar dacă vrei să-l mai îndulcești puțin, alege _Appearance > Windows > Corners > Rounded_ în meniul Omarchy sau rulează `omarchy hyprland corners rounded`. _Theme_ revine la ce anume folosește tema.

Ca să-ți alegi propria rază, rămâi pe _Theme_ (`omarchy hyprland corners theme`), deoarece Rounded și Sharp se încarcă după configurația ta și o suprascriu. Apoi decomentează rotunjirea în `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Elimină spațiile dintre ferestre

Pe ecranele de laptop, unii oameni preferă să nu irosească niciun pixel pe spațiile dintre ferestre (sau chiar pe o bară de sus, pe care o poți ascunde cu `Super + Shift + Space`). Dezactivează toate spațiile și marginile cu _Appearance > Windows > Gaps Off_ în meniul Omarchy sau cu `Super + Shift + Backspace`. Ele rămân dezactivate până când le reactivezi.

### Fă lucrurile mai ușor de văzut

Omarchy are câteva setări pentru situațiile în care ecranul este greu de citit sau prea încărcat:

- **Mărește tot ecranul.** `Super + Ctrl + Z` mărește zona în care se află indicatorul, iar vederea urmează indicatorul pe măsură ce îl miști. Apasă din nou pentru a mări mai mult și `Super + Ctrl + Alt + Z` pentru a reveni complet înapoi.
- **Text mai mare peste tot.** Panoul de afișare din bara de sus are o setare pentru dimensiunea textului care scalează textul din meniurile și panourile proprii ale Omarchy, din aplicații și din terminale, fără să mărească și restul. `omarchy display text size 16` face asta dintr-un terminal, iar `omarchy display text size reset` revine la valoarea inițială.
- **Totul mai mare.** `Super + /` crește cu un pas scalarea afișajului, iar `Super + Alt + /` o scade cu un pas. Consultă [monitoarele](34-monitors.md).
- **Fără mișcare.** _Appearance > Animations Off_ în meniul Omarchy dezactivează animațiile, estomparea și umbrele.
- **Ferestre opace.** _Appearance > Windows > Opacity > Opaque_ împiedică orice să se vadă prin spatele a ceea ce citești.
- **Dictare în loc de tastare.** Ține apăsat `Right Alt` și vorbește. Consultă [dictarea](15-text-extraction-dictation.md).

Omarchy nu vine cu un cititor de ecran, o tastatură pe ecran sau taste lipicioase.
