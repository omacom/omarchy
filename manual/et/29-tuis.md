# Terminalirakendused

TUI (terminali kasutajaliides) on täisekraanirakendus, mis töötab terminali sees ja mida juhitakse klaviatuurilt. Omarchy toetub neile, sest need on kiired, järgivad sinu teemat ja töötavad samamoodi ka SSH kaudu. Need on need, mis on paigaldatuna kaasa tulnud.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) on meeldiv alternatiiv millelegi nagu GitHub Desktop rakendus ja see töötab terminali sees.

Saad selle käivitada otse, minnes mis tahes Gitiga hallatavasse kataloogi ja käivitades `lazygit`. Või saad selle käivitada [Neovimi](30-neovim.md) sees, kus selle saab käivitada klahvikombinatsiooniga `Space G G`.

Eri paanide vahel liigud klahviga `Tab`. Paanis Files valid failid ettevalmistusalasse lisamiseks klahviga `Space` ja seejärel saad luua uue commit'i klahviga `c`. Kõiki saadaolevaid käske näed klahviga `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) on ilus ressursihaldur, mis näitab mälu-, CPU-, ketta- ja võrgukasutust. See loetleb ka kõik aktiivsed protsessid ja võimaldab sul neid hallata.

Omarchy nimetab seda Activity Monitoriks (Task Manager, kui tuled Windowsist) ja selle käivitad rakenduste käivitajast või vajutades `Super + Shift + T`. See avaneb ujuva aknana, mille saad paanida klahvikombinatsiooniga `Super + T`.

## Herdr

[Herdr](https://herdr.dev) on terminali tööruumihaldur, mis on loodud koodi[agentide](32-ai.md) käitamiseks. See annab sulle tööruumid, vahekaardid ja paanid ning hoiab need kõik käimas püsivas seansis, millest saad lahti ühenduda ja mille juurde hiljem tagasi tulla, paljuski nagu [Tmux](25-terminal.md#tmux).

Käivitad selle (või ühendud uuesti oma olemasoleva seansiga) rakenduste käivitajast või klahvikombinatsiooniga `Super + Ctrl + Return`. Omarchyga on kaasas Herdr konfiguratsioon, mis peegeldab selle Tmux konfiguratsiooni, nii et ka siin on eesliiteklahv `Ctrl + Space`. Kõiki kiirklahve saad sirvida klahvikombinatsiooniga `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) näitab süsteemiteavet, nagu kerneli versioon, tööaeg, teema, CPU, mälu ja palju muud. See on populaarse neofetch tööriista järeltulija.

Omarchy on selle pakkinud Omarchy menüüs valikuna _System > About_ (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) on retro terminali muusikapleier, mis on inspireeritud Winamp 2.x-ist, koos sisseehitatud raadiojaamadega lo-fi biitide jaoks. Käivita see klahvikombinatsiooniga `Super + Shift + Alt + M` või Omarchy menüüst jaotise _Apps_ alt. Kõigi klahvide täieliku loendi nägemiseks vajuta `?`.

## Mis saab Wi-Fi-st ja Bluetoothist?

Sa ei leia Wi-Fi ja Bluetoothi jaoks TUI-sid. Need tööd kuuluvad [ülemise riba](09-the-top-bar.md#the-panels) paneelidele. Võrkude nägemiseks ja ühenduse loomiseks klõpsa ülemisel ribal Wi-Fi ikooni (või vajuta `Super + Ctrl + N`) ja seadmete sidumiseks ja ühendamiseks klõpsa Bluetoothi ikooni (või vajuta `Super + Ctrl + B`). Vaata lisaks [võrgundust](36-networking.md).

## Enda rakenduste lisamine

Iga terminaliprogramm võib saada täieliku rakenduse käsitluse. Mine Omarchy menüüs (`Super + Space`) jaotisse _Install > TUI_, anna sellele nimi, käivituskäsk, akna stiil ja ikoon ning see ilmub rakenduste käivitajasse nagu iga teine rakendus. Saad selle uuesti eemaldada jaotisest _Remove > TUI_.
