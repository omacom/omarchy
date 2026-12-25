# Lülitid, tegevusetus ja ekraanisäästja

Palju sellest, mida sa päevast päeva muudad, ei ole tegelikult säte. See on režiim, mille sa lülitad tunniks sisse ja seejärel jälle välja: öövalgus, kui töötad hilja, ära sega, kui esitled, püsi ärkvel, kui midagi vaatad. Omarchy nimetab neid lülititeks ja need kõik töötavad ühtemoodi: kiirklahv, menüükirje ja käsk tabavad kõik üht ja sama lülitit.

Selles peatükis on ka see, mis juhtub, kui eemale astud: ekraanisäästja, tegevusetuse lukustus ja lukustuskuva.

### Lülitite menüü

`Super + Ctrl + O` avab otse _Trigger > Toggle_ või saad sinna jõuda Omarchy menüü kaudu (`Super + Space`). Lülitid selle kohta, kuidas töölaud välja näeb, asuvad selle kõrval _Appearance_ all.

Terminalist on samad lülitid `omarchy toggle <thing>`. Käivita `omarchy toggle` üksinda, et näha kogu rühma.

| Lüliti | Kiirklahv | Käsk |
| ------ | ------ | ------- |
| Öövalgus | — | `omarchy toggle nightlight` |
| Teavituste vaigistamine | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Püsi ärkvel (tegevusetuse lukustust ei ole) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Krahhi jäädvustamine | — | `omarchy toggle crash-capture` |
| Ekraanisäästja | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) teema sünkroonimine | — | `omarchy toggle theme sync` |
| Ülemine riba | `Super + Shift + Space` | `omarchy toggle bar` |
| Täisekraan töölaud (riba ei ole, vahesid ei ole) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animatsioonid, hägustamine ja varjud | — | `omarchy toggle animations` |
| Puuteplaat | `Touchpad Toggle` klahv | `omarchy device touchpad` |
| Puuteekraan | — | `omarchy device touchscreen` |
| Peatamine | — | `omarchy toggle suspend` |
| Hübriid-GPU | — | `omarchy device gpu hybrid` |

Puuteplaadi, puuteekraani ja hübriid-GPU lülitid asuvad _Trigger > Hardware_ (`Super + Ctrl + H`) all, mitte Toggle all, sest need ilmuvad ainult siis, kui sul see riistvara tegelikult olemas on. Puuteplaat või puuteekraan, mille välja lülitad, jääb välja ka pärast taaskäivitust.

_Appearance_ all on ülemine riba (_Menu Bar_ all) ja animatsioonid, lisaks mõned asjad, mis ei ole `omarchy toggle` käsud, aga käituvad samamoodi: aku protsent ülemisel ribal, tööalade vaikepaigutus ja _Windows_ all aknavahed (`Super + Shift + Backspace`) ja 1-akna ruudukujuline kuvasuhe (`Super + Ctrl + Backspace`).

Kui töölaual ei ole GPU-d, millega joonistada, ja see peab joonistama CPU peal, nagu Macidel, mille GPU-d veel ei toetata, enamikus virtuaalmasinates või kui graafikadraiver ei laadi, lülitab Omarchy selleks seansiks animatsioonid, hägustamise ja varjud välja ning annab sellest ühe teavitusega teada. _Appearance > Animations On_ toob need tagasi ja Omarchy jätab selle meelde ka hilisemateks seanssideks.

Lüliti kontrollimiseks skriptist kasuta `omarchy toggle enabled`, mis vastab oma väljundkoodiga:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Enamik lüliteid on lipufail kaustas `~/.local/state/omarchy/toggles/`. Lipud on nimetatud väljalülitatud oleku järgi (`screensaver-off`, `suspend-off`, `bar-off`), nii et nende olemasolu tähendab, et funktsioon on keelatud.

### Indikaatorid ülemisel ribal

