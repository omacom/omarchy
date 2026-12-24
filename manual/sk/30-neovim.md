# Neovim

[Neovim](https://neovim.io/) je textový editor ovládaný klávesnicou, ktorý beží v termináli. Pri nových inštaláciách nie je predvoleným editorom (tým je [Plain](20-guis.md#plain)), ale je nainštalovaný s kompletným nastavením, balíkom `omarchy-nvim`, ktoré bolo s láskou vyladené tak, aby hneď po inštalácii ukázalo to najlepšie, čo je možné. Bez toho, aby ste museli napísať jediný riadok konfigurácie! Je postavený na [LazyVim](https://www.lazyvim.org/), distribúcii pluginov a konfigurácií pre Neovim. Je to úžasné.

Neovim je moderná implementácia [editora vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>), ktorý vytvoril Bill Joy už v roku 1976. Je to modálny editor, kde sú režim vkladania a príkazový režim oddelené, a keď sa naučíte čo i len časť neuveriteľne rozsiahlej sady klávesových príkazov, je to tak trochu superschopnosť. Lenže krivka učenia je poriadna!

## Spustenie Neovimu

Neovim sa zvyčajne najľahšie ovláda z terminálu tak, že prejdete do adresára, v ktorom chcete pracovať, a napíšete `n`. `n` je alias pre `nvim`, ktorý predvolene otvorí aktuálny adresár. Jednotlivý súbor otvoríte pomocou `n myfile.txt`.

`Super + Shift + N` spustí váš predvolený editor, ktorým je pri nových inštaláciách Plain. Ak chcete, aby sa namiesto neho spúšťal Neovim, vyberte Neovim v časti _Nastavenia > Predvolené > Editor_.

## Učíme sa vim

Ak ste v úprave textu v štýle vimu úplní nováčikovia, odporúčam vám pozrieť si na YouTube [sériu Vim As Your Editor od ThePrimeagena](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R). Tá vás naučí základy. Len vedzte, že na rozdiel od známejších bežných editorov vám bude trvať dlhšie, kým s vimom získate základnú zručnosť. Keď sa vám to však podarí, odmena je o to väčšia.

Ak si chcete osvojiť základný jazyk vimu, písal som o [trojdielnej syntaxi](https://world.hey.com/dhh/wonderful-vi-a1d034d3) a o tom, ako predvádzať tie šialené kombá!

Neovim je v podstate nekonečne konfigurovateľný. Ak to chcete naozaj rozbaliť, môžete si vytvoriť vlastnú konfiguráciu Neovimu úplne od nuly. Skvelý kurz o nastavení Neovimu od nuly má [Typecraft](https://www.youtube.com/watch?v=zHTeCSVAFNY). A [jeden má aj ThePrimeagen](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Základy LazyVim

V tomto krátkom úvode vás nebudem učiť vim, ale môžem vám ukázať niekoľko základov LazyVimu a ako sa v ňom orientovať.

Neovim má najprv pojem leader kláves. To je v podstate brána ku všetkým príkazom. LazyVim ho nastavil na `Space`. Takže ho jednoducho stlačte, sekundu počkajte a uvidíte množstvo možností vysvetlených priamo na mieste.

Tu je niekoľko základných príkazov, ktoré používam stále:

- `Space Space` - Fuzzy vyhľadanie ľubovoľného súboru v aktuálnom adresári.
- `Space S G` - Prehľadanie všetkých súborov pomocou grep s náhľadom.
- `Space E` - Zapnutie/vypnutie stromu súborov.
- `Ctrl + W W` - Preskakovanie medzi stromom súborov a editorom.
- `Shift + H` - Posun doľava medzi otvorenými kartami (vim ich nazýva buffery).
- `Shift + L` - Posun doprava medzi otvorenými kartami.
- `Space B D` - Zatvorenie karty.
- `Space B O` - Zatvorenie všetkých ostatných kariet okrem aktuálnej.
- `Space G G` - Spustenie LazyGit v plávajúcom paneli z aktuálneho adresára.
- `Space U W` - Prepnutie mäkkého zalamovania.

Keď ste v strome súborov (`Space E` na jeho zobrazenie, `Ctrl + W W` na preskočenie tam), môžete pomocou `a` pridať nový súbor alebo pomocou `A` nový adresár. Stlačením `?` v strome zobrazíte všetky príkazy.

Všetky možné príkazy si môžete pozrieť na [stránke LazyVim Keymaps](https://www.lazyvim.org/keymaps) a tie uvedené vyššie sú aj v referencii [klávesových skratiek](10-hotkeys.md#neovim-w-lazyvim).

## Používanie Neovimu na úpravy cez sudo

Ak potrebujete upraviť súbory, ktoré môžete meniť len ako správca (root), spustite `sudoedit /etc/sudoers.d/00-sudo-only-file`. Otvorí váš predvolený editor, takže ak tam chcete mať Neovim so všetkými svojimi pluginmi, nastavte ho v časti _Nastavenia > Predvolené > Editor_.
