# Levinud kohandused

Need on väikesed muudatused, mida inimesed Omarchy välimuses kõige sagedamini teevad. Kust leiad konfiguratsioonifailid ja kuidas need töötavad, vaata [konfiguratsioonifailid](44-dotfiles.md).

Aeg-ajalt peab süsteemivärskendus taastama konfiguratsiooni algse seisundi. Kui see juhtub, ei lähe sinu muudatused kaotsi, vaid pannakse originaali kõrvale `.bak.<timestamp>` faili.

Kui midagi tuksi keerad, saad üksiku konfiguratsiooni taastada Omarchy menüüs _Update > Config_ kaudu (`Super + Space`). Kui kõik _tõesti_ tuksi keerad, vaata [vaikeseadete taastamine](44-dotfiles.md#resetting-to-the-defaults).

### Näita kõiki salveikoone kogu aeg

Vaikimisi on salveikoonid, nagu Dropbox, 1Password või Steam, peidetud ülemisel ribal asuva salve laiendamisnoole taha, mis näitab neid, kui selle kohal hõljutad. Kui soovid, et need oleksid kogu aeg nähtaval, paremklõpsa laiendamisnoolt, et avada salveikoonide haldur, seejärel kinnista ikoonid, mida soovid nähtaval hoida. Saad ka peita need, mida sa kunagi näha ei taha.

### Ümarad aknanurgad

Omarchy vaikekujunduses on kandilised nurgad, aga kui soovid seda veidi pehmendada, vali Omarchy menüüs _Appearance > Windows > Corners > Rounded_ või käivita `omarchy hyprland corners rounded`. _Theme_ läheb tagasi selle juurde, mida teema kasutab.

Enda raadiuse valimiseks jää _Theme_ peale (`omarchy hyprland corners theme`), sest Rounded ja Sharp laaditakse pärast sinu konfiguratsiooni ja kirjutavad selle üle. Seejärel eemalda `~/.config/hypr/looknfeel.lua` failis ümaruse seadistuse kommentaar:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Eemalda akende vahed

Sülearvutiekraanidel eelistavad mõned mitte raisata ühtegi pikslit akende vahedele (ega isegi ülemisele ribale, mille saad `Super + Shift + Space` abil välja lülitada). Lülita kõik vahed ja äärised välja Omarchy menüüs _Appearance > Windows > Gaps Off_ kaudu või `Super + Shift + Backspace` abil. Need jäävad välja, kuni need uuesti sisse lülitad.

### Asjade paremini nähtavaks muutmine

Omarchyl on peotäis seadistusi ajaks, kui ekraani on raske lugeda või see on liiga kirju:

- **Suumi kogu ekraani.** `Super + Ctrl + Z` suumib sinna, kus osuti asub, ja vaade järgib osutit, kui seda liigutad. Vajuta uuesti, et veel rohkem suumida, ja `Super + Ctrl + Alt + Z`, et kogu tee tagasi välja suumida.
- **Suurem tekst kõikjal.** Ülemisel ribal oleval kuvapaneelil on teksti suuruse seadistus, mis skaleerib teksti Omarchy enda menüüdes ja paneelides, rakendustes ja terminalides, ilma kõike muud suuremaks tegemata. `omarchy display text size 16` teeb seda terminalist ja `omarchy display text size reset` läheb tagasi.
- **Kõik suuremaks.** `Super + /` suurendab kuvaskaleerimist sammhaaval ja `Super + Alt + /` vähendab seda sammhaaval. Vaata [monitorid](34-monitors.md).
- **Liikumiseta.** _Appearance > Animations Off_ Omarchy menüüs lülitab välja animatsioonid, hägustuse ja varjud.
- **Läbipaistmatud aknad.** _Appearance > Windows > Opacity > Opaque_ ei lase millelgi selle tagant läbi paista, mida sa parasjagu loed.
- **Dikteerimine tippimise asemel.** Hoia `Right Alt` all ja räägi. Vaata [dikteerimine](15-text-extraction-dictation.md).

Omarchy ei sisalda ekraanilugejat, ekraaniklaviatuuri ega kleepklahve.
