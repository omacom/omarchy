# Uobičajene prilagodbe

Ovo su male promjene koje ljudi najčešće rade na izgledu Omarchyja. Gdje se konfiguracijske datoteke nalaze i kako funkcioniraju, pogledajte [konfiguracijske datoteke](44-dotfiles.md).

Povremeno ažuriranje sustava mora vratiti konfiguraciju u izvorno stanje. Ako se to dogodi, vaše promjene nisu izgubljene, već su spremljene u datoteku `.bak.<timestamp>` uz izvornu datoteku.

Ako nešto zabrljate, pojedinačnu konfiguraciju možete vratiti putem _Update > Config_ u izborniku Omarchy (`Super + Space`). Ako _stvarno_ sve zabrljate, pogledajte [vraćanje na zadane postavke](44-dotfiles.md#resetting-to-the-defaults).

### Prikaži sve ikone u sistemskoj ladici cijelo vrijeme

Ikone u sistemskoj ladici, poput Dropboxa, 1Passworda ili Steama, prema zadanim su postavkama skrivene iza strelice za proširenje ladice u gornjoj traci, koja ih otkriva kad prijeđete pokazivačem preko nje. Ako ih želite imati stalno vidljive, desnom tipkom miša kliknite strelicu za proširenje da biste otvorili upravitelj ikona u ladici, a zatim prikvačite ikone koje želite zadržati vidljivima. Možete i sakriti one koje nikad ne želite vidjeti.

### Zaobljeni kutovi prozora

Zadani dizajn Omarchyja ima oštre kutove, ali ako to želite malo ublažiti, odaberite _Appearance > Windows > Corners > Rounded_ u izborniku Omarchy ili pokrenite `omarchy hyprland corners rounded`. _Theme_ se vraća na ono što tema koristi.

Da biste odabrali vlastiti polumjer, ostanite na _Theme_ (`omarchy hyprland corners theme`), jer se Rounded i Sharp učitavaju nakon vaše konfiguracije i prepisuju je. Zatim uklonite komentar s rounding u `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Ukloni razmake između prozora

Na zaslonima prijenosnih računala neki ljudi radije ne troše piksele na razmake između prozora (ili čak na gornju traku, koju možete isključiti kombinacijom `Super + Shift + Space`). Sve razmake i obrube isključite putem _Appearance > Windows > Gaps Off_ u izborniku Omarchy ili kombinacijom `Super + Shift + Backspace`. Ostaju isključeni dok ih ponovno ne uključite.

### Kako učiniti stvari lakšima za vidjeti

Omarchy ima nekoliko postavki za situacije kad je zaslon teško čitljiv ili prenatrpan:

- **Zumirajte cijeli zaslon.** `Super + Ctrl + Z` zumira mjesto na kojem je pokazivač, a pogled prati pokazivač dok ga pomičete. Pritisnite ponovno za još više, a `Super + Ctrl + Alt + Z` za potpuno odmicanje.
- **Veći tekst posvuda.** Panel zaslona u gornjoj traci ima postavku veličine teksta koja skalira tekst u vlastitim izbornicima i panelima Omarchyja, u aplikacijama i u terminalima, a da pritom ne povećava sve ostalo. `omarchy display text size 16` to radi iz terminala, a `omarchy display text size reset` vraća na staro.
- **Veće sve.** `Super + /` povećava skaliranje zaslona za jedan korak, a `Super + Alt + /` ga smanjuje za jedan korak. Pogledajte [monitori](34-monitors.md).
- **Bez kretanja.** _Appearance > Animations Off_ u izborniku Omarchy isključuje animacije, zamućenje i sjene.
- **Neprozirni prozori.** _Appearance > Windows > Opacity > Opaque_ sprječava da se bilo što providi iza onoga što čitate.
- **Diktiranje umjesto tipkanja.** Držite `Right Alt` i govorite. Pogledajte [diktiranje](15-text-extraction-dictation.md).

Omarchy ne dolazi s čitačem zaslona, zaslonskom tipkovnicom ni ljepljivim tipkama.
