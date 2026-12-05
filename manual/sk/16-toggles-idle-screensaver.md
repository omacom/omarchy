# Prepínače, nečinnosť a šetrič obrazovky

Veľa z toho, čo deň čo deň meníte, vlastne nie je nastavenie. Je to režim, ktorý na hodinu zapnete a potom znova vypnete: nočné svetlo, keď pracujete do noci, nerušiť, keď prezentujete, zostať bdelý, keď niečo pozeráte. Omarchy ich nazýva prepínače a všetky fungujú rovnako: klávesová skratka, položka v menu a príkaz, všetky tri mieria na ten istý prepínač.

Táto kapitola sa venuje aj tomu, čo sa deje, keď odídete preč: šetriču obrazovky, zamykaniu pri nečinnosti a zamykacej obrazovke.

### Menu prepínačov

`Super + Ctrl + O` otvorí priamo _Spustiť > Prepínač_, alebo sa tam dostanete cez menu Omarchy (`Super + Space`). Prepínače toho, ako pracovná plocha vyzerá, sedia hneď vedľa, pod _Vzhľad_.

Z terminálu sú tie isté prepínače `omarchy toggle <thing>`. Spustite samotné `omarchy toggle`, ak chcete vidieť celú skupinu.

| Prepínač | Klávesová skratka | Príkaz |
| ------ | ------ | ------- |
| Nočné svetlo | — | `omarchy toggle nightlight` |
| Umlčať upozornenia | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Zostať bdelý (bez zamykania pri nečinnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zachytávanie pádov | — | `omarchy toggle crash-capture` |
| Šetrič obrazovky | — | `omarchy toggle screensaver` |
| Synchronizácia témy [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Horný panel | `Super + Shift + Space` | `omarchy toggle bar` |
| Pracovná plocha na celú obrazovku (bez panela, bez medzier) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animácie, rozmazanie a tiene | — | `omarchy toggle animations` |
| Touchpad | kláves `Touchpad Toggle` | `omarchy device touchpad` |
| Dotyková obrazovka | — | `omarchy device touchscreen` |
| Uspať | — | `omarchy toggle suspend` |
| Hybridná GPU | — | `omarchy device gpu hybrid` |

Prepínače touchpadu, dotykovej obrazovky a hybridnej GPU žijú pod _Spustiť > Hardvér_ (`Super + Ctrl + H`), nie pod Prepínač, keďže sa zobrazia len vtedy, keď taký hardvér skutočne máte. Touchpad alebo dotyková obrazovka, ktoré vypnete, zostanú vypnuté aj po reštarte.

_Vzhľad_ drží horný panel (pod _Panel menu_) a animácie, plus pár vecí, ktoré nie sú príkazmi `omarchy toggle`, ale správajú sa rovnako: percento batérie v hornom paneli, predvolené rozloženie pracovných plôch a pod _Okná_ medzery okien (`Super + Shift + Backspace`) a štvorcový pomer strán pre 1 okno (`Super + Ctrl + Backspace`).

Keď pracovná plocha nemá GPU, ktorou by kreslila, a musí namiesto toho kresliť na CPU, ako na počítačoch Mac, ktorých GPU ešte nie je podporovaná, vo väčšine virtuálnych strojov alebo keď sa nepodarí načítať grafický ovládač, Omarchy pre tú reláciu vypne animácie, rozmazanie a tiene a raz vám to oznámi upozornením. _Vzhľad > Animácie zapnuté_ ich vráti späť a Omarchy si to zapamätá aj pre ďalšie relácie.

Ak chcete prepínač skontrolovať zo skriptu, použite `omarchy toggle enabled`, ktoré odpovie svojím návratovým kódom:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Väčšina prepínačov je súbor s príznakom pod `~/.local/state/omarchy/toggles/`. Príznaky sú pomenované podľa vypnutého stavu (`screensaver-off`, `suspend-off`, `bar-off`), takže ich prítomnosť znamená, že funkcia je vypnutá.

### Indikátory v hornom paneli

Keď je režim zapnutý, dostanete malý symbol v strede horného panela vedľa hodín. Kliknutím naň režim znova vypnete. Pozrite si [indikátory](09-the-top-bar.md#indicators), čo každý z nich znamená a ako ich udržať vždy viditeľné.

### Nočné svetlo

Nočné svetlo zohreje obrazovku na 4000K a opätovným prepnutím ju vráti na 6500K. Prepnite ho z menu prepínačov (`Super + Ctrl + O`) alebo pomocou `omarchy toggle nightlight`. Poháňa ho program s názvom hyprsunset, ktorý prepínač za vás spustí, ak ešte nebeží.

Predvolene zostáva obrazovka nedotknutá, kým si teplo nevyžiadate. Ak chcete radšej, aby sa prepínala podľa hodín, otvorte _Nastavenie > Konfigurácia > Hyprsunset_ a nahraďte profil časovým profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Potom spustite hyprsunset pri prihlásení pridaním `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Dvojica 4000K/6500K, ktorú prepínač používa, je pevná, takže _Nastavenie > Konfigurácia > Hyprsunset_ je aj miesto, kam ísť, ak chcete inú teplotu.

### Nerušiť

`Super + Ctrl + Alt + ,` umlčí upozornenia a prečiarknutý indikátor zvončeka sedí v hornom paneli, kým je zapnuté. Nič sa nestratí: umlčané upozornenia sa podržia a `Super + Shift + Alt + ,` vráti posledných pár späť na obrazovku. Pozrite si [umlčanie upozornení](12-notices.md#silencing-notifications), čo ešte prejde.

### Nečinnosť

Keď prestanete stroj používať, šetrič obrazovky sa spustí po dvoch a pol minútach a obrazovka sa zamkne po piatich. Časovania sú blok `idle` na najvyššej úrovni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obe čísla sú sekundy počítané od okamihu, keď ste prestali byť aktívni, nie od seba navzájom. Takže pri predvolených hodnotách prevezme vládu zamykacia obrazovka po piatich minútach, či šetrič obrazovky bežal alebo nie. Uložte súbor a shell si nové časovania prevezme okamžite.

Ak šetrič obrazovky zrušíte pred termínom zamknutia, počíta sa to ako aktivita a čakajúce zamknutie sa zruší. Nezostanete zamknutí vonku len za to, že ste sa pozreli na svoj stroj.

Ak chcete zamykanie pri nečinnosti úplne zastaviť, `Super + Ctrl + I` (alebo `omarchy toggle idle`) zapne zostať bdelý a v hornom paneli sa objaví indikátor šálky kávy. Ten stlačte pred dlhou prezentáciou alebo buildom, ktorý chcete sledovať. Stlačte ho znova a vrátite sa do normálu. `omarchy toggle idle status` vypíše aktuálny stav ako JSON, ak ho potrebujete zo skriptu.

Tu ide o zamykanie a šetrič obrazovky, nie o napájanie. Uspatie a hibernácia majú vlastné nastavenie v [spánok systému](37-system-sleep.md).

### Šetrič obrazovky

Šetrič obrazovky v Omarchy je ASCII art prechádzajúci náhodnými textovými efektmi, jedna inštancia na monitor. Akýkoľvek kláves, kliknutie, posun alebo pohyb myši ho zatvorí.

Na požiadanie ho spustíte z _Systém > Šetrič obrazovky_ (`Super + Esc` otvorí menu Systém), čím ho vynútite, aj keď ste šetrič pri nečinnosti vypli. Predvolene nemá vlastnú klávesovú skratku.

`omarchy toggle screensaver` je to, čo vypne ten pri nečinnosti, ak chcete ísť radšej rovno z práce do zamknutia.

Logo, ktoré kreslí, si môžete zmeniť pod _Vzhľad > Vizuálna identita > Šetrič obrazovky_. Nahrajte png alebo svg a Omarchy ho prevedie do ASCII. Pozrite si [vizuálna identita](42-branding.md).

### Zamykacia obrazovka

`Super + Ctrl + L` zamkne stroj. Tým sa spustí zamykacia obrazovka zo shellu Omarchy, vypne sa displej, rozloženie klávesnice sa resetuje na prvé, aby ste heslo nepísali v nesprávnej abecede, a ak ho máte spustený, cestou von sa zamkne aj 1Password.

Zamykacia obrazovka prijme heslo a prijme aj odtlačok prsta, keď si ho nastavíte. To a ďalšie spôsoby overovania sú pokryté v [hardvérové overovanie](38-hardware-authentication.md).
