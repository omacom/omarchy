# Prepínače, nečinnosť a šetrič obrazovky

Veľa z toho, čo meníte každý deň, vlastne nie je nastavenie. Je to režim, ktorý na hodinu zapnete a potom znova vypnete: nočné svetlo, keď pracujete dlho do noci, režim nerušiť, keď prezentujete, zostávanie v bdelom stave, keď niečo pozeráte. Omarchy ich nazýva prepínače a všetky fungujú rovnako: klávesová skratka, položka v menu a príkaz, ktoré všetky spúšťajú ten istý prepínač.

Táto kapitola sa venuje aj tomu, čo sa stane, keď odídete: šetriču obrazovky, uzamknutiu pri nečinnosti a uzamykacej obrazovke.

### Menu prepínačov

`Super + Ctrl + O` otvorí priamo _Trigger > Toggle_, alebo sa tam dostanete z menu Omarchy (`Super + Space`). Prepínače toho, ako pracovná plocha vyzerá, nájdete hneď vedľa, v časti _Appearance_.

Z terminálu sú tie isté prepínače `omarchy toggle <thing>`. Spustite samotné `omarchy toggle`, ak chcete vidieť celú skupinu.

| Prepínač | Klávesová skratka | Príkaz |
| ------ | ------ | ------- |
| Nočné svetlo | — | `omarchy toggle nightlight` |
| Stíšiť oznámenia | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Zostať bdelý (bez uzamknutia pri nečinnosti) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Zachytávanie pádov | — | `omarchy toggle crash-capture` |
| Šetrič obrazovky | — | `omarchy toggle screensaver` |
| Synchronizácia témy [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Horná lišta | `Super + Shift + Space` | `omarchy toggle bar` |
| Pracovná plocha na celú obrazovku (bez lišty, bez medzier) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animácie, rozmazanie a tiene | — | `omarchy toggle animations` |
| Touchpad | Kláves `Touchpad Toggle` | `omarchy device touchpad` |
| Dotyková obrazovka | — | `omarchy device touchscreen` |
| Uspať | — | `omarchy toggle suspend` |
| Hybridné GPU | — | `omarchy device gpu hybrid` |

Prepínače pre touchpad, dotykovú obrazovku a hybridné GPU nájdete v časti _Trigger > Hardware_ (`Super + Ctrl + H`), nie v časti Toggle, pretože sa zobrazia len vtedy, keď daný hardvér skutočne máte. Touchpad alebo dotyková obrazovka, ktoré vypnete, zostanú vypnuté aj po reštarte.

V časti _Appearance_ nájdete hornú lištu (v časti _Menu Bar_) a animácie, plus niekoľko vecí, ktoré nie sú príkazmi `omarchy toggle`, ale správajú sa rovnako: percento batérie v hornej lište, predvolené rozloženie pracovného priestoru a v časti _Windows_ medzery medzi oknami (`Super + Shift + Backspace`) a štvorcový pomer strán pre 1 okno (`Super + Ctrl + Backspace`).

Keď pracovná plocha nemá GPU, pomocou ktorého by mohla kresliť, a musí kresliť pomocou CPU, ako na počítačoch Mac, ktorých GPU zatiaľ nie je podporovaná, vo väčšine virtuálnych počítačov alebo keď sa nepodarí načítať grafický ovládač, Omarchy na danú reláciu vypne animácie, rozmazanie a tiene a raz vás na to upozorní oznámením. Možnosť _Appearance > Animations On_ ich znova zapne a Omarchy si to zapamätá aj pre ďalšie relácie.

Ak chcete prepínač skontrolovať zo skriptu, použite `omarchy toggle enabled`, ktorý odpovie svojím návratovým kódom:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Väčšina prepínačov je súbor s príznakom v adresári `~/.local/state/omarchy/toggles/`. Príznaky sú pomenované podľa vypnutého stavu (`screensaver-off`, `suspend-off`, `bar-off`), takže ich prítomnosť znamená, že funkcia je vypnutá.

### Indikátory v hornej lište

Keď je režim zapnutý, v strede hornej lišty vedľa hodín sa zobrazí malý glyf. Kliknutím naň režim znova vypnete. Pozrite si [indikátory](09-the-top-bar.md#indicators), kde nájdete, čo ktorý znamená a ako ich nechať stále viditeľné.

### Nočné svetlo

Nočné svetlo zohreje obrazovku na 4000K a opätovným prepnutím ju vráti na 6500K. Prepnete ho v menu prepínačov (`Super + Ctrl + O`) alebo príkazom `omarchy toggle nightlight`. Poháňa ho program s názvom hyprsunset, ktorý prepínač za vás spustí, ak ešte nebeží.

Štandardne zostáva obrazovka nedotknutá, kým si teplo nevyžiadate. Ak chcete, aby sa prepínala podľa hodín, otvorte _Setup > Config > Hyprsunset_ a nahraďte profil časovým profilom:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Potom hyprsunset spustite pri prihlásení pridaním `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Dvojica 4000K/6500K, ktorú prepínač používa, je pevná, takže _Setup > Config > Hyprsunset_ je aj miesto, kam pôjdete, ak chcete inú teplotu.

### Nerušiť

`Super + Ctrl + Alt + ,` stíši oznámenia a kým je zapnuté, v hornej lište svieti indikátor prečiarknutého zvončeka. Nič sa nestratí: stíšené oznámenia sa podržia a `Super + Shift + Alt + ,` posledných niekoľko znova zobrazí na obrazovke. Pozrite si [stíšenie oznámení](12-notices.md#silencing-notifications), kde nájdete, čo cez to stále prejde.

### Nečinnosť

Keď prestanete počítač používať, šetrič obrazovky sa spustí po dvoch a pol minútach a obrazovka sa uzamkne po piatich. Časy sú blok `idle` na najvyššej úrovni v súbore `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obidve čísla sú sekundy počítané od okamihu, keď ste prestali byť aktívni, nie od seba navzájom. Takže pri predvolených hodnotách prevezme kontrolu uzamykacia obrazovka po piatich minútach, či už šetrič obrazovky bežal, alebo nie. Uložte súbor a shell si nové časy prevezme okamžite.

Ak šetrič obrazovky zrušíte pred termínom uzamknutia, počíta sa to ako aktivita a čakajúce uzamknutie sa zruší. Nezostanete uzamknutí len preto, že ste sa pozreli na počítač.

Ak chcete uzamykanie pri nečinnosti úplne zastaviť, `Super + Ctrl + I` (alebo `omarchy toggle idle`) zapne zostávanie v bdelom stave a v hornej lište sa zobrazí indikátor šálky kávy. Ten stlačte pred dlhou prezentáciou alebo buildom, ktorý chcete sledovať. Opätovným stlačením sa vrátite do normálu. Príkaz `omarchy toggle idle status` vypíše aktuálny stav ako JSON, ak ho potrebujete zo skriptu.

Toto sa týka uzamykania a šetriča obrazovky, nie napájania. Uspatie a hibernácia majú vlastné nastavenie v časti [uspanie systému](37-system-sleep.md).

### Šetrič obrazovky

Šetrič obrazovky v Omarchy je ASCII art, ktorý prechádza náhodnými textovými efektmi, jedna inštancia na monitor. Zatvorí ho akýkoľvek kláves, kliknutie, posúvanie alebo pohyb myši.

Na požiadanie ho spustíte v časti _System > Screensaver_ (`Super + Esc` otvorí menu System), čím ho vynútite, aj keď ste šetrič obrazovky pri nečinnosti vypli. Štandardne nemá vlastnú klávesovú skratku.

Príkaz `omarchy toggle screensaver` vypne ten pri nečinnosti, ak chcete prejsť rovno od práce k uzamknutiu.

Logo, ktoré kreslí, si môžete zmeniť v časti _Appearance > Branding > Screensaver_. Nahrajte png alebo svg a Omarchy ho prevedie do ASCII. Pozrite si [značku](42-branding.md).

Ten sa volá Terminal Effects a je predvolený, ale nie je jediný. V časti _Appearance > Screensaver_ si vyberte _Medusa_, ak chcete priesvitné medúzy plávajúce za svetlom vo farbách vašej témy. Výber jedného ho okamžite zobrazí.

Možnosť _Install_ pod zoznamom pridá jeden z git repozitára (`omarchy screensaver install <url>`) a možnosti _Update_ a _Remove_ sa zobrazia, keď už máte nejaké vlastné. Alebo nechajte svojho agenta, nech jeden vytvorí od nuly: požiadajte o lietajúce hriankovače, hviezdne pole alebo čokoľvek, na čo radi spomínate, a skill omarchy-make-screensaver sa o to postará. Šetrič obrazovky, ktorý vytvoril niekto iný, je kód bežiaci na vašom počítači, podobne ako [plugin](46-shell-plugins.md), takže inštalujte len od ľudí, ktorým dôverujete. Na počítači bez GPU, pomocou ktorého by mohol kresliť, ako je väčšina virtuálnych počítačov, Omarchy zobrazí Terminal Effects bez ohľadu na to, čo ste si vybrali.

### Uzamykacia obrazovka

`Super + Ctrl + L` počítač uzamkne. Spustí to uzamykaciu obrazovku zo shellu Omarchy, zhasne displej, obnoví rozloženie klávesnice na prvé, aby ste heslo nepísali v nesprávnej abecede, a ak máte spustený 1Password, pri odchode ho uzamkne.

Uzamykacia obrazovka prijíma heslo a prijme aj odtlačok prsta, keď si ho nastavíte. To a ďalšie spôsoby overenia sú popísané v časti [hardvérové overenie](38-hardware-authentication.md).

Príkaz `omarchy lock screen layout` vyberá, ako vyzerá: `field` pre samotné pole na heslo, `clock` pre veľké hodiny nad ním, `corner` pre malé hodiny v rohu alebo `splash` pre tú istú obrazovku, ktorá odomyká váš disk. Príkaz `omarchy lock screen blur off` nechá tapetu ostrú a `omarchy-shell lock preview` zobrazí výsledok bez uzamknutia. Niektoré témy prinášajú vlastnú uzamykaciu obrazovku a vaša sa vráti, keď prepnete na ďalšiu tému. Ak si nad ňu vyberiete iný vzhľad, príkaz `omarchy lock screen layout theme` sa vráti k vzhľadu témy.
