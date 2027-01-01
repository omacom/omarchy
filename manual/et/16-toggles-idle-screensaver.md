# Lülitid, tegevusetus ja ekraanisäästja

Palju sellest, mida sa iga päev muudad, ei ole õieti seade. See on režiim, mille sa lülitad tunniks ajaks sisse ja seejärel jälle välja: öövalgus, kui sa töötad hilja, mitte segada, kui sa esitled, ärkvel püsimine, kui sa midagi vaatad. Omarchy nimetab neid lülititeks ja nad kõik töötavad samamoodi: kiirklahv, menüüvalik ja käsk tabavad kõik ühte ja sama lülitit.

See peatükk käsitleb ka seda, mis juhtub, kui sa astud eemale: ekraanisäästjat, tegevusetusel lukustamist ja lukustuskuva.

### Lülitite menüü

`Super + Ctrl + O` avab otse _Trigger > Toggle_, või sa saad sinna kõndida Omarchy menüüst (`Super + Space`). Lülitid selle kohta, kuidas töölaud välja näeb, asuvad selle kõrval jaotises _Appearance_.

Terminalist on samad lülitid `omarchy toggle <thing>`. Käivita `omarchy toggle` omaette, et näha kogu rühma.

| Lüliti | Kiirklahv | Käsk |
| ------ | ------ | ------- |
| Öövalgus | — | `omarchy toggle nightlight` |
| Vaigista teavitused | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Püsi ärkvel (tegevusetusel ei lukustata) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Krahhide jäädvustamine | — | `omarchy toggle crash-capture` |
| Ekraanisäästja | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) teema sünkroonimine | — | `omarchy toggle theme sync` |
| Ülariba | `Super + Shift + Space` | `omarchy toggle bar` |
| Täisekraan töölaud (riba ja vahedeta) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animatsioonid, hägustamine ja varjud | — | `omarchy toggle animations` |
| Puuteplaat | `Touchpad Toggle` klahv | `omarchy device touchpad` |
| Puuteekraan | — | `omarchy device touchscreen` |
| Peatamine | — | `omarchy toggle suspend` |
| Hübriid-GPU | — | `omarchy device gpu hybrid` |

Puuteplaadi, puuteekraani ja hübriid-GPU lülitid asuvad jaotises _Trigger > Hardware_ (`Super + Ctrl + H`), mitte jaotises Toggle, sest need ilmuvad ainult siis, kui sul on see riistvara tegelikult olemas. Välja lülitatud puuteplaat või puuteekraan jääb välja ka pärast taaskäivitust.

_Appearance_ all asuvad ülariba (_Menu Bar_ all) ja animatsioonid, lisaks mõned asjad, mis ei ole `omarchy toggle` käsud, kuid käituvad samamoodi: aku protsent ülaribal, tööruumide vaikepaigutus ning _Windows_ all aknavahed (`Super + Shift + Backspace`) ja ühe akna ruudukujuline kuvasuhe (`Super + Ctrl + Backspace`).

Kui töölaual ei ole joonistamiseks GPU-d ja ta peab joonistama CPU peal, nagu Macidel, mille GPU-d veel ei toetata, enamikus virtuaalmasinates või kui graafikadraiver ei laaditu, lülitab Omarchy selleks seansiks animatsioonid, hägustamise ja varjud välja ning annab sellest üks kord teavitusega teada. _Appearance > Animations On_ toob need tagasi ja Omarchy jätab selle meelde ka hilisemateks seanssideks.

Lüliti kontrollimiseks skriptist kasuta käsku `omarchy toggle enabled`, mis vastab oma väljundkoodiga:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Enamik lüliteid on lipufail kaustas `~/.local/state/omarchy/toggles/`. Lipud on nimetatud väljalülitatud oleku järgi (`screensaver-off`, `suspend-off`, `bar-off`), nii et nende olemasolu tähendab, et funktsioon on keelatud.

### Näidikud ülaribal

