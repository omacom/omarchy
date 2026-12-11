# Terminalo programos

TUI (terminalo naudotojo sąsaja) yra viso ekrano programa, kuri veikia terminalo viduje ir yra valdoma klaviatūra. Omarchy jomis remiasi, nes jos yra greitos, prisitaiko prie jūsų temos ir vienodai veikia per SSH. Štai tos, kurios pateikiamos įdiegtos.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) yra maloni alternatyva tokiai programai kaip GitHub Desktop, ir ji veikia terminalo viduje.

Galite paleisti ją tiesiogiai – nueikite į bet kurį Git valdomą katalogą ir paleiskite `lazygit`. Arba galite paleisti ją [Neovim](30-neovim.md) viduje, kur ją galima paleisti su `Space G G`.

Tarp skirtingų sričių peršokate naudodami `Tab`. Srityje Files failus paruošimui pasirenkate naudodami `Space`, o tada galite sukurti naują commit naudodami `c`. Visas galimas komandas galite pamatyti naudodami `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) yra graži išteklių tvarkyklė, rodanti atminties, CPU, disko ir tinklo naudojimą. Ji taip pat išvardija visus aktyvius procesus ir leidžia juos valdyti.

Omarchy ją vadina Activity Monitor (Task Manager, jei ateinate iš Windows), ir ją paleidžiate iš programų paleidyklės arba paspaudę `Super + Shift + T`. Ji atsidaro kaip slankusis langas, kurį galite paversti plytele naudodami `Super + T`.

## Herdr

[Herdr](https://herdr.dev) yra terminalo darbo sričių tvarkyklė, sukurta kodo rašymo [agentams](32-ai.md) paleisti. Ji suteikia darbo sritis, skirtukus ir sritis, ir visas jas išlaiko veikiančias nuolatinėje sesijoje, nuo kurios galite atsijungti ir vėliau prie jos sugrįžti, panašiai kaip [Tmux](25-terminal.md#tmux).

Ją paleidžiate (arba iš naujo prisijungiate prie esamos sesijos) iš programų paleidyklės arba su `Super + Ctrl + Return`. Omarchy pateikia Herdr konfigūraciją, atspindinčią jos Tmux konfigūraciją, todėl priešdėlio klavišas čia taip pat yra `Ctrl + Space`. Visus sparčiuosius klavišus galite peržiūrėti su `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) rodo sistemos informaciją, pavyzdžiui, branduolio versiją, veikimo trukmę, temą, CPU, atmintį ir daugiau. Tai populiaraus neofetch įrankio įpėdinis.

Omarchy tai pateikia kaip _Sistema > Apie_ Omarchy meniu (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) yra retro terminalo muzikos grotuvas, įkvėptas Winamp 2.x, su įmontuotomis radijo stotimis lo-fi ritmams. Paleiskite jį su `Super + Shift + Alt + M` arba iš Omarchy meniu, skiltyje _Programos_. Paspauskite `?`, kad pamatytumėte visą klavišų sąrašą.

## O kaip dėl Wi-Fi ir Bluetooth?

Nerasite TUI, skirtų Wi-Fi ir Bluetooth. Tie darbai priklauso skydeliams [viršutinėje juostoje](09-the-top-bar.md#the-panels). Spustelėkite Wi-Fi piktogramą viršutinėje juostoje (arba paspauskite `Super + Ctrl + N`), kad pamatytumėte tinklus ir prisijungtumėte, ir spustelėkite Bluetooth piktogramą (arba paspauskite `Super + Ctrl + B`), kad susietumėte ir prijungtumėte įrenginius. Daugiau rasite skyriuje [tinklo ryšiai](36-networking.md).

## Pridėkite savų

Bet kuri terminalo programa gali būti traktuojama kaip visavertė programa. Eikite į _Įdiegti > TUI_ Omarchy meniu (`Super + Space`), suteikite jai pavadinimą, paleidimo komandą, lango stilių ir piktogramą, ir ji atsiras programų paleidyklėje kaip bet kuri kita programa. Ją vėl pašalinti galite skiltyje _Pašalinti > TUI_.
