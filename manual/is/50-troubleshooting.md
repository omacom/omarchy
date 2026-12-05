# Úrræðaleit

Þessi kafli er fyrir þegar eitthvað er bilað. Finndu einkenni þín hér að neðan. Fyrir spurningar af gerðinni „hvernig geri ég ...“ skaltu skoða [algengar spurningar](51-faq.md).

Ef vandamálið þitt er ekki hér skaltu keyra `omarchy debug` í skjáhermi. Veldu _Upload log_ og deildu tenglinum í #omarchy-help á [Discord](https://omarchy.org/discord). Ef þú ert ekki á netinu skaltu velja _Save in current directory_ og deila annálnum þegar þú ert aftur á netinu.

## Að setja upp og ræsa

### USB-lykillinn ræsir ekki

Slökktu á **Secure Boot** í UEFI-stillingunum þínum (stillingaskjá fastbúnaðarins, einnig kallaður BIOS) áður en þú ræsir af lyklinum, en haltu **TPM 2.0** á. Uppsetningarforritið getur ekki ræst með Secure Boot á. Þú [setur Secure Boot upp](49-security.md#secure-boot) aftur þegar Omarchy er komið upp. Sjá [Að setja upp Omarchy](02-getting-started.md).

### Ég get ekki slegið inn lykilorð disksins við ræsingu

Þú ert líklega á Bluetooth-lyklaborði. Ekki er hægt að slá inn lykilorð disksins af slíku við ræsingu, alveg eins og þú getur ekki notað Bluetooth-lyklaborð til að fara í BIOS á PC-tölvu. Notaðu lyklaborð með snúru eða 2.4GHz-dongle. Sjá [Að setja upp Omarchy](02-getting-started.md).

### Windows er horfið úr ræsivalmyndinni

Keyrðu `omarchy boot backend` til að sjá hvaða ræsistjóra þú ert með. Með `systemd-boot` skaltu halda `Space` inni á meðan tölvan ræsir til að sýna valmyndina, og ef Windows er ekki á listanum skaltu í staðinn velja Windows Boot Manager úr eigin ræsivalmynd tölvunnar. Með `limine` skaltu keyra `limine-scan` til að bæta Windows við. Sjá [tvíræsingu](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows biður um BitLocker-endurheimtarlykil

Það gerist þegar Windows með BitLocker er ræst úr ræsivalmynd Omarchy. Ræstu það í staðinn úr eigin ræsivalmynd tölvunnar. Sjá [tvíræsingu](04-dual-boot-install.md#turning-bitlocker-back-on).

### Uppsetning Secure Boot mistekst eða gefur villu

Sjá [úrræðaleitartöflu fyrir Secure Boot](49-security.md#troubleshooting).

## Uppfærslur

### Uppfærsla braut kerfið mitt

Farðu aftur í skyndimyndina sem tekin var rétt fyrir uppfærsluna: sjá [skyndimyndir kerfis](48-system-snapshots.md). Ef það lagar það ekki skaltu keyra `omarchy debug`, velja _Upload log_ og deila tenglinum í #omarchy-help á [Discord](https://omarchy.org/discord). Þegar allt annað bregst setur `omarchy reinstall` aftur upp alla sjálfgefna pakka og stillingar og skrifar yfir eigin stillingabreytingar þínar. Sjá [að endurstilla á sjálfgefið](44-dotfiles.md#resetting-to-the-defaults).

## Innskráning

### Lykilorðinu mínu er hafnað við innskráningu eða sudo

Þú slóst það líklega rangt inn tíu sinnum og varst læstur út. Útilokunin hverfur af sjálfu sér eftir tvær mínútur.

Ef þú ert með annan stjórnandareikning skaltu ýta á `Ctrl + Alt + F2` til að skrá þig inn á hann í textaskjá og keyra `sudo faillock --reset --user <your-username>`. Annars skaltu bíða eftir að útilokunin renni út áður en þú reynir aftur.

### Lykilorðið mitt er samþykkt en ég fer aftur á innskráningarskjáinn

Bilun í umhverfisskrá setu getur komið í veg fyrir að skjáborðið ræsist jafnvel þegar lykilorðið þitt er rétt. Þetta er sérstaklega vert að athuga eftir að þú breyttir `~/.config/uwsm/env.d/`.

Ýttu á `Ctrl + Alt + F2`, skráðu þig inn með venjulegu notendanafni þínu og lykilorði og skoðaðu notendaannál núverandi ræsingar:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Leitaðu að villu sem nefnir eina af umhverfisskránum þínum, svo sem `bad substitution`, rétt á undan skilaboðum um að merki umhverfisúttaks hafi ekki fundist. Færðu þá skrá út úr `env.d` áður en þú reynir að skrá þig inn aftur. Til dæmis, ef villan nefnir `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, setustjórinn sem ræsir skjáborðið, sleppir skrá með málskipunarvillu, en banvæn villa sem kemur aðeins fram á meðan skráin keyrir, eins og `bad substitution`, getur samt komið í veg fyrir að skjáborðið ræsist. Að fara aftur í skyndimynd kerfis lagar ekki þessar skrár, því `/home` er ekki fært aftur.

Þegar þú getur skráð þig inn skaltu laga vistaða afritið áður en þú færir það aftur. `sh -n` grípur málskipunarvillur án þess að keyra skrána, en getur ekki gripið allar villur sem eiga sér stað þegar hún er sótt inn. Haltu vinnandi skjáhermi opnum á meðan þú prófar breytingar.

### Skjáborðið ræsir ekki, eða vélin hefur of lítið minni fyrir það

Tiny er Omarchy án alls nema gluggastjórans. Þú færð Hyprland með flýtilyklunum þínum og alvöru gluggum, lítinn stöðustiku með vinnusvæðunum, klukkunni og rafhlöðunni og lítinn ræsara á `Super + Space` sem opnar forrit og endurræsir eða slekkur. Efri stikan, spjöld, tilkynningar og hreyfimyndir haldast slökkt.

Þú myndir vilja það í tveimur tilvikum: sem leið aftur inn þegar fulla skjáborðið kemur ekki upp, eða til að keyra vél með mjög lítið minni (2 GB fartölvu, Raspberry Pi) eða vél sem á að gefa allt minni sitt í eitt verk, eins og staðbundið líkan.

Til að komast inn í eina ræsingu, þegar skjáborðið er bilað:

1. Komdu upp ræsivalmyndinni á meðan tölvan ræsir. Á systemd-boot skaltu halda `Space` inni. Á Limine skaltu ýta á hvaða lykil sem er um leið og það birtist. (`omarchy boot backend` sagði þér hvorn þú ert með, þegar hlutirnir virkuðu enn; ef þú veist það ekki skaltu prófa bæði.)
2. Á systemd-boot skaltu velja _Tiny Omarchy_. Á Limine skaltu ýta á `e` á Omarchy-færsluna og bæta `omarchy.tiny` aftast á skipanalínu kjarnans.
3. Skráðu þig inn, opnaðu skjáhermi og lagaðu það sem er bilað. Næsta ræsing er aftur fulla skjáborðið.

Til að vera í Tiny þar til þú segir annað:

1. Opnaðu System-valmyndina (`Super + Escape`), haltu `Ctrl` inni, og _Reboot_ breytist í _Reboot into Tiny_. Eða keyrðu `omarchy system tiny on`.
2. Til að koma aftur skaltu keyra `omarchy system tiny off`, sem endurræsir í fulla skjáborðið.

`omarchy system tiny status` segir þér hvort þú ert í og hvor verður næsta ræsing.

Nokkrir hlutir virka öðruvísi í Tiny, því hlutarnir sem venjulega sjá um þá eru ekki í gangi:

- Að læsa með `Super + Ctrl + L`, loka lokinu eða setja í svefn skráir þig út á innskráningarskjáinn. Ekkert læsist þegar vélin situr aðgerðalaus.
- Engar tilkynningar eru til staðar.
- Wi-Fi og Bluetooth eru sett upp úr skjáherminum: `nmtui` fyrir Wi-Fi og `omarchy bluetooth start` til að kveikja á Bluetooth áður en þú notar `omarchy bluetooth`.
- Allt sem myndi skjóta upp glugga fyrir lykilorð þarf `sudo` í skjáhermi í staðinn.
- Þemum er breytt með `omarchy theme set`.

## Lyklaborð og skjár

### Allir Super-flýtilyklarnir mínir hættu að virka

Á sumum ASUS ROG og TUF fartölvum er `Fn + Super` samsetning sem auðvelt er að missa af og skiptir á fastbúnaðar Windows-lykilslæsingu (ætluð fyrir leiki svo þú farir ekki úr leik fyrir slysni). Ekkert á skjánum segir þér að það gerðist. Á meðan læsingin er á sendir Super alls ekkert frá sér, svo hver Omarchy-flýtilykill sem notar Super hættir bara, og það lítur út eins og Hyprland hafi brotnað.

Ýttu einu sinni á `Fn + Super` áður en þú grefur í `~/.config/hypr/`, og ef það færir Super ekki aftur skaltu ýta aftur svo þú skiljir læsinguna ekki eftir á. Þetta er ekki Fn-lock, sem breytir aðeins því sem F-lyklaröðin gerir.

### Sum forrit eru risastór á skjánum mínum

GTK og X11 forrit byrja teiknuð fyrir 2x skjá. Ef þú ert á 1x skjá skaltu velja 1x fyrir það í skjáspjaldinu (`Super + Ctrl + D`), endurræsa svo hvert forrit sem er of stórt. Sjá [skjái](34-monitors.md#when-some-apps-come-out-oversized).

Fyrir Spotify geturðu notað `Ctrl + Minus` til að minnka viðmótið (og `Ctrl + Plus` til að stækka það).

## Vélbúnaður

### Virkar allur vélbúnaðurinn minn?

Keyrðu `omarchy rollcall` í skjáhermi. Það athugar hlutina sem hafa tilhneigingu til að vanta á nýjum eða óvenjulegum vélbúnaði og segir stenst, fellur eða sleppt fyrir hvern, með ástæðunni:

| Athugun | Stenst þegar |
| --- | --- |
| `wifi` | Wi-Fi millistykkið er með rekli og NetworkManager getur notað það |
| `bluetooth` | Bluetooth-stýringin er með rekli og er kveikt |
| `audio-output` | Hátalarar eða heyrnartól ná til hljóðkerfisins |
| `audio-input` | Innbyggði hljóðneminn gerir það líka (fartölvur) |
| `panel` | Innbyggði skjárinn er tengdur (fartölvur) |
| `backlight` | Hægt er að stilla birtu innbyggða skjásins (fartölvur) |
| `touchpad` | Innbyggði snertiflöturinn greinist (fartölvur) |
| `graphics` | Skjáborðið er teiknað af GPU, ekki CPU |
| `battery` | Hægt er að lesa hleðslu og heilsu rafhlöðunnar |
| `services` | Engin kerfisþjónusta hefur brugðist |

Vélbúnaði sem vélin þín er ekki með er sleppt, og það sama gildir um þráðlausan búnað sem þú hefur slökkt á sjálfur. Vélbúnaður sem er til staðar án virks rekils er fall.

Nefndu athuganirnar til að keyra aðeins sumar, eins og `omarchy rollcall wifi bluetooth`. Það breytir engu og þarf ekkert lykilorð.

Skýrslan sleppir öllu persónulegu, eins og netnöfnum, raðnúmerum og notendanafninu þínu, svo þú getur límt hana beint í [vandamál á GitHub](https://github.com/omacom/omarchy/issues) eða #omarchy-help á Discord.

### Wi-Fi, Bluetooth, hljóð eða snertiflötur hætti bara að virka

Áður en þú endurræsir skaltu reyna að endurræsa viðkomandi hlut út af fyrir sig. _Update > Hardware_ í Omarchy-valmyndinni (`Super + Space`) er með Wi-Fi, Bluetooth, Audio og Trackpad, og að endurhlaða einum þeirra lagar meirihluta „það virkaði fyrir fimm mínútum“ aðstæðna: Bluetooth-heyrnartól sem vilja ekki tengjast aftur, snertiflöt sem dó eftir svefn, hljóð sem hvarf þegar þú tókst skjá úr sambandi.

### Ytri hátalararnir mínir spila ekki

Líklega vegna þess að þeir eru ekki stilltir sem aðalúttak. Smelltu á hátalaramerkið hægra megin á efri stikunni, og þá opnast hljóðstyrksspjaldið þar sem þú getur valið úttakstækið (og blandað hljóðstyrk hvers forrits líka).

### Hátalarar fartölvunnar minnar hljóma undarlega

Á sumum fartölvum beitir Omarchy sjálfkrafa hátalarastillingu sem leiðréttir tíðnisvörun innbyggðu hátalaranna. `omarchy audio tuning status` segir þér hvort ein sé virk á vélinni þinni, og `omarchy audio tuning off` slekkur á henni ef þú vilt frekar heyra hátalarana hráa.

### Svefn eða dvali virkar ekki áreiðanlega

Ekki allur vélbúnaður sefur vel. Þú getur falið svefn með `omarchy toggle suspend` og fjarlægt dvala með `omarchy hibernation remove`. Sjá [afl, svefn og dvala](37-system-sleep.md).

### Myndavélin á Intel Mac-tölvunni minni birtist ekki

Fastbúnaður hennar er sóttur þegar Mac-tölvan hefur verið á netinu. Sjá [FaceTime HD myndavélina](05-mac-support.md#the-facetime-hd-camera).

## Forrit

### Samþykkisgluggar 1Password fyrir SSH-umboðsmanninn eða CLI birtast ekki

Það eru tvær mögulegar ástæður:

1. Slökkt er á vélbúnaðarhröðun. Til að ítarlegi samþykkisglugginn birtist þarf að vera kveikt á _Settings > Advanced > Use Hardware Acceleration_ í 1Password. Þetta þarf endurræsingu til að byrja að virka.
2. Þú hefur ekki ræst 1Password síðan þú ræstir upp. Ræstu það, þá birtast gluggarnir.

![Ítarlegar stillingar 1Password með hak við Use Hardware Acceleration](images/troubleshooting-1password.webp)
