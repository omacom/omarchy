# Monitoriai

Omarchy geriausiai atsiskleidžia su 2x galimybių turinčiu retina klasės ekranu. Būtent tokio reikia tiems gražiems, ryškiems programuotojo šriftams. Būtent tokie optimizuoti beveik visi nauji aukščiausios klasės nešiojamieji kompiuteriai su didelės raiškos ekranais. Būtent tokio norėtumėte 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) arba 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy leidžia Hyprland parinkti kiekvieno monitoriaus mastelį, todėl mažesnio tankio ekranas nėra priverstinai nustatomas į 2x. Jei pasirinkimas jums netinka, tarkime, su 27" ar 32" 4K, rinkitės trupmeninį mastelį viršutinėje juostoje esančiame ekrano skydelyje (`Super + Ctrl + D`) arba nustatykite numatytąjį visiems monitoriams atidarę `~/.config/hypr/monitors.lua` ir perjungę į tai kombinacijai skirtą rekomendaciją:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK ir X11 programos yra išimtis: iš pradžių jos piešiamos 2x ekranui, kol ekrano skydelyje nepasirinksite mastelio. Jei naudojate 1080p arba 1440p ekraną ir jos pasirodo per didelės, skydelyje rinkitės 1x arba nustatykite tai patys:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

`GDK_SCALE` pakeitimai taikomi programoms, paleistoms po pakeitimo (o GTK priima tik sveikuosius skaičius, todėl palikite artimiausią sveikąjį jūsų monitoriaus mastelio skaičių). Todėl po pakeitimo būtinai uždarykite turimus per didelius langus (arba uždarykite visus langus su `Ctrl + Alt + Del`!).

Taip pat galite greitai pereiti pagrindinius monitoriaus mastelio santykius (1x, 1.25x, 1.6x, 2x, 3x, 4x) naudodami `Super + /` didesniam ir `Super + Alt + /` mažesniam arba pasirinkti vieną iš ekrano skydelio viršutinėje juostoje. Jie keičia tik tą monitorių, į kurį esate sutelkę dėmesį, todėl nešiojamojo kompiuterio ekranas ir išorinis ekranas gali turėti kiekvienas savo mastelį. Skydelyje taip pat nustatomas kiekvieno monitoriaus ryškumas, raiška, atnaujinimo dažnis ir pasukimas, jame yra ir toliau aprašytas teksto dydžio slankiklis. Jūsų pasirinkimai tam fiziniam monitoriui įrašomi į `~/.local/state/omarchy/monitors/settings`, todėl jie išlieka po perkrovimo ir seka paskui monitorių į bet kurį prievadą ar doką, prie kurio jį prijungsite kitą kartą. Jie turi pirmenybę prieš bet kurią tam pačiam monitoriui skirtą taisyklę `~/.config/hypr/monitors.lua`, kurio Omarchy niekada neredaguoja. Jei norėtumėte monitorius visiškai nustatyti tame faile, įtraukite į jį `omarchy_monitor_panel_settings = false`, ir skydelio pakeitimai galios tik tol, kol Hyprland bus įkeltas iš naujo. Kadangi `GDK_SCALE` yra viena reikšmė visiems ekranams, pasirinktas mastelis ją nustato pagal mažiausią mastelį turintį monitorių, todėl X11 programos tankesniame ekrane pasirodo šiek tiek per mažos, o ne per didelės kitame.

### Teksto didinimas arba mažinimas

Monitoriaus mastelis keičia visko dydį. Jei norite tik didesnio arba mažesnio _teksto_, tam yra vienas vienintelis reguliatorius:

```
omarchy display text size 14
```

Jis priima dydį pikseliais nuo 9 iki 20 ir kartu pajudina Omarchy apvalkalą, GTK programas ir jūsų terminalą, todėl visas darbalaukis išlieka proporcingas. Paleiskite jį be argumento, kad pamatytumėte, kur dabar esate, ir `omarchy display text size reset`, kad grįžtumėte prie numatytojo. Foot yra vienintelis atsilikėlis: jis neturi būdo iš naujo įkelti savo konfigūracijos, todėl veikiantys terminalai išlaiko seną dydį, kol neatidarysite naujo.

### Nešiojamojo kompiuterio ekranų išplėtimas ir dubliavimas

Kai prie nešiojamojo kompiuterio prijungiate išorinį ekraną, ekranas automatiškai išplečiamas. Bet vietoje to galite tai pakeisti į dubliavimą viršutinėje juostoje esančiame ekrano skydelyje pasirinkę _Extend_ | _Mirror_, Omarchy meniu pasirinkę _Trigger > Hardware_ arba paspaudę `Super + Ctrl + Alt + Delete`. Tai ypač padeda, jei tas išorinis ekranas yra projektorius ir norite ką nors rodyti dirbdami.

Kai išplečiate, nešiojamojo kompiuterio dangčio uždarymas automatiškai išjungs vidinį ekraną. Dangčio atidarymas jį vėl įjungs. Tai taip pat galite valdyti rankiniu būdu Omarchy meniu per _Trigger > Hardware_ arba paspaudę `Super + Ctrl + Delete`.

