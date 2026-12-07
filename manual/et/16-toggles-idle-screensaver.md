# Lülitid, tegevusetus ja ekraanisäästja

Palju sellest, mida sa iga päev muudad, ei ole tegelikult seade. See on režiim, mille lülitad tunniks sisse ja siis jälle välja: öövalgus, kui töötad hilja, ära sega, kui esitled, püsi ärkvel, kui midagi vaatad. Omarchy nimetab neid lülititeks ja need kõik töötavad samamoodi: kiirklahv, menüüvalik ja käsk tabavad kõik üht ja sama lülitit.

See peatükk käsitleb ka seda, mis juhtub, kui eemale astud: ekraanisäästjat, tegevusetuse lukustust ja lukustuskuva.

### Lülitite menüü

`Super + Ctrl + O` avab otse _Trigger > Toggle_ või saad sinna kõndida Omarchy menüüst (`Super + Space`). Lülitid selle kohta, kuidas töölaud välja näeb, asuvad selle kõrval jaotises _Appearance_.

Terminalist on samad lülitid `omarchy toggle <thing>`. Käivita `omarchy toggle` üksinda, et näha kogu rühma.

| Lüliti | Kiirklahv | Käsk |
| ------ | ------ | ------- |
| Öövalgus | — | `omarchy toggle nightlight` |
| Vaigista teavitused | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Püsi ärkvel (tegevusetuse lukustust ei ole) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Krahhide jäädvustamine | — | `omarchy toggle crash-capture` |
| Ekraanisäästja | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) teema sünkroonimine | — | `omarchy toggle theme sync` |
| Ülemine riba | `Super + Shift + Space` | `omarchy toggle bar` |
| Täisekraan töölaud (riba ei ole, vahesid ei ole) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animatsioonid, hägusus ja varjud | — | `omarchy toggle animations` |
| Puuteplaat | `Touchpad Toggle` klahv | `omarchy device touchpad` |
| Puuteekraan | — | `omarchy device touchscreen` |
| Peatamine | — | `omarchy toggle suspend` |
| Hübriid-GPU | — | `omarchy device gpu hybrid` |

Puuteplaadi, puuteekraani ja hübriid-GPU lülitid asuvad jaotises _Trigger > Hardware_ (`Super + Ctrl + H`), mitte jaotises Toggle, sest need ilmuvad ainult siis, kui sul selline riistvara tegelikult olemas on. Puuteplaat või puuteekraan, mille välja lülitad, jääb välja ka pärast taaskäivitust.

_Appearance_ sisaldab ülemist riba (jaotises _Menu Bar_) ja animatsioone ning lisaks mõnda asja, mis ei ole `omarchy toggle` käsud, aga käituvad samamoodi: aku protsent ülemisel ribal, tööruumide vaikepaigutus ning jaotises _Windows_ aknavahesid (`Super + Shift + Backspace`) ja 1 akna ruudukujulist kuvasuhet (`Super + Ctrl + Backspace`).

Kui töölaual ei ole GPU-d, millega joonistada, ja see peab selle asemel CPU-ga joonistama, nagu Macidel, mille GPU-d veel ei toetata, enamikus virtuaalmasinates või siis, kui graafikadraiver ei laadi, lülitab Omarchy selleks seansiks animatsioonid, hägususe ja varjud välja ning annab sulle sellest ühe korra teavitusega teada. _Appearance > Animations On_ toob need tagasi ja Omarchy jätab selle meelde ka hilisemateks seanssideks.

Lüliti kontrollimiseks skriptist kasuta käsku `omarchy toggle enabled`, mis vastab oma väljundkoodiga:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Enamik lüliteid on lipufail kaustas `~/.local/state/omarchy/toggles/`. Lipud on nimetatud väljalülitatud oleku järgi (`screensaver-off`, `suspend-off`, `bar-off`), nii et nende olemasolu tähendab, et funktsioon on keelatud.

### Indikaatorid ülemisel ribal

