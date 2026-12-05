# Trikčių šalinimas

### Sulaužiau savo sistemą atnaujinimu!

Pirmiausia pabandyk [atstatyti sistemos būseną](47-system-snapshots.md) į versiją prieš paskutinį atnaujinimą. Jei tai nepadeda, naudok `omarchy-debug`, kad pasidalintum savo problema #omarchy-help kanale Discord platformoje. O jei ir tai nepavyksta, gali iš naujo įdiegti numatytąsias konfigūracijas ir paketus naudodamas `omarchy-reinstall`.

### Kodėl kai kurios programos mano ekrane tokios didelės?

Omarchy GTK ir X11 programoms daro prielaidą, kad ekranas yra 2x didelės raiškos, todėl nustato `GDK_SCALE` į 2, kol ekrano skydelyje (`Super + Ctrl + D`) pasirinksi mastelį. Jei turi 1x ekraną ir GTK ar X11 programos rodomos per didelės, ekrano skydelyje jam pasirink 1x arba pridėk `hl.env("GDK_SCALE", "1")` prie `~/.config/hypr/monitors.lua` (tada iš naujo paleisk visas programas, kurios rodomos per didelės). Žr. [vadovą apie monitorius](33-monitors.md).

Spotify programoje gali naudoti `Ctrl + Minus`, kad sumažintum sąsają (ir `Ctrl + Plus`, kad ją padidintum).

### Kodėl nustojo veikti visi mano Super klavišų susiejimai?

Kai kuriuose ASUS ROG ir TUF nešiojamuosiuose kompiuteriuose `Fn + Super` yra lengvai nepastebimas klavišų derinys, kuris perjungia programinės aparatinės įrangos Windows klavišo užraktą (skirtą žaidimams, kad netyčia neišeitum iš žaidimo). Ekrane niekas nerodo, kad tai įvyko. Kol užraktas įjungtas, Super apskritai nieko nesiunčia — todėl kiekvienas Omarchy susiejimas, naudojantis Super, tiesiog nustoja veikti, ir atrodo, kad sugedo Hyprland.

Paspausk `Fn + Super` vieną kartą, prieš pradėdamas knistis `~/.config/hypr/`, o jei tai negrąžins Super, paspausk jį dar kartą, kad nepaliktum įjungto užrakto. Tai nėra Fn-lock, kuris keičia tik tai, ką daro F klavišų eilutė.

### Mano Wi-Fi, Bluetooth, garsas ar jutiklinis kilimėlis tiesiog nustojo veikti

Prieš paleisdamas sistemą iš naujo, pabandyk atskirai iš naujo paleisti sutrikusią posistemę. Omarchy meniu _Update > Hardware_ yra Wi-Fi, Bluetooth, Audio ir Trackpad, ir vienos iš jų perkrovimas išsprendžia daugumą „prieš penkias minutes veikė“ situacijų — Bluetooth ausines, kurios nenori prisijungti iš naujo, jutiklinį kilimėlį, kuris nustojo veikti po pristabdymo, garsą, kuris dingo atjungus monitorių.

### Kodėl negroja mano išoriniai garsiakalbiai?

Tikriausiai todėl, kad jie nenustatyti kaip pagrindinis išvesties įrenginys. Spustelėk garsiakalbio piktogramą dešinėje juostos pusėje, ir atsidarys garso iššokantis langas, kuriame galėsi pasirinkti išvesties įrenginį (ir reguliuoti atskirų programų garsumą).

### Mano nešiojamojo kompiuterio garsiakalbiai skamba keistai

Kai kuriuose nešiojamuosiuose kompiuteriuose Omarchy automatiškai pritaiko garsiakalbių derinimą, kuris pakoreguoja integruotų garsiakalbių dažnių atsaką. `omarchy audio tuning status` parodys, ar toks derinimas aktyvus tavo kompiuteryje, o `omarchy audio tuning off` jį išjungs, jei mieliau klausytumeisi neapdoroto garsiakalbių garso.

### Kodėl negaliu prisijungti ar naudoti sudo su savo slaptažodžiu?

Tikriausiai dešimt kartų neteisingai jį įvedei ir buvai užblokuotas. Blokavimas savaime išnyksta po dviejų minučių. Jei negali laukti ir tai vyksta užrakinimo ekrane, gali paspausti `CTRL + ALT + F2`, kad paleistum naują TTY, kuriame galėsi prisijungti kaip root, tada paleisk `faillock --reset --user [your-username]`. Tai atstatys blokavimą, ir galėsi tęsti.

### Slaptažodis priimamas, bet grįžtu į prisijungimo ekraną

Sugadintas seanso aplinkos failas gali sutrukdyti darbalaukiui paleistis, net kai slaptažodis teisingas. Tai ypač verta patikrinti redagavus `~/.config/uwsm/env.d/`.

Paspausk `Ctrl + Alt + F2`, prisijunk įprastu vartotojo vardu ir slaptažodžiu ir peržiūrėk dabartinio paleidimo vartotojo žurnalą:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Ieškok klaidos, kurioje minimas vienas iš tavo aplinkos failų, pavyzdžiui, `bad substitution`, iškart prieš pranešimą, kad env išvesties žymė nerasta. Perkelk tą failą iš `env.d`, prieš bandydamas prisijungti iš naujo. Pavyzdžiui, jei klaidoje minimas `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM praleidžia failą su sintaksės klaida, bet lemtinga klaida, kuri pasirodo tik vykdant failą, pavyzdžiui, `bad substitution`, vis tiek gali sutrukdyti darbalaukiui paleistis. Sistemos momentinės kopijos atstatymas šių failų nepataiso, nes `/home` neatstatomas.

Kai galėsi prisijungti, pataisyk išsaugotą kopiją, prieš perkeldamas ją atgal. `sh -n` aptinka sintaksės klaidas nepaleisdamas failo, bet negali aptikti kiekvienos klaidos, kuri įvyksta jį įtraukiant. Bandydamas pakeitimus laikyk atvirą veikiantį terminalą.

### Kodėl nerodomi mano 1Password autorizacijos raginimai, skirti 1Password SSH Agent / CLI?

Tai gali nutikti dėl 2 priežasčių:

Kad būtų rodomas išsamus patvirtinimo raginimas, Settings > Advanced > Use Hardware Acceleration turi būti įjungta. _Pastaba: kad tai pradėtų veikti, reikia paleisti sistemą iš naujo._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Arba jei nepaleidai 1Password po sistemos paleidimo, raginimas nebus rodomas.
