# Lülitid, tegevusetus ja ekraanisäästja

Palju sellest, mida sa iga päev muudad, ei ole tegelikult säte. See on režiim, mille lülitad tunniks ajaks sisse ja siis jälle välja: öövalgus, kui töötad hilja, mitte segada, kui esitled, ärkvel püsimine, kui midagi vaatad. Omarchy nimetab neid lülititeks ja need kõik töötavad ühtemoodi — kiirklahv, menüüvalik ja käsk tabavad kõik sama lülitit.

### Lülitite menüü

`Super + Ctrl + O` avab otse _Trigger > Toggle_ või saad sinna minna Omarchy menüüst (`Super + Space`). Kõik selles loendis on lülitid, mida saad ümber lülitada mõtlemata, kus olek elab. Lülitid selle kohta, kuidas töölaud välja näeb, asuvad selle kõrval jaotuses _Appearance_.

Terminalist on samad lülitid `omarchy toggle <thing>`. Käivita `omarchy toggle` üksi, et näha kogu rühma.

| Lüliti | Kiirklahv | Käsk |
| ------ | ------ | ------- |
| Öövalgus | — | `omarchy toggle nightlight` |
| Vaigista teated | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Püsi ärkvel (tegevusetusel ei lukustata) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Krahhi jäädvustamine | — | `omarchy toggle crash-capture` |
| Ekraanisäästja | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) teema sünkroonimine | — | `omarchy toggle theme sync` |
| Menüüriba | `Super + Shift + Space` | `omarchy toggle bar` |
| Täisekraan töölaud (riba ja vahedeta) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animatsioonid, hägustamine ja varjud | — | `omarchy toggle animations` |
| Puuteplaat | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Puuteekraan | — | `omarchy device touchscreen` |
| Töö peatamine | — | `omarchy toggle suspend` |
| Hübriid-GPU | — | `omarchy device gpu hybrid` |

Puuteplaadi, puuteekraani ja hübriid-GPU lülitid asuvad jaotuses _Trigger > Hardware_ (`Super + Ctrl + H`), mitte jaotuses Toggle, kuna need ilmuvad ainult siis, kui sul on see riistvara tegelikult olemas. Puuteplaadi ja puuteekraani lülitid elavad Hyprlandi taaslaadimise üle — keelatud seadme nimi salvestatakse väikesesse olekufaili, mida Hyprland loeb käivitamisel, et see uuesti keelata.

_Appearance_ hoiab menüüriba ja animatsioone ning mõnda asja, mis ei ole `omarchy toggle` käsud, aga käituvad samamoodi: aku protsent ribal, tööruumide vaikepaigutus ning jaotuses _Windows_ aknavahed (`Super + Shift + Backspace`) ja 1 akna ruudukujuline kuvasuhe (`Super + Ctrl + Backspace`).

Kui Hyprlandil ei ole GPU-d, millega joonistada, ja see renderdab hoopis CPU-ga (llvmpipe), nagu Macidel, mille GPU-d veel ei toetata, enamikus virtuaalmasinates või kui graafikadraiver ei laadi, lülitab Omarchy selleks seansiks animatsioonid, hägustamise ja varjud välja ning ütleb sulle seda ühe teatega. _Appearance > Animations On_ toob need tagasi ja Omarchy jätab selle meelde ka hilisemateks seanssideks.

Enamik neist on lihtsalt lipufail kaustas `~/.local/state/omarchy/toggles/`. Kui tahad skriptis ühe järgi hargneda, annab `omarchy-toggle-enabled` sulle väljumiskoodi, selle asemel et sind otsima saata:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Lipud on nimetatud väljalülitatud oleku järgi — `screensaver-off`, `suspend-off`, `bar-off` — nii et nende olemasolu tähendab, et funktsioon on keelatud.

### Indikaatorid ribal

Kui režiim on sees, saad väikese glüüfi ülemise riba keskele kella kõrvale. See on indikaatorite vidin ja see kannab ekraanisalvestust, ootel meeldetuletusi, öövalgust, mitte segada režiimi ja ärkvel püsimist, lisaks hoiatusi, kui paroolideta sudo või paroolideta sisselogimine on sees või keegi on kaugseansiga ühendatud.

Mitteaktiivsed indikaatorid on peidetud. Hõlju täpselt aktiivsete kõrval, kus peidetud asuksid, ja need ilmuvad tuhmilt nähtavale, nii et saad ühele klõpsata, et see sisse lülitada, ilma selle kiirklahvi teadmata. Aktiivsele klõpsamine lülitab selle uuesti välja. Kui tahaksid neid kõiki kogu aeg näha, määra `alwaysShow` väärtuseks `true` kirjel `omarchy.indicators` failis `~/.config/omarchy/shell.json` — vaata [ülemine riba](05-the-top-bar.md), et teada saada, kuidas riba vidinaid konfigureeritakse.

### Öövalgus

