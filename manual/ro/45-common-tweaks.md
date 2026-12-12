# Ajustări frecvente

Acestea sunt micile modificări pe care oamenii le fac cel mai adesea aspectului Omarchy. Pentru unde se află fișierele de configurare și cum funcționează acestea, consultă [fișierele de configurare](44-dotfiles.md).

Ocazional, o actualizare de sistem trebuie să restaureze o configurație la starea ei inițială. Dacă se întâmplă acest lucru, modificările tale nu se pierd, ci sunt puse într-un fișier `.bak.<timestamp>` lângă cel original.

Dacă dai ceva peste cap, poți restaura o configurație individuală prin _Update > Config_ în meniul Omarchy (`Super + Space`). Dacă dai _chiar_ totul peste cap, consultă [resetarea la valorile implicite](44-dotfiles.md#resetting-to-the-defaults).

### Afișează permanent toate pictogramele din tavă

În mod implicit, pictogramele din tavă, cum ar fi Dropbox, 1Password sau Steam, sunt ascunse în spatele săgeții de extindere a tăvii din bara de sus, care le dezvăluie când treci cu cursorul peste ea. Dacă vrei să le ai expuse tot timpul, fă clic dreapta pe săgeata de extindere pentru a deschide managerul de pictograme din tavă, apoi fixează pictogramele pe care vrei să le păstrezi vizibile. Le poți ascunde și pe cele pe care nu vrei să le vezi niciodată.

### Colțuri rotunjite ale ferestrelor

Designul implicit al Omarchy este unul cu colțuri pătrate, dar dacă vrei să îl îndulcești puțin, alege _Aspect > Ferestre > Colțurile ferestrelor > Colțuri rotunjite_ în meniul Omarchy sau rulează `omarchy hyprland corners rounded`. _Colțurile temei_ revine la orice folosește tema.

Pentru a-ți alege propria rază, rămâi pe _Colțurile temei_ (`omarchy hyprland corners theme`), deoarece Rotunjite și Ascuțite se încarcă după configurația ta și o suprascriu. Apoi decomentează rotunjirea în `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Elimină spațiile dintre ferestre

Pe ecranele de laptop, unii oameni preferă să nu irosească niciun pixel pe spațiile dintre ferestre (sau chiar pe o bară de sus, pe care o poți dezactiva cu `Super + Shift + Space`). Dezactivează toate spațiile și marginile cu _Aspect > Ferestre > Fără spații între ferestre_ în meniul Omarchy sau cu `Super + Shift + Backspace`. Rămân dezactivate până le reactivezi.

### Cum să faci lucrurile mai ușor de văzut

Omarchy are câteva setări pentru atunci când ecranul este greu de citit sau prea aglomerat:

- **Mărește întregul ecran.** `Super + Ctrl + Z` mărește acolo unde se află cursorul, iar vizualizarea urmărește cursorul pe măsură ce te miști. Apasă din nou pentru mai mult și `Super + Ctrl + Alt + Z` pentru a micșora complet înapoi.
- **Text mai mare peste tot.** Panoul de afișare din bara de sus are o setare pentru dimensiunea textului care scalează textul în propriile meniuri și panouri Omarchy, în aplicații și în terminale, fără a face totul altceva mai mare. `omarchy display text size 16` face acest lucru dintr-un terminal, iar `omarchy display text size reset` revine la valoarea inițială.
- **Totul mai mare.** `Super + /` crește scalarea afișajului pas cu pas, iar `Super + Alt + /` o scade pas cu pas. Consultă [monitoarele](34-monitors.md).
- **Fără mișcare.** _Aspect > Animații dezactivate_ în meniul Omarchy dezactivează animațiile, estomparea și umbrele.
- **Ferestre opace.** _Aspect > Ferestre > Opacitatea ferestrelor > Ferestre opace_ împiedică orice să se vadă prin spatele a ceea ce citești.
- **Dictare în loc de tastare.** Ține apăsat `Right Alt` și vorbește. Consultă [dictarea](15-text-extraction-dictation.md).

Omarchy nu vine cu un cititor de ecran, o tastatură pe ecran sau taste lipicioase.
