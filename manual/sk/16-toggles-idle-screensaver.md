# Prepínače, nečinnosť a šetrič obrazovky

Veľa z toho, čo meníte zo dňa na deň, vlastne nie je nastavenie. Je to režim, ktorý si zapnete na hodinu a potom zase vypnete: nočné svetlo, keď pracujete dlho do noci, režim nerušiť, keď prezentujete, zabránenie uspatiu, keď niečo sledujete. Omarchy ich nazýva prepínače a všetky fungujú rovnako: klávesová skratka, položka v menu a príkaz, všetky mieria na ten istý prepínač.

Táto kapitola sa venuje aj tomu, čo sa stane, keď odídete: šetriču obrazovky, uzamknutiu pri nečinnosti a uzamykacej obrazovke.

### Menu prepínačov

`Super + Ctrl + O` otvorí priamo _Spúšťač > Prepínače_, alebo sa tam dostanete cez menu Omarchy (`Super + Space`). Prepínače pre vzhľad pracovnej plochy sú hneď vedľa, pod položkou _Vzhľad_.

Z terminálu sú tie isté prepínače `omarchy toggle <thing>`. Spustite samotné `omarchy toggle` a uvidíte celú skupinu.

| Prepínač | Klávesová skratka | Príkaz |
| ------ | ------ | ------- |
| Nočné svetlo | — | `omarchy toggle nightlight` |
| Stíšenie oznámení | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Zostať hore (bez uzamknutia pri nečinnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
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

Prepínače touchpadu, dotykovej obrazovky a hybridnej GPU nájdete pod _Spúšťač > Hardvér_ (`Super + Ctrl + H`), nie pod položkou Prepínače, pretože sa zobrazia len vtedy, keď taký hardvér skutočne máte. Touchpad alebo dotyková obrazovka, ktorú vypnete, zostane vypnutá aj po reštarte.

_Vzhľad_ obsahuje horný panel (pod _Panel menu_) a animácie, plus niekoľko vecí, ktoré nie sú príkazmi `omarchy toggle`, ale správajú sa rovnako: percento batérie v hornom paneli, predvolené rozloženie pracovných plôch a pod položkou _Okná_ medzery medzi oknami (`Super + Shift + Backspace`) a štvorcový pomer strán pre 1 okno (`Super + Ctrl + Backspace`).

Keď pracovná plocha nemá GPU, ktorou by mohla kresliť, a musí kresliť cez CPU, ako na Macoch, ktorých GPU ešte nie je podporovaná, vo väčšine virtuálnych počítačov alebo keď sa grafický ovládač nenačíta, Omarchy pre danú reláciu vypne animácie, rozmazanie a tiene a raz vám to oznámi notifikáciou. Cez _Vzhľad > Animácie zapnuté_ ich vrátite späť a Omarchy si to zapamätá aj pre ďalšie relácie.

Ak chcete prepínač skontrolovať zo skriptu, použite `omarchy toggle enabled`, ktoré odpovedá návratovým kódom:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Väčšina prepínačov je súbor s príznakom pod `~/.local/state/omarchy/toggles/`. Príznaky sú pomenované podľa vypnutého stavu (`screensaver-off`, `suspend-off`, `bar-off`), takže ich prítomnosť znamená, že funkcia je vypnutá.

### Indikátory v hornom paneli

Keď je režim zapnutý, v strede horného panela vedľa hodín sa zobrazí malý glyf. Kliknutím naň režim zase vypnete. Pozrite si [indikátory](09-the-top-bar.md#indicators), kde nájdete, čo ktorý znamená a ako ich nechať stále viditeľné.

### Nočné svetlo

Nočné svetlo zohreje obrazovku na 4000K a ďalším prepnutím ju vráti na 6500K. Prepnite ho z menu prepínačov (`Super + Ctrl + O`) alebo príkazom `omarchy toggle nightlight`. Poháňa ho program hyprsunset, ktorý prepínač za vás spustí, ak ešte nebeží.

Štandardne zostáva obrazovka nedotknutá, kým si teplo sami nevyžiadate. Ak chcete, aby sa prepínala podľa hodín, otvorte _Nastavenie > Konfigurácia > Hyprsunset_ a nahraďte profil časovým profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Potom spustite hyprsunset pri prihlásení pridaním `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Dvojica 4000K/6500K, ktorú používa prepínač, je pevná, takže _Nastavenie > Konfigurácia > Hyprsunset_ je aj miesto, kam pôjdete, ak chcete inú teplotu.

### Nerušiť

`Super + Ctrl + Alt + ,` stíši oznámenia a prečiarknutý zvonček zostane v hornom paneli, kým je režim zapnutý. Nič sa nestratí: stíšené oznámenia sa podržia a `Super + Shift + Alt + ,` vráti posledných pár späť na obrazovku. Pozrite si [stíšenie oznámení](12-notices.md#silencing-notifications), kde nájdete, čo cez to stále prejde.

### Nečinnosť

Keď počítač prestanete používať, šetrič obrazovky sa spustí po dvoch a pol minútach a obrazovka sa uzamkne po piatich. Časy sú v bloku `idle` na najvyššej úrovni v `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obe čísla sú sekundy počítané od okamihu, keď ste prestali byť aktívni, nie od seba navzájom. Takže so štandardnými nastaveniami prevezme vládu uzamykacia obrazovka po piatich minútach, či už šetrič obrazovky bežal, alebo nie. Súbor uložte a shell si nové časy prevezme hneď.

Ak šetrič obrazovky zrušíte pred termínom uzamknutia, počíta sa to ako aktivita a čakajúce uzamknutie sa zruší. Za to, že ste sa na počítač len pozreli, vás nevykopne.

Ak chcete uzamykanie pri nečinnosti úplne zastaviť, `Super + Ctrl + I` (alebo `omarchy toggle idle`) zapne režim bez uspania a v hornom paneli sa objaví indikátor šálky kávy. Ten stlačte pred dlhou prezentáciou alebo buildom, ktorý chcete sledovať. Stlačte ho znova a vrátite sa do normálu. `omarchy toggle idle status` vypíše aktuálny stav ako JSON, ak ho potrebujete zo skriptu.

Toto je o uzamykaní a šetriči obrazovky, nie o napájaní. Uspatie a hibernácia majú vlastné nastavenie v časti [spánok systému](37-system-sleep.md).

### Šetrič obrazovky

Šetrič obrazovky Omarchy je ASCII art, ktorý prechádza náhodnými textovými efektmi, jedna inštancia na každý monitor. Zatvorí ho ktorýkoľvek kláves, kliknutie, posun alebo pohyb myši.

Spustiť ho môžete na požiadanie z _Systém > Šetrič obrazovky_ (`Super + Esc` otvorí menu Systém), čo ho vynúti, aj keď ste šetrič pri nečinnosti vypli. Štandardne nemá vlastnú klávesovú skratku.

`omarchy toggle screensaver` je to, čo vypne ten pri nečinnosti, ak chcete ísť radšej rovno z práce na uzamknutú obrazovku.

Logo, ktoré kreslí, si môžete zmeniť pod _Vzhľad > Značka > Šetrič obrazovky_. Nahrajte png alebo svg a Omarchy ho prevedie do ASCII. Pozrite si [značku](42-branding.md).

Ten sa volá Terminal Effects a je štandardný, ale nie je jediný. Vyberte _Medusa_ pod _Vzhľad > Šetrič obrazovky_ a získate priesvitné medúzy, ktoré plávajú za svetlom vo farbách vašej témy. Výber jedného ho hneď ukáže.

_Inštalovať_ pod zoznamom pridá jeden z git repozitára (`omarchy screensaver install <url>`) a _Aktualizovať_ a _Odstrániť_ sa zobrazia, keď už máte nejaké vlastné. Alebo nechajte svojho agenta vytvoriť jeden od nuly: požiadajte o lietajúce hriankovače, hviezdne pole alebo čokoľvek, na čo si s láskou spomínate, a skill omarchy-make-screensaver sa o to postará. Šetrič obrazovky, ktorý vytvoril niekto iný, je kód bežiaci na vašom počítači, podobne ako [plugin](46-shell-plugins.md), takže inštalujte len od ľudí, ktorým dôverujete. Na počítači bez GPU, ktorou by mohol kresliť, ako je väčšina virtuálnych počítačov, Omarchy zobrazí Terminal Effects bez ohľadu na to, čo ste si vybrali.

### Uzamykacia obrazovka

`Super + Ctrl + L` uzamkne počítač. Tým sa spustí uzamykacia obrazovka zo shellu Omarchy, displej sa zatemní, rozloženie klávesnice sa resetuje na prvé, aby ste heslo nepísali v nesprávnej abecede, a ak máte spustený 1Password, cestou von ho uzamkne.

Uzamykacia obrazovka prijíma heslo a prijme aj odtlačok prsta, keď si ho nastavíte. To a ďalšie spôsoby overenia sú popísané v časti [hardvérové overovanie](38-hardware-authentication.md).

`omarchy lock screen layout` vyberá, ako vyzerá: `field` pre samotné pole na heslo, `clock` pre veľké hodiny nad ním, `corner` pre malé hodiny v rohu alebo `splash` pre tú istú obrazovku, ktorá odomyká váš disk. `omarchy lock screen blur off` nechá tapetu ostrú a `omarchy-shell lock preview` ukáže výsledok bez uzamknutia. Niektoré témy prinášajú vlastnú uzamykaciu obrazovku a vaša sa vráti, keď prejdete na ďalšiu tému.
