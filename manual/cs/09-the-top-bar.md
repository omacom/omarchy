# Horní lišta

Pás podél horního okraje vaší obrazovky je horní lišta. Ukazuje vaše pracovní plochy, hodiny a stav zvuku, sítě, baterie a ostatního, a každá ikona na ní otevře panel, kde tyhle věci měníte. Je to jediný kus plochy, který je pořád na obrazovce, takže stojí za to vědět, co všechny ty malé glyfy dělají.

Horní lišta je součástí shellu Omarchy, jediného programu, který kreslí i menu, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Proto dokonale ladí s tématem se vším ostatním a proto se panel otevře okamžitě, místo aby spouštěl novou aplikaci.

## Co je na ní ve výchozím stavu

Horní lišta má tři části:

- **Vlevo:** logo Omarchy (které otevře menu Omarchy) a indikátory pracovních ploch.
- **Uprostřed:** stavové [indikátory](#indicators), hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy.
- **Vpravo:** systémová část (ikony z běžících aplikací), rozložení klávesnice, agenti, bluetooth, zvuk, síť, displej a napájení. Když počítač [sdílí](49-security.md#sharing-a-computer) více lidí, je na konci ikona pro přepínání mezi nimi.

![Levá část horní lišty: logo Omarchy a čísla pracovních ploch](images/top-bar-left.webp)
![Střed horní lišty: stavové indikátory, hodiny, světové hodiny a počasí](images/top-bar-center.webp)

![Pravá část horní lišty: systémová část, pak agenti, bluetooth, zvuk, displej, síť a napájení](images/top-bar-right.webp)

Pár z nich se objeví jen tehdy, když mají co říct:

- Rozložení klávesnice se objeví jen tehdy, pokud jste nakonfigurovali více než jedno rozložení nebo metodu vstupu.
- Odznak aktualizace se objeví jen tehdy, když čeká aktualizace Omarchy.
- Widget kamery se objeví vpravo, zatímco se používá vaše webkamera, s gammou, kontrastem a sytostí pro její obraz.
- Widget Shure MV7+ se objeví vpravo, zatímco je ten mikrofon připojený.

## Klikání okolo

Téměř každý widget něco dělá při levém, pravém a prostředním kliknutí a několik reaguje na rolování. To je část, kterou lidé přehlédnou: pravé a prostřední tlačítko je místo, kde se skrývá spousta dobrých věcí.

| Widget | Levý | Pravý | Prostřední / rolování |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovní plochy | Zaměřit tu pracovní plochu na tomto monitoru | — | Rolování: další/předchozí pracovní plocha |
| Hodiny | Vyskakovací kalendář | Cyklicky měnit formát popisku | Prostřední: výběr časového pásma |
| Světové hodiny | Panel světových hodin | Obnovit | Prostřední: obnovit |
| Počasí | Vyskakovací předpověď | Úplné počasí jako oznámení | Prostřední: obnovit |
| Zvuk | Panel zvuku | Ztlumit | Prostřední: panel · rolování: hlasitost |
| Mikrofon | Ztlumit mikrofon | — | Prostřední: panel zvuku · rolování: vstupní hlasitost |
| Síť | Panel sítě | — | — |
| Bluetooth | Panel Bluetooth | Přepnout rádio | — |
| Displej | Panel displeje | — | Rolování: jas |
| Napájení | Panel napájení | Přepnout procenta baterie | — |
| Média | Přehrát/pozastavit | Vyskakovací okno s obalem alba | Prostřední: další · rolování: předchozí/další |
| Agenti | Panel agentů | Spustit vašeho agenta | Prostřední: obnovit využití |
| Systémová část | Najetím myší odhalit zásuvku | Pravý klik na šipku pro správu | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v té tabulce je na vaší horní liště hned po vybalení. Widget médií (co právě hraje, s rolující skladbou a interpretem) a widget mikrofonu jsou oba vestavěné, ale ve výchozím stavu vypnuté. Přidejte si je, pokud je chcete, jak je popsáno v části [přeuspořádání lišty](#rearranging-the-bar).

## Panely

Kliknutí na ikonu na horní liště otevře panel, což je pořádné vyskakovací okno s posuvníky, seznamy a navigací klávesnicí, ne jen popisek. Každý má také klávesovou zkratku, takže nikdy nemusíte mířit na 16pixelový glyf:

| Zkratka | Panel |
| --- | --- |
| `Super + Ctrl + A` | Zvuk |
| `Super + Ctrl + N` | Síť |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displej |
| `Super + Ctrl + P` | Napájení |
| `Super + Ctrl + Alt + D` | Kalendář |
| `Super + Ctrl + Alt + E` | Světové hodiny |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Přepnout n-tý panel v pravé části |

Bluetooth, Zvuk, Displej a Napájení jsou také v menu Omarchy pod _Setup > Hardware_ a Wi-Fi pod _Setup > Network_, každý tak dlouho, dokud je jeho ikona na liště.

Panely nejsou jen údaje ke čtení. Jsou místem, kde věc skutečně uděláte:

- **Zvuk** má hlavní posuvník hlasitosti, výběr výstupního zařízení a mixážní pult pro jednotlivé aplikace, takže můžete ztlumit tu jednu kartu prohlížeče, aniž byste se dotkli všeho ostatního.
- **Síť** vyhledává Wi-Fi, ukazuje sílu signálu, připojuje a umožňuje vám vybrat poskytovatele DNS.
- **Bluetooth** vypisuje vaše zařízení s připojením/odpojením a úrovněmi baterie. Párování nového je popsáno v části [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájení** ukazuje nabití, velikost a zdraví vaší baterie a kolik baterie spotřeboval poslední spánek. Zobrazuje graf posledních 24 hodin úrovně baterie a času na napájení (najetím na hodinu uvidíte, co spotřebovala) spolu s vaším časem zapnuté obrazovky. Také omezuje nabíjení, aby šetřilo baterii (s jednorázovým dobitím na 100 % pro případy, kdy cestujete), a přepíná profily napájení (pamatuje si zvláštní volbu pro baterii a AC).
- **Displej** ukazuje jeden displej najednou, s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. S více než jednou obrazovkou ukazuje mapa níže všechny v jejich relativních velikostech: přetažením jednoho vedle druhého je uspořádáte, pravým kliknutím jeden otočíte, nebo přepnete celé nastavení mezi Extend a Mirror. Více viz [monitory](34-monitors.md).
- **Hodiny** otevře měsíční mřížku s čísly týdnů ISO a krokováním po měsících.
- **Světové hodiny** drží řádek pro každé město, s jeho počasím a jak jeho den probíhá. Vyhledávání najde města i časová pásma, takže Fort Lauderdale je Fort Lauderdale a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste. Vyberte někde v jiném časovém pásmu a systémové hodiny se tam přesunou taky, což se hodí, když cestujete. Najeďte na město a klikněte na tlačítko osoby, abyste řekli, kdo tam žije: prostá jména, nebo uživatelská jména na GitHubu s `@`, abyste přinesli i jejich tváře.

Každý panel přijímá klávesnici i myš: šipky se pohybují, `Return` aktivuje, `Tab` krokuje na sousední panel a `Esc` zavírá.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé části, přeskakuje systémovou část, protože nemá vlastní panel. Takže číslo odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Další dva widgety se na horní liště objeví jen tehdy, když si nainstalujete odpovídající službu z _Install > Service_, a oba dělají víc než jen hlásí stav. Samotné služby viz [komerční aplikace a služby](22-commercial-apps-services.md).

Panel **Tailscale** připojuje a odpojuje váš tailnet (soukromou síť, kterou Tailscale vytváří z vašich strojů), přepíná mezi účty a vybírá exit node, stroj, přes který vaše internetová data odcházejí (v tom seznamu se objeví vaše vlastní stroje i regiony Mullvad).

Také prochází vaše stroje. Když je jeden vybraný, `s` mu pošle soubory přes Taildrop, přenos souborů Tailscale, což je nejrychlejší způsob, jak přesunout soubor do vašeho telefonu nebo jiného laptopu. `c` kopíruje IP stroje, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku stroje je také tlačítko odeslat, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`. Více viz [sítě](36-networking.md).

Panel **Dropbox** řeší přihlášení, ukazuje, kolik úložiště jste využili, a vypisuje nedávno synchronizované soubory.

Odebrání kterékoli služby vezme její widget zpět z horní lišty.

## Zvuk a Bluetooth

Dva panely pokrývají vše o tom, co slyšíte a co slyší vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba se také otevírají ze svých ikon na horní liště.

### Připojování Bluetooth sluchátek, reproduktorů, myší a klávesnic

1. Přepněte zařízení do režimu párování. To je obvykle dlouhé stisknutí jeho tlačítka napájení nebo Bluetooth, dokud nezabliká kontrolka.
2. Otevřete panel Bluetooth pomocí `Super + Ctrl + B`. Jakmile se otevře, začne vyhledávat. Pokud je Bluetooth vypnuté, nejprve ho v panelu zapněte.
3. Najděte zařízení pod _AVAILABLE_ a stiskněte _Pair_.

To je vše. Zařízení se přesune nahoru do _CONNECTED_ a od té doby se samo znovu připojí, když je zapnuté poblíž. Zůstává v panelu pod _PAIRED_, když je pryč, kde ho můžete ručně _Connect_, _Disconnect_ nebo _Forget_, abyste začali znovu.

Pokud zvuk po připojení sluchátek dál vychází z laptopu, vyberte je jako výstup v panelu Zvuk.

### Výběr, odkud zvuk vychází a kam jde

Panel Zvuk má tři části:

- _OUTPUT_ má hlasitost a každé místo, kam zvuk může jít: reproduktory laptopu, sluchátka, monitor přes HDMI, Bluetooth reproduktor. Kliknutím na jedno pošlete vše tam, včetně toho, co už hraje. AirPods s potlačením hluku zde také ukazují svou baterii a tři režimy poslechu: _Noiseless_ blokuje svět venku, _Adaptive_ se mu přizpůsobuje a _Transparent_ ho pouští dovnitř.
- _INPUT_ dělá totéž pro mikrofony.
- _SOURCES_ vypisuje každou aplikaci, která právě vydává zvuk, s její vlastní hlasitostí, takže můžete ztlumit jednu kartu prohlížeče nebo hru, aniž byste se dotkli ostatního. Objeví se jen tehdy, když něco hraje.

Na klávesnici dělají klávesy hlasitosti a ztlumení to, co byste čekali, a `Alt` s hlasitostí nahoru nebo dolů se pohybuje v jemnějších krocích. `Shift + Mute` skočí na další výstup, což je rychlý způsob, jak přepínat mezi reproduktory a sluchátky. Klávesa ztlumení mikrofonu mikrofon ztlumí.

### Z terminálu

| Příkaz | Co dělá |
| --- | --- |
| `omarchy bluetooth status` | Zda je Bluetooth zapnuté a co je připojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamatované i po restartech |
| `omarchy bluetooth scan` | Hledat blízká zařízení |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovat, důvěřovat a připojit zařízení, podle názvu nebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Totéž jako tlačítka panelu |
| `omarchy audio output switch` | Skočit na další výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitost, nebo `+1` a `-1` pro jemné kroky |
| `omarchy audio input mute` | Ztlumit nebo zrušit ztlumení mikrofonu |

Pokud zvuk nebo Bluetooth přestanou úplně fungovat, viz [řešení problémů](50-troubleshooting.md).

## Indikátory

Malý shluk uprostřed je widget indikátorů. Jsou to stavové glyfy pro režimy, které jste zapnuli: nerušit, noční světlo, zařazenou [připomínku](13-reminders.md), aktivní nahrávání obrazovky a zůstat vzhůru, plus varování, ve většině témat červeně, zatímco je zapnuté sudo bez hesla nebo [přihlášení bez hesla](49-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak se drží stranou. Najeďte těsně vedle nich, kde by seděly neaktivní, a ty se ztlumeně objeví, abyste mohli kliknout na jeden a zapnout ho, aniž byste znali jeho zkratku. Kliknutím na aktivní ho zase vypnete. Jeden další je jen stavový: vzdálená relace se rozsvítí červeně, zatímco je někdo připojený k tomuto stroji přes gliff. Samotné režimy jsou popsány v [přepínačích](16-toggles-idle-screensaver.md).

Zatímco [Omarchy Dictation](15-text-extraction-dictation.md) poslouchá, objeví se v liště mikrofon. Kliknutím na něj zastavíte nahrávání a vložíte text.

Pokud byste raději, aby byly vždy viditelné, nastavte `alwaysShow` na `true` u položky `omarchy.indicators` v [konfiguračním souboru](#the-config-file). A pokud vám záleží jen na některých z nich, vypište ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Můžete mít více než jeden widget indikátorů, takže různé části mohou ukazovat různé podmnožiny.

## Přeuspořádání lišty

Nemusíte otevírat konfigurační soubor, abyste věci přesunuli. Děláte to myší:

- **Přesun lišty.** Chyťte prázdné místo na liště okolo středu a přetáhněte ho k jinému okraji obrazovky a lišta se tam přesune. Levá, pravá, horní i spodní fungují a každý widget se přizpůsobí (svislé lišty se vrací ke kompaktním formám jen s ikonami). Kliknutí a podržení spustí stejné přetažení.
- **Změna jejího pozadí.** Dvojitým levým kliknutím na totéž prázdné místo cyklicky měníte pozadí lišty z průhledného na skelné na neprůhledné.
- **Přesun widgetu.** Přetáhněte libovolný widget, abyste změnili jeho pořadí nebo ho hodili do jiné části. Ostatní widgety se roztáhnou, aby udělaly místo tam, kam dopadne.

Střed lišty je box: cokoli v něm zůstane vystředěné jako jedna skupina a widgety po jeho stranách visí na jeho okrajích. Zatímco widget přetahujete, box se zobrazí jako obrys, nebo jako čára přes lištu, když je prázdný, a můžete pustit do něj nebo vedle něj. Když by puštění dopadlo do boxu, box se zvětší, aby widget pojal.

Widget, který chcete mít po ruce, ale ne vždy na očích, může jít do zásuvky systémové části: přetáhněte ho na systémovou část a zásuvka se otevře, aby ho přijala. Sedí tam za ikonami aplikací, objeví se, kdykoli se objeví zásuvka, a drží svou zásuvku otevřenou, zatímco je jeho panel nahoře. Přetáhněte ho zpět na lištu, abyste ho vrátili.

Pokud si raději vybíráte z menu, _Appearance > Menu Bar_ má pozici a _Background_ vybírá, jak se lišta kreslí: _Opaque_, _Glassy_ (průhledné, s rozmazaným tím, co je za ním), nebo _Clear_.

Totéž má příkazy, což je to, co chcete pro nastavení [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Chcete-li widget úplně přidat nebo odebrat, použijte příkazy pluginů. `omarchy plugin list` vytiskne každý widget, který shell zná, s jeho id, a pak:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Lišta úloh nebo lišta menu

Další tři widgety jsou vestavěné a ve výchozím stavu vypnuté, pro lištu, která funguje jako ta na počítači, ze kterého jste přišli. Zobrazují se na liště podél horního nebo spodního okraje.

| Widget | Co to je | Zapnutí |
| --- | --- | --- |
| Seznam oken | Okna pracovní plochy podle ikony a názvu. Kliknutím na jedno ho zaměříte, nebo minimalizujete to, ve kterém jste; prostředním kliknutím ho zavřete | `omarchy plugin enable omarchy.window-list` |
| Lišta menu | Menu pro aplikaci, ve které jste, a její okna, a jedno pro systém, když menu Omarchy není na liště | `omarchy plugin enable omarchy.menu-bar` |
| Titulek obrazovky | Verze Omarchy a volná paměť | `omarchy plugin enable omarchy.screen-title` |

Seznam oken a lišta menu také přinášejí minimalizovaná okna zpět. Bez obou se dok, který je vypnutý, objeví, zatímco je okno minimalizované.

Menu Omarchy může nést slovo vedle svého loga, například Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menu se otevírá uprostřed obrazovky. Aby se místo toho otevíralo proti svému tlačítku, jak to dělá start menu:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Skrytí lišty

`Super + Shift + Space` lištu vypne a zase zapne. Panely a zkratky dál fungují, jen získáte zpět pixely. Je to také v menu pod _Appearance > Menu Bar > Hide_.

## Konfigurační soubor

Vše je uloženo v `~/.config/omarchy/shell.json`, pod klíčem `bar`. Tady je zkrácená verze:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Každý widget je jedna položka v jednom z pěti polí layoutu a jeho nastavení sedí inline na té položce. Neexistuje žádný samostatný soubor nastavení a žádný podobjekt `config`. `format`, `formatAlt` (na co pravý klik cyklicky přepíná) a `verticalFormat` hodin žijí přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed lišty: vše v něm je vystředěné na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí po obou stranách boxu, což je způsob, jak hodiny zůstávají přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Dejte do `center` více než jeden widget a budou vystředěné společně; nechte ho prázdný a `centerBegin` a `centerEnd` se setkají uprostřed lišty.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máte vlastní `shell.json`, je to ten, který se počítá**. Dokud si nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. V okamžiku, kdy widget přetáhnete, spustíte `omarchy bar` nebo soubor sami upravíte, vlastníte ho. Omarchy neslučuje své výchozí hodnoty do vašeho souboru, takže nové výchozí widgety v budoucích vydáních Omarchy se na vaší liště automaticky neobjeví. `omarchy bar defaults` vrátí dodávané rozložení, kdykoli chcete čistý štít.

Tentýž soubor také drží vaše časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`. Viz [nečinnost](16-toggles-idle-screensaver.md#idle).
