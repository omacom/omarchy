# Pogoste prilagoditve

To so majhne spremembe, ki jih ljudje najpogosteje naredijo v sistemu Omarchy. Kje so konfiguracijske datoteke in kako delujejo, si oglejte v [konfiguracijske datoteke](44-dotfiles.md).

Občasno mora posodobitev sistema obnoviti konfiguracijo v prvotno stanje. Če se to zgodi, vaše spremembe niso izgubljene, ampak so shranjene v datoteki `.bak.<timestamp>` poleg izvirnika.

Če kaj pokvarite, lahko posamezno konfiguracijo obnovite prek _Posodobitev > Konfiguracija_ v meniju Omarchy (`Super + Space`). Če _res_ pokvarite vse, si oglejte [ponastavitev na privzete vrednosti](44-dotfiles.md#resetting-to-the-defaults).

### Ves čas pokažite vse ikone v sistemski vrstici

Privzeto so ikone v sistemski vrstici, kot so Dropbox, 1Password ali Steam, skrite za puščico za razširitev sistemske vrstice v zgornji vrstici, ki jih razkrije, ko z miško pokažete nanjo. Če želite, da so ves čas vidne, z desno tipko kliknite puščico za razširitev, da odprete upravitelja ikon v sistemski vrstici, nato pripnite ikone, ki želite, da ostanejo vidne. Lahko tudi skrijete tiste, ki jih nikoli ne želite videti.

### Zaobljeni vogali oken

Privzeta zasnova sistema Omarchy ima oglate vogale, če pa želite to nekoliko zmehčati, v meniju Omarchy izberite _Videz > Okna > Vogali > Zaobljeni_ ali zaženite `omarchy hyprland corners rounded`. _Tema_ vrne nazaj na tisto, kar uporablja tema.

Če želite izbrati svoj polmer, ostanite na _Tema_ (`omarchy hyprland corners theme`), saj se Zaobljeni in Ostri naložita za vašo konfiguracijo in jo prepišeta. Nato odkomentirajte zaobljenje v `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Odstranitev razmikov med okni

Na zaslonih prenosnikov nekateri raje ne zapravljajo nobenih slikovnih pik za razmike med okni (ali celo za zgornjo vrstico, ki jo lahko izklopite s `Super + Shift + Space`). Vse razmike in obrobe izklopite z _Videz > Okna > Razmiki izklopljeni_ v meniju Omarchy ali s `Super + Shift + Backspace`. Ostanejo izklopljeni, dokler jih znova ne vklopite.

### Kako stvari narediti lažje vidne

Omarchy ima nekaj nastavitev za primere, ko je zaslon težko berljiv ali preveč natrpan:

- **Povečava celotnega zaslona.** `Super + Ctrl + Z` poveča tam, kjer je kazalec, pogled pa sledi kazalcu, ko ga premikate. Pritisnite znova za večjo povečavo in `Super + Ctrl + Alt + Z`, da se vrnete povsem nazaj.
- **Večje besedilo povsod.** Plošča zaslona v zgornji vrstici ima nastavitev velikosti besedila, ki poveča besedilo v lastnih menijih in ploščah sistema Omarchy, v aplikacijah in v terminalih, ne da bi povečala vse drugo. `omarchy display text size 16` to naredi iz terminala, `omarchy display text size reset` pa vrne nazaj.
- **Večje vse.** `Super + /` poveča merilo zaslona za en korak, `Super + Alt + /` pa ga zmanjša za en korak. Glejte [monitorji](34-monitors.md).
- **Brez gibanja.** _Videz > Animacije izklopljene_ v meniju Omarchy izklopi animacije, zameglitev in sence.
- **Neprosojna okna.** _Videz > Okna > Prosojnost > Neprosojno_ prepreči, da bi se karkoli videlo skozi to, kar berete.
- **Narekovanje namesto tipkanja.** Držite `Right Alt` in govorite. Glejte [narekovanje](15-text-extraction-dictation.md).

Omarchy nima bralnika zaslona, zaslonske tipkovnice ali lepljivih tipk.

### Jezik in regija

Omarchy govori 50 jezikov, isti nabor kot omarchy.org, privzeto pa je angleščina. Za preklop odprite meni Omarchy in pojdite na _Nastavitve > Regija > Jezik_ ali v terminalu zaženite `omarchy language <code>` (`omarchy language list` pokaže kode). Meni, namizje in lastna obvestila sistema Omarchy takoj spremenijo jezik, vsaka aplikacija, ki jo odprete pozneje, pa mu sledi. Aplikacije, ki so bile že odprte, preklopijo, ko jih znova zaženete.

![Meni Omarchy, ki preklaplja med angleščino, katalonščino, grščino, poljščino in singalščino](images/language-menu.webp)

Če želite obdržati jezik, a datume, čase, številke, denar, enote in velikosti papirja pisati tako, kot to počne druga regija (na primer angleščina z evropskimi datumi in 24-urno uro), izberite regijo pod _Nastavitve > Regija > Oblike zapisa_, kjer vsaka izbira pokaže vzorec, ali zaženite `omarchy region formats <code>` (`omarchy region formats list` pokaže kode). _Enako kot jezik_ vrne nazaj na oblike zapisa jezika. Tako kot preklop jezika tudi to doseže aplikacije, ki jih odprete pozneje.

Omarchy je na voljo v dveh izdajah. Kitajska izdaja ima kitajska zrcala sistema Omarchy (strežnike, s katerih se prenašajo posodobitve) in aplikacije, ki delujejo v celinski Kitajski namesto blokiranih, skupaj z njihovimi bližnjicami na tipkovnici. Globalna izdaja je vse drugo. Namestitveni program kitajsko izdajo izbere na podlagi časovnega pasu celinske Kitajske.

Za preklop izberite _Kitajska_ ali _Globalna_ pod _Nastavitve > Regija > Izdaja_ ali zaženite `omarchy region set cn` ali `omarchy region set global`. Takoj doda aplikacije in bližnjice te izdaje ter posodobi sistem z njenih zrcal; razvijalska orodja, kot so npm, pip in Go, sledijo po naslednjem vnovičnem zagonu.
