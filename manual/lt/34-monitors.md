# Monitoriai

Beveik viskas, kas susiję su jūsų ekranais, nustatoma vienoje vietoje: ekranų skydelyje viršutinėje juostoje, kurį atidarote spustelėdami ekrano piktogramą arba paspausdami `Super + Ctrl + D`. Jame nustatomas kiekvieno monitoriaus mastelis, ryškumas, skiriamoji geba, atnaujinimo dažnis, pasukimas ir padėtis, taip pat viso darbalaukio teksto dydis. Šiame skyriuje aptariamas skydelis, su juo susiję spartieji klavišai ir konfigūracijos failas tiems keliems dalykams, kurių skydelis neapima.

![Ekranų skydelis su teksto dydžio slankikliu, mastelio mygtukais nuo 1x iki 4x ir dviejų monitorių išdėstymu](images/monitors-display-panel.webp)

### Mastelis

Mastelis lemia, kokio dydžio viskas piešiama. Omarchy leidžia Hyprland parinkti mastelį kiekvienam monitoriui, todėl mažesnio tankio ekranas nėra priverstinai nustatomas į 2x. Jei parinktas variantas jums netinka, tarkime, 27\" arba 32\" 4K ekrane, pakeiskite jį:

- Pasirinkite mastelį ekranų skydelyje (`Super + Ctrl + D`) arba
- Pereikite per pagrindinius (1x, 1.25x, 1.5x, 2x, 3x, 4x) paspausdami `Super + /`, kad padidintumėte, ir `Super + Alt + /`, kad sumažintumėte.

Bet kokiu atveju pakeitimas taikomas tik monitoriui, į kurį šiuo metu sutelktas dėmesys, todėl nešiojamojo kompiuterio ekranas ir išorinis ekranas gali turėti kiekvienas savo mastelį.

Jūsų pasirinkimai skydelyje išsaugomi kiekvienam fiziniam monitoriui faile `~/.local/state/omarchy/monitors/settings`, todėl jie išlieka po perkrovimo ir seka monitorių į bet kurį prievadą ar stotelę, į kurią jį prijungsite kitą kartą.

#### Kai kai kurios programos rodomos per didelės

GTK ir X11 programos naudoja vieną bendrą mastelį visiems ekranams. Omarchy nustato `GDK_SCALE` pagal mažiausią prijungto monitoriaus mastelį, suapvalintą iki sveikojo skaičiaus, dar prieš jums atidarant ekranų skydelį. Dviejuose skirtinguose ekranuose tos programos gali atrodyti šiek tiek per mažos tankesniajame.

Jei automatinis mastelis jūsų ekranui netinka, pasirinkite mastelį skydelyje ir iš naujo paleiskite programas, kurios atrodo netinkamai. Jei iš paleidyklės atidarytos programos vis dar naudoja ankstesnį mastelį, atsijunkite ir vėl prisijunkite. `GDK_SCALE` taip pat galite nustatyti eilute, pavyzdžiui, `hl.env("GDK_SCALE", "1")`, faile `~/.config/hypr/monitors.lua`. Skydelyje išsaugotas prijungto monitoriaus mastelis turi pirmenybę.

### Teksto didinimas arba mažinimas

Monitoriaus mastelio keitimas keičia visko dydį. Jei norite tik didesnio arba mažesnio _teksto_, naudokite teksto dydžio slankiklį ekranų skydelyje arba už jo esančią komandą:

```
omarchy display text size 14
```

Ji priima pikselio dydį nuo 9 iki 20 ir kartu keičia Omarchy apvalkalą, GTK programas ir jūsų terminalą, todėl visas darbalaukis išlieka proporcingas. Paleiskite ją be argumento, kad pamatytumėte, kur esate, ir `omarchy display text size reset`, kad grįžtumėte prie numatytojo dydžio. Foot yra vienintelis atsilikėlis: jis neturi būdo iš naujo įkelti savo konfigūracijos, todėl veikiantys terminalai išlaiko seną dydį, kol atidarysite naują.

### Ryškumo valdymas

Monitoriaus ryškumas valdomas specialiais funkcijų klavišais ryškumui didinti ir mažinti. Laikykite nuspaudę `Shift`, kol juos spaudžiate, kad pereitumėte į didžiausią arba mažiausią ryškumą. Klavišai valdo ekraną, į kurį sutelktas dėmesys, todėl išoriniai monitoriai reguliuojami taip pat kaip nešiojamojo kompiuterio ekranas – arba per branduolio apšvietimą, kurį monitorius pateikia, arba per DDC/CI (standartą, skirtą monitoriui valdyti per jo kabelį).

### Nešiojamojo kompiuterio ekranų išplėtimas ir dubliavimas

Kai prie nešiojamojo kompiuterio prijungiate išorinį ekraną, ekranas automatiškai išplečiamas. Vietoj to galite pakeisti į dubliavimą naudodami _Extend_ | _Mirror_ ekranų skydelyje, _Trigger > Hardware_ Omarchy meniu arba `Super + Ctrl + Alt + Delete`. Tai ypač naudinga, jei tas išorinis ekranas yra projektorius ir norite ką nors rodyti dirbdami.

