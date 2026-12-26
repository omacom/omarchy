# Prepínače, nečinnosť a šetrič obrazovky

Veľa z toho, čo meníte zo dňa na deň, v skutočnosti nie je nastavenie. Je to režim, ktorý na hodinu zapnete a potom znova vypnete: nočné svetlo, keď pracujete dlho do noci, režim nerušiť, keď prezentujete, zostať bdelý, keď niečo sledujete. Omarchy ich nazýva prepínače a všetky fungujú rovnako: klávesová skratka, položka v menu a príkaz, všetky trafia ten istý prepínač.

Táto kapitola sa venuje aj tomu, čo sa stane, keď odídete: šetriču obrazovky, uzamknutiu pri nečinnosti a uzamykacej obrazovke.

### Menu prepínačov

`Super + Ctrl + O` otvára priamo _Spúšťač > Prepínač_, alebo sa tam dostanete cez menu Omarchy (`Super + Space`). Prepínače toho, ako pracovná plocha vyzerá, sedia vedľa neho pod _Vzhľadom_.

Z terminálu sú tie isté prepínače `omarchy toggle <thing>`. Spustite samotné `omarchy toggle`, aby ste videli celú skupinu.

| Prepínač | Klávesová skratka | Príkaz |
| ------ | ------ | ------- |
| Nočné svetlo | — | `omarchy toggle nightlight` |
| Stíšenie oznámení | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Zostať bdelý (bez uzamknutia pri nečinnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zachytávanie pádov | — | `omarchy toggle crash-capture` |
| Šetrič obrazovky | — | `omarchy toggle screensaver` |
| Synchronizácia témy [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Horný panel | `Super + Shift + Space` | `omarchy toggle bar` |
| Pracovná plocha na celú obrazovku (bez panela, bez medzier) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animácie, rozmazanie a tiene | — | `omarchy toggle animations` |
| Touchpad | kláves `Touchpad Toggle` | `omarchy device touchpad` |
| Dotyková obrazovka | — | `omarchy device touchscreen` |
| Uspatie | — | `omarchy toggle suspend` |
| Hybridné GPU | — | `omarchy device gpu hybrid` |

Prepínače touchpadu, dotykovej obrazovky a hybridného GPU žijú pod _Spúšťač > Hardvér_ (`Super + Ctrl + H`) namiesto pod Prepínačom, pretože sa zobrazia len vtedy, keď taký hardvér skutočne máte. Touchpad alebo dotyková obrazovka, ktorú vypnete, zostane vypnutá aj po reštarte.

_Vzhľad_ obsahuje horný panel (pod _Panel menu_) a animácie, plus pár vecí, ktoré nie sú príkazmi `omarchy toggle`, ale správajú sa rovnako: percento batérie v hornom paneli, predvolené rozloženie pracovných plôch a pod _Oknami_ medzery okien (`Super + Shift + Backspace`) a štvorcový pomer strán pre 1 okno (`Super + Ctrl + Backspace`).

Keď pracovná plocha nemá GPU, ktorým by kreslila, a musí namiesto toho kresliť na CPU, ako na Macoch, ktorých GPU ešte nie je podporované, vo väčšine virtuálnych strojov, alebo keď sa nepodarí načítať grafický ovládač, Omarchy na túto reláciu vypne animácie, rozmazanie a tiene a raz vám to oznámi notifikáciou. _Vzhľad > Animácie zapnuté_ ich vráti späť a Omarchy si to zapamätá aj pre ďalšie relácie.

Ak chcete prepínač skontrolovať zo skriptu, použite `omarchy toggle enabled`, ktoré odpovedá svojím výstupným kódom:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Väčšina prepínačov je súbor s príznakom pod `~/.local/state/omarchy/toggles/`. Príznaky sú pomenované podľa vypnutého stavu (`screensaver-off`, `suspend-off`, `bar-off`), takže ich prítomnosť znamená, že funkcia je vypnutá.

### Indikátory v hornom paneli

Keď je režim zapnutý, dostanete malý glyf v strede horného panela vedľa hodín. Kliknutím naň režim znova vypnete. Pozrite si [indikátory](09-the-top-bar.md#indicators), kde nájdete, čo ktorý znamená a ako ich nechať stále viditeľné.

### Nočné svetlo

Nočné svetlo oteplí obrazovku na 4000K a opätovné prepnutie ju vráti na 6500K. Prepnite ho z menu prepínačov (`Super + Ctrl + O`) alebo príkazom `omarchy toggle nightlight`. Poháňa ho program s názvom hyprsunset, ktorý za vás prepínač spustí, ak ešte nebeží.

V predvolenom nastavení zostáva obrazovka nedotknutá, kým nepožiadate o teplo. Ak chcete, aby sa prepínala podľa hodín, otvorte _Nastavenie > Konfigurácia > Hyprsunset_ a nahraďte profil časovým profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Potom spustite hyprsunset pri prihlásení pridaním `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Dvojica 4000K/6500K, ktorú prepínač používa, je pevná, takže _Nastavenie > Konfigurácia > Hyprsunset_ je aj miesto, kam ísť, ak chcete inú teplotu.

### Nerušiť

`Super + Ctrl + Alt + ,` stíši oznámenia a prečiarknutý zvonček indikátora sedí v hornom paneli, kým je zapnutý. Nič sa nestratí: stíšené oznámenia sa podržia a `Super + Shift + Alt + ,` vráti posledných pár späť na obrazovku. Pozrite si [stíšenie oznámení](12-notices.md#silencing-notifications), kde nájdete, čo sa cez to stále dostane.

### Nečinnosť

Keď prestanete stroj používať, šetrič obrazovky sa spustí po dvoch a pol minútach a obrazovka sa uzamkne po piatich. Časovania sú blok `idle` na najvyššej úrovni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obe čísla sú sekundy počítané od okamihu, keď ste prestali byť aktívni, nie jedna od druhej. Takže s predvolenými hodnotami prevezme vládu uzamykacia obrazovka po piatich minútach, či už šetrič obrazovky bežal, alebo nie. Uložte súbor a shell nové časovania prevezme okamžite.

Ak šetrič obrazovky zrušíte pred termínom uzamknutia, počíta sa to ako aktivita a čakajúce uzamknutie sa zruší. Neuzamknete sa von len za to, že ste sa na stroj pozreli.

Ak chcete uzamykanie pri nečinnosti úplne zastaviť, `Super + Ctrl + I` (alebo `omarchy toggle idle`) zapne režim zostať bdelý a v hornom paneli sa objaví indikátor šálky kávy. Ten treba stlačiť pred dlhou prezentáciou alebo buildom, ktorý chcete sledovať. Stlačte ho znova, aby ste sa vrátili do normálu. `omarchy toggle idle status` vypíše aktuálny stav ako JSON, ak ho potrebujete zo skriptu.

Toto je o uzamykaní a šetriči obrazovky, nie o napájaní. Uspatie a hibernácia majú vlastné nastavenie v [spánku systému](37-system-sleep.md).

### Šetrič obrazovky

Šetrič obrazovky Omarchy je ASCII art prechádzajúci náhodnými textovými efektmi, jedna inštancia na monitor. Akýkoľvek kláves, kliknutie, scrollovanie alebo pohyb myši ho zatvorí.

Môžete ho spustiť na požiadanie zo _Systém > Šetrič obrazovky_ (`Super + Esc` otvára menu Systém), čo ho vynúti, aj keď ste šetrič pri nečinnosti vypli. V predvolenom nastavení nemá vlastnú klávesovú skratku.

`omarchy toggle screensaver` je to, čo vypne ten pri nečinnosti, ak chcete ísť radšej rovno z práce na uzamknutie.

Logo, ktoré kreslí, si môžete zmeniť pod _Vzhľad > Značka > Šetrič obrazovky_. Nahrajte png alebo svg a Omarchy ho prevedie na ASCII. Pozrite si [značku](42-branding.md).

Ten sa volá Terminal Effects a je predvolený, ale nie je jediný. Vyberte si _Medusa_ pod _Vzhľad > Šetrič obrazovky_ pre priesvitné medúzy plávajúce za svetlom vo farbách vašej témy. Výber jedného ho hneď ukáže.

_Inštalovať_ pod zoznamom pridá jeden z git repozitára (`omarchy screensaver install <url>`) a _Aktualizovať_ a _Odstrániť_ sa objavia, keď už máte nejaké vlastné. Alebo nechajte svojho agenta vytvoriť jeden od nuly: požiadajte o lietajúce hriankovače, hviezdne pole alebo čokoľvek, na čo radi spomínate, a skill omarchy-make-screensaver to odtiaľ prevezme. Šetrič obrazovky, ktorý vyrobil niekto iný, je kód bežiaci na vašom stroji, ako [plugin](46-shell-plugins.md), takže inštalujte od ľudí, ktorým dôverujete. Na stroji bez GPU, ktorým by kreslil, ako väčšina virtuálnych strojov, Omarchy ukáže Terminal Effects, nech ste si vybrali čokoľvek.

### Uzamykacia obrazovka

`Super + Ctrl + L` uzamkne stroj. To spustí uzamykaciu obrazovku zo shellu Omarchy, zhasne displej, resetuje rozloženie klávesnice na prvé, aby ste neťukali heslo v nesprávnej abecede, a ak ho máte spustený, cestou von uzamkne 1Password.

Uzamykacia obrazovka prijíma heslo a prijme aj odtlačok prsta, keď si ho nastavíte. To a ďalšie spôsoby overovania sú pokryté v [hardvérovom overovaní](38-hardware-authentication.md).
