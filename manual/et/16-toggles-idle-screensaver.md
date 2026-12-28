# Lülitid, jõudeolek ja ekraanisäästja

Palju sellest, mida sa iga päev muudad, ei ole õieti seade. See on režiim, mille sa lülitad tunniks ajaks sisse ja siis jälle välja: öövalgus, kui töötad hilja, mitte segada, kui esitled, ärkvel püsimine, kui midagi vaatad. Omarchy nimetab neid lülititeks ja need kõik töötavad ühtemoodi: kiirklahv, menüü kirje ja käsk tabavad kõik ühte ja sama lülitit.

See peatükk käsitleb ka seda, mis juhtub, kui sa eemale astud: ekraanisäästjat, jõudeoleku lukustust ja lukustusekraani.

### Lülitite menüü

`Super + Ctrl + O` avab otse _Käivita > Lülita_ või saad sinna liikuda Omarchy menüüst (`Super + Space`). Lülitid töölaua väljanägemise jaoks asuvad selle kõrval, jaotises _Välimus_.

Terminalist on samad lülitid `omarchy toggle <thing>`. Käivita `omarchy toggle` omaette, et näha kogu rühma.

| Lüliti | Kiirklahv | Käsk |
| ------ | ------ | ------- |
| Öövalgus | — | `omarchy toggle nightlight` |
| Vaigista teavitused | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Püsi ärkvel (jõudeoleku lukustust ei ole) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Krahhi jäädvustamine | — | `omarchy toggle crash-capture` |
| Ekraanisäästja | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) teema sünkroonimine | — | `omarchy toggle theme sync` |
| Ülemine riba | `Super + Shift + Space` | `omarchy toggle bar` |
| Täisekraan töölaud (riba ja vahedeta) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animatsioonid, hägustamine ja varjud | — | `omarchy toggle animations` |
| Puuteplaat | `Touchpad Toggle` klahv | `omarchy device touchpad` |
| Puuteekraan | — | `omarchy device touchscreen` |
| Peatamine | — | `omarchy toggle suspend` |
| Hübriid-GPU | — | `omarchy device gpu hybrid` |

Puuteplaadi, puuteekraani ja hübriid-GPU lülitid asuvad jaotises _Käivita > Riistvara_ (`Super + Ctrl + H`), mitte jaotises Lülita, sest need ilmuvad ainult siis, kui sul see riistvara tegelikult olemas on. Puuteplaat või puuteekraan, mille sa välja lülitad, jääb välja ka pärast taaskäivitust.

_Välimus_ sisaldab ülemist riba (jaotises _Menüüriba_) ja animatsioone ning lisaks mõnda asja, mis ei ole `omarchy toggle` käsud, aga käituvad samamoodi: aku protsent ülemisel ribal, tööruumide vaikepaigutus ning jaotises _Aknad_ akende vahed (`Super + Shift + Backspace`) ja 1 akna ruudukujuline kuvasuhe (`Super + Ctrl + Backspace`).

Kui töölaual ei ole joonistamiseks GPU-d ja ta peab selle asemel joonistama CPU-ga, nagu Macidel, mille GPU-d veel ei toetata, enamikus virtuaalmasinates või kui graafikadraiveri laadimine ebaõnnestub, lülitab Omarchy selleks seansiks animatsioonid, hägustamise ja varjud välja ning annab sulle sellest ühe korra teavitusega teada. _Välimus > Animatsioonid sees_ toob need tagasi ja Omarchy jätab selle meelde ka hilisemate seansside jaoks.

Lüliti kontrollimiseks skriptist kasuta käsku `omarchy toggle enabled`, mis vastab oma väljundkoodiga:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Enamik lüliteid on lipufail kaustas `~/.local/state/omarchy/toggles/`. Lipud on nimetatud väljalülitatud oleku järgi (`screensaver-off`, `suspend-off`, `bar-off`), nii et nende olemasolu tähendab, et funktsioon on keelatud.

### Indikaatorid ülemisel ribal