Kai išplečiate, uždarius nešiojamojo kompiuterio dangtį, vidinis ekranas automatiškai išsijungia, o atidarius dangtį – vėl įsijungia. Tai taip pat galite valdyti rankiniu būdu naudodami _Trigger > Hardware_ Omarchy meniu arba `Super + Ctrl + Delete`.

Kas nutinka uždarius dangtį, priklauso nuo maitinimo ir ekranų:

| Situacija | Uždarius dangtį |
| --- | --- |
| Prijungta prie maitinimo, prijungtas išorinis ekranas | Nešiojamasis kompiuteris lieka budi, net jei išorinis ekranas trumpam atsijungia |
| Prijungta prie maitinimo, nėra išorinio ekrano | Nešiojamasis kompiuteris užsirakina, bet neužmiega |
| Naudojama baterija | Nešiojamasis kompiuteris įprastai pristabdomas |

### Kelių ekranų išdėstymas

Ekranų skydelis piešia jūsų ekranus ten, kur jie yra: vilkite vieną prie kito šono, kad perkeltumėte jį ten, ir išdėstymas išsaugomas kartu su kitais kiekvieno monitoriaus nustatymais.

Visam kitam, ko skydelis neapima, pridėkite `hl.monitor` įrašų į `~/.config/hypr/monitors.lua`. Faile pateikti komentuoti pavyzdžiai, kaip laikyti monitorių išjungtą, naudoti režimus, kurių skydelis nesiūlo, 10 bitų spalvas ir kintamą atnaujinimo dažnį, o [Hyprland monitorių dokumentacijoje](https://wiki.hypr.land/Configuring/Basics/Monitors/) rasite visa kita. Taip pat galite išbandyti [Hyprmon](https://github.com/erans/hyprmon/), jei norėtumėte TUI, padedančios išdėstyti kelis ekranus.

Omarchy niekada neredaguoja `monitors.lua`, o skydelyje atlikti pasirinkimai turi pirmenybę prieš bet kurią tame faile esančią to paties monitoriaus taisyklę. Jei verčiau monitorius nustatytumėte tik tame faile, pridėkite į jį `omarchy_monitor_panel_settings = false`, ir skydelio pakeitimai galios tik tol, kol Hyprland bus įkeltas iš naujo.

### Judėjimas tarp ekranų

Rodyklių klavišai veikia tarp monitorių, kurie jūsų išdėstyme turi bendrą kraštą. Ekranai, kurie liečia tik kampu arba tarp kurių yra tarpas, nėra kaimynai, todėl norėdami pereiti tarp jų naudokite `Ctrl + Alt + Tab`.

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

Likusi dalis jums reikalinga tik jei rašote Hyprland [darbo sričių taisykles](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) arba langų taisykles konkrečiam monitoriui. Užkulisiuose Hyprland vis tiek numeruoja darbo sritis visuose monitoriuose: jūsų nešiojamojo kompiuterio ekranas (arba pirmasis monitorius) gauna 1–10, kitas monitorius 11–20 ir taip toliau, o kiekvienas monitorius išlaiko savo bloką kiekvieną kartą, kai jį prijungiate. Naudokite tuos numerius savo taisyklėse, taigi darbo sritis 12 yra antroji jūsų antrojo monitoriaus darbo sritis. `~/.local/state/omarchy/monitors/workspaces` išvardija, kokį bloką turi kiekvienas monitorius.

### Apple ekranai

Jei naudojate Apple ekraną, įprasti klaviatūros ryškumo klavišai taip pat veikia automatiškai, kai į jį sutelktas dėmesys. Tai daroma per branduolio apšvietimą, kai ekranas tokį pateikia, o kitu atveju – per komandą `asdcontrol`.

Intel kompiuteriuose prie Apple ekranų junkitės įprastu Thunderbolt kabeliu. Kituose kompiuteriuose be Thunderbolt paprastai teks naudoti [DP + USB-A -> USB-C kabelį](https://www.amazon.com/dp/B0BNX7MS6N), kad veiktų. Tas kabelis taip pat užtikrina, kad patikimai veiktų Studio Display garsiakalbiai ir internetinė kamera.

Jei naudojate Apple 6K XDR ekraną, savo `hyprctl monitors` sąraše galite matyti fantominį ekraną. Tai galite išjungti kažkuo panašiu į `hl.monitor({ output = "DP-2", disabled = true })` faile `~/.config/hypr/monitors.lua`.

### Kokį monitorių pirkti

Omarchy geriausiai veikia su 2x galinčiu retina klasės ekranu. Būtent to reikia, kad gautumėte tuos gražius, ryškius programuotojo šriftus, ir būtent tam optimizuoti beveik visi nauji aukščiausios klasės nešiojamieji kompiuteriai su didelės skiriamosios gebos ekranais. Stalinio kompiuterio atveju tai reiškia 27\" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) arba 32\" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
