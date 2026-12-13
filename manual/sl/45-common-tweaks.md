# Pogoste prilagoditve

To so majhne spremembe, ki jih ljudje najpogosteje naredijo pri videzu Omarchyja. Kje so konfiguracijske datoteke in kako delujejo, si oglejte v [konfiguracijske datoteke](44-dotfiles.md).

Občasno mora posodobitev sistema obnoviti konfiguracijo v izvirno stanje. Če se to zgodi, vaše spremembe niso izgubljene, ampak so shranjene v datoteki `.bak.<timestamp>` poleg izvirne.

Če kaj pokvarite, lahko posamezno konfiguracijo obnovite prek _Posodobitev > Konfiguracija_ v meniju Omarchy (`Super + Space`). Če _res_ pokvarite vse, glejte [ponastavitev na privzete vrednosti](44-dotfiles.md#resetting-to-the-defaults).

### Vedno prikažite vse ikone v sistemski vrstici

Po privzetem so ikone v sistemski vrstici, kot so Dropbox, 1Password ali Steam, skrite za puščico za razširitev sistemske vrstice v zgornji vrstici, ki jih prikaže, ko nanjo pokažete s kazalcem. Če želite, da so ves čas vidne, z desno tipko kliknite puščico za razširitev, da odprete upravitelja ikon v sistemski vrstici, nato pripnite ikone, ki jih želite imeti vidne. Skrijete lahko tudi tiste, ki jih ne želite videti nikoli.

### Zaobljeni vogali oken

Privzeta zasnova Omarchyja ima oglate vogale, če pa želite to nekoliko omehčati, v meniju Omarchy izberite _Videz > Okna > Vogali oken > Zaobljeni vogali_ ali zaženite `omarchy hyprland corners rounded`. _Vogali teme_ vrne na tisto, kar uporablja tema.

Če želite izbrati svoj polmer, ostanite na _Vogali teme_ (`omarchy hyprland corners theme`), saj se Zaobljeni in Oglati naložita za vašo konfiguracijo in jo prepišeta. Nato odkomentirajte zaobljenje v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Odstranite razmike med okni

Na zaslonih prenosnikov nekateri raje ne zapravljajo nobenih slikovnih pik za razmike med okni (ali celo za zgornjo vrstico, ki jo lahko izklopite s `Super + Shift + Space`). Vse razmike in obrobe izklopite z _Videz > Okna > Izklop razmikov med okni_ v meniju Omarchy ali s `Super + Shift + Backspace`. Ostanejo izklopljeni, dokler jih znova ne vklopite.

### Olajšajte si gledanje

Omarchy ima nekaj nastavitev za primere, ko je zaslon težko berljiv ali preveč natrpan:

- **Povečajte celoten zaslon.** `Super + Ctrl + Z` poveča tam, kjer je kazalec, pogled pa sledi kazalcu, ko ga premikate. Znova pritisnite za večjo povečavo in `Super + Ctrl + Alt + Z`, da se vrnete povsem nazaj.
- **Večje besedilo povsod.** Plošča zaslona v zgornji vrstici ima nastavitev velikosti besedila, ki prilagodi besedilo v Omarchyjevih lastnih menijih in ploščah, v aplikacijah in v terminalih, ne da bi povečala vse ostalo. `omarchy display text size 16` to naredi iz terminala, `omarchy display text size reset` pa vrne nazaj.
- **Večje vse.** `Super + /` poveča merilo zaslona za en korak, `Super + Alt + /` pa ga zmanjša za en korak. Glejte [monitorji](34-monitors.md).
- **Brez gibanja.** _Videz > Izklop animacij_ v meniju Omarchy izklopi animacije, zameglitev in sence.
- **Neprosojna okna.** _Videz > Okna > Prosojnost oken > Neprosojna okna_ prepreči, da bi karkoli prosevalo za tem, kar berete.
- **Narekovanje namesto tipkanja.** Držite `Right Alt` in govorite. Glejte [narekovanje](15-text-extraction-dictation.md).

Omarchy ne vključuje bralnika zaslona, zaslonske tipkovnice ali lepljivih tipk.
