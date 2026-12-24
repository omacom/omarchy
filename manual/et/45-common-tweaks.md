# Levinud kohandused

Need on väikesed muudatused, mida inimesed Omarchy välimuse juures kõige sagedamini teevad. Kust leiad seadistusfailid ja kuidas need toimivad, vaata jaotisest [seadistusfailid](44-dotfiles.md).

Mõnikord peab süsteemivärskendus taastama seadistuse selle algseisundisse. Kui see juhtub, ei lähe sinu muudatused kaduma, vaid paigutatakse originaali kõrvale `.bak.<timestamp>` faili.

Kui midagi nässu keerad, saad üksiku seadistuse taastada Omarchy menüüs valiku _Update > Config_ kaudu (`Super + Space`). Kui sa *tõesti* kõik nässu keerad, vaata jaotist [vaikeseadete taastamine](44-dotfiles.md#resetting-to-the-defaults).

### Näita kõiki salveikoone kogu aeg

Vaikimisi on salveikoonid, nagu Dropbox, 1Password või Steam, peidetud ülaribal oleva salve laiendamise noole taha, mis näitab neid, kui kursoriga selle kohale liigud. Kui soovid, et need oleksid kogu aeg nähtaval, paremklõpsa laiendamise noolt, et avada salveikoonide haldur, ja kinnita seejärel ikoonid, mida soovid nähtaval hoida. Võid ka peita need, mida sa kunagi näha ei taha.

### Ümarad aknanurgad

Omarchy vaikekujunduses on kandilised nurgad, aga kui soovid seda veidi pehmendada, vali Omarchy menüüs _Appearance > Windows > Window Corners > Rounded Corners_ või käivita `omarchy hyprland corners rounded`. _Theme Corners_ läheb tagasi selle juurde, mida teema kasutab.

Oma raadiuse valimiseks jää _Theme Corners_ (`omarchy hyprland corners theme`) juurde, sest Rounded ja Sharp laaditakse pärast sinu seadistust ja kirjutavad selle üle. Seejärel võta `~/.config/hypr/looknfeel.lua` failis ümarduse juurest kommentaar maha:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Eemalda aknavahed

Sülearvutiekraanidel eelistavad mõned inimesed mitte raisata ühtegi pikslit aknavahedele (ega isegi ülaribale, mille saad `Super + Shift + Space` abil välja lülitada). Lülita kõik vahed ja äärised välja Omarchy menüüs valikuga _Appearance > Windows > Window Gaps Off_ või `Super + Shift + Backspace` abil. Need jäävad välja lülitatuks, kuni need jälle sisse lülitad.

### Asjade paremini nähtavaks tegemine

Omarchyl on käputäis sätteid juhuks, kui ekraan on raskesti loetav või liiga kirju:

- **Suumi kogu ekraani.** `Super + Ctrl + Z` suumib sinna, kus kursor asub, ja vaade järgib kursorit, kui liigud. Vajuta seda uuesti, et veelgi rohkem suumida, ja `Super + Ctrl + Alt + Z`, et täielikult tagasi välja suumida.
- **Suurem tekst kõikjal.** Ülaribal oleval kuvapaneelil on teksti suuruse säte, mis skaleerib teksti Omarchy enda menüüdes ja paneelides, rakendustes ja terminalides, ilma kõike muud suuremaks tegemata. Terminalist teeb seda `omarchy display text size 16` ja `omarchy display text size reset` läheb tagasi.
- **Suurem kõik.** `Super + /` suurendab kuva skaleeringut ühe astme võrra ja `Super + Alt + /` vähendab seda ühe astme võrra. Vaata jaotist [monitorid](34-monitors.md).
- **Ei mingit liikumist.** Omarchy menüüs _Appearance > Animations Off_ lülitab välja animatsioonid, hägustuse ja varjud.
- **Läbipaistmatud aknad.** _Appearance > Windows > Window Opacity > Opaque Windows_ takistab millegi läbikumamist selle tagant, mida sa loed.
- **Dikteerimine tippimise asemel.** Hoia all `Right Alt` ja räägi. Vaata jaotist [dikteerimine](15-text-extraction-dictation.md).

Omarchyga ei ole kaasas ekraanilugejat, ekraaniklaviatuuri ega kleepklahve.
