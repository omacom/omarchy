# Úrræðaleit

Þessi kafli er fyrir þegar eitthvað er bilað. Finndu einkennin þín hér að neðan. Fyrir „hvernig geri ég...“ spurningar, sjá [algengar spurningar](51-faq.md).

Ef vandamálið þitt er ekki hér skaltu keyra `omarchy debug` í skipanalínu. Veldu _Hlaða upp annáli_ og deildu tenglinum í #omarchy-help á [Discord](https://omarchy.org/discord). Ef þú ert ótengd/ur skaltu velja _Vista í núverandi möppu_ og deila annálnum þegar þú ert aftur á netinu.

## Uppsetning og ræsing

### USB-lykillinn ræsir ekki

Slökktu á **Secure Boot** í UEFI-stillingunum þínum (stillingaskjá fastbúnaðarins, einnig kallaður BIOS) áður en þú ræsir af lyklinum, en hafðu **TPM 2.0** áfram á. Uppsetningarforritið getur ekki ræst með Secure Boot á. Þú [setur Secure Boot upp](49-security.md#secure-boot) aftur þegar Omarchy er sett upp. Sjá [Að setja upp Omarchy](02-getting-started.md).

### Ég get ekki slegið inn disklykilorðið við ræsingu

Þú ert líklega með Bluetooth-lyklaborð. Ekki er hægt að slá inn disklykilorðið með slíku við ræsingu, rétt eins og þú getur ekki notað Bluetooth-lyklaborð til að fara í BIOS á PC-tölvu. Notaðu lyklaborð með snúru eða 2.4GHz-dongle. Sjá [Að setja upp Omarchy](02-getting-started.md).

### Windows er horfið úr ræsivalmyndinni

Keyrðu `omarchy boot backend` til að sjá hvaða ræsistjóra þú ert með. Með `systemd-boot` skaltu halda `Space` inni á meðan tölvan ræsir til að sýna valmyndina, og ef Windows er ekki á listanum skaltu velja Windows Boot Manager úr ræsivalmynd tölvunnar sjálfrar í staðinn. Með `limine` skaltu keyra `limine-scan` til að bæta Windows við. Sjá [tvöfalda ræsingu](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows biður um BitLocker-endurheimtarlykil

Það gerist þegar Windows með BitLocker er ræst úr ræsivalmynd Omarchy. Ræstu það úr ræsivalmynd tölvunnar sjálfrar í staðinn. Sjá [tvöfalda ræsingu](04-dual-boot-install.md#turning-bitlocker-back-on).

### Uppsetning Secure Boot mistekst eða gefur villu

Sjá [úrræðaleitartöflu fyrir Secure Boot](49-security.md#troubleshooting).

## Uppfærslur

### Uppfærsla braut kerfið mitt

Færðu til baka í skyndimyndina sem tekin var rétt fyrir uppfærsluna: sjá [skyndimyndir af kerfinu](48-system-snapshots.md). Ef það lagar það ekki skaltu keyra `omarchy debug`, velja _Hlaða upp annáli_ og deila tenglinum í #omarchy-help á [Discord](https://omarchy.org/discord). Í neyð er `omarchy reinstall` hægt að nota til að setja alla sjálfgefna pakka og stillingar aftur upp, og það skrifar yfir þínar eigin stillingarbreytingar. Sjá [að endurstilla í sjálfgefin gildi](44-dotfiles.md#resetting-to-the-defaults).

## Innskráning

### Lykilorðinu mínu er hafnað við innskráningu eða sudo

Þú slóst það líklega rangt inn tíu sinnum og varst læst/ur úti. Læsingin hverfur af sjálfu sér eftir tvær mínútur.

Ef þú ert með annan stjórnandaaðgang skaltu ýta á `Ctrl + Alt + F2` til að skrá þig inn með honum í textaskjá og keyra `sudo faillock --reset --user <your-username>`. Annars skaltu bíða eftir að læsingin hverfi áður en þú reynir aftur.

### Lykilorðið mitt er samþykkt, en ég fer aftur á innskráningarskjáinn

Bilun í umhverfisskrá lotu getur komið í veg fyrir að skjáborðið ræsist jafnvel þegar lykilorðið þitt er rétt. Þetta er sérstaklega vert að athuga eftir að þú hefur breytt `~/.config/uwsm/env.d/`.

Ýttu á `Ctrl + Alt + F2`, skráðu þig inn með venjulegu notendanafni þínu og lykilorði, og skoðaðu notendaannál núverandi ræsingar:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Leitaðu að villu sem nefnir eina af umhverfisskrám þínum, eins og `bad substitution`, rétt fyrir skilaboð um að env-úttaksmerkið hafi ekki fundist. Færðu þá skrá út úr `env.d` áður en þú reynir að skrá þig inn aftur. Til dæmis, ef villan nefnir `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, lotustjórinn sem ræsir skjáborðið, sleppir skrá með setningafræðivillu, en banvæn villa sem kemur aðeins fram á meðan skráin keyrir, eins og `bad substitution`, getur samt komið í veg fyrir að skjáborðið ræsist. Að færa kerfið til baka með skyndimynd lagar ekki þessar skrár, því `/home` er ekki fært til baka.

Þegar þú getur skráð þig inn skaltu laga vistaða afritið áður en þú færir það til baka. `sh -n` grípur setningafræðivillur án þess að keyra skrána, en getur ekki gripið hverja villu sem kemur upp þegar hún er sótt. Hafðu virka skipanalínu opna á meðan þú prófar breytingar.

### Skjáborðið ræsir ekki, eða vélin hefur of lítið minni fyrir það

Tiny er Omarchy þar sem allt nema gluggastjórinn hefur verið tekið burt. Þú færð Hyprland með flýtilyklunum þínum og alvöru gluggum, lítinn stöðustiku með vinnusvæðunum, klukkunni og rafhlöðunni, og lítinn ræsi á `Super + Space` sem opnar forrit og endurræsir eða slekkur. Efri stikan, spjöldin, tilkynningarnar og hreyfimyndirnar eru áfram slökktar.

Þú vilt það í tveimur tilvikum: sem leið aftur inn þegar fulla skjáborðið kemur ekki upp, eða til að keyra vél með mjög lítið minni (2 GB fartölvu, Raspberry Pi) eða vél sem á að gefa allt minnið sitt í eitt verk, eins og staðbundið líkan.

Til að komast inn í eina ræsingu, þegar skjáborðið er bilað:

1. Opnaðu ræsivalmyndina þegar tölvan ræsir. Á systemd-boot skaltu halda `Space` inni. Á Limine skaltu ýta á einhvern lykil um leið og hún birtist. (`omarchy boot backend` sagði þér hvorn þú ert með, þegar allt virkaði enn; ef þú veist það ekki skaltu prófa bæði.)
2. Á systemd-boot skaltu velja _Tiny Omarchy_. Á Limine skaltu ýta á `e` á Omarchy-færslunni og bæta `omarchy.tiny` aftast á skipanalínu kjarnans.
3. Skráðu þig inn, opnaðu skipanalínu og lagaðu það sem er bilað. Næsta ræsing er fulla skjáborðið aftur.

Til að vera áfram í Tiny þar til þú segir annað:

1. Opnaðu System-valmyndina (`Super + Escape`), haltu `Ctrl` inni, og _Endurræsa_ breytist í _Endurræsa í Tiny_. Eða keyrðu `omarchy system tiny on`.
2. Til að koma til baka skaltu keyra `omarchy system tiny off`, sem endurræsir í fulla skjáborðið.

`omarchy system tiny status` segir þér hvorum þú ert í og hvor næsta ræsing verður.

Nokkrir hlutir virka öðruvísi í Tiny, því hlutarnir sem venjulega sjá um þá eru ekki í gangi:

- Að læsa með `Super + Ctrl + L`, loka lokinu eða setja í svefn skráir þig út á innskráningarskjáinn. Ekkert læsist þegar vélin situr aðgerðalaus, en á fartölvu slekkur skjárinn á sér eftir tíu mínútur án þess að slegið sé á lyklaborð eða bendillinn hreyfður (að fletta, smella eða snerta eitt og sér telur ekki), og hvaða lykill sem er kveikir á honum aftur. Myndbönd og leikir halda honum á.
- Það eru engar tilkynningar.
- Wi-Fi og Bluetooth eru sett upp úr skipanalínunni: `nmtui` fyrir Wi-Fi, og `omarchy bluetooth start` til að kveikja á Bluetooth áður en þú notar `omarchy bluetooth`.
- Allt sem myndi skjóta upp beiðni um lykilorð þarf `sudo` í skipanalínu í staðinn.
- Þemum er breytt með `omarchy theme set`.

## Lyklaborð og skjár

### Allar Super-flýtilyklasamsetningarnar mínar hættu að virka

Á sumum ASUS ROG og TUF-fartölvum er `Fn + Super` samsetning sem auðvelt er að missa af og sem kveikir og slekkur á Windows-lyklalæsingu í fastbúnaði (ætluð fyrir tölvuleiki svo þú farir ekki úr leik fyrir slysni). Ekkert á skjánum segir þér að það hafi gerst. Á meðan læsingin er á sendir Super alls ekkert frá sér, svo hver Omarchy-flýtilykill sem notar Super hættir bara, og það lítur út eins og Hyprland hafi bilað.

Ýttu á `Fn + Super` einu sinni áður en þú ferð að grafa í `~/.config/hypr/`, og ef það færir Super ekki til baka skaltu ýta aftur á það svo þú skiljir læsinguna ekki eftir á. Þetta er ekki Fn-lock, sem breytir aðeins því hvað F-lyklaröðin gerir.

### Sum forrit eru risastór á skjánum mínum

GTK- og X11-forrit byrja teiknuð fyrir 2x-skjá. Ef þú ert á 1x-skjá skaltu velja 1x fyrir hann í skjáspjaldinu (`Super + Ctrl + D`), og endurræsa síðan öll forrit sem eru of stór. Sjá [skjái](34-monitors.md#when-some-apps-come-out-oversized).

Fyrir Spotify geturðu notað `Ctrl + Minus` til að minnka viðmótið (og `Ctrl + Plus` til að stækka það).

## Vélbúnaður

### Virkar allur vélbúnaðurinn minn?

Keyrðu `omarchy rollcall` í skipanalínu. Það athugar hlutina sem gjarnan vantar á nýjum eða óvenjulegum vélbúnaði, og segir stenst, fellur eða sleppt fyrir hvern og einn, með ástæðunni:

| Athugun | Stenst þegar |
| --- | --- |
| `wifi` | Wi-Fi-millistykkið er með rekil og NetworkManager getur notað það |
| `bluetooth` | Bluetooth-stýringin er með rekil og kveikt er á henni |
| `audio-output` | Hátalarar eða heyrnartól ná til hljóðkerfisins |
| `audio-input` | Innbyggði hljóðneminn gerir það líka (fartölvur) |
| `panel` | Innbyggði skjárinn er tengdur (fartölvur) |
| `backlight` | Hægt er að stilla birtu innbyggða skjásins (fartölvur) |
| `touchpad` | Innbyggði snertiplattinn finnst (fartölvur) |
| `graphics` | Skjáborðið er teiknað af GPU, ekki CPU |
| `battery` | Hægt er að lesa hleðslu og ástand rafhlöðunnar |
| `services` | Engin kerfisþjónusta hefur bilað |

Vélbúnaði sem vélin þín er ekki með er sleppt, og það er þráðlausri tengingu sem þú slökktir sjálfur á líka. Vélbúnaður sem er til staðar án virks rekils er fall.

Nefndu athuganirnar til að keyra aðeins sumar, eins og `omarchy rollcall wifi bluetooth`. Það breytir engu og þarf ekkert lykilorð.

Skýrslan lætur allt persónulegt út, eins og netnöfn, raðnúmer og notendanafnið þitt, svo þú getur límt hana beint í [mál á GitHub](https://github.com/omacom/omarchy/issues) eða #omarchy-help á Discord.

### Wi-Fi, Bluetooth, hljóð eða snertiplattinn hætti bara að virka

Áður en þú endurræsir skaltu prófa að endurræsa viðkomandi hlut út af fyrir sig. _Uppfærsla > Vélbúnaður_ í Omarchy-valmyndinni (`Super + Space`) er með Wi-Fi, Bluetooth, Hljóð og Snertiplatta, og að endurhlaða einum af þeim lagar meirihluta „þetta virkaði fyrir fimm mínútum“ aðstæðna: Bluetooth-heyrnartól sem vilja ekki tengjast aftur, snertiplatta sem dó eftir svefn, hljóð sem hvarf þegar þú tókst skjá úr sambandi.

### Ytri hátalararnir mínir spila ekki

Líklega því þeir eru ekki stilltir sem aðalúttak. Smelltu á hátalaratáknið hægra megin á efri stikunni, og það opnar hljóðstyrksspjaldið þar sem þú getur valið úttakstækið (og stillt hljóðstyrk fyrir hvert forrit líka).

### Hátalarar fartölvunnar minnar hljóma undarlega

Á sumum fartölvum beitir Omarchy sjálfkrafa hátalarastillingu sem leiðréttir tíðnisvörun innbyggðu hátalaranna. `omarchy audio tuning status` segir þér hvort ein sé virk á vélinni þinni, og `omarchy audio tuning off` slekkur á henni ef þú vilt frekar heyra hátalarana óbreytta.

### Svæfing eða dvali virkar ekki áreiðanlega

Ekki sefur allur vélbúnaður vel. Þú getur falið svæfingu með `omarchy toggle suspend` og fjarlægt dvala með `omarchy hibernation remove`. Sjá [orku, svefn og dvala](37-system-sleep.md).

### Myndavélin á Intel Mac-tölvunni minni birtist ekki

Fastbúnaði hennar er hlaðið niður þegar Mac-tölvan hefur verið á netinu. Sjá [FaceTime HD myndavélina](05-mac-support.md#the-facetime-hd-camera).

## Forrit

### Samþykktarbeiðnir 1Password fyrir SSH agent eða CLI birtast ekki

Það geta verið tvær mögulegar ástæður:

1. Slökkt er á vélbúnaðarhröðun. Til að ítarlega samþykktarbeiðnin birtist verður að vera kveikt á _Stillingar > Ítarlegt > Nota vélbúnaðarhröðun_ í 1Password. Þetta þarf endurræsingu til að byrja að virka.
2. Þú hefur ekki ræst 1Password síðan þú ræstir tölvuna. Ræstu það, og beiðnirnar birtast.

![Ítarlegar stillingar 1Password með hakað við að nota vélbúnaðarhröðun](images/troubleshooting-1password.webp)
