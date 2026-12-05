# Zana za Shell

Mbali na zana za kawaida za Linux, Omarchy pia huja na rundo la zana za shell zilizoimarishwa. Hizi hapa ndizo muhimu zaidi.

## fzf

[fzf](https://junegunn.github.io/fzf/) hukupa utafutaji wa faili usiohitaji ulinganifu kamili kupitia jina mbadala `ff`. Nenda kwenye saraka yoyote, andika `ff`, na utaweza kutafuta kwa ulinganifu usio kamili hadi faili yoyote katika mti huo, huku ukiona hakikisho la faili unazozichuja upande wa kulia.

Unaweza kutumia `Ctrl + R` kutumia fzf kutafuta kwa ulinganifu usio kamili katika historia yako ya amri.

Neovim ina kitafuta faili cha aina hiyo hiyo kilichojengwa ndani kwenye `Space Space`.

Mwongozo kamili unaweza kupatikana kupitia `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) ni mbadala wa cd. Hukumbuka saraka ulizokuwa ndani yake, ili uweze kuruka kwenda humo kwa urahisi zaidi wakati ujao. Tuseme unafanya `cd ~/.config/omarchy` mara moja. Wakati ujao, unaweza kufanya tu `cd omarchy` (au hata `cd oma` tu), na Zoxide itakupeleka huko moja kwa moja.

Mwongozo kamili unaweza kupatikana kupitia `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) hutafuta yaliyomo ndani ya faili kwa kutumia `rg <pattern> <path>`, kama `rg Controller app/` kupata kila panapotajwa `Controller` katika saraka app.

Zana hii pia hutumiwa na Neovim unapoandika `Space S G`.

Mwongozo kamili unaweza kupatikana kupitia `man rg`.

## eza

[eza](https://eza.rocks/) ni mbadala wa ls. Hukupa orodha za saraka zenye maelezo zaidi, rangi, na aikoni. Kwa chaguo-msingi, eza imepewa jina mbadala la ls. Unaweza pia kutumia `lt` kupata orodha ya viwango viwili vya kina vya saraka zilizowekwa ndani ya nyingine. `lsa` hukupa orodha ikijumuisha faili zilizofichwa. Na `lta` orodha ya saraka zilizowekwa ndani ya nyingine ikiwa na faili zilizofichwa.

Mwongozo kamili unaweza kupatikana kupitia `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) ni mbadala rahisi zaidi kutumia wa `find`. Tumia `fd person.rb` kupata faili inayoitwa `person.rb` ndani ya mti wa sasa. `fd person.rb /` itatafuta mfumo mzima wa faili. `fd person.rb / -H` hutafuta mfumo mzima wa faili, ikijumuisha saraka zilizofichwa.

Mwongozo kamili unaweza kupatikana kupitia `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) ni `cat` yenye uangazaji wa sintaksia, nambari za mistari, na upaginishaji. Tekeleza `bat somefile.rb` na utaona kwa nini ni vigumu kurudi nyuma. Pia inakufanyia kazi kimya kimya kwingineko: ndiyo inayopak rangi kurasa zako za man, na ndiyo inayochora hakikisho katika `ff`.

Mwongozo kamili unaweza kupatikana kupitia `man bat`.

## tldr

[tldr](https://tldr.sh/) ni tiba dhidi ya kurasa za man zinazofunguka kwa skrini tatu za historia kabla ya kukuonyesha mfano hata mmoja. `tldr tar` hukupa miito michache uliyoitaka kweli.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) hupakua video kutoka YouTube na mamia ya tovuti nyingine. `yt-dlp <url>` hunyakua ubora bora zaidi unaopatikana na kuuweka katika saraka ya sasa.

Mwongozo kamili unaweza kupatikana kupitia `man yt-dlp`.

## try

[try](https://github.com/tobi/try) hurahisisha kusimamia majaribio ya upangaji programu kwa saraka zenye mhuri wa tarehe. Majaribio yote huishi katika `~/Work/tries` na unaweza kuyafikia kupitia `try`.

Omarchy haiongezi saraka ya `bin/` ya mradi kwenye `PATH` kiotomatiki. Tekeleza zana za ndani ya mradi unazoziamini kwa njia jamaa ya wazi, kama vile `bin/rails` au `./bin/dev`.