Kui režiim on sees, saad ülemise riba keskele kella kõrvale väikese glüüfi. Klõpsa seda, et režiim jälle välja lülitada. Vaata [indikaatorid](09-the-top-bar.md#indicators), et teada saada, mida igaüks neist tähendab ja kuidas neid alati nähtaval hoida.

### Öövalgus

Öövalgus soojendab ekraani 4000K-ni ja selle uuesti lülitamine paneb selle tagasi 6500K peale. Lülita seda lülitite menüüst (`Super + Ctrl + O`) või käsuga `omarchy toggle nightlight`. Seda juhib programm nimega hyprsunset, mille lüliti käivitab sinu eest, kui see veel ei tööta.

Vaikimisi jääb ekraan puutumata, kuni soojust palud. Kui eelistad, et see lülituks kella järgi, ava _Setup > Config > Hyprsunset_ ja asenda profiil ajaprofiiliga:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Seejärel käivita hyprsunset sisselogimisel, lisades `o.launch_on_start("hyprsunset")` faili `~/.config/hypr/autostart.lua`. Lüliti kasutatav 4000K/6500K paar on fikseeritud, nii et _Setup > Config > Hyprsunset_ on ka koht, kuhu minna, kui soovid teistsugust temperatuuri.

### Ära sega

`Super + Ctrl + Alt + ,` vaigistab teavitused ja seni, kuni see sees on, istub ülemisel ribal läbikriipsutatud kellukese indikaator. Midagi ei lähe kaduma: vaigistatud teavitused hoitakse kinni ja `Super + Shift + Alt + ,` paneb viimased paar tükki ekraanile tagasi. Vaata [teavituste vaigistamine](12-notices.md#silencing-notifications), et teada saada, mis ikka läbi pääseb.

### Tegevusetus

Kui masina kasutamise lõpetad, käivitub ekraanisäästja kahe ja poole minuti järel ja ekraan lukustub viie järel. Ajad on ülemise taseme `idle` plokk failis `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Mõlemad numbrid on sekundid, mida loetakse hetkest, mil tegevusetuks muutusid, mitte teineteisest. Nii et vaikeseadetega võtab lukustuskuva viie minuti kohal üle, olenemata sellest, kas ekraanisäästja töötas või mitte. Salvesta fail ja kest võtab uued ajad kohe kasutusele.

Kui ekraanisäästja enne lukustustähtaega kõrvale heidad, loeb see tegevuseks ja ootel lukustus tühistatakse. Sind ei lukustata välja selle eest, et masinale pilgu heitsid.

Tegevusetusel lukustamise täielikuks peatamiseks lülitab `Super + Ctrl + I` (või `omarchy toggle idle`) sisse ärkvel püsimise ja ülemisele ribale ilmub kohvitassi indikaator. See on see, mida vajutada enne pikka esitlust või buildi, mida vaadata tahad. Vajuta seda uuesti, et normaalsuse juurde tagasi minna. `omarchy toggle idle status` prindib praeguse oleku JSON-ina, kui sul seda skriptist vaja on.

See käib lukustamise ja ekraanisäästja kohta, mitte toite kohta. Peatamisel ja talveunel on oma seadistus jaotises [süsteemi unerežiim](37-system-sleep.md).

### Ekraanisäästja

Omarchy ekraanisäästja on ASCII kunst, mis jookseb läbi juhuslike tekstiefektide, üks eksemplar monitori kohta. Iga klahv, klõps, kerimine või hiireliigutus sulgeb selle.

Saad selle nõudmisel käivitada jaotisest _System > Screensaver_ (`Super + Esc` avab System menüü), mis sunnib selle üles isegi siis, kui oled tegevusetuse ekraanisäästja välja lülitanud. Sellel ei ole vaikimisi oma kiirklahvi.

`omarchy toggle screensaver` on see, mis tegevusetuse oma välja lülitab, kui eelistad minna otse töötamiselt lukustatuks.

Logo, mille see joonistab, saad ise muuta jaotises _Appearance > Branding > Screensaver_. Laadi üles png või svg ja Omarchy teisendab selle ASCII-ks. Vaata [bränding](42-branding.md).

### Lukustuskuva

`Super + Ctrl + L` lukustab masina. See käivitab Omarchy kestast lukustuskuva, tühjendab ekraani, lähtestab klaviatuuripaigutuse esimesele, et sa ei kirjutaks oma parooli vales tähestikus, ja kui see sul töötab, lukustab teel välja minnes 1Password.

Lukustuskuva võtab parooli ja võtab ka sõrmejälje, kui oled selle üles seadnud. Seda ja teisi autentimisviise käsitletakse jaotises [riistvaraline autentimine](38-hardware-authentication.md).
