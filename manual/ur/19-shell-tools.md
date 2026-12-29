# شیل ٹولز

معیاری Linux ٹولز کے علاوہ، Omarchy میں کئی بہتر شیل ٹولز بھی شامل ہیں۔ یہاں اہم ترین ٹولز پیش ہیں۔

## fzf

[fzf](https://junegunn.github.io/fzf/) آپ کو `ff` alias کے ذریعے فائلز کی fuzzy finding کی سہولت دیتا ہے۔ کسی بھی directory میں جائیں، `ff` ٹائپ کریں، اور آپ اس پورے tree میں کسی بھی فائل تک fuzzy find کرتے ہوئے پہنچ سکیں گے، جبکہ دائیں جانب ان فائلز کا preview بھی نظر آئے گا جن تک آپ اپنی تلاش کو محدود کر رہے ہیں۔

آپ اپنی command history میں fuzzy find کرنے کے لیے fzf استعمال کرنے کے واسطے `Ctrl + R` استعمال کر سکتے ہیں۔

Neovim میں بھی اسی قسم کا fuzzy file finder `Space Space` پر built in موجود ہے۔

مکمل manual `man fzf` کے ذریعے مل سکتا ہے۔

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) cd کا متبادل ہے۔ یہ ان directories کو یاد رکھتا ہے جن میں آپ جا چکے ہیں، تاکہ اگلی بار آپ ان تک زیادہ آسانی سے پہنچ سکیں۔ فرض کریں آپ ایک بار `cd ~/.config/omarchy` کرتے ہیں۔ اگلی بار، آپ صرف `cd omarchy` (یا صرف `cd oma`) کر سکتے ہیں، اور Zoxide آپ کو سیدھا وہیں لے جائے گا۔

مکمل manual `man zoxide` کے ذریعے مل سکتا ہے۔

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) `rg <pattern> <path>` استعمال کر کے فائلز کے مواد میں تلاش کرتا ہے، جیسے directory app میں `Controller` کے تمام ذکر تلاش کرنے کے لیے `rg Controller app/`۔

یہ ٹول Neovim بھی استعمال کرتا ہے جب آپ `Space S G` ٹائپ کرتے ہیں۔

مکمل manual `man rg` کے ذریعے مل سکتا ہے۔

## eza

[eza](https://eza.rocks/) ls کا متبادل ہے۔ یہ آپ کو زیادہ معلومات، رنگ اور icons کے ساتھ directory listings دیتا ہے۔ بطور default، eza کو ls کے طور پر alias کیا گیا ہے۔ آپ nesting کے دو درجوں تک کی listing حاصل کرنے کے لیے `lt` بھی استعمال کر سکتے ہیں۔ `lsa` آپ کو hidden files سمیت listing دیتا ہے۔ اور `lta` hidden files کے ساتھ ایک nested listing دیتا ہے۔

مکمل manual `man eza` کے ذریعے مل سکتا ہے۔

## fd

[fd](https://github.com/sharkdp/fd) `find` کا زیادہ آسان متبادل ہے۔ موجودہ tree میں `person.rb` نامی فائل تلاش کرنے کے لیے `fd person.rb` استعمال کریں۔ `fd person.rb /` پورے file system میں تلاش کرے گا۔ `fd person.rb / -H` hidden directories سمیت پورے file system میں تلاش کرتا ہے۔

مکمل manual `man fd` کے ذریعے مل سکتا ہے۔

## bat

[bat](https://github.com/sharkdp/bat) syntax highlighting، line numbers اور paging کے ساتھ `cat` ہے۔ `bat somefile.rb` چلائیں اور آپ کو سمجھ آ جائے گا کہ واپس جانا کیوں مشکل ہے۔ یہ خاموشی سے دوسری جگہوں پر بھی آپ کے لیے کام کر رہا ہے: یہی آپ کے man pages کو رنگ دیتا ہے، اور یہی `ff` میں previews کو render کرتا ہے۔

مکمل manual `man bat` کے ذریعے مل سکتا ہے۔

## tldr

[tldr](https://tldr.sh/) ان man pages کا علاج ہے جو ایک بھی مثال دکھانے سے پہلے تین screens پر محیط تاریخ سے شروع ہوتے ہیں۔ `tldr tar` آپ کو وہ چند invocations دیتا ہے جو آپ اصل میں چاہتے تھے۔

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) YouTube اور سینکڑوں دیگر sites سے video download کرتا ہے۔ `yt-dlp <url>` موجودہ directory میں دستیاب بہترین quality حاصل کرتا ہے۔

مکمل manual `man yt-dlp` کے ذریعے مل سکتا ہے۔

## try

[try](https://github.com/tobi/try) date-stamped directories کے ساتھ programming experiments کو منظم کرنا آسان بناتا ہے۔ تمام experiments `~/Work/tries` میں رہتے ہیں اور آپ `try` کے ذریعے ان تک رسائی حاصل کر سکتے ہیں۔

Omarchy کسی project's `bin/` directory کو خودکار طور پر `PATH` میں شامل نہیں کرتا۔ قابلِ اعتماد project-local tools کو واضح relative path کے ساتھ چلائیں، جیسے `bin/rails` یا `./bin/dev`۔