Kui režiim on sees, saad ülemise riba keskel kella kõrval väikese glüüfi. Klõpsa seda, et režiim jälle välja lülitada. Vaata [indikaatoreid](09-the-top-bar.md#indicators), et teada saada, mida igaüks neist tähendab ja kuidas neid alati nähtaval hoida.

### Öövalgus

Öövalgus soojendab ekraani 4000K-ni ja selle uuesti lülitamine paneb selle tagasi 6500K peale. Lülita seda lülitite menüüst (`Super + Ctrl + O`) või käsuga `omarchy toggle nightlight`. Seda juhib programm nimega hyprsunset, mille lüliti käivitab sinu eest, kui see veel ei tööta.

Vaikimisi jääb ekraan puutumata, kuni sa soojust palud. Kui eelistad, et see lülituks kella järgi, ava _Seadistus > Konfiguratsioon > Hyprsunset_ ja asenda profiil ajaprofiiliga:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Seejärel käivita hyprsunset sisselogimisel, lisades `o.launch_on_start("hyprsunset")` faili `~/.config/hypr/autostart.lua`. Lüliti kasutatav 4000K/6500K paar on fikseeritud, nii et _Seadistus > Konfiguratsioon > Hyprsunset_ on ka koht, kuhu minna, kui soovid teistsugust temperatuuri.

### Mitte segada

`Super + Ctrl + Alt + ,` vaigistab teavitused ja läbikriipsutatud kella indikaator asub ülemisel ribal, kuni see sees on. Midagi ei lähe kaduma: vaigistatud teavitused hoitakse kinni ja `Super + Shift + Alt + ,` paneb viimased mõned ekraanile tagasi. Vaata [teavituste vaigistamist](12-notices.md#silencing-notifications), et teada saada, mis ikkagi läbi pääseb.

### Jõudeolek

Kui lõpetad masina kasutamise, käivitub ekraanisäästja kahe ja poole minuti pärast ja ekraan lukustub viie minuti pärast. Ajastused on ülemise taseme `idle` plokk failis `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Mõlemad numbrid on sekundid, mida loetakse hetkest, mil sa jõude jäid, mitte teineteisest. Nii et vaikeseadetega võtab lukustusekraan viie minuti kohal üle, olenemata sellest, kas ekraanisäästja töötas või mitte. Salvesta fail ja kest võtab uued ajastused kohe kasutusele.

Kui jätad ekraanisäästja enne lukustuse tähtaega kõrvale, loetakse seda tegevuseks ja ootel lukustus tühistatakse. Sind ei lukustata välja selle eest, et sa oma masinale pilgu heidad.

Jõudeolekul lukustamise täielikuks peatamiseks lülitab `Super + Ctrl + I` (või `omarchy toggle idle`) ärkvel püsimise sisse ja ülemisele ribale ilmub kohvitassi indikaator. Seda tasub vajutada enne pikka esitlust või ehitust, mida soovid jälgida. Vajuta seda uuesti, et naasta tavarežiimi. `omarchy toggle idle status` prindib praeguse oleku JSON-ina, kui sul on seda skriptist vaja.

See käib lukustamise ja ekraanisäästja, mitte toite kohta. Peatamisel ja talveunel on oma seadistus jaotises [süsteemi unerežiim](37-system-sleep.md).

### Ekraanisäästja

Omarchy ekraanisäästja on ASCII kunst, mis jookseb läbi juhuslike tekstiefektide, üks eksemplar iga monitori kohta. Suvaline klahv, klõps, kerimine või hiire liigutamine sulgeb selle.

Saad selle nõudmisel käivitada jaotisest _Süsteem > Ekraanisäästja_ (`Super + Esc` avab Süsteemi menüü), mis sunnib selle üles isegi siis, kui oled jõudeoleku ekraanisäästja välja lülitanud. Sellel ei ole vaikimisi oma kiirklahvi.

`omarchy toggle screensaver` on see, mis lülitab jõudeoleku oma välja, kui eelistad minna otse töötamisest lukustatuks.

Logo, mille see joonistab, saad ise muuta jaotises _Välimus > Bränding > Ekraanisäästja_. Laadi üles png või svg ja Omarchy teisendab selle ASCII-ks. Vaata [brändingut](42-branding.md).

Seda nimetatakse Terminal Effects ja see on vaikeseade, aga see ei ole ainus. Vali jaotises _Välimus > Ekraanisäästja_ alt _Medusa_, et näha läbipaistvaid meduuse, kes ujuvad valguse poole sinu teema värvides. Ühe valimine näitab seda kohe.

Loendi all olev _Paigalda_ lisab ühe git-hoidlast (`omarchy screensaver install <url>`) ning _Uuenda_ ja _Eemalda_ ilmuvad, kui sul on mõni oma olemas. Või lase oma agendil teha üks nullist: küsi lendavaid röstreid, tähevälja või mida iganes sa heldimusega mäletad, ja omarchy-make-screensaver oskus viib selle sealt edasi. Kellegi teise tehtud ekraanisäästja on kood, mis töötab sinu masinas, nagu [plugin](46-shell-plugins.md), nii et paigalda ainult inimestelt, keda sa usaldad. Masinas, millel ei ole joonistamiseks GPU-d, nagu enamik virtuaalmasinaid, näitab Omarchy Terminal Effects, ükskõik mille sa valisid.

### Lukustusekraan

`Super + Ctrl + L` lukustab masina. See käivitab Omarchy kestast lukustusekraani, tühjendab ekraani, lähtestab klaviatuuripaigutuse esimesele, et sa ei kirjutaks oma parooli vales tähestikus, ja kui see sul töötab, lukustab väljaminekul 1Passwordi.

Lukustusekraan võtab parooli ja see võtab ka sõrmejälje, kui oled selle seadistanud. Seda ja teisi autentimisviise käsitletakse jaotises [riistvaraline autentimine](38-hardware-authentication.md).

`omarchy lock screen layout` valib, kuidas see välja näeb: `field` ainult paroolivälja jaoks, `clock` selle kohal oleva suure kella jaoks, `corner` nurgas oleva väikese kella jaoks või `splash` sama ekraani jaoks, mis avab sinu ketta lukust. `omarchy lock screen blur off` jätab taustapildi teravaks ja `omarchy-shell lock preview` näitab tulemust ilma lukustamata. Mõnel teemal on oma lukustusekraan kaasas ja sinu oma on tagasi, kui lülitud järgmisele teemale.