Kui režiim on sees, saad ülemise riba keskele kella kõrvale väikese kujutise. Klõpsa seda, et režiim jälle välja lülitada. Vaata [indikaatorid](09-the-top-bar.md#indicators), et teada saada, mida igaüks tähendab ja kuidas neid alati nähtaval hoida.

### Öövalgus

Öövalgus soojendab ekraani 4000K peale ja selle uuesti lülitamine paneb selle tagasi 6500K peale. Lülita seda lülitite menüüst (`Super + Ctrl + O`) või käsuga `omarchy toggle nightlight`. Seda juhib programm nimega hyprsunset, mille lüliti käivitab sinu eest, kui see juba ei tööta.

Vaikimisi jääb ekraan puutumata, kuni soojust palud. Kui eelistad, et see lülitub kella järgi, ava _Setup > Config > Hyprsunset_ ja asenda profiil ajaprofiiliga:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Seejärel käivita hyprsunset sisselogimisel, lisades `o.launch_on_start("hyprsunset")` faili `~/.config/hypr/autostart.lua`. Lüliti kasutatav 4000K/6500K paar on fikseeritud, nii et _Setup > Config > Hyprsunset_ on ka koht, kuhu lähed, kui tahad teistsugust temperatuuri.

### Ära sega

`Super + Ctrl + Alt + ,` vaigistab teavitused ja ülemisel ribal istub selle töötamise ajal läbikriipsutatud kellukese indikaator. Midagi ei lähe kaotsi: vaigistatud teavitused hoitakse kinni ja `Super + Shift + Alt + ,` paneb viimased paar ekraanile tagasi. Vaata [teavituste vaigistamine](12-notices.md#silencing-notifications), et teada saada, mis ikka läbi pääseb.

### Tegevusetus

Kui lõpetad masina kasutamise, käivitub ekraanisäästja kahe ja poole minuti pärast ja ekraan lukustub viie minuti pärast. Ajad on ülemise taseme `idle` plokk failis `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Mõlemad numbrid on sekundid, mida loetakse hetkest, mil jäid tegevusetuks, mitte teineteisest. Nii et vaikeseadetega võtab lukustuskuva viie minuti kohal üle, olenemata sellest, kas ekraanisäästja töötas või mitte. Salvesta fail ja kest võtab uued ajad kohe kasutusele.

Kui lükkad ekraanisäästja enne lukustuse tähtaega kõrvale, loetakse see aktiivsuseks ja ootel lukustus tühistatakse. Sind ei lukustata välja selle eest, et masinale pilgu heidad.

Tegevusetuse lukustuse täielikuks peatamiseks lülitab `Super + Ctrl + I` (või `omarchy toggle idle`) ärkvel püsimise sisse ja ülemisele ribale ilmub kohvitassi indikaator. Seda tasub vajutada enne pikka esitlust või koostamist, mida vaadata tahad. Vajuta seda uuesti, et normaalsuse juurde naasta. `omarchy toggle idle status` prindib praeguse oleku JSON-ina, kui sul seda skriptist vaja on.

See puudutab lukustamist ja ekraanisäästjat, mitte toidet. Peatamisel ja talveunel on oma seadistus jaotises [süsteemi unerežiim](37-system-sleep.md).

### Ekraanisäästja

Omarchy ekraanisäästja on ASCII kunst, mis jookseb läbi juhuslike tekstiefektide, üks eksemplar iga monitori kohta. Iga klahv, klõps, kerimine või hiireliigutus sulgeb selle.

Saad selle nõudmisel käivitada jaotisest _System > Screensaver_ (`Super + Esc` avab System menüü), mis sunnib selle üles isegi siis, kui oled tegevusetuse ekraanisäästja välja lülitanud. Sellel ei ole vaikimisi oma kiirklahvi.

`omarchy toggle screensaver` lülitab tegevusetuse oma välja, kui eelistad minna otse töötamisest lukustatuks.

Logo, mille see joonistab, saad ise muuta jaotises _Appearance > Branding > Screensaver_. Laadi üles png või svg ja Omarchy teisendab selle ASCII-ks. Vaata [bränding](42-branding.md).

Seda ühte nimetatakse Terminal Effects ja see on vaikevalik, aga see ei ole ainus. Vali _Medusa_ jaotises _Appearance > Screensaver_, et näha läbipaistvaid meduuse sinu teema värvides valguse poole ujumas. Ühe valimine näitab seda kohe.

Loendi all olev _Install_ lisab ühe git-hoidlast (`omarchy screensaver install <url>`) ning _Update_ ja _Remove_ ilmuvad, kui sul on mõned enda omad. Või lase oma agendil üks nullist teha: küsi lendavaid röstreid, tähevälja või mida iganes hea mälestusega meenutad, ja omarchy-make-screensaver oskus viib selle sealt edasi. Kellegi teise tehtud ekraanisäästja on kood, mis töötab sinu masinas, nagu [pistikprogramm](46-shell-plugins.md), nii et paigalda ainult inimestelt, keda usaldad. Masinal, millel ei ole GPU-d, millega joonistada, nagu enamik virtuaalmasinaid, näitab Omarchy Terminal Effects, ükskõik mille valisid.

### Lukustuskuva

`Super + Ctrl + L` lukustab masina. See käivitab Omarchy kestast lukustuskuva, tumendab ekraani, lähtestab klaviatuuripaigutuse esimesele, et sa ei kirjutaks oma parooli vales tähestikus, ja kui see sul töötab, lukustab lahkudes 1Password.

Lukustuskuva võtab vastu parooli ja see võtab vastu ka sõrmejälje, kui oled selle seadistanud. Seda ja teisi autentimisviise käsitletakse jaotises [riistvaraline autentimine](38-hardware-authentication.md).