Öövalgus soojendab ekraani 4000K-ni ja selle uuesti lülitamine paneb selle tagasi 6500K peale. Lülita seda lülitite menüüst (`Super + Ctrl + O`) või käsuga `omarchy toggle nightlight`. Seda juhib hyprsunset, mille lüliti käivitab sinu eest, kui see juba ei tööta.

Vaikimisi ei tee hyprsunset sinu ekraaniga üldse midagi. `~/.config/hypr/hyprsunset.conf` tarnitakse identiteediprofiiliga just selleks, et ekraan jääks puutumata, kuni soojust palud. Kui eelistaksid, et see lülituks kella järgi, asenda see ajaprofiiliga:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Seejärel käivita hyprsunset sisselogimisel, lisades `o.launch_on_start("hyprsunset")` faili `~/.config/hypr/autostart.lua`. Lüliti kasutatav 4000K/6500K paar on fikseeritud, nii et konfiguratsioonifail on koht, kuhu minna, kui tahad teistsugust temperatuuri.

### Mitte segada

`Super + Ctrl + Alt + ,` vaigistab teated. Kuni see on sees, ei hüppa ühtegi hüpikteadet üles ja läbikriipsutatud kellukese indikaator istub ribal, et sulle meelde tuletada, miks töölaud on vaikseks jäänud.

Midagi ei lähe siiski kaotsi. Vaigistatud teated hoitakse tagasi: pane viimased paarid uuesti ekraanile klahvidega `Super + Shift + Alt + ,`. Ülejäänu kohta vaata [teated](10-notices.md).

Kolm liiki sõnumeid pääsevad siiski läbi: Omarchy enda kinnitavad hüpikud millegi kohta, mida just tegid ("Theme changed", "Screenshot saved"), käsurealt saadetud kriitilised hoiatused ja kinnituskoodid. Vestlusrakendused, mis märgivad kõik kriitiliseks, et end sinu ette sundida, ei kvalifitseeru.

### Tegevusetus

Omarchy kest omab tegevusetuse käitumist ja ajastused on ülemise taseme `idle` plokk failis `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Mõlemad numbrid on sekundid, mida loetakse hetkest, mil jäid tegevusetuks — mitte teineteisest. Nii et vaikeväärtustega tuleb ekraanisäästja üles kahe ja poole minuti pärast ja lukustuskuva võtab üle viie minuti kohal, olenemata sellest, kas ekraanisäästja töötas või mitte. Salvesta fail ja kest võtab uued ajastused kohe üles.

Kui jätad ekraanisäästja enne lukustustähtaega kõrvale, loetakse see tegevuseks ja ootel lukustus tühistatakse. Sa ei jää lukku selle eest, et oma masinale pilku heidad.

Tegevusetusel lukustamise täielikuks peatamiseks lülitab `Super + Ctrl + I` — või `omarchy toggle idle` — ärkvel püsimise sisse ja kohvitassi indikaator ilmub ribale. See on see, mida vajutada enne pikka esitlust või ehitusprotsessi, mida tahad vaadata. Vajuta uuesti, et normaalsuse juurde tagasi minna. `omarchy toggle idle status` prindib praeguse oleku JSON-ina, kui sul on seda skriptist vaja.

See käib lukustamise ja ekraanisäästja kohta, mitte toite kohta. Peatamisel ja talveunel on oma seadistus jaotuses [süsteemi unerežiim](36-system-sleep.md).

### Ekraanisäästja

Omarchy ekraanisäästja on ASCII kunst, mis jookseb läbi juhuslike tekstiefektide, üks eksemplar iga monitori kohta. Iga klahv või hiire liigutus väljub sellest.

Saad selle nõudmisel käivitada jaotisest _System > Screensaver_ (`Super + Esc`), mis sunnib selle üles isegi siis, kui oled tegevusetuse ekraanisäästja välja lülitanud. Vaikimisi ei ole sellele kiirklahvi seotud.

`omarchy toggle screensaver` on see, mis lülitab tegevusetuse oma välja, kui eelistaksid minna otse töötamisest lukustatuks. Iga klahv, klõps, kerimine või hiire liigutus sulgeb selle.

Logo, mida see joonistab, on sinu muuta jaotuses _Appearance > Branding > Screensaver_. Laadi üles png või svg ja Omarchy teisendab selle ASCII-ks. Vaata [bränding](41-branding.md).

### Lukustuskuva

`Super + Ctrl + L` lukustab masina. See käivitab Omarchy kesta lukustuskuva, tumestab ekraani, lähtestab klaviatuuripaigutuse esimesele, et sa ei kirjutaks oma parooli vales tähestikus, ja — kui sul see töötab — lukustab 1Password väljumisel.

Lukustuskuva võtab parooli ja võtab ka sõrmejälje, kui oled selle seadistanud. See ja muud autentimisviisid on kaetud jaotuses [riistvaraline autentimine](37-hardware-authentication.md).
