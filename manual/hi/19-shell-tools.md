# शेल टूल्स

मानक Linux टूल्स के अलावा, Omarchy कई बेहतर शेल टूल्स के साथ भी आता है। ये हैं मुख्य टूल्स।

## fzf

[fzf](https://junegunn.github.io/fzf/) आपको `ff` alias के ज़रिए फ़ाइलों की fuzzy finding देता है। किसी भी directory में जाएँ, `ff` टाइप करें, और आप उस tree की किसी भी फ़ाइल तक fuzzy find करके पहुँच पाएँगे, साथ ही दाईं ओर उन फ़ाइलों का preview भी देखते रहेंगे जिन पर आप दायरा सीमित कर रहे हैं।

आप अपने command history में fzf से fuzzy find करने के लिए `Ctrl + R` का इस्तेमाल कर सकते हैं।

Neovim में इसी तरह का fuzzy file finder `Space Space` पर बिल्ट-इन है।

पूरा मैनुअल `man fzf` के माध्यम से पाया जा सकता है।

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) cd का एक प्रतिस्थापन है। यह उन directories को याद रखता है जिनमें आप पहले गए हैं, ताकि अगली बार आप उन पर और आसानी से जा सकें। मान लीजिए आप एक बार `cd ~/.config/omarchy` करते हैं। अगली बार, आप बस `cd omarchy` (या सिर्फ़ `cd oma`) कर सकते हैं, और Zoxide आपको सीधे वहाँ ले जाएगा।

पूरा मैनुअल `man zoxide` के माध्यम से पाया जा सकता है।

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) `rg <pattern> <path>` का इस्तेमाल करके फ़ाइलों की सामग्री खोजता है, जैसे directory app में `Controller` के सभी उल्लेख खोजने के लिए `rg Controller app/`।

जब आप `Space S G` टाइप करते हैं तो Neovim भी इसी टूल का इस्तेमाल करता है।

पूरा मैनुअल `man rg` के माध्यम से पाया जा सकता है।

## eza

[eza](https://eza.rocks/) ls का एक प्रतिस्थापन है। यह आपको ज़्यादा जानकारी, रंग और icons के साथ directory listings देता है। डिफ़ॉल्ट रूप से, eza को ls के रूप में alias किया गया है। आप दो स्तरों तक की nesting की listing पाने के लिए `lt` का भी इस्तेमाल कर सकते हैं। `lsa` आपको छिपी हुई फ़ाइलों समेत listing देता है। और `lta` छिपी हुई फ़ाइलों के साथ एक nested listing देता है।

पूरा मैनुअल `man eza` के माध्यम से पाया जा सकता है।

## fd

[fd](https://github.com/sharkdp/fd) `find` का इस्तेमाल में आसान प्रतिस्थापन है। वर्तमान tree के भीतर `person.rb` नाम की फ़ाइल खोजने के लिए `fd person.rb` का इस्तेमाल करें। `fd person.rb /` पूरे file system को खोजेगा। `fd person.rb / -H` छिपी हुई directories समेत पूरे file system को खोजता है।

पूरा मैनुअल `man fd` के माध्यम से पाया जा सकता है।

## bat

[bat](https://github.com/sharkdp/bat) syntax highlighting, line numbers और paging के साथ `cat` है। `bat somefile.rb` चलाएँ और आप समझ जाएँगे कि वापस लौटना क्यों मुश्किल है। यह दूसरी जगहों पर भी चुपचाप आपके लिए काम कर रहा है: यही आपके man pages को रंग देता है, और यही `ff` में previews को render करता है।

पूरा मैनुअल `man bat` के माध्यम से पाया जा सकता है।

## tldr

[tldr](https://tldr.sh/) उन man pages का इलाज है जो आपको एक भी उदाहरण दिखाने से पहले इतिहास की तीन screens के साथ खुलते हैं। `tldr tar` आपको वे मुट्ठी भर invocations देता है जो आप असल में चाहते थे।

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) YouTube और सैकड़ों अन्य sites से video download करता है। `yt-dlp <url>` उपलब्ध सबसे अच्छी गुणवत्ता को वर्तमान directory में ले आता है।

पूरा मैनुअल `man yt-dlp` के माध्यम से पाया जा सकता है।

## try

[try](https://github.com/tobi/try) date-stamped directories के साथ programming experiments को manage करना आसान बनाता है। सभी experiments `~/Work/tries` में रहते हैं और आप `try` के ज़रिए उन तक पहुँच सकते हैं।

Omarchy किसी project की `bin/` directory को अपने आप `PATH` में नहीं जोड़ता। विश्वसनीय project-local टूल्स को स्पष्ट relative path के साथ चलाएँ, जैसे `bin/rails` या `./bin/dev`।
