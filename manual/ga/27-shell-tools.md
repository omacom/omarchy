# Uirlisí Blaosc

Chomh maith leis na huirlisí caighdeánacha Linux, tagann go leor uirlisí feabhsaithe le Omarchy freisin don bhlasc, an líne ordaithe a chlóscríobhann tú inti sa teirminéal. Seo iad na cinn is tábhachtaí.

| Uirlis | Cad a dhéanann sí |
| --- | --- |
| `ff` (fzf) | Aimsigh comhaid go doiléir |
| `cd` (Zoxide) | Léim chuig eolairí ina raibh tú cheana |
| `rg` (ripgrep) | Cuardaigh ábhar na gcomhad |
| `ls` (eza) | Liostaigh eolairí |
| `fd` | Aimsigh comhaid de réir ainm |
| `bat` | Taispeáin comhad le béimniú comhréire |
| `tldr` | Samplaí gearra d’aon ordú |
| `yt-dlp` | Íoslódáil físeán |
| `try` | Coinnigh turgnaimh ríomhchlárúcháin in ord |

## fzf

Tugann [fzf](https://junegunn.github.io/fzf/) aimsiú doiléir comhad duit tríd an ailias `ff`. Téigh chuig eolaire ar bith, clóscríobh `ff`, agus beidh tú in ann do bhealach a aimsiú go doiléir chuig aon chomhad sa chrann sin, agus réamhamharc á fheiceáil agat ar na comhaid atá á chúngú agat ar an taobh deas.

Is féidir leat `Ctrl + R` a úsáid chun fzf a úsáid chun cuardach doiléir a dhéanamh trí do stair ordaithe.

Tá an cineál céanna aimsitheora dhoiléir comhad ionsuite ag Neovim ar `Space Space`.

Is féidir an lámhleabhar iomlán a fháil trí `man fzf`.

## Zoxide

Is athsholáthar ar cd é [Zoxide](https://github.com/ajeetdsouza/zoxide). Cuimhníonn sé ar na heolairí ina raibh tú, ionas gur féidir leat léim chucu níos éasca an chéad uair eile. Abair go ndéanann tú `cd ~/.config/omarchy` uair amháin. An chéad uair eile, is féidir leat `cd omarchy` a dhéanamh díreach (nó fiú `cd oma` amháin), agus tabharfaidh Zoxide go díreach ann tú.

Is féidir an lámhleabhar iomlán a fháil trí `man zoxide`.

## ripgrep

Cuardaíonn [ripgrep](https://github.com/BurntSushi/ripgrep) ábhar comhad trí `rg <pattern> <path>` a úsáid, mar shampla `rg Controller app/` chun gach tagairt do `Controller` san eolaire app a aimsiú.

Úsáideann Neovim an uirlis seo freisin nuair a chlóscríobhann tú `Space S G`.

Is féidir an lámhleabhar iomlán a fháil trí `man rg`.

## eza

Is athsholáthar ar ls é [eza](https://eza.rocks/). Tugann sé liostuithe eolaire duit le níos mó faisnéise, datha agus deilbhíní. De réir réamhshocraithe, tá eza curtha mar ailias ar ls. Is féidir leat `lt` a úsáid freisin chun liostú dhá leibhéal domhain neadaithe a fháil. Tugann `lsa` liostú duit lena n-áirítear comhaid fholaithe. Agus tugann `lta` liostú neadaithe le comhaid fholaithe.

Is féidir an lámhleabhar iomlán a fháil trí `man eza`.

## fd

Is athsholáthar níos éasca le húsáid ar `find` é [fd](https://github.com/sharkdp/fd). Úsáid `fd person.rb` chun comhad darb ainm `person.rb` a aimsiú laistigh den chrann reatha. Cuardóidh `fd person.rb /` an córas comhad ar fad. Cuardaíonn `fd person.rb / -H` an córas comhad ar fad, lena n-áirítear eolairí folaithe.

Is féidir an lámhleabhar iomlán a fháil trí `man fd`.

## bat

Is é [bat](https://github.com/sharkdp/bat) ná `cat` le béimniú comhréire, uimhreacha línte agus leathanachú. Rith `bat somefile.rb` agus feicfidh tú cén fáth a bhfuil sé deacair dul ar ais. Tá sé ag déanamh oibre duit go ciúin in áiteanna eile freisin: is é a dhathaíonn do leathanaigh man (na lámhleabhair a osclaíonn tú le `man`), agus a rindreálann na réamhamhairc in `ff`.

Is féidir an lámhleabhar iomlán a fháil trí `man bat`.

## tldr

Is é [tldr](https://tldr.sh/) an freacora ar leathanaigh man a thosaíonn le trí scáileán staire sula dtaispeánann siad sampla amháin duit. Tugann `tldr tar` an dornán glaonna duit a bhí uait i ndáiríre.

## yt-dlp

Íoslódálann [yt-dlp](https://github.com/yt-dlp/yt-dlp) físeán ó YouTube agus ó na céadta suíomh eile. Faigheann `yt-dlp <url>` an caighdeán is fearr atá ar fáil isteach san eolaire reatha.

Is féidir an lámhleabhar iomlán a fháil trí `man yt-dlp`.

## try

Déanann [try](https://github.com/tobi/try) sé éasca turgnaimh ríomhchlárúcháin a bhainistiú le heolairí ar a bhfuil stampa dáta. Tá gach turgnamh ina chónaí in `~/Work/tries` agus is féidir leat rochtain a fháil orthu trí `try`.

## Eolairí bin an tionscadail

Ní chuireann Omarchy eolaire `bin/` tionscadail le `PATH` go huathoibríoch. Rith uirlisí áitiúla iontaofa an tionscadail le cosán coibhneasta follasach, mar shampla `bin/rails` nó `./bin/dev`.
