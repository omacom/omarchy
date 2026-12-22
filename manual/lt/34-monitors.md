# Monitoriai

Beveik viskas, kas susiję su jūsų ekranais, nustatoma vienoje vietoje: ekrano skydelyje viršutinėje juostoje, kurį atidarote spustelėję ekrano piktogramą arba paspaudę `Super + Ctrl + D`. Jame nustatomas kiekvieno monitoriaus mastelis, ryškumas, skiriamoji geba, atnaujinimo dažnis, pasukimas ir padėtis, taip pat viso darbalaukio teksto dydis. Šiame skyriuje aprašomas skydelis, su juo susiję spartieji klavišai ir konfigūracijos failas tiems keliems dalykams, kurių skydelis nepasiekia.

![Ekrano skydelis su teksto dydžio slankikliu, mastelio mygtukais nuo 1x iki 4x ir dviejų monitorių išdėstymu](images/monitors-display-panel.webp)

### Mastelis

Mastelis yra tai, kaip dideli viskas piešiama. Omarchy leidžia Hyprland parinkti mastelį kiekvienam monitoriui, todėl mažesnio tankio ekranas nėra priverstinai nustatomas į 2x. Jei pasirinkimas jums netinka, tarkime, 27" arba 32" 4K ekrane, pakeiskite jį:

- Pasirinkite mastelį ekrano skydelyje (`Super + Ctrl + D`) arba
- Pereikite per pagrindinius (1x, 1.25x, 1.6x, 2x, 3x, 4x) su `Super + /`, kad padidintumėte, ir `Super + Alt + /`, kad sumažintumėte.

Bet kokiu atveju pakeitimas taikomas tik tam monitoriui, į kurį esate sutelkę dėmesį, todėl nešiojamojo kompiuterio ekranas ir išorinis ekranas gali turėti kiekvienas savo mastelį.

Jūsų pasirinkimai skydelyje išsaugomi pagal fizinį monitorių faile `~/.local/state/omarchy/monitors/settings`, todėl jie išlieka po perkrovimo ir seka monitorių į bet kurį prievadą ar doką, į kurį jis bus prijungtas kitą kartą.

#### Kai kai kurios programos atrodo per didelės

GTK ir X11 programos yra išimtis iš mastelio pagal monitorių. Jos dalijasi vienu masteliu visiems ekranams, nustatytu aplinkos kintamuoju `GDK_SCALE`, ir iš pradžių piešiamos 2x ekranui, kol ekrano skydelyje pasirenkate mastelį. Todėl 1080p arba 1440p ekrane jos gali atrodyti per didelės.

Pataisymas yra skydelyje tam monitoriui pasirinkti 1x, tada uždaryti ir iš naujo atidaryti per dideles programas, nes pakeitimas pasiekia tik po jo paleistas programas. (Galite uždaryti visus langus vienu metu su `Ctrl + Alt + Del`!)

Kai pasirinkote mastelį, `GDK_SCALE` seka monitorių su mažiausiu masteliu, todėl su dviem skirtingais ekranais šios programos atrodo šiek tiek per mažos tankesniajame, o ne per didelės kitame.

### Teksto didinimas arba mažinimas

Monitoriaus mastelis keičia visko dydį. Jei norite tik didesnio arba mažesnio _teksto_, naudokite teksto dydžio slankiklį ekrano skydelyje arba komandą už jo:

```
omarchy display text size 14
```

Ji priima pikselių dydį nuo 9 iki 20 ir kartu perkelia Omarchy apvalkalą, GTK programas ir jūsų terminalą, todėl visas darbalaukis išlieka proporcingas. Paleiskite ją be argumento, kad pamatytumėte, kur esate, ir `omarchy display text size reset`, kad grįžtumėte prie numatytojo dydžio. Foot yra vienintelis atsiliekantis: jis neturi būdo iš naujo įkelti savo konfigūracijos, todėl veikiantys terminalai išlaiko seną dydį, kol atidarote naują.

### Ryškumo valdymas

Monitoriaus ryškumas valdomas specialiais funkcijų klavišais ryškumui didinti ir mažinti. Laikykite `Shift`, kai juos spaudžiate, kad pereitumėte prie maksimalaus arba minimalaus ryškumo. Klavišai valdo ekraną, į kurį esate sutelkę dėmesį, todėl išoriniai monitoriai reguliuojami taip pat kaip nešiojamojo kompiuterio ekranas – arba per branduolio foninį apšvietimą, kurį monitorius atskleidžia, arba per DDC/CI (standartą monitoriui valdyti per jo laidą).

### Nešiojamojo kompiuterio ekranų išplėtimas ir dubliavimas

Kai prijungiate išorinį ekraną prie nešiojamojo kompiuterio, ekranas automatiškai išplečiamas. Galite tai pakeisti į dubliavimą su _Extend_ | _Mirror_ ekrano skydelyje, _Trigger > Hardware_ Omarchy meniu arba `Super + Ctrl + Alt + Delete`. Tai ypač naudinga, jei tas išorinis ekranas yra projektorius ir norite ką nors rodyti dirbdami.

Kai išplečiate, nešiojamojo kompiuterio dangčio uždarymas automatiškai išjungia vidinį ekraną, o dangčio atidarymas jį vėl įjungia. Tai galite valdyti ir rankiniu būdu naudodami _Trigger > Hardware_ Omarchy meniu arba `Super + Ctrl + Delete`.

Ką dangčio uždarymas daro, priklauso nuo maitinimo ir ekranų:

