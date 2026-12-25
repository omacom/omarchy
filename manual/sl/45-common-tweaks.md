# Pogoste prilagoditve

To so majhne spremembe, ki jih ljudje najpogosteje naredijo pri videzu sistema Omarchy. Kje so konfiguracijske datoteke in kako delujejo, si oglej v razdelku [konfiguracijske datoteke](44-dotfiles.md).

Občasno mora posodobitev sistema obnoviti konfiguracijo v prvotno stanje. Če se to zgodi, tvoje spremembe niso izgubljene, ampak so shranjene v datoteki `.bak.<timestamp>` poleg izvirnika.

Če kaj pokvariš, lahko posamezno konfiguracijo obnoviš prek možnosti _Posodobitev > Konfiguracija_ v meniju Omarchy (`Super + Space`). Če _res_ pokvariš vse, si oglej [ponastavitev na privzete vrednosti](44-dotfiles.md#resetting-to-the-defaults).

### Vedno prikaži vse ikone v sistemski vrstici

Privzeto so ikone v sistemski vrstici, kot so Dropbox, 1Password ali Steam, skrite za puščico za razširitev sistemske vrstice v zgornji vrstici, ki jih prikaže, ko se s kazalcem pomakneš nanjo. Če želiš, da so ves čas izpostavljene, z desno tipko klikni puščico za razširitev, da odpreš upravitelja ikon v sistemski vrstici, nato pripni ikone, ki jih želiš ohraniti vidne. Skriješ lahko tudi tiste, ki jih nočeš nikoli videti.

### Zaobljeni vogali oken

Privzeta zasnova sistema Omarchy ima oglate vogale, če pa jih želiš nekoliko omehčati, v meniju Omarchy izberi _Videz > Okna > Vogali > Zaobljeni_ ali zaženi `omarchy hyprland corners rounded`. Možnost _Tema_ se vrne na tisto, kar uporablja tema.

Če želiš izbrati lasten polmer, ostani pri možnosti _Tema_ (`omarchy hyprland corners theme`), saj se možnosti Zaobljeni in Ostri naložita za tvojo konfiguracijo in jo prepišeta. Nato odkomentiraj zaobljenje v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Odstrani razmike med okni

Na zaslonih prenosnikov nekateri raje ne zapravljajo nobenih slikovnih pik za razmike med okni (ali celo za zgornjo vrstico, ki jo lahko izklopiš s `Super + Shift + Space`). Vse razmike in obrobe izklopi z možnostjo _Videz > Okna > Brez razmikov_ v meniju Omarchy ali s `Super + Shift + Backspace`. Ostanejo izklopljeni, dokler jih znova ne vklopiš.

### Olajšaj si ogled vsebine

Omarchy ima nekaj nastavitev za primere, ko je zaslon težko berljiv ali preveč natrpan:

- **Povečaj celoten zaslon.** `Super + Ctrl + Z` poveča pogled tam, kjer je kazalec, pogled pa sledi kazalcu, ko ga premikaš. Znova pritisni za še večjo povečavo in pritisni `Super + Ctrl + Alt + Z`, da se vrneš povsem nazaj.
- **Večje besedilo povsod.** Plošča za zaslon v zgornji vrstici ima nastavitev velikosti besedila, ki prilagodi velikost besedila v lastnih menijih in ploščah sistema Omarchy, v aplikacijah in v terminalih, ne da bi povečala vse ostalo. Ukaz `omarchy display text size 16` to naredi iz terminala, ukaz `omarchy display text size reset` pa nastavi nazaj.
- **Večje vse.** `Super + /` po korakih poveča merilo zaslona, `Super + Alt + /` pa ga po korakih zmanjša. Oglej si [monitorji](34-monitors.md).
- **Brez gibanja.** Možnost _Videz > Brez animacij_ v meniju Omarchy izklopi animacije, zameglitev in sence.
- **Neprosojna okna.** Možnost _Videz > Okna > Prosojnost > Neprosojno_ prepreči, da bi se skozi to, kar bereš, videlo kaj v ozadju.
- **Narek namesto tipkanja.** Drži `Right Alt` in govori. Oglej si [narek](15-text-extraction-dictation.md).

Omarchy nima bralnika zaslona, zaslonske tipkovnice ali lepljivih tipk.
