# Úrræðaleit

Þessi kafli er fyrir þegar eitthvað er bilað. Finndu einkennið þitt hér að neðan. Fyrir „hvernig geri ég ...“ spurningar, sjá [Algengar spurningar](51-faq.md).

Ef vandamálið þitt er ekki hér skaltu keyra `omarchy debug` í flugstöð. Veldu _Upload log_ og deildu tenglinum í #omarchy-help á [Discord](https://omarchy.org/discord). Ef þú ert án nettengingar skaltu velja _Save in current directory_ og deila skránni þegar þú ert kominn aftur á netið.

## Uppsetning og ræsing

### USB-lykillinn ræsir ekki

Slökktu á **Secure Boot** í UEFI stillingunum þínum (stillingaskjá smíðahugbúnaðarins, einnig kallaður BIOS) áður en þú ræsir af lyklinum, en hafðu **TPM 2.0** áfram kveikt. Uppsetningarforritið getur ekki ræst með Secure Boot kveikt. Þú [setur Secure Boot upp](49-security.md#secure-boot) aftur þegar Omarchy er uppsett. Sjá [Að setja upp Omarchy](02-getting-started.md).

### Ég get ekki slegið inn lykilorð disksins við ræsingu

Þú ert líklega á Bluetooth lyklaborði. Ekki er hægt að slá inn lykilorð disksins af einu við ræsingu, rétt eins og þú getur ekki notað Bluetooth lyklaborð til að opna BIOS á tölvu. Notaðu lyklaborð með snúru eða 2.4GHz dongle. Sjá [Að setja upp Omarchy](02-getting-started.md).

### Windows er horfið úr ræsivalmyndinni

Keyrðu `omarchy boot backend` til að sjá hvaða ræsistjóra þú ert með. Með `systemd-boot` skaltu halda `Space` inni á meðan tölvan ræsir til að sýna valmyndina, og ef Windows er ekki á listanum skaltu þess í stað velja Windows Boot Manager úr ræsivalmynd tölvunnar sjálfrar. Með `limine` skaltu keyra `limine-scan` til að bæta Windows við. Sjá [tvöfalda ræsingu](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows biður um BitLocker endurheimtarlykil

Það gerist þegar Windows með BitLocker er ræst úr ræsivalmynd Omarchy. Ræstu það þess í stað úr ræsivalmynd tölvunnar sjálfrar. Sjá [tvöfalda ræsingu](04-dual-boot-install.md#turning-bitlocker-back-on).

### Uppsetning Secure Boot mistekst eða tilkynnir villu

Sjá [úrræðaleitartöflu fyrir Secure Boot](49-security.md#troubleshooting).

## Uppfærslur

### Uppfærsla skemmdi kerfið mitt

Farðu aftur í skyndimyndina sem tekin var rétt fyrir uppfærsluna: sjá [skyndimyndir kerfis](48-system-snapshots.md). Ef það lagar það ekki skaltu keyra `omarchy debug`, velja _Upload log_ og deila tenglinum í #omarchy-help á [Discord](https://omarchy.org/discord). Sem síðasta úrræði setur `omarchy reinstall` aftur upp alla sjálfgefna pakka og stillingar og skrifar yfir eigin stillingabreytingar þínar. Sjá [að núllstilla í sjálfgefnar stillingar](44-dotfiles.md#resetting-to-the-defaults).

## Innskráning

### Lykilorði mínu er hafnað við innskráningu eða sudo

Þú slóst það líklega rangt inn tíu sinnum og varðst útilokað/ur. Útilokunin hverfur af sjálfu sér eftir tvær mínútur.

Ef þú ert með annan stjórnandareikning skaltu ýta á `Ctrl + Alt + F2` til að skrá þig inn á hann í textastillingu og keyra `sudo faillock --reset --user <your-username>`. Annars skaltu bíða eftir að útilokunin hverfi áður en þú reynir aftur.

### Lykilorðið mitt er samþykkt, en ég fer aftur á innskráningarskjáinn

Skemmd umhverfisskrá fyrir lotu getur komið í veg fyrir að skjáborðið ræsist jafnvel þegar lykilorðið þitt er rétt. Þetta er sérstaklega vert að athuga eftir að þú hefur breytt `~/.config/uwsm/env.d/`.

Ýttu á `Ctrl + Alt + F2`, skráðu þig inn með venjulegu notendanafni þínu og lykilorði og skoðaðu dagbók notanda fyrir núverandi ræsingu:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Leitaðu að villu sem nefnir eina af umhverfisskránum þínum og færðu þá skrá út úr `env.d` áður en þú reynir að skrá þig inn aftur. Til dæmis, ef villan nefnir `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Banvæn villa á meðan yfirskrifun keyrir getur komið í veg fyrir að skjáborðið ræsist. Afturköllun á skyndimynd kerfis skilur þessar skrár eftir í `/home` eins og þær eru.

Þegar þú getur skráð þig inn skaltu laga vistaða afritið áður en þú færir það til baka. `bash -n` grípur setningarvillur án þess að keyra skrána. Hafðu virka flugstöð opna á meðan þú prófar breytingar.

### Skjáborðið ræsist ekki, eða vélin hefur of lítið minni fyrir það

Tiny er Omarchy þar sem allt nema gluggastjórinn hefur verið tekið burt. Þú færð Hyprland með flýtilyklunum þínum og alvöru gluggum, lítilli stöðustiku með vinnusvæðunum, klukkunni og rafhlöðunni og litlum ræsi á `Super + Space` sem opnar forrit og endurræsir eða slekkur á. Efsta stikan, spjöldin, tilkynningarnar og hreyfimyndirnar eru áfram slökktar.

Þú myndir vilja það í tveimur tilvikum: sem leið til baka inn þegar fulla skjáborðið kemur ekki upp, eða til að keyra vél með mjög lítið minni (2 GB fartölvu, Raspberry Pi) eða vél sem á að gefa allt minni sitt til eins verks, eins og staðbundins líkans.

Til að komast inn í eina ræsingu, þegar skjáborðið er bilað:

1. Opnaðu ræsivalmyndina þegar tölvan ræsir. Á systemd-boot skaltu halda `Space` inni. Á Limine skaltu ýta á hvaða lykil sem er um leið og það birtist. (`omarchy boot backend` sagði þér hvorn þú værir með, aftur þegar allt virkaði; ef þú veist það ekki skaltu prófa bæði.)
2. Á systemd-boot skaltu velja _Tiny Omarchy_. Á Limine skaltu ýta á `e` á Omarchy færslunni og bæta `omarchy.tiny` við enda skipanalínu kjarnans.
3. Skráðu þig inn, opnaðu flugstöð og lagaðu það sem er bilað. Næsta ræsing er fulla skjáborðið aftur.

Til að vera áfram í Tiny þar til þú segir annað:

1. Opnaðu System valmyndina (`Super + Escape`), haltu `Ctrl` inni, og _Reboot_ verður að _Reboot into Tiny_. Eða keyrðu `omarchy system tiny on`.
2. Til að koma til baka skaltu keyra `omarchy system tiny off`, sem endurræsir inn í fulla skjáborðið.

`omarchy system tiny status` segir þér hvorum þeirra þú ert í og hvor þeirra næsta ræsing verður.

Nokkrir hlutir virka öðruvísi í Tiny, vegna þess að hlutirnir sem venjulega gera þá eru ekki í gangi:

- Að læsa með `Super + Ctrl + L`, loka lokinu eða setja í svefn skráir þig út á innskráningarskjáinn. Ekkert læsist þegar vélin situr aðgerðalaus, en á fartölvu slekkur skjárinn á sér eftir tíu mínútur án þess að slegið sé inn eða bendillinn hreyfður (að skruna, smella eða snerta eitt og sér telst ekki), og hvaða lykill sem er kveikir á honum aftur. Myndbönd og leikir halda honum kveiktum.
- Það eru engar tilkynningar.
- Wi-Fi og Bluetooth eru sett upp úr flugstöðinni: `nmtui` fyrir Wi-Fi, og `omarchy bluetooth start` til að kveikja á Bluetooth áður en þú notar `omarchy bluetooth`.
- Allt sem myndi skjóta upp lykilorðsbeiðni þarf þess í stað `sudo` í flugstöð.
- Þemum er breytt með `omarchy theme set`.

## Lyklaborð og skjár

### Allir Super flýtilyklarnir mínir hættu að virka

Á sumum ASUS ROG og TUF fartölvum er `Fn + Super` samsetning sem auðvelt er að yfirsjást og skiptir um Windows-lykilslæsingu í smíðahugbúnaði (ætlað fyrir leiki svo þú farir ekki úr leik fyrir slysni). Ekkert á skjánum segir þér að það hafi gerst. Á meðan læsingin er á sendir Super alls ekkert frá sér, svo hver einasti Omarchy flýtilykill sem notar Super hættir bara, og það lítur út eins og Hyprland hafi bilað.

Ýttu einu sinni á `Fn + Super` áður en þú grafir þig ofan í `~/.config/hypr/`, og ef það færir Super ekki til baka skaltu ýta aftur á það svo þú skiljir læsinguna ekki eftir á. Þetta er ekki Fn-lock, sem breytir aðeins því hvað röð F-lyklanna gerir.

### Sum forrit eru of stór eða of lítil á skjánum mínum

GTK og X11 forrit deila einum mælikvarða á öllum skjám. Með nokkrum skjám tengdum geta forrit litið lítil út á þéttari skjánum. Ef forrit eru of stór skaltu athuga hvort `GDK_SCALE` yfirskrifun sé í `~/.config/hypr/monitors.lua`. Veldu mælikvarða fyrir skjáinn þinn á skjáspjaldinu (`Super + Ctrl + D`) og endurræstu forritin sem um ræðir. Sjá [skjái](34-monitors.md#when-some-apps-come-out-oversized).

Fyrir Spotify geturðu notað `Ctrl + Minus` til að minnka notendaviðmótið (og `Ctrl + Plus` til að stækka það).

## Vélbúnaður

### Virkar allur vélbúnaðurinn minn?

Keyrðu `omarchy rollcall` í flugstöð. Það athugar hlutina sem gjarnan vantar á nýjum eða óvenjulegum vélbúnaði og segir stenst, fellur eða sleppt fyrir hvert atriði, með ástæðunni:

| Athugun | Stenst þegar |
| --- | --- |
| `wifi` | Wi-Fi millistykkið er með rekil og NetworkManager getur notað það |
| `bluetooth` | Bluetooth stjórninn er með rekil og er kveiktur |
| `audio-output` | Hátalarar eða heyrnartól ná til hljóðkerfisins |
| `audio-input` | Innbyggði hljóðneminn gerir það líka (fartölvur) |
| `panel` | Innbyggði skjárinn er tengdur (fartölvur) |
| `backlight` | Hægt er að stilla birtu innbyggða skjásins (fartölvur) |
| `touchpad` | Innbyggða snertiborðið finnst (fartölvur) |
| `graphics` | Skjáborðið er teiknað af GPU, ekki CPU |
| `battery` | Hægt er að lesa hleðslu og heilsu rafhlöðu |
| `services` | Engin kerfisþjónusta hefur bilað |

Vélbúnaði sem vélin þín hefur ekki er sleppt, og svo er útvarpi sem þú slökktir á sjálf/ur. Vélbúnaður sem er til staðar án virks rekils er fall.

Nefndu athuganirnar til að keyra aðeins sumar, eins og `omarchy rollcall wifi bluetooth`. Það breytir engu og þarf ekkert lykilorð.

Skýrslan sleppir öllu persónulegu, eins og netnöfnum, raðnúmerum og notendanafninu þínu, svo þú getir límt hana beint inn í [mál á GitHub](https://github.com/omacom/omarchy/issues) eða #omarchy-help á Discord.

### Wi-Fi, Bluetooth, hljóð eða snertiborðið hætti bara að virka

Áður en þú endurræsir skaltu prófa að endurræsa viðkomandi hlut út af fyrir sig. _Update > Hardware_ í Omarchy valmyndinni (`Super + Space`) hefur Wi-Fi, Bluetooth, Audio og Trackpad, og að endurhlaða einum af þeim leysir meirihluta „þetta virkaði fyrir fimm mínútum“ aðstæðna: Bluetooth heyrnartól sem vilja ekki tengjast aftur, snertiborð sem dó eftir svefn, hljóð sem hvarf þegar þú aftengdir skjá.

### Ytri hátalararnir mínir spila ekki

Líklega vegna þess að þeir eru ekki stilltir sem aðalúttak. Smelltu á hátalaratáknið hægra megin á efstu stikunni, og það opnar hljóðstyrksspjaldið þar sem þú getur valið úttakstækið (og blandað hljóðstyrk hvers forrits líka).

### Hátalarar fartölvunnar minnar hljóma ekki rétt

Á sumum fartölvum beitir Omarchy sjálfkrafa hátalarastillingu sem leiðréttir tíðnisvörun innbyggðu hátalaranna. `omarchy audio tuning status` segir þér hvort ein sé virk á vélinni þinni, og `omarchy audio tuning off` slekkur á henni ef þú vilt frekar heyra hátalarana hráa.

### Svefn eða dvali virkar ekki áreiðanlega

Ekki allur vélbúnaður sefur vel. Þú getur falið svefn með `omarchy toggle suspend` og fjarlægt dvala með `omarchy hibernation remove`. Sjá [afl, svefn og dvala](37-system-sleep.md).

### Myndavélin á Intel Mac tölvunni minni birtist ekki

Smíðahugbúnaður hennar er sóttur þegar Mac tölvan hefur verið nettengd. Sjá [FaceTime HD myndavélina](05-mac-support.md#the-facetime-hd-camera).

## Forrit

### Samþykkisbeiðnir 1Password fyrir SSH umboðsmanninn eða CLI birtast ekki

Það eru tvær mögulegar ástæður:

1. Slökkt er á vélbúnaðarhröðun. Til að ítarlega samþykkisbeiðnin birtist verður _Settings > Advanced > Use Hardware Acceleration_ að vera kveikt í 1Password. Þetta þarfnast endurræsingar til að byrja að virka.
2. Þú hefur ekki ræst 1Password síðan þú ræstir tölvuna. Ræstu það, og beiðnirnar birtast.

![Ítarlegar stillingar 1Password með Use Hardware Acceleration hakað við](images/troubleshooting-1password.webp)
