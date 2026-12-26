# Vafrar

Omarchy fylgir [Google Chrome](https://www.google.com/chrome/) sem sjálfgefinn vafri. `Super + Shift + Return` (eða `Super + Shift + B`) opnar hann, og `Super + Shift + Alt + B` opnar einkaglugga. Hann er lagaður að þema restarinnar af kerfinu þínu, og það er inni í honum sem hvert [vefforrit](19-web-apps.md) keyrir.

![Google Chrome í Omarchy-þemanu þar sem omarchy.org er sýnt](images/browsers-chrome.webp)

Chrome opnar beint í vafraglugga: það er enginn velkominna skjár eða innskráningarbeiðni, notkunartölfræði og hrunskýrslur eru ekki sendar til Google, og slökkt er á kynningum um persónuvernd auglýsinga. Þú getur samt skráð þig inn á Google-reikninginn þinn með prófílhnappnum hvenær sem þú vilt samstillingu.

Ef Chrome er ekki eftir þínum smekk ertu ekki fastur með hann. Undir _Install > Browser_ í Omarchy-valmyndinni finnur þú [Chromium](https://www.chromium.org/) (hreinu opnu útgáfuna sem Chrome er búinn til úr), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) og [Ladybird](https://ladybird.org/) (Edge aðeins á x86-vélum). Veldu einn, þá setur Omarchy hann upp, stillir hann með skynsamlegum sjálfgefnum stillingum og beitir núverandi þema þínu á hann.

## Að gera einn að sjálfgefnum

Að setja upp vafra gerir hann ekki að sjálfgefnum. Til að skipta skaltu fara í _Setup > Defaults > Browser_ og velja einn. Núverandi sjálfgefinn vafri er merktur með hak, og ef þú velur vafra sem þú átt ekki enn er hann settur upp fyrst.

Í skelinni er það:

```bash
omarchy default browser firefox
```

Keyrðu skipunina án viðfangs og hún segir þér hver sjálfgefinn vafri er. Þetta setur sjálfgefinn vafra fyrir allt kerfið, svo það eru ekki bara flýtilyklar Omarchy sem fylgja með. Allt sem opnar tengil, allt frá spjallforriti til skipunar í skel, fer í vafrann sem þú valdir.

## Afrita vefslóð og sækja myndband

Vafrarnir í Chromium-fjölskyldunni (Chromium sjálfur, Chrome, Edge, Brave og Brave Origin) koma með þrjár Omarchy-viðbætur: tvær sem ná út úr vafranum og inn í restina af kerfinu þínu, og eina sem snyrtir WhatsApp til.

**Copy URL** setur vefslóð núverandi flipa á klippiborðið þitt með `Alt + Shift + L`. Það er fljótlegra en að smella í veffangastikuna og afrita, og af því að þetta fer í gegnum klippiborð kerfisins en ekki vafrans færðu tilkynningu frá Omarchy sem staðfestir það, og vefslóðin er strax tiltæk í [sögu klippiborðs](11-unified-clipboard-history.md) og öllum öðrum forritum. Það er líka hnappur á verkfærastikunni ef þú kýst frekar að smella.

**Download Video** nær í myndbandið sem er í spilun á síðunni sem þú ert að skoða með `Alt + Shift + D`. Hún afhendir vefslóðina til [yt-dlp](https://github.com/yt-dlp/yt-dlp), svo hún virkar á miklu fleiru en bara YouTube, og niðurhalið lendir í `~/Videos`. Tilkynning fylgir niðurhalinu með nafni þess og stærð og spilar myndbandið þegar þú smellir á hana í lokin. Ef niðurhalið mistekst segir hún af hverju og býður upp á að reyna aftur. Stilltu `OMARCHY_YTDLP_DIR` ef þú vilt frekar að skrárnar fari eitthvað annað. Sjá [Algengar spurningar](51-faq.md) um hvar eigi að setja umhverfisbreytur.

Báðar viðbæturnar tala við Omarchy í gegnum lítið hjálparforrit sem er sett upp fyrir þig ásamt vafranum. Það er sá hluti sem gerir myndbandi af vefsíðu kleift að enda í heimamöppunni þinni og vefslóð að enda í sögu klippiborðsins þíns, sem venjuleg viðbót getur ekki gert upp á eigin spýtur.

**WhatsApp Slim** lætur WhatsApp Web fylgja þema kerfisins þíns og fellir saman spjalllistann þegar glugginn er þröngur.

Þetta er eingöngu fyrir Chromium-fjölskylduna. Firefox og Zen fá þetta ekki.

## Firefox og Zen

Firefox og Zen eru önnur fjölskylda, svo þeir fá aðra meðferð: Omarchy setur þá upp með skynsamlegum sjálfgefnum stillingum og skiptir þeim yfir í innbyggðan Wayland-ham (Wayland er skjákerfið sem Omarchy keyrir á), sem þú vilt hafa fyrir brotakvörðun og mjúka skrunun með snertifleti.

Þeir fá ekki Chromium-viðbæturnar hér að ofan og Omarchy þemar þá ekki, svo þeir hlutar upplifunarinnar eru þínir að setja upp.

## Ladybird

Ladybird er vafri skrifaður frá grunni, með eigin vél í stað vélar Chromium eða Firefox. Hann er enn á alfa-stigi, svo búastu við vefsíðum sem virka ekki enn, og Omarchy setur hann upp eins og hann kemur: engar viðbætur, ekkert þema, engar stefnur. Hann hefur heldur engan einkaglugga, svo `Super + Shift + Alt + B` opnar hann með tímabundnum prófíl sem er eytt þegar þú lokar honum. [Vefforrit](19-web-apps.md) halda áfram að keyra í Chrome eða Chromium.

## Að fjarlægja einn aftur

Sérhvern þessara vafra, Chrome þar með talinn, er hægt að fjarlægja aftur undir _Remove > Browser_. Tenglar fara þá til Chrome eða Chromium ef hinn er enn uppsettur.
