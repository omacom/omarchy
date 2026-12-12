# Uobičajene prilagodbe

Ovo su male promjene koje ljudi najčešće rade na izgledu Omarchyja. Gdje se konfiguracijske datoteke nalaze i kako funkcioniraju, vidi [konfiguracijske datoteke](44-dotfiles.md).

Povremeno ažuriranje sustava mora vratiti konfiguraciju u izvorno stanje. Ako se to dogodi, tvoje promjene nisu izgubljene, nego spremljene u datoteku `.bak.<timestamp>` pokraj izvorne.

Ako nešto zezneš, pojedinačnu konfiguraciju možeš vratiti putem _Ažuriranje > Konfiguracija_ u izborniku Omarchyja (`Super + Space`). Ako *stvarno* sve zezneš, vidi [vraćanje na zadane postavke](44-dotfiles.md#resetting-to-the-defaults).

### Otkrivanje svih ikona u paleti cijelo vrijeme

Prema zadanim postavkama, ikone u paleti, poput Dropboxa, 1Passworda ili Steama, skrivene su iza strelice za proširivanje palete u gornjoj traci, koja ih otkriva kad prijeđeš pokazivačem preko nje. Ako želiš da budu izložene cijelo vrijeme, desnom tipkom miša klikni strelicu za proširivanje da otvoriš upravitelj ikona u paleti, zatim prikvači ikone koje želiš zadržati vidljivima. Možeš sakriti i one koje nikad ne želiš vidjeti.

### Zaobljeni kutovi prozora

Zadani dizajn Omarchyja ima četvrtaste kutove, ali ako to želiš malo ublažiti, odaberi _Izgled > Prozori > Kutovi prozora > Zaobljeni kutovi_ u izborniku Omarchyja ili pokreni `omarchy hyprland corners rounded`. _Kutovi teme_ vraća na ono što tema koristi.

Da odabereš vlastiti radijus, ostani na _Kutovi teme_ (`omarchy hyprland corners theme`), jer se Zaobljeni i Oštri učitavaju nakon tvoje konfiguracije i poništavaju je. Zatim odkomentiraj rounding u `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Uklanjanje razmaka među prozorima

Na zaslonima prijenosnih računala neki ljudi radije ne troše nijedan piksel na razmake među prozorima (pa čak ni na gornju traku, koju možeš isključiti kombinacijom `Super + Shift + Space`). Isključi sve razmake i obrube putem _Izgled > Prozori > Razmaci među prozorima isključeni_ u izborniku Omarchyja ili kombinacijom `Super + Shift + Backspace`. Ostaju isključeni dok ih ponovno ne uključiš.

### Olakšavanje vidljivosti

Omarchy ima nekoliko postavki za slučajeve kad je zaslon teško čitati ili je pretrpan:

- **Zumiraj cijeli zaslon.** `Super + Ctrl + Z` zumira mjesto gdje je pokazivač, a prikaz prati pokazivač dok ga pomičeš. Pritisni ponovno za još više, a `Super + Ctrl + Alt + Z` za potpuno vraćanje.
- **Veći tekst posvuda.** Ploča zaslona u gornjoj traci ima postavku veličine teksta koja skalira tekst u vlastitim izbornicima i pločama Omarchyja, u aplikacijama i u terminalima, bez povećavanja svega ostaloga. `omarchy display text size 16` to radi iz terminala, a `omarchy display text size reset` vraća na staro.
- **Veće sve.** `Super + /` povećava skaliranje zaslona za jedan korak, a `Super + Alt + /` ga smanjuje za jedan korak. Vidi [monitore](34-monitors.md).
- **Bez pokreta.** _Izgled > Animacije isključene_ u izborniku Omarchyja isključuje animacije, zamućenje i sjene.
- **Neprozirni prozori.** _Izgled > Prozori > Neprozirnost prozora > Neprozirni prozori_ sprječava da se bilo što providi iza onoga što čitaš.
- **Diktiranje umjesto tipkanja.** Drži `Right Alt` i govori. Vidi [diktiranje](15-text-extraction-dictation.md).

Omarchy ne dolazi s čitačem zaslona, zaslonskom tipkovnicom ni ljepljivim tipkama.
