# Vafrar

Omarchy kemur með [Google Chrome](https://www.google.com/chrome/) sem sjálfgefnum vafra. `Super + Shift + Return` (eða `Super + Shift + B`) opnar hann og `Super + Shift + Alt + B` opnar einkaglugga. Hann er með þema sem fer saman við restina af kerfinu þínu og það er hann sem öll [vefforrit](19-web-apps.md) keyra í.

![Google Chrome í Omarchy-þemanu með omarchy.org](images/browsers-chrome.webp)

Chrome opnar beint í vafraglugga: enginn móttökuskjár eða áminning um innskráningu, notkunartölfræði og hrunskýrslur eru ekki sendar til Google og spurningarnar um auglýsingapersónuvernd eru slökktar. Þú getur samt skráð þig inn á Google-reikninginn þinn með prófílhnappnum hvenær sem þú vilt samstillingu.

Ef Chrome er ekki þinn tebolli ertu ekki fastur með hann. Undir _Install > Browser_ í Omarchy-valmyndinni finnur þú [Chromium](https://www.chromium.org/) (hreinu opnu útgáfuna sem Chrome er byggður á), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) og [Ladybird](https://ladybird.org/) (Edge aðeins á x86-vélum). Veldu einn og Omarchy setur hann upp, stillir hann með skynsamlegum sjálfgefnum stillingum og setur núverandi þema þitt á hann.

## Að gera einn að sjálfgefnum vafra

Að setja upp vafra gerir hann ekki að sjálfgefnum vafra. Til að skipta ferðu í _Setup > Defaults > Browser_ og velur einn. Núverandi sjálfgefni vafrinn er merktur með haki og ef þú velur vafra sem þú átt ekki enn setur hann hann upp fyrst.

Frá skelinni er það:

```bash
omarchy default browser firefox
```

Keyrðu það án viðfangs og það segir þér hver sjálfgefni vafrinn er núna. Þetta stillir sjálfgefinn vafra fyrir allt kerfið, svo það eru ekki bara flýtilyklar Omarchy sem fylgja með. Allt sem opnar hlekk, frá spjallforriti til skipunar í skel, fer í vafrann sem þú valdir.

## Afrita vefslóð og sækja myndband

Vafrarnir í Chromium-ættinni (Chromium sjálfur, Chrome, Edge, Brave og Brave Origin) koma með þremur Omarchy-viðbótum: tveimur sem ná út úr vafranum og inn í restina af kerfinu þínu og einni sem snyrtir til í WhatsApp.

**Copy URL** setur vistfang núverandi flipa á klippiborðið þitt með `Alt + Shift + L`. Það er hraðara en að smella í vistfangastikuna og afrita og þar sem það fer í gegnum klippiborð kerfisins frekar en klippiborð vafrans færðu tilkynningu frá Omarchy sem staðfestir það og vefslóðin er strax tiltæk í [sögu klippiborðs](11-unified-clipboard-history.md) og öllum öðrum forritum. Það er líka hnappur á tækjastikunni ef þú kýst frekar að smella.

**Download Video** grípur myndbandið sem er í spilun á síðunni sem þú ert að skoða með `Alt + Shift + D`. Það afhendir [yt-dlp](https://github.com/yt-dlp/yt-dlp) vefslóðina, svo það virkar á miklu fleiru en YouTube, og niðurhalið lendir í `~/Videos`. Framvindan birtist í sama skjábirtinum og hljóðstyrkur og birtustig nota og uppfærist á staðnum í stað þess að hrúga upp tilkynningum. Stilltu `OMARCHY_YTDLP_DIR` ef þú vilt frekar að skrárnar fari eitthvað annað. Sjá [FAQ](51-faq.md) um hvar á að setja umhverfisbreytur.

Báðar viðbæturnar tala við Omarchy í gegnum lítinn hjálpara sem er settur upp fyrir þig ásamt vafranum. Það er sá hluti sem gerir myndbandi af vefsíðu kleift að lenda í heimamöppunni þinni og vefslóð að lenda í sögu klippiborðsins þíns, sem venjuleg viðbót getur ekki gert ein síns liðs.

**WhatsApp Slim** lætur WhatsApp Web fylgja þema kerfisins þíns og fellir saman spjalllistann hans þegar glugginn er mjór.

Þessar eru aðeins fyrir Chromium-ættina. Firefox og Zen fá þær ekki.

## Firefox og Zen

Firefox og Zen eru önnur ætt, svo þeir fá aðra meðferð: Omarchy setur þá upp með skynsamlegum sjálfgefnum stillingum og setur þá í innbyggðan Wayland-ham (Wayland er birtingarkerfið sem Omarchy keyrir á), sem þú vilt fyrir brotakvörðun og mjúka flettingu með snertifleti.

Þeir fá ekki Chromium-viðbæturnar hér að ofan og Omarchy setur ekki þema á þá, svo þeir hlutar upplifunarinnar eru þínir að setja upp.

## Ladybird

Ladybird er vafri skrifaður frá grunni, með eigin vél frekar en vél Chromium eða Firefox. Hann er enn á alfa-stigi, svo búastu við vefsíðum sem virka ekki enn, og Omarchy setur hann upp eins og hann kemur: engar viðbætur, ekkert þema, engar stefnur. Hann hefur heldur engan einkaglugga, svo `Super + Shift + Alt + B` opnar hann með bráðabirgðaprófíl sem er eytt þegar þú lokar honum. [Vefforrit](19-web-apps.md) halda áfram að keyra í Chrome eða Chromium.

## Að fjarlægja einn aftur

Hvern sem er þessara vafra, Chrome meðtalinn, er hægt að taka aftur af undir _Remove > Browser_. Hlekkir fara þá í Chrome eða Chromium ef hinn er enn uppsettur.