| Situacija | Uždarius dangtį |
| --- | --- |
| Įjungta į maitinimą, prijungtas išorinis ekranas | Nešiojamasis kompiuteris lieka pabudęs, net jei išorinis ekranas trumpam atsijungia |
| Įjungta į maitinimą, nėra išorinio ekrano | Nešiojamasis kompiuteris užsirakina, bet nemiega |
| Veikia nuo baterijos | Nešiojamasis kompiuteris pristabdomas kaip įprasta |

### Kelių ekranų išdėstymas

Ekrano skydelis piešia jūsų ekranus ten, kur jie yra: vilkite vieną prie kito šono, kad perkeltumėte jį ten, ir išdėstymas išsaugomas kartu su kitais kiekvieno monitoriaus nustatymais.

Visam, ko skydelis neapima, pridėkite `hl.monitor` įrašų į `~/.config/hypr/monitors.lua`. Faile pateikti komentuoti pavyzdžiai, kaip palikti monitorių išjungtą, režimus, kurių skydelis nesiūlo, 10 bitų spalvą ir kintamą atnaujinimo dažnį, o [Hyprland monitoriaus dokumentacijoje](https://wiki.hypr.land/Configuring/Basics/Monitors/) yra visa kita. Taip pat galite peržiūrėti [Hyprmon](https://github.com/erans/hyprmon/), jei norėtumėte TUI, padedančio išdėstyti kelis ekranus.

Omarchy niekada neredaguoja `monitors.lua`, o skydelyje padaryti pasirinkimai turi pirmenybę prieš bet kurią tame pačiame monitoriuje esančią taisyklę. Jei verčiau monitorius nustatytumėte visiškai tame faile, pridėkite į jį `omarchy_monitor_panel_settings = false`, ir skydelio pakeitimai galios tik tol, kol Hyprland iš naujo įkels.

### Judėjimas tarp ekranų

Rodyklių klavišai veikia tarp monitorių, kurie jūsų išdėstyme dalijasi kraštu. Ekranai, kurie liečiasi tik kampe arba tarp kurių yra tarpas, nėra kaimynai, todėl jiems perjungti naudokite `Ctrl + Alt + Tab`.

| Spartusis klavišas | Tarp monitorių |
| --- | --- |
| `Super + Arrow` | Perkelia dėmesį į tos pusės monitorių, kai ta kryptimi nebelieka lango |
| `Super + Shift + Arrow` | Sukeičia vietomis su langu tos pusės monitoriuje |
| `Super + Alt + Arrow` | Perkelia langą į grupę tos pusės monitoriuje |
| `Super + Shift + Ctrl + Arrow` | Perkelia langą į tos pusės monitorių, į darbo sritį, kurią jis rodo |
| `Super + Shift + Alt + Arrow` | Perkelia darbo sritį į tos pusės monitorių, išlaikydama jos numerį, jei jis laisvas |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Perkelia dėmesį į kitą arba ankstesnį monitorių, kad ir koks būtų išdėstymas |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Lieka monitoriuje, kuriame esate |

### Darbo sritys kiekviename monitoriuje

Kiekvienas monitorius turi savo darbo sritis nuo 1 iki 10, todėl `Super + 1` visada reiškia pirmąją monitoriaus, kuriame esate, darbo sritį.

Likusi dalis jums reikalinga tik jei rašote Hyprland [darbo sričių taisykles](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) arba langų taisykles konkrečiam monitoriui. Užkulisiuose Hyprland vis tiek numeruoja darbo sritis visuose monitoriuose: jūsų nešiojamojo kompiuterio ekranas (arba pirmasis monitorius) gauna 1–10, kitas monitorius 11–20 ir taip toliau, ir kiekvienas monitorius išlaiko savo bloką kiekvieną kartą, kai jį prijungiate. Naudokite tuos numerius savo taisyklėse, todėl darbo sritis 12 yra antroji jūsų antrojo monitoriaus darbo sritis. `~/.local/state/omarchy/monitors/workspaces` nurodo, kurį bloką turi kiekvienas monitorius.

### Apple ekranai

Jei naudojate Apple ekraną, įprasti klaviatūros ryškumo klavišai taip pat veikia automatiškai, kai esate į jį sutelkę dėmesį. Tai daroma per branduolio foninį apšvietimą, kai ekranas jį atskleidžia, ir per `asdcontrol` komandą kitais atvejais.

Intel įrenginiuose prie Apple ekranų junkitės naudodami įprastą Thunderbolt laidą. Kituose įrenginiuose be Thunderbolt paprastai turėsite naudoti [DP + USB-A -> USB-C laidą](https://www.amazon.com/dp/B0BNX7MS6N), kad tai veiktų. Tas laidas taip pat yra tai, kas užtikrina patikimą Studio Display garsiakalbių ir internetinės kameros veikimą.

Jei naudojate Apple 6K XDR ekraną, savo `hyprctl monitors` sąraše galite matyti fantominį ekraną. Galite jį išjungti su kažkuo panašiu į `hl.monitor({ output = "DP-2", disabled = true })` faile `~/.config/hypr/monitors.lua`.

### Kokį monitorių pirkti

Omarchy geriausiai veikia 2x galinčiame retina klasės ekrane. Tai yra tai, ko jums reikia norint gauti tuos gražius, ryškius programuotojų šriftus, ir tai yra tai, kam optimizuoti beveik visi nauji aukščiausios klasės nešiojamieji kompiuteriai su didelės skiriamosios gebos ekranais. Darbalaukyje tai reiškia 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) arba 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
