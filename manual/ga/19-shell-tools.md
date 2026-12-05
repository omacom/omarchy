# Uirlisí Blaosc

Chomh maith leis na huirlisí caighdeánacha Linux, tagann roinnt uirlisí blaosc feabhsaithe le Omarchy freisin. Seo iad na príomhchinn.

## fzf

Tugann [fzf](https://junegunn.github.io/fzf/) cuardach doiléir comhad duit tríd an ailias `ff`. Téigh go dtí aon eolaire, clóscríobh `ff`, agus beidh tú in ann do bhealach a chuardach go doiléir chuig aon chomhad sa chrann sin, agus réamhamharc á fheiceáil agat ar na comhaid atá á chúngú agat ar an taobh deas.

Is féidir leat `Ctrl + R` a úsáid chun fzf a úsáid chun cuardach doiléir a dhéanamh trí do stair orduithe.

Tá an cineál céanna aimsitheora doiléir comhad ionsuite ag Neovim ar `Space Space`.

Is féidir an lámhleabhar iomlán a fháil trí `man fzf`.

## Zoxide

Is athsholáthar é [Zoxide](https://github.com/ajeetdsouza/zoxide) ar cd. Is cuimhin leis na heolairí ina raibh tú, ionas gur féidir leat léim chucu níos éasca an chéad uair eile. Abair go ndéanann tú `cd ~/.config/omarchy` uair amháin. An chéad uair eile, is féidir leat `cd omarchy` a dhéanamh (nó fiú `cd oma` amháin), agus tabharfaidh Zoxide go díreach ann thú.

Is féidir an lámhleabhar iomlán a fháil trí `man zoxide`.

## ripgrep

Cuardaíonn [ripgrep](https://github.com/BurntSushi/ripgrep) ábhar comhad trí `rg <pattern> <path>` a úsáid, cosúil le `rg Controller app/` chun gach tagairt do `Controller` san eolaire app a aimsiú.

Úsáideann Neovim an uirlis seo freisin nuair a chlóscríobhann tú `Space S G`.

Is féidir an lámhleabhar iomlán a fháil trí `man rg`.

## eza

Is athsholáthar é [eza](https://eza.rocks/) ar ls. Tugann sé liostuithe eolaire duit le níos mó faisnéise, dath, agus deilbhíní. De réir réamhshocraithe, tá eza curtha mar ailias ar ls. Is féidir leat `lt` a úsáid freisin chun liostú de dhá leibhéal doimhneachta neadaithe a fháil. Tugann `lsa` liostú duit lena n-áirítear comhaid fholaithe. Agus tugann `lta` liostú neadaithe le comhaid fholaithe.

Is féidir an lámhleabhar iomlán a fháil trí `man eza`.

## fd

Is athsholáthar é [fd](https://github.com/sharkdp/fd) ar `find` atá níos éasca le húsáid. Úsáid `fd person.rb` chun comhad darb ainm `person.rb` a aimsiú laistigh den chrann reatha. Cuardóidh `fd person.rb /` an córas comhad ar fad. Cuardaíonn `fd person.rb / -H` an córas comhad ar fad, eolairí folaithe san áireamh.

Is féidir an lámhleabhar iomlán a fháil trí `man fd`.

## bat

Is éard é [bat](https://github.com/sharkdp/bat) ná `cat` le haibhsiú comhréire, uimhreacha línte, agus págáil. Rith `bat somefile.rb` agus feicfidh tú cén fáth a bhfuil sé deacair dul ar ais. Tá sé ag obair duit go ciúin in áiteanna eile freisin: is é a chuireann dath ar do leathanaigh man, agus a rindreálann na réamhamhairc in `ff`.

Is féidir an lámhleabhar iomlán a fháil trí `man bat`.

## tldr

Is é [tldr](https://tldr.sh/) an freacairt ar leathanaigh man a thosaíonn le trí scáileán staire sula dtaispeánann siad fiú sampla amháin duit. Tugann `tldr tar` an dornán glaonna duit a bhí uait i ndáiríre.

## yt-dlp

Íoslódálann [yt-dlp](https://github.com/yt-dlp/yt-dlp) físeán ó YouTube agus ó na céadta suíomh eile. Gabhann `yt-dlp <url>` an cháilíocht is fearr atá ar fáil isteach san eolaire reatha.

Is féidir an lámhleabhar iomlán a fháil trí `man yt-dlp`.

## try

Déanann [try](https://github.com/tobi/try) éasca é turgnaimh ríomhchlárúcháin a bhainistiú le heolairí a bhfuil stampa dáta orthu. Tá gach turgnamh ina chónaí in `~/Work/tries` agus is féidir leat rochtain a fháil orthu trí `try`.

Ní chuireann Omarchy eolaire `bin/` tionscadail le `PATH` go huathoibríoch. Rith uirlisí áitiúla iontaofa an tionscadail le conair choibhneasta shoiléir, amhail `bin/rails` nó `./bin/dev`.
