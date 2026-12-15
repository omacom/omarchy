# Shell उपकरण

मानक Linux उपकरणों के अलावा, Omarchy shell के लिए कई बेहतर उपकरणों के साथ भी आता है, वह command line जिस पर आप terminal में टाइप करते हैं। यहाँ मुख्य उपकरण दिए गए हैं।

| Tool | यह क्या करता है |
| --- | --- |
| `ff` (fzf) | फ़ाइलों को fuzzy-find करें |
| `cd` (Zoxide) | उन directories में जाएँ जहाँ आप पहले जा चुके हैं |
| `rg` (ripgrep) | फ़ाइलों की सामग्री खोजें |
| `ls` (eza) | directories की सूची देखें |
| `fd` | नाम से फ़ाइलें खोजें |
| `bat` | syntax highlighting के साथ फ़ाइल दिखाएँ |
| `tldr` | किसी भी command के संक्षिप्त उदाहरण |
| `yt-dlp` | video download करें |
| `try` | programming प्रयोगों को व्यवस्थित रखें |

## fzf

[fzf](https://junegunn.github.io/fzf/) आपको `ff` alias के ज़रिए फ़ाइलों की fuzzy finding देता है। किसी भी directory में जाएँ, `ff` टाइप करें, और आप उस tree में किसी भी फ़ाइल तक fuzzy तरीके से खोजते हुए पहुँच सकेंगे, जबकि दाईं ओर उन फ़ाइलों का preview देखते रहेंगे जिन तक आप अपनी खोज सीमित कर रहे हैं।

आप अपने command history में fzf से fuzzy find करने के लिए `Ctrl + R` का उपयोग कर सकते हैं।

Neovim में `Space Space` पर इसी तरह का fuzzy file finder अंतर्निहित है।

पूरा manual `man fzf` के ज़रिए देखा जा सकता है।

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) cd का विकल्प है। यह उन directories को याद रखता है जहाँ आप जा चुके हैं, ताकि अगली बार आप उन तक ज़्यादा आसानी से पहुँच सकें। मान लीजिए आप एक बार `cd ~/.config/omarchy` करते हैं। अगली बार, आप बस `cd omarchy` (या सिर्फ़ `cd oma` भी) कर सकते हैं, और Zoxide आपको सीधे वहाँ ले जाएगा।

पूरा manual `man zoxide` के ज़रिए देखा जा सकता है।

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) `rg <pattern> <path>` का उपयोग करके फ़ाइलों की सामग्री खोजता है, जैसे directory app में `Controller` के सभी उल्लेख खोजने के लिए `rg Controller app/`।

जब आप `Space S G` टाइप करते हैं तो Neovim भी इसी tool का उपयोग करता है।

पूरा manual `man rg` के ज़रिए देखा जा सकता है।

## eza

[eza](https://eza.rocks/) ls का विकल्प है। यह आपको ज़्यादा जानकारी, रंग और icons के साथ directory listings देता है। डिफ़ॉल्ट रूप से, eza को ls के रूप में alias किया गया है। आप दो स्तरों तक की nesting की listing पाने के लिए `lt` का भी उपयोग कर सकते हैं। `lsa` आपको hidden फ़ाइलों समेत listing देता है। और `lta` hidden फ़ाइलों के साथ nested listing देता है।

पूरा manual `man eza` के ज़रिए देखा जा सकता है।

## fd

[fd](https://github.com/sharkdp/fd) `find` का उपयोग में आसान विकल्प है। वर्तमान tree में `person.rb` नाम की फ़ाइल खोजने के लिए `fd person.rb` का उपयोग करें। `fd person.rb /` पूरे file system को खोजेगा। `fd person.rb / -H` hidden directories समेत पूरे file system को खोजता है।

पूरा manual `man fd` के ज़रिए देखा जा सकता है।

## bat

[bat](https://github.com/sharkdp/bat) syntax highlighting, line numbers और paging के साथ `cat` है। `bat somefile.rb` चलाएँ और आप समझ जाएँगे कि वापस जाना क्यों मुश्किल है। यह चुपचाप दूसरी जगहों पर भी आपके लिए काम कर रहा है: यही आपके man pages (वे manuals जो आप `man` से खोलते हैं) को रंग देता है, और यही `ff` में previews render करता है।

पूरा manual `man bat` के ज़रिए देखा जा सकता है।

## tldr

[tldr](https://tldr.sh/) उन man pages का इलाज है जो आपको एक भी उदाहरण दिखाने से पहले तीन screens इतिहास से खुलते हैं। `tldr tar` आपको वही मुट्ठी भर invocations देता है जो आप असल में चाहते थे।

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) YouTube और सैकड़ों अन्य sites से video download करता है। `yt-dlp <url>` उपलब्ध सर्वोत्तम quality को वर्तमान directory में ले आता है।

पूरा manual `man yt-dlp` के ज़रिए देखा जा सकता है।

## try

[try](https://github.com/tobi/try) date-stamped directories के साथ programming प्रयोगों को manage करना आसान बनाता है। सभी प्रयोग `~/Work/tries` में रहते हैं और आप `try` के ज़रिए उन तक पहुँच सकते हैं।

## Project bin directories

Omarchy किसी project की `bin/` directory को अपने आप `PATH` में नहीं जोड़ता। विश्वसनीय project-local tools को स्पष्ट relative path के साथ चलाएँ, जैसे `bin/rails` या `./bin/dev`।
