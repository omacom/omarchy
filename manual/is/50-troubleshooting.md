# Úrræðaleit

Þessi kafli er fyrir það þegar eitthvað er bilað. Finndu einkennin þín hér að neðan. Fyrir spurningar af gerðinni „hvernig geri ég...“ sjá [algengar spurningar](51-faq.md).

Ef vandamálið þitt er ekki hér skaltu keyra `omarchy debug` í skel. Veldu _Upload log_ og deildu tenglinum í #omarchy-help á [Discord](https://omarchy.org/discord). Ef þú ert ekki á netinu skaltu velja _Save in current directory_ og deila annálnum þegar þú ert aftur á netinu.

## Uppsetning og ræsing

### USB-lykillinn ræsir ekki

Slökktu á **Secure Boot** í UEFI-stillingunum þínum (stillingaskjá fastbúnaðarins, einnig kallaður BIOS) áður en þú ræsir af lyklinum, en láttu **TPM 2.0** vera áfram kveikt. Uppsetningarforritið getur ekki ræst með Secure Boot kveikt. Þú [setur Secure Boot upp](49-security.md#secure-boot) aftur þegar Omarchy er uppsett. Sjá [Uppsetning á Omarchy](02-getting-started.md).

### Ég get ekki slegið inn disklykilorðið við ræsingu

Þú ert líklega á Bluetooth-lyklaborði. Ekki er hægt að slá inn disklykilorðið frá slíku lyklaborði við ræsingu, alveg eins og þú getur ekki notað Bluetooth-lyklaborð til að fara inn í BIOS á PC-tölvu. Notaðu lyklaborð með snúru eða 2.4GHz-móttakara. Sjá [Uppsetning á Omarchy](02-getting-started.md).

### Windows er horfið úr ræsivalmyndinni

Keyrðu `omarchy boot backend` til að sjá hvaða ræsistjóra þú ert með. Með `systemd-boot` skaltu halda `Space` inni á meðan tölvan ræsir til að sýna valmyndina, og ef Windows er ekki á listanum skaltu velja Windows Boot Manager úr eigin ræsivalmynd tölvunnar í staðinn. Með `limine` skaltu keyra `limine-scan` til að bæta Windows við. Sjá [tvöföld ræsing](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows biður um BitLocker-endurheimtarlykil

Það gerist þegar Windows með BitLocker er ræst úr ræsivalmynd Omarchy. Ræstu það úr eigin ræsivalmynd tölvunnar í staðinn. Sjá [tvöföld ræsing](04-dual-boot-install.md#turning-bitlocker-back-on).

### Uppsetning á Secure Boot mistekst eða gefur villu

Sjá [úrræðaleitartöflu fyrir Secure Boot](49-security.md#troubleshooting).

## Uppfærslur

### Uppfærsla braut kerfið mitt

Farðu aftur í skyndimyndina sem tekin var rétt fyrir uppfærsluna: sjá [skyndimyndir kerfisins](48-system-snapshots.md). Ef það lagar það ekki skaltu keyra `omarchy debug`, velja _Upload log_ og deila tenglinum í #omarchy-help á [Discord](https://omarchy.org/discord). Í neyð er hægt að nota `omarchy reinstall`, sem setur aftur inn alla sjálfgefna pakka og stillingar og skrifar yfir eigin stillingarbreytingar þínar. Sjá [endurstilling í sjálfgefnar stillingar](44-dotfiles.md#resetting-to-the-defaults).

## Innskráning

### Lykilorðinu mínu er hafnað við innskráningu eða sudo

Þú slóst það líklega rangt inn tíu sinnum og varst læst eða læstur úti. Læsingin hverfur af sjálfu sér eftir tvær mínútur.

Ef þú ert með annan stjórnandareikning skaltu ýta á `Ctrl + Alt + F2` til að skrá þig inn á hann í textaskel og keyra `sudo faillock --reset --user <your-username>`. Annars skaltu bíða eftir að læsingin hverfi áður en þú reynir aftur.

### Lykilorðið mitt er samþykkt en ég fer aftur á innskráningarskjáinn

Biluð umhverfisskrá fyrir lotuna getur komið í veg fyrir að skjáborðið ræsist jafnvel þótt lykilorðið þitt sé rétt. Þetta er sérstaklega vert að athuga eftir að þú hefur breytt `~/.config/uwsm/env.d/`.

Ýttu á `Ctrl + Alt + F2`, skráðu þig inn með venjulegu notendanafni þínu og lykilorði og skoðaðu notandaannál núverandi ræsingar:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Leitaðu að villu sem nefnir eina af umhverfisskránum þínum og færðu þá skrá út úr `env.d` áður en þú reynir að skrá þig inn aftur. Til dæmis, ef villan nefnir `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Banvæn villa á meðan yfirtaka keyrir getur komið í veg fyrir að skjáborðið ræsist. Afturhvarf í skyndimynd kerfisins lætur þessar skrár í `/home` vera eins og þær eru.

Þegar þú getur skráð þig inn skaltu laga vistaða afritið áður en þú færir það til baka. `bash -n` grípur setningarvillur án þess að keyra skrána. Hafðu virka skel opna á meðan þú prófar breytingar.

### Skjáborðið ræsir ekki eða vélin hefur of lítið minni fyrir það

Tiny er Omarchy þar sem allt nema gluggastjórinn hefur verið tekið burt. Þú færð Hyprland með flýtilyklunum þínum og alvöru gluggum, lítilli stöðustiku með vinnusvæðunum, klukkunni og rafhlöðunni, og litlum ræsi á `Super + Space` sem opnar forrit og endurræsir eða slekkur á. Efri stikan, spjöld, tilkynningar og hreyfimyndir eru áfram slökkt.

Þú vilt nota það í tveimur tilfellum: sem leið til baka inn þegar fulla skjáborðið kemur ekki upp, eða til að keyra vél með mjög lítið minni (2 GB fartölvu, Raspberry Pi) eða vél sem á að gefa allt minnið sitt í eitt verk, eins og staðbundið líkan.

Til að komast inn í eina ræsingu, þegar skjáborðið er bilað:

1. Opnaðu ræsivalmyndina þegar tölvan ræsir. Á systemd-boot skaltu halda `Space` inni. Á Limine skaltu ýta á hvaða takka sem er um leið og það birtist. (`omarchy boot backend` sagði þér hvorn þú ert með, þegar hlutirnir virkuðu enn; ef þú veist það ekki skaltu prófa bæði.)
2. Á systemd-boot skaltu velja _Tiny Omarchy_. Á Limine skaltu ýta á `e` á Omarchy-færslunni og bæta `omarchy.tiny` aftast við skipanalínu kjarnans.
3. Skráðu þig inn, opnaðu skel og lagaðu það sem er bilað. Næsta ræsing er aftur fulla skjáborðið.

Til að vera áfram í Tiny þar til þú segir annað:

1. Opnaðu System-valmyndina (`Super + Escape`), haltu `Ctrl` inni, og _Reboot_ breytist í _Reboot into Tiny_. Eða keyrðu `omarchy system tiny on`.
2. Til að koma til baka skaltu keyra `omarchy system tiny off`, sem endurræsir í fulla skjáborðið.

`omarchy system tiny status` segir þér hvorn þú ert í og hvorn næsta ræsing verður.

Nokkrir hlutir virka öðruvísi í Tiny, því að hlutarnir sem venjulega sjá um þá eru ekki í gangi:

- Ef þú læsir með `Super + Ctrl + L`, lokar lokinu eða setur í svefn skráir það þig út á innskráningarskjáinn. Ekkert læsist þegar vélin situr aðgerðalaus, en á fartölvu slokknar skjárinn eftir tíu mínútur án þess að þú sláir inn eða hreyfir bendilinn (að skrolla, smella eða snerta eitt og sér telur ekki), og hvaða takki sem er kveikir á honum aftur. Myndbönd og leikir halda honum kveiktum.
- Engar tilkynningar eru til staðar.
- Wi-Fi og Bluetooth eru sett upp úr skelinni: `nmtui` fyrir Wi-Fi og `omarchy bluetooth start` til að kveikja á Bluetooth áður en þú notar `omarchy bluetooth`.
- Allt sem myndi skjóta upp glugga fyrir lykilorð þarf `sudo` í skel í staðinn.
- Þemum er breytt með `omarchy theme set`.

## Lyklaborð og skjár

### Allir Super-flýtilyklarnir mínir hættu að virka

Á sumum ASUS ROG og TUF fartölvum er `Fn + Super` auðgleymanlegur samsettur takki sem kveikir og slekkur á Windows-takkalás í fastbúnaði (ætlaður fyrir leiki svo þú farir ekki úr leik fyrir slysni). Ekkert á skjánum segir þér að það hafi gerst. Á meðan lásinn er á sendir Super alls ekkert frá sér, svo hver einasti Omarchy-flýtilykill sem notar Super hættir bara, og það lítur út eins og Hyprland hafi brotnað.

Ýttu einu sinni á `Fn + Super` áður en þú ferð að grafa í `~/.config/hypr/`, og ef það fær Super ekki til baka skaltu ýta aftur á hann svo þú skiljir lásinn ekki eftir kveiktan. Þetta er ekki Fn-lock, sem breytir aðeins því hvað F-takkaröðin gerir.

### Sum forrit eru risastór á skjánum mínum

GTK og X11 forrit byrja teiknuð fyrir 2x skjá. Ef þú ert á 1x skjá skaltu velja 1x fyrir hann í skjáspjaldinu (`Super + Ctrl + D`) og endurræsa síðan öll forrit sem eru of stór. Sjá [skjái](34-monitors.md#when-some-apps-come-out-oversized).

Fyrir Spotify getur þú notað `Ctrl + Minus` til að minnka viðmótið (og `Ctrl + Plus` til að stækka það).

## Vélbúnaður

### Virkar allur vélbúnaðurinn minn?

Keyrðu `omarchy rollcall` í skel. Það athugar hlutina sem gjarnan vantar á nýjum eða óvenjulegum vélbúnaði og segir stenst, fellur eða sleppt fyrir hvert atriði, með ástæðunni:

| Athugun | Stenst þegar |
| --- | --- |
| `wifi` | Wi-Fi-móttakarinn er með rekil og NetworkManager getur notað hann |
| `bluetooth` | Bluetooth-stjórntækið er með rekil og er kveikt |
| `audio-output` | Hátalarar eða heyrnartól ná til hljóðkerfisins |
| `audio-input` | Innbyggði hljóðneminn gerir það líka (fartölvur) |
| `panel` | Innbyggði skjárinn er tengdur (fartölvur) |
| `backlight` | Hægt er að stilla birtu innbyggða skjásins (fartölvur) |
| `touchpad` | Innbyggði snertiflöturinn finnst (fartölvur) |
| `graphics` | Skjáborðið er teiknað af GPU, ekki CPU |
| `battery` | Hægt er að lesa hleðslu og heilsu rafhlöðunnar |
| `services` | Engin kerfisþjónusta hefur brugðist |

Vélbúnaði sem vélin þín hefur ekki er sleppt, og það sama gildir um þráðlaust tæki sem þú slökktir sjálf eða sjálfur á. Vélbúnaður sem er til staðar án virks rekils er fall.

Nefndu athuganirnar til að keyra aðeins sumar, eins og `omarchy rollcall wifi bluetooth`. Það breytir engu og þarf ekkert lykilorð.

Skýrslan lætur út allt persónulegt, eins og netnöfn, raðnúmer og notendanafnið þitt, svo þú getur límt hana beint í [vandamál á GitHub](https://github.com/omacom/omarchy/issues) eða #omarchy-help á Discord.

### Wi-Fi, Bluetooth, hljóð eða snertiflöturinn hætti bara að virka

Áður en þú endurræsir skaltu reyna að endurræsa viðkomandi hlut út af fyrir sig. _Update > Hardware_ í Omarchy-valmyndinni (`Super + Space`) er með Wi-Fi, Bluetooth, Audio og Trackpad, og að endurhlaða einum af þeim leysir meirihluta tilvika af gerðinni „þetta virkaði fyrir fimm mínútum“: Bluetooth-heyrnartól sem vilja ekki tengjast aftur, snertiflöt sem dó eftir svefn, hljóð sem hvarf þegar þú tókst skjá úr sambandi.

### Ytri hátalararnir mínir spila ekki

Líklega vegna þess að þeir eru ekki stilltir sem aðalútgangur. Smelltu á hátalaratáknið hægra megin á efri stikunni, og það opnar hljóðstyrksspjaldið þar sem þú getur valið útgangstækið (og blandað hljóðstyrk hvers forrits líka).

### Hátalararnir í fartölvunni minni hljóma ekki rétt

Á sumum fartölvum beitir Omarchy sjálfkrafa hátalarastillingu sem leiðréttir tíðnisvörun innbyggðu hátalaranna. `omarchy audio tuning status` segir þér hvort ein sé virk á vélinni þinni, og `omarchy audio tuning off` slekkur á henni ef þú vilt frekar heyra hátalarana óbreytta.

### Svefn eða dvali virkar ekki áreiðanlega

Ekki sefur allur vélbúnaður vel. Þú getur falið svefn með `omarchy toggle suspend` og fjarlægt dvala með `omarchy hibernation remove`. Sjá [orka, svefn og dvali](37-system-sleep.md).

### Myndavélin á Intel Mac-tölvunni minni birtist ekki

Fastbúnaður hennar er sóttur þegar Mac-tölvan hefur verið á netinu. Sjá [FaceTime HD myndavélina](05-mac-support.md#the-facetime-hd-camera).

## Forrit

### Samþykktargluggar 1Password fyrir SSH-umboðsmanninn eða CLI birtast ekki

Það geta verið tvær mögulegar ástæður:

1. Slökkt er á vélbúnaðarhröðun. Til að ítarlegi samþykktarglugginn birtist verður _Settings > Advanced > Use Hardware Acceleration_ að vera kveikt í 1Password. Þetta þarf endurræsingu til að byrja að virka.
2. Þú hefur ekki ræst 1Password síðan þú ræstir tölvuna. Ræstu það, og gluggarnir birtast.

![Ítarlegar stillingar 1Password með hak við Use Hardware Acceleration](images/troubleshooting-1password.webp)
