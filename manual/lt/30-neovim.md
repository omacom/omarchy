# Neovim

[Neovim](https://neovim.io/) – klaviatūra valdomas teksto redaktorius, veikiantis terminale. Tai nėra numatytasis redaktorius naujuose įdiegimuose (tai yra [Plain](20-guis.md#plain)), bet jis įdiegtas su pilna sąranka, `omarchy-nvim` paketu, kuris buvo su meile suderintas, kad iškart parodytų geriausia, kas įmanoma. Jums nereikia parašyti nė vienos konfigūracijos eilutės! Jis sukurtas ant [LazyVim](https://www.lazyvim.org/), Neovim įskiepių ir konfigūracijų platinimo paketo. Tai nuostabu.

Neovim yra šiuolaikinė [vi redaktoriaus](<https://en.wikipedia.org/wiki/Vi_(text_editor)>), kurį Bill Joy sukūrė dar 1976 m., versija. Tai modalinis redaktorius, kuriame įterpimo režimas ir komandų režimas yra atskirti, ir tai tampa savotiška supergalia, kai išmoksti bent dalį neįtikėtinai gilaus klavišų komandų rinkinio. Bet mokymosi kreivė taip pat nemaža!

## Neovim paleidimas

Paprastai lengviausia dirbti su Neovim iš terminalo, nuėjus į katalogą, kuriame norite dirbti, ir įvedus `n`. `n` yra `nvim` trumpinys, kuris pagal numatytuosius nustatymus atidarys dabartinį katalogą. Vieną failą galite atidaryti su `n myfile.txt`.

`Super + Shift + N` paleidžia jūsų numatytąjį redaktorių, kuris naujuose įdiegimuose yra Plain. Pasirinkite Neovim skiltyje _Setup > Defaults > Editor_, kad vietoj jo būtų paleidžiamas Neovim.

## Mokymasis vim

Jei esate visiškai naujokas vim stiliaus redagavime, rekomenduoju pažiūrėti [ThePrimeagen „Vim As Your Editor“ seriją](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) YouTube. Ji išmokys jus pagrindų. Tik žinokite, kad, skirtingai nei įprastesni populiarūs redaktoriai, pagrindiniams vim įgūdžiams įgyti prireiks daugiau laiko. Bet kai tai padarysite, atlygis taip pat bus didesnis.

Jei norite perprasti pagrindinę vim kalbą, esu rašęs apie [trijų dalių sintaksę](https://world.hey.com/dhh/wonderful-vi-a1d034d3) ir kaip atlikti tuos įspūdingus kombinuotus judesius!

Neovim galima konfigūruoti praktiškai be galo. Jei tikrai norite išprotėti, galite susikurti savo Neovim konfigūraciją nuo nulio. Yra puikus [Typecraft kursas apie Neovim kūrimą nuo nulio](https://www.youtube.com/watch?v=zHTeCSVAFNY). Ir [ThePrimeagen taip pat turi vieną](https://www.youtube.com/watch?v=w7i4amO_zaE).

## LazyVim pagrindai

Šioje trumpoje įžangoje nemokysiu jūsų vim, bet galiu parodyti kelis LazyVim pagrindus ir kaip joje orientuotis.

Pirmiausia, Neovim turi lyderio klavišo sąvoką. Tai iš esmės yra vartai į visas komandas. LazyVim jį nustatė kaip `Space`. Tiesiog paspauskite jį, palaukite sekundę ir pamatysite daugybę parinkčių, paaiškintų tiesiogiai ekrane.

Štai kelios pagrindinės komandos, kurias naudoju visą laiką:

- `Space Space` – neaiškioji bet kurio failo paieška dabartiniame kataloge.
- `Space S G` – visų failų paieška naudojant grep su peržiūra.
- `Space E` – failų medžio įjungimas / išjungimas.
- `Ctrl + W W` – perėjimas nuo failų medžio prie redaktoriaus ir atgal.
- `Shift + H` – perėjimas į kairę tarp atidarytų skirtukų (vim juos vadina buferiais).
- `Shift + L` – perėjimas į dešinę tarp atidarytų skirtukų.
- `Space B D` – uždaryti skirtuką.
- `Space B O` – uždaryti visus kitus skirtukus, išskyrus dabartinį.
- `Space G G` – paleisti LazyGit slankiajame lange iš dabartinio katalogo.
- `Space U W` – įjungti / išjungti minkštąjį eilučių laužymą.

Kai esate failų medyje (`Space E`, kad jį parodytumėte, `Ctrl + W W`, kad į jį pereitumėte), galite pridėti naują failą su `a` arba naują katalogą su `A`. Paspauskite `?` būdami medyje, kad pamatytumėte visas komandas.

Visas galimas komandas galite pamatyti [LazyVim klavišų susiejimų puslapyje](https://www.lazyvim.org/keymaps), o minėtosios taip pat yra [sparčiųjų klavišų](10-hotkeys.md#neovim-w-lazyvim) žinyne.

## Neovim naudojimas sudo redagavimams

Jei reikia redaguoti failus, kuriuos galite keisti tik kaip administratorius (root), paleiskite `sudoedit /etc/sudoers.d/00-sudo-only-file`. Tai atidarys jūsų numatytąjį redaktorių, todėl nustatykite Neovim skiltyje _Setup > Defaults > Editor_, jei norite jį ten su visais jūsų įskiepiais.
