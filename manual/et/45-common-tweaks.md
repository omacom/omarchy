# Levinud kohandused

Need on väikesed muudatused, mida inimesed Omarchys kõige sagedamini teevad. Kus seadistusfailid asuvad ja kuidas need töötavad, vt [seadistusfailid](44-dotfiles.md).

Aeg-ajalt peab süsteemivärskendus seadistuse algolekusse taastama. Kui see juhtub, ei lähe sinu muudatused kaduma, vaid pannakse originaali kõrvale `.bak.<timestamp>` faili.

Kui midagi tuksi keerad, saad üksiku seadistuse taastada Omarchy menüüs (`Super + Space`) valiku _Värskenda > Seadistus_ kaudu. Kui sa _päriselt_ kõik tuksi keerad, vt [vaikeseadete taastamine](44-dotfiles.md#resetting-to-the-defaults).

### Näita kõiki salveikoone kogu aeg

Vaikimisi on salveikoonid, nagu Dropbox, 1Password või Steam, peidetud ülemisel ribal salve laiendusnoole taha, mis näitab neid, kui kursori selle kohale viid. Kui soovid, et need oleksid kogu aeg nähtaval, tee laiendusnoolel paremklõps, et avada salveikoonide haldur, ja kinnita seejärel ikoonid, mida soovid nähtaval hoida. Saad ka peita need, mida sa kunagi näha ei taha.

### Ümarad aknanurgad

Omarchy vaikekujunduses on kandilised nurgad, aga kui soovid seda veidi pehmendada, vali Omarchy menüüs _Välimus > Aknad > Nurgad > Ümarad_ või käivita `omarchy hyprland corners rounded`. _Teema_ viib tagasi selle juurde, mida teema kasutab.

Oma raadiuse valimiseks jää valiku _Teema_ juurde (`omarchy hyprland corners theme`), sest Ümarad ja Teravad laaditakse pärast sinu seadistust ja kirjutavad selle üle. Seejärel võta ümardamisel kommentaar maha failis `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Eemalda aknavahed

Sülearvutiekraanidel eelistavad mõned inimesed mitte raisata ühtegi pikslit aknavahedele (või isegi ülemisele ribale, mille saab `Super + Shift + Space` abil välja lülitada). Lülita kõik vahed ja äärised välja Omarchy menüüs valikuga _Välimus > Aknad > Vahed välja_ või klahvidega `Super + Shift + Backspace`. Need jäävad väljalülitatuks, kuni need uuesti sisse lülitad.

### Tee asjad paremini nähtavaks

Omarchyl on käputäis sätteid juhuks, kui ekraani on raske lugeda või see on liiga kirju:

- **Suumi kogu ekraani.** `Super + Ctrl + Z` suumib sisse sinna, kus kursor asub, ja vaade liigub kursoriga kaasa. Vajuta uuesti, et veel rohkem suumida, ja `Super + Ctrl + Alt + Z`, et täielikult tagasi välja suumida.
- **Suurem tekst kõikjal.** Ülemisel ribal oleval kuvapaneelil on teksti suuruse säte, mis skaleerib teksti Omarchy enda menüüdes ja paneelides, rakendustes ja terminalides, ilma kõike muud suuremaks tegemata. `omarchy display text size 16` teeb seda terminalist ja `omarchy display text size reset` taastab algse.
- **Kõik suuremaks.** `Super + /` suurendab ekraani skaleerimist sammhaaval ja `Super + Alt + /` vähendab seda. Vt [monitorid](34-monitors.md).
- **Liikumiseta.** _Välimus > Animatsioonid välja_ Omarchy menüüs lülitab välja animatsioonid, hägususe ja varjud.
- **Läbipaistmatud aknad.** _Välimus > Aknad > Läbipaistvus > Läbipaistmatu_ ei lase millelgi läbi paista selle tagant, mida loed.
- **Dikteerimine tippimise asemel.** Hoia all `Right Alt` ja räägi. Vt [dikteerimine](15-text-extraction-dictation.md).

Omarchyga ei tule kaasa ekraanilugejat, ekraaniklaviatuuri ega kleepuvaid klahve.

### Keel ja piirkond

Omarchy räägib 50 keelt, sama valik nagu omarchy.org, ja vaikekeel on inglise keel. Vahetamiseks ava Omarchy menüü ja mine valikule _Seadistus > Piirkond > Keel_ või käivita terminalis `omarchy language <code>` (`omarchy language list` näitab koode). Menüü, töölaud ja Omarchy enda teavitused vahetavad keelt kohe ning iga pärast seda avatud rakendus järgib seda samuti. Juba avatud rakendused vahetavad keelt, kui need taaskäivitad.

![Omarchy menüü, mis vahetab inglise, katalaani, kreeka, poola ja singali keele vahel](images/language-menu.webp)

Et keel alles jätta, aga kirjutada kuupäevi, kellaaegu, numbreid, raha, ühikuid ja paberiformaate nii, nagu teises piirkonnas tehakse (näiteks inglise keel Euroopa kuupäevade ja 24-tunnise kellaga), vali piirkond jaotises _Seadistus > Piirkond > Vormingud_, kus iga valiku juures on näidis, või käivita `omarchy region formats <code>` (`omarchy region formats list` näitab koode). _Sama nagu keel_ taastab keele enda vormingud. Nagu keelevahetus, jõuab see rakendusteni, mille pärast seda avad.

Omarchy on saadaval kahes väljaandes. Hiina väljaandes on Omarchy Hiina peegelserverid (serverid, kust värskendusi alla laaditakse) ning rakendused, mis töötavad Mandri-Hiinas blokeeritud rakenduste asemel, koos nende kiirklahvidega. Globaalne väljaanne on kõik muu. Installer valib Hiina väljaande Mandri-Hiina ajavööndi põhjal.

Vahetamiseks vali _Seadistus > Piirkond > Väljaanne_ alt _Hiina_ või _Globaalne_ või käivita `omarchy region set cn` või `omarchy region set global`. See lisab väljaande rakendused ja kiirklahvid ning värskendab süsteemi kohe selle peegelserveritest; arendustööriistad, nagu npm, pip ja Go, järgivad seda pärast järgmist taaskäivitust.
