# Monitoriai

Beveik viskas, kas susiję su jūsų ekranais, nustatoma vienoje vietoje: ekrano skydelyje viršutinėje juostoje, kurį atidarote spustelėdami ekrano piktogramą arba paspausdami `Super + Ctrl + D`. Jame nustatomas kiekvieno monitoriaus mastelis, ryškumas, raiška, atnaujinimo dažnis, pasukimas ir padėtis, taip pat viso darbalaukio teksto dydis. Šiame skyriuje aprašomas skydelis, su juo susiję spartieji klavišai ir konfigūracijos failas tiems keliems dalykams, kurių skydelis nepasiekia.

![Ekrano skydelis su teksto dydžio slankikliu, mastelio mygtukais nuo 1x iki 4x ir dviejų monitorių išdėstymu](images/monitors-display-panel.webp)

### Mastelis

Mastelis lemia, kokio dydžio viskas piešiama. Omarchy leidžia Hyprland parinkti mastelį kiekvienam monitoriui, todėl mažesnio tankio ekranas nėra priverstinai nustatomas į 2x. Jei parinkimas jums netinka, tarkime, 27" arba 32" 4K ekrane, pakeiskite jį:

- Pasirinkite mastelį ekrano skydelyje (`Super + Ctrl + D`) arba
- Pereikite per pagrindinius (1x, 1.25x, 1.5x, 2x, 3x, 4x) paspausdami `Super + /`, kad padidintumėte, ir `Super + Alt + /`, kad sumažintumėte.

Bet kuriuo atveju pakeitimas taikomas tik tam monitoriui, į kurį esate sutelkę dėmesį, todėl nešiojamojo kompiuterio ekranas ir išorinis ekranas gali turėti kiekvienas savo mastelį.

Skydelyje padaryti pasirinkimai įrašomi kiekvienam fiziniam monitoriui faile `~/.local/state/omarchy/monitors/settings`, todėl jie išlieka po perkrovimo ir seka paskui monitorių į bet kurį prievadą ar stotelę, į kurią jį prijungsite kitą kartą.

#### Kai kai kurios programos rodomos per didelės

GTK ir X11 programos yra per-monitorinio mastelio išimtis. Jos dalijasi vienu masteliu visiems ekranams, kurį nustato aplinkos kintamasis `GDK_SCALE`, ir iš pradžių piešiamos 2x ekranui, kol ekrano skydelyje nepasirinksite mastelio. Todėl 1080p arba 1440p ekrane jos gali būti rodomos per didelės.

Sprendimas – tam monitoriui skydelyje pasirinkti 1x, tada uždaryti ir iš naujo atidaryti per dideles programas, nes pakeitimas pasiekia tik po jo paleistas programas. (Visus langus vienu metu galite uždaryti paspausdami `Ctrl + Alt + Del`!)

Kai pasirinksite mastelį, `GDK_SCALE` seks paskui mažiausią mastelį turintį monitorių, todėl su dviem skirtingais ekranais šios programos bus rodomos šiek tiek per mažos tankesniajame, o ne per didelės kitame.

### Teksto didinimas arba mažinimas

Monitoriaus mastelis keičia visko dydį. Jei norite tik didesnio arba mažesnio _teksto_, naudokite teksto dydžio slankiklį ekrano skydelyje arba už jo slypinčią komandą:

```
omarchy display text size 14
```

Ji priima dydį pikseliais nuo 9 iki 20 ir kartu pakeičia Omarchy apvalkalo, GTK programų ir jūsų terminalo dydį, todėl visas darbalaukis išlieka proporcingas. Paleiskite ją be argumento, kad pamatytumėte, kur esate, ir `omarchy display text size reset`, kad grįžtumėte prie numatytojo. Foot yra vienintelis atsilikėlis: jis neturi būdo iš naujo įkelti savo konfigūracijos, todėl veikiantys terminalai išlaiko seną dydį, kol neatidarysite naujo.

### Ryškumo valdymas

Monitoriaus ryškumas valdomas specialiais funkciniais klavišais ryškumui didinti / mažinti. Laikykite nuspaudę `Shift`, kol juos spaudžiate, kad pereitumėte prie didžiausio arba mažiausio ryškumo. Klavišai valdo ekraną, į kurį esate sutelkę dėmesį, todėl išoriniai monitoriai reguliuojami taip pat kaip nešiojamojo kompiuterio ekranas – arba per branduolio apšvietimą, kurį monitorius atskleidžia, arba per DDC/CI (standartą, skirtą monitoriui valdyti per jo kabelį).

### Nešiojamojo kompiuterio ekrano išplėtimas ir dubliavimas

Kai prie nešiojamojo kompiuterio prijungiate išorinį ekraną, vaizdas automatiškai išplečiamas. Vietoj to galite pakeisti į dubliavimą naudodami _Extend_ | _Mirror_ ekrano skydelyje, _Trigger > Hardware_ Omarchy meniu arba `Super + Ctrl + Alt + Delete`. Tai ypač patogu, jei tas išorinis ekranas yra projektorius ir norite ką nors rodyti dirbdami.

Kai išplečiate, nešiojamojo kompiuterio dangčio uždarymas automatiškai išjungia vidinį ekraną, o dangčio atidarymas jį vėl įjungia. Tai galite valdyti ir rankiniu būdu naudodami _Trigger > Hardware_ Omarchy meniu arba `Super + Ctrl + Delete`.

Tai, ką daro dangčio uždarymas, priklauso nuo maitinimo ir ekranų:

| Situacija | Dangčio uždarymas |
| --- | --- |
| Prijungtas prie maitinimo, prijungtas išorinis ekranas | Nešiojamasis kompiuteris lieka pabudęs, net jei išorinis ekranas trumpam atsijungia |
| Prijungtas prie maitinimo, nėra išorinio ekrano | Nešiojamasis kompiuteris užsirakina, bet neužmiega |
| Veikia su akumuliatoriumi | Nešiojamasis kompiuteris pristabdomas kaip įprasta |

### Kelių ekranų išdėstymas

Ekrano skydelis piešia jūsų ekranus ten, kur jie yra: vilkite vieną prie kito šono, kad perkeltumėte jį ten, ir išdėstymas įrašomas kartu su kitais kiekvieno monitoriaus nustatymais.

Visam kitam, ko skydelis neapima, pridėkite `hl.monitor` įrašų į `~/.config/hypr/monitors.lua`. Faile pateikti komentuoti pavyzdžiai, kaip laikyti monitorių išjungtą, naudoti režimus, kurių skydelis nesiūlo, 10 bitų spalvą ir kintamą atnaujinimo dažnį, o likusią dalį rasite [Hyprland monitorių dokumentacijoje](https://wiki.hypr.land/Configuring/Basics/Monitors/). Taip pat galite išbandyti [Hyprmon](https://github.com/erans/hyprmon/), jei norite TUI, kuris padėtų jums išdėstyti kelis ekranus.

Omarchy niekada neredaguoja `monitors.lua`, o skydelyje padaryti pasirinkimai turi pirmenybę prieš bet kurią tame faile esančią to paties monitoriaus taisyklę. Jei verčiau monitorius nustatytumėte tik tame faile, pridėkite į jį `omarchy_monitor_panel_settings = false`, ir skydelio pakeitimai galios tik tol, kol Hyprland įkels iš naujo.

### Judėjimas tarp ekranų

Rodyklių klavišai veikia tarp monitorių, kurie jūsų išdėstyme dalijasi kraštine. Ekranai, kurie liečiasi tik kampu arba tarp kurių yra tarpas, nėra kaimynai, todėl tarp jų judėkite paspausdami `Ctrl + Alt + Tab`.

| Spartusis klavišas | Tarp monitorių |
| --- | --- |
| `Super + Arrow` | Perkelia dėmesį į tos pusės monitorių, kai ta kryptimi nebelieka lango |
| `Super + Shift + Arrow` | Keičiasi vietomis su langu tos pusės monitoriuje |
| `Super + Alt + Arrow` | Perkelia langą į grupę tos pusės monitoriuje |
| `Super + Shift + Ctrl + Arrow` | Perkelia langą į tos pusės monitorių, į jo rodomą darbo erdvę |
| `Super + Shift + Alt + Arrow` | Perkelia darbo erdvę į tos pusės monitorių, išlaikydamas jos numerį, jei jis laisvas |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Perkelia dėmesį į kitą arba ankstesnį monitorių, kad ir koks būtų išdėstymas |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Lieka monitoriuje, kuriame esate |

### Darbo erdvės kiekviename monitoriuje

Kiekvienas monitorius turi savo darbo erdves nuo 1 iki 10, todėl `Super + 1` visada reiškia pirmąją monitoriaus, kuriame esate, darbo erdvę.

Likusios dalies jums prireiks tik jei rašysite Hyprland [darbo erdvių taisykles](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) arba langų taisykles konkrečiam monitoriui. Užkulisiuose Hyprland vis tiek numeruoja darbo erdves per visus monitorius: jūsų nešiojamojo kompiuterio ekranas (arba pirmasis monitorius) gauna 1–10, kitas monitorius 11–20 ir taip toliau, o kiekvienas monitorius išlaiko savo bloką kiekvieną kartą, kai jį prijungiate. Naudokite tuos numerius savo taisyklėse, todėl darbo erdvė 12 yra antroji antrojo monitoriaus darbo erdvė. `~/.local/state/omarchy/monitors/workspaces` nurodo, kurį bloką turi kiekvienas monitorius.

### Apple ekranai

Jei naudojate Apple ekraną, įprasti klaviatūros ryškumo klavišai taip pat veikia automatiškai, kai esate į jį sutelkę dėmesį. Tai daroma per branduolio apšvietimą, kai ekranas tokį atskleidžia, o kitu atveju – per `asdcontrol` komandą.

Intel kompiuteriuose prie Apple ekranų junkitės įprastu Thunderbolt kabeliu. Kituose kompiuteriuose be Thunderbolt paprastai teks naudoti [DP + USB-A -> USB-C kabelį](https://www.amazon.com/dp/B0BNX7MS6N), kad viskas veiktų. Tas kabelis taip pat užtikrina, kad Studio Display garsiakalbiai ir internetinė kamera veiktų patikimai.

Jei naudojate Apple 6K XDR ekraną, `hyprctl monitors` sąraše galite matyti fantominį ekraną. Jį galite išjungti faile `~/.config/hypr/monitors.lua` įrašydami kažką panašaus į `hl.monitor({ output = "DP-2", disabled = true })`.

### Kokį monitorių pirkti

Omarchy geriausiai veikia su 2x palaikančiu retina klasės ekranu. Būtent to reikia, kad gautumėte tuos gražius, ryškius programuotojo šriftus, ir būtent tam optimizuoti beveik visi nauji aukščiausios klasės nešiojamieji kompiuteriai su didelės raiškos ekranais. Stalinio kompiuterio atveju tai reiškia 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) arba 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
