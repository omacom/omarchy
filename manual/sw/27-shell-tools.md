# Zana za Shell

Mbali na zana za kawaida za Linux, Omarchy pia huja na mkusanyiko wa zana zilizoboreshwa kwa ajili ya shell, mstari wa amri unaoandika kwenye terminal. Hizi hapa ndizo muhimu zaidi.

| Zana | Inachofanya |
| --- | --- |
| `ff` (fzf) | Tafuta faili kwa utafutaji hafifu |
| `cd` (Zoxide) | Ruka hadi kwenye saraka ulizowahi kuwa |
| `rg` (ripgrep) | Tafuta yaliyomo ndani ya faili |
| `ls` (eza) | Orodhesha saraka |
| `fd` | Tafuta faili kwa jina |
| `bat` | Onyesha faili kwa kuangazia sintaksia |
| `tldr` | Mifano mifupi kwa amri yoyote |
| `yt-dlp` | Pakua video |
| `try` | Weka majaribio ya upangaji programu katika mpangilio |

## fzf

[fzf](https://junegunn.github.io/fzf/) hukupa utafutaji hafifu wa faili kupitia kiambishi `ff`. Nenda kwenye saraka yoyote, andika `ff`, na utaweza kutafuta kwa njia hafifu hadi kwenye faili yoyote katika mti huo, huku ukiona hakiki ya faili unazozichuja upande wa kulia.

Unaweza kutumia `Ctrl + R` kutumia fzf kutafuta kwa njia hafifu katika historia yako ya amri.

Neovim ina aina hiyo hiyo ya kitafutaji hafifu cha faili kilichojengwa ndani kwenye `Space Space`.

Mwongozo kamili unaweza kupatikana kupitia `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) ni mbadala wa cd. Hukumbuka saraka ulizowahi kuwa, hivyo unaweza kuruka kwazo kwa urahisi zaidi wakati ujao. Sema unafanya `cd ~/.config/omarchy` mara moja. Wakati ujao, unaweza kufanya tu `cd omarchy` (au hata tu `cd oma`), na Zoxide itakupeleka huko moja kwa moja.

Mwongozo kamili unaweza kupatikana kupitia `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) hutafuta yaliyomo ndani ya faili kwa kutumia `rg <pattern> <path>`, kama `rg Controller app/` kupata mitajo yote ya `Controller` katika saraka app.

Zana hii pia hutumiwa na Neovim unapoandika `Space S G`.

Mwongozo kamili unaweza kupatikana kupitia `man rg`.

## eza

[eza](https://eza.rocks/) ni mbadala wa ls. Hukupa orodha za saraka zenye taarifa zaidi, rangi, na aikoni. Kwa chaguo-msingi, eza imepewa kiambishi kama ls. Unaweza pia kutumia `lt` kupata orodha ya viwango viwili vya kina vya uwekaji ndani. `lsa` hukupa orodha ikijumuisha faili zilizofichwa. Na `lta` orodha iliyowekwa ndani yenye faili zilizofichwa.

Mwongozo kamili unaweza kupatikana kupitia `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) ni mbadala rahisi zaidi kutumia badala ya `find`. Tumia `fd person.rb` kutafuta faili inayoitwa `person.rb` ndani ya mti wa sasa. `fd person.rb /` itatafuta mfumo mzima wa faili. `fd person.rb / -H` hutafuta mfumo mzima wa faili, ikijumuisha saraka zilizofichwa.

Mwongozo kamili unaweza kupatikana kupitia `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) ni `cat` yenye kuangazia sintaksia, nambari za mistari, na upangaji kurasa. Endesha `bat somefile.rb` na utaona kwa nini ni vigumu kurudi nyuma. Pia inakufanyia kazi kimya kimya mahali pengine: ndiyo inayopaka rangi kurasa zako za man (miongozo unayoifungua kwa `man`), na ndiyo inayoonyesha hakiki katika `ff`.

Mwongozo kamili unaweza kupatikana kupitia `man bat`.

## tldr

[tldr](https://tldr.sh/) ni dawa dhidi ya kurasa za man zinazofunguka kwa skrini tatu za historia kabla ya kukuonyesha mfano mmoja tu. `tldr tar` hukupa miito michache ambayo ulitaka kweli.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) hupakua video kutoka YouTube na mamia ya tovuti nyingine. `yt-dlp <url>` huchukua ubora bora unaopatikana na kuuweka katika saraka ya sasa.

Mwongozo kamili unaweza kupatikana kupitia `man yt-dlp`.

## try

[try](https://github.com/tobi/try) hurahisisha kudhibiti majaribio ya upangaji programu kwa saraka zenye muhuri wa tarehe. Majaribio yote huishi katika `~/Work/tries` na unaweza kuyafikia kupitia `try`.

## Saraka za bin za mradi

Omarchy haiongezi saraka ya `bin/` ya mradi kwenye `PATH` kiotomatiki. Endesha zana za ndani ya mradi unazoziamini kwa njia dhahiri ya jamaa, kama vile `bin/rails` au `./bin/dev`.