Kui režiim on sisse lülitatud, ilmub ülariba keskele kella kõrvale väike glüüf. Klõpsa seda, et režiim uuesti välja lülitada. Vaata [näidikud](09-the-top-bar.md#indicators), et teada saada, mida igaüks neist tähendab ja kuidas neid alati nähtaval hoida.

### Öövalgus

Öövalgus soojendab ekraani 4000K-ni ja selle uuesti lülitamine paneb selle tagasi 6500K peale. Lülita seda lülitite menüüst (`Super + Ctrl + O`) või käsuga `omarchy toggle nightlight`. Seda juhib programm nimega hyprsunset, mille lüliti käivitab sinu eest, kui see veel ei tööta.

Vaikimisi jääb ekraan puutumata, kuni sa soojust küsid. Kui sa eelistad, et see lülituks kella järgi, ava _Setup > Config > Hyprsunset_ ja asenda profiil ajaprofiiliga:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Seejärel käivita hyprsunset sisselogimisel, lisades `o.launch_on_start("hyprsunset")` faili `~/.config/hypr/autostart.lua`. Lüliti kasutatav 4000K/6500K paar on fikseeritud, nii et _Setup > Config > Hyprsunset_ on ka koht, kuhu sa lähed, kui sa tahad teistsugust temperatuuri.

### Mitte segada

`Super + Ctrl + Alt + ,` vaigistab teavitused ja läbikriipsutatud kellukese näidik püsib ülaribal, kuni see on sisse lülitatud. Midagi ei lähe kaotsi: vaigistatud teavitused hoitakse kinni ja `Super + Shift + Alt + ,` toob viimased paar uuesti ekraanile tagasi. Vaata [teavituste vaigistamine](12-notices.md#silencing-notifications), et teada saada, mis ikkagi läbi pääseb.

### Tegevusetus

Kui sa lõpetad masina kasutamise, käivitub ekraanisäästja kahe ja poole minuti pärast ja ekraan lukustub viie minuti pärast. Ajastused on ülemise taseme `idle` plokk failis `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Mõlemad numbrid on sekundid, mida loetakse hetkest, mil sa jäid tegevusetuks, mitte teineteisest. Nii et vaikeseadetega võtab lukustuskuva viie minuti kohal üle, olenemata sellest, kas ekraanisäästja töötas. Salvesta fail ja kest võtab uued ajastused kohe kasutusele.

Kui sa lõpetad ekraanisäästja enne lukustamise tähtaega, loeb see tegevuseks ja ootel lukustamine tühistatakse. Sind ei lukustata välja selle eest, et sa oma masinale pilgu heitsid.

Et tegevusetusel lukustamine täielikult peatada, lülitab `Super + Ctrl + I` (või `omarchy toggle idle`) sisse ärkvel püsimise ja ülaribale ilmub kohvitassi näidik. Seda tasub vajutada enne pikka esitlust või ehitamist, mida sa jälgida tahad. Vajuta seda uuesti, et tavarežiimi tagasi minna. `omarchy toggle idle status` prindib praeguse oleku JSON-vormingus, kui sul on seda skriptist vaja.

See käib lukustamise ja ekraanisäästja, mitte toite kohta. Peatamisel ja talveunel on oma seadistus jaotises [süsteemi uinak](37-system-sleep.md).

### Ekraanisäästja

Omarchy ekraanisäästja on ASCII kunst, mis läbib juhuslikke tekstiefekte, üks eksemplar iga monitori kohta. Suvaline klahvivajutus, klõps, kerimine või hiire liigutamine sulgeb selle.

Sa saad selle nõudmisel käivitada jaotisest _System > Screensaver_ (`Super + Esc` avab System menüü), mis toob selle sunniviisiliselt ette ka siis, kui sa oled tegevusetuse ekraanisäästja välja lülitanud. Sellel ei ole vaikimisi oma kiirklahvi.

`omarchy toggle screensaver` lülitab tegevusetuse oma välja, kui sa eelistad minna töötamiselt otse lukustatuks.

Logo, mida see joonistab, saad sa ise muuta jaotises _Appearance > Branding > Screensaver_. Laadi üles png või svg ja Omarchy teisendab selle ASCII-ks. Vaata [bränding](42-branding.md).

Seda nimetatakse Terminal Effects ja see on vaikevalik, kuid see ei ole ainus. Vali jaotises _Appearance > Screensaver_ _Medusa_, et näha poolläbipaistvaid meduuse, mis ujuvad valguse poole sinu teema värvides. Ühe valimine näitab seda kohe.

Loendi all olev _Install_ lisab ühe git-hoidlast (`omarchy screensaver install <url>`), ning _Update_ ja _Remove_ ilmuvad, kui sul on juba mõni oma. Või lase oma agendil teha üks täiesti nullist: küsi lendavaid röstreid, tähistaevast või mida iganes sa heldimusega mäletad, ja omarchy-make-screensaver skill võtab sealt üle. Kellegi teise tehtud ekraanisäästja on kood, mis töötab sinu masinas, nagu [plugin](46-shell-plugins.md), nii et paigalda ainult inimestelt, keda sa usaldad. Masinal, millel ei ole joonistamiseks GPU-d, nagu enamik virtuaalmasinaid, näitab Omarchy Terminal Effects, ükskõik mille sa valisid.

### Lukustuskuva

`Super + Ctrl + L` lukustab masina. See käivitab Omarchy kestast lukustuskuva, tühjendab ekraani, lähtestab klaviatuuripaigutuse esimesele, et sa ei kirjutaks oma parooli vale tähestikuga, ja kui sul on see käimas, lukustab lahkumisel ka 1Passwordi.

Lukustuskuva võtab parooli ja see võtab ka sõrmejälje, kui sa oled selle seadistanud. Seda ja teisi autentimisviise käsitletakse jaotises [riistvaraline autentimine](38-hardware-authentication.md).

`omarchy lock screen layout` valib, kuidas see välja näeb: `field` ainult paroolivälja jaoks, `clock` selle kohal oleva suure kella jaoks, `corner` nurgas oleva väikese kella jaoks või `splash` sama kuva jaoks, mis avab sinu ketta lukustuse. `omarchy lock screen blur off` jätab taustapildi teravaks ja `omarchy-shell lock preview` näitab tulemust ilma lukustamata. Mõnel teemal on oma lukustuskuva kaasas ja sinu oma tuleb tagasi, kui sa lülitud järgmisele teemale. Kui sa valid selle asemele teise ilme, viib `omarchy lock screen layout theme` sind tagasi teema oma juurde.