Kol nešiojamasis kompiuteris prijungtas prie maitinimo, dangčio uždarymas jo niekada neužmigdo, todėl prie doko prijungtas nešiojamasis kompiuteris lieka pabudęs, net jei išorinis ekranas trumpam atsijungia. Kai išorinis ekranas neprijungtas, dangčio uždarymas naudojant maitinimą jį tik užrakina. Naudojant akumuliatorių, dangčio uždarymas kaip įprasta pristabdo.

### Kelių ekranų išdėstymas

Hyprland puikiai veikia su keliais ekranais. Viršutinėje juostoje esantis ekrano skydelis nupiešia juos ten, kur jie yra: vilkite vieną prie kito šono, kad perkeltumėte jį ten, ir išdėstymas įrašomas kartu su kitais kiekvieno monitoriaus nustatymais. Visa, ko skydelis neapima, daugiau apie tai, kaip juos išdėstyti, skaitykite [Hyprland monitorių dokumentacijoje](https://wiki.hypr.land/Configuring/Basics/Monitors/). Omarchy sistemoje jie įrašomi į `~/.config/hypr/monitors.lua` kaip `hl.monitor` įrašai — faile pateikiami komentuoti pavyzdžiai, kaip monitorių laikyti išjungtą, naudoti skydelio nesiūlomus režimus, 10 bitų spalvą ir kintamą atnaujinimo dažnį.

Kiekvienas monitorius turi savo 1–10 darbo erdves, todėl `Super + 1` visada reiškia pirmąją monitoriaus, kuriame esate, darbo erdvę. Užkulisiuose Hyprland vis tiek numeruoja darbo erdves visuose monitoriuose: jūsų nešiojamojo kompiuterio ekranas (arba pirmasis monitorius) gauna 1–10, kitas monitorius 11–20 ir taip toliau, ir kiekvienas monitorius išlaiko savo bloką kiekvieną kartą, kai jį prijungiate. Naudokite tuos skaičius, jei konkrečiam monitoriui rašote [darbo erdvių taisykles](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) arba langų taisykles, todėl 12 darbo erdvė yra antroji jūsų antrojo monitoriaus darbo erdvė. `~/.local/state/omarchy/monitors/workspaces` išvardija, kokį bloką turi kiekvienas monitorius.

Rodyklių klavišai veikia tarp monitorių, kurie jūsų išdėstyme turi bendrą kraštą. Ekranai, kurie liečiasi tik kampe arba tarp kurių yra tarpas, nėra kaimynai, todėl tarp jų pereikite naudodami `Ctrl + Alt + Tab`.

| Spartusis klavišas | Tarp monitorių |
| --- | --- |
| `Super + Arrow` | Perkelia dėmesį į tos pusės monitorių, kai ta kryptimi nebelieka lango |
| `Super + Shift + Arrow` | Sukeičia su langu tos pusės monitoriuje |
| `Super + Alt + Arrow` | Perkelia langą į grupę tos pusės monitoriuje |
| `Super + Shift + Ctrl + Arrow` | Perkelia langą į tos pusės monitorių, į jo rodomą darbo erdvę |
| `Super + Shift + Alt + Arrow` | Perkelia darbo erdvę į tos pusės monitorių, išlaikydamas jos numerį, jei jis laisvas |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Perkelia dėmesį į kitą arba ankstesnį monitorių, kad ir koks būtų išdėstymas |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Lieka monitoriuje, kuriame esate |

Taip pat galite pasižiūrėti [Hyprmon](https://github.com/erans/hyprmon/), jei norėtumėte TUI, padedančios išdėstyti kelis ekranus.

### Ryškumo valdymas

Monitoriaus ryškumas valdomas specialiais funkcijų klavišais, skirtais ryškumui didinti / mažinti. Jei spausdami juos laikysite nuspaudę shift, pereisite prie didžiausio arba mažiausio ryškumo. Klavišai valdo ekraną, į kurį esate sutelkę dėmesį, todėl išoriniai monitoriai, kalbantys DDC/CI, reguliuojami taip pat kaip nešiojamojo kompiuterio ekranas.

### Apple ekranai

Jei naudojate Apple ekraną, įprasti klaviatūros ryškumo klavišai taip pat automatiškai veiks, jei esate sutelkę dėmesį į Apple ekraną. Tai daroma per `asdcontrol` komandą.

Atkreipkite dėmesį, kad jei naudojate Apple 6K XDR ekraną, savo `hyprctl monitors` sąraše galite matyti vaiduoklišką ekraną. Jį galite išjungti kažkuo panašiu į `hl.monitor({ output = "DP-2", disabled = true })` faile `~/.config/hypr/monitors.lua`.

Intel kompiuteriuose prie Apple ekranų turėtumėte jungtis naudodami įprastą Thunderbolt kabelį. Kituose kompiuteriuose be Thunderbolt paprastai teks naudoti [DP + USB-A -> USB-C kabelį](https://www.amazon.com/dp/B0BNX7MS6N), kad veiktų.
