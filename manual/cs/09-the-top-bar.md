# Horní lišta

Pruh podél horního okraje vaší obrazovky je horní lišta. Ukazuje vaše pracovní plochy, hodiny a stav zvuku, sítě, baterie a všeho ostatního a každá ikona na ní otevírá panel, kde tyto věci měníte. Je to jediný kousek plochy, který je pořád na obrazovce, takže stojí za to vědět, co všechny ty malé glyfy dělají.

Horní lišta je součástí shellu Omarchy, jediného programu, který kreslí také menu, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Proto dokonale ladí se vším ostatním a proto se panel otevře okamžitě, místo aby se spouštěla nová aplikace.

## Co na ní je ve výchozím nastavení

Horní lišta má tři sekce:

- **Vlevo:** logo Omarchy (které otevírá menu Omarchy) a indikátory pracovních ploch.
- **Uprostřed:** stavové [indikátory](#indicators), hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy.
- **Vpravo:** systémová lišta (ikony z běžících aplikací), rozložení klávesnice, agenti, bluetooth, zvuk, síť, displej a napájení.

![Levá část horní lišty: logo Omarchy a čísla pracovních ploch](images/top-bar-left.webp)
![Střed horní lišty: stavové indikátory, hodiny, světové hodiny a počasí](images/top-bar-center.webp)

![Pravá část horní lišty: systémová lišta, pak agenti, bluetooth, zvuk, displej, síť a napájení](images/top-bar-right.webp)

Několik z nich se zobrazuje jen, když mají co říct:

- Rozložení klávesnice se zobrazí jen, pokud jste nakonfigurovali více než jedno rozložení nebo metodu vstupu.
- Odznak aktualizace se zobrazí jen, když čeká aktualizace Omarchy.
- Widget kamery se zobrazí vpravo, zatímco je vaše webkamera v provozu, s hodnotami gamma, kontrastu a sytosti pro její obraz.
- Widget Shure MV7+ se zobrazí vpravo, zatímco je tento mikrofon připojen.

## Klikání

Téměř každý widget něco dělá při kliknutí levým, pravým a prostředním tlačítkem a několik jich reaguje na rolování. Tohle je část, která lidem uniká: pod pravým a prostředním tlačítkem se skrývá spousta těch dobrých věcí.

| Widget | Levé | Pravé | Prostřední / rolování |
| --- | --- | --- | --- |
| Menu | menu Omarchy | Nový terminál | — |
| Pracovní plochy | Zaměřit danou pracovní plochu na tomto monitoru | — | Rolování: další/předchozí pracovní plocha |
| Hodiny | Vyskakovací kalendář | Přepínat formát popisku | Prostřední: výběr časového pásma |
| Světové hodiny | Panel světových hodin | Obnovit | Prostřední: obnovit |
| Počasí | Vyskakovací předpověď | Úplné počasí jako oznámení | Prostřední: obnovit |
| Zvuk | Panel zvuku | Ztlumit | Prostřední: panel · rolování: hlasitost |
| Mikrofon | Ztlumit mikrofon | — | Prostřední: panel zvuku · rolování: vstupní hlasitost |
| Síť | Panel sítě | — | — |
| Bluetooth | Panel Bluetooth | Přepnout rádio | — |
| Displej | Panel displeje | — | Rolování: jas |
| Napájení | Panel napájení | Přepnout procenta baterie | — |
| Média | Přehrát/pozastavit | Vyskakovací okno s obrázkem obalu | Prostřední: další · rolování: předchozí/další |
| Agenti | Panel agentů | Spustit vašeho agenta | Prostřední: obnovit využití |
| Systémová lišta | Najetím odhalíte šuplík | Pravým na šipku spravujete | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v této tabulce je na vaší horní liště hned po vybalení. Widget médií (co právě hraje, s posouvající se skladbou a interpretem) i widget mikrofonu jsou oba vestavěné, ale ve výchozím nastavení vypnuté. Přidejte si je, pokud je chcete, jak je popsáno v části [přeuspořádání lišty](#rearranging-the-bar).

## Panely

Kliknutí na ikonu na horní liště otevře panel, což je pořádné vyskakovací okno s posuvníky, seznamy a navigací klávesnicí, a ne jen tooltip. Každý má také klávesovou zkratku, takže nikdy nemusíte mířit na 16pixelový glyf:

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
| `Super + Ctrl + 1-9` | Přepnout n-tý panel v pravé sekci |

Panely nejsou jen ukazatele stavu. Právě v nich tu věc skutečně uděláte:

- **Zvuk** má hlavní posuvník hlasitosti, výběr výstupního zařízení a mixér pro jednotlivé aplikace, takže můžete ztišit tu jednu kartu prohlížeče, aniž byste se dotkli všeho ostatního.
- **Síť** skenuje Wi-Fi, ukazuje sílu signálu, připojuje a umožňuje vám vybrat poskytovatele DNS.
- **Bluetooth** uvádí vaše zařízení s připojením/odpojením a úrovněmi baterie. Párování nového je popsáno v části [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájení** ukazuje nabití, velikost a zdraví vaší baterie a kolik baterie spotřeboval poslední spánek. Graficky znázorňuje posledních 24 hodin úrovně baterie a doby na napájení (najetím na hodinu uvidíte, co spotřebovala) spolu s dobou zapnuté obrazovky. Také omezuje nabíjení, aby šetřilo baterii (s jednorázovým dobitím na 100 % pro případy, kdy cestujete), a přepíná profily napájení (pamatuje si samostatnou volbu pro baterii a AC).
- **Displej** ukazuje jeden displej najednou, s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. S více než jednou obrazovkou ukazuje mapa níže všechny v jejich relativních velikostech: přetažením jednoho vedle druhého je uspořádáte, kliknutím pravým tlačítkem na jeden jej otočíte, nebo přepnete celé uspořádání mezi Extend a Mirror. Další informace viz [monitory](34-monitors.md).
- **Hodiny** otevírají měsíční mřížku s čísly týdnů ISO a krokováním po měsících.
- **Světové hodiny** udržují řádek pro každé město, s jeho počasím a tím, jak probíhá jeho den. Vyhledávání najde města i časová pásma, takže Fort Lauderdale je Fort Lauderdale a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste. Vyberte si někde v jiném časovém pásmu a systémové hodiny se tam přesunou také, což se hodí, když cestujete. Najeďte na město a klikněte na tlačítko osoby, abyste řekli, kdo tam žije: prostá jména, nebo `@` GitHub handles, abyste přivedli i jejich tváře.

Každý panel přijímá klávesnici stejně jako myš: šipky se pohybují, `Return` aktivuje, `Tab` přejde na sousední panel a `Esc` zavírá.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé sekci, přeskakuje systémovou lištu, protože nemá vlastní panel. Takže číslo odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Dva další widgety se na horní liště objeví, jen jakmile nainstalujete odpovídající službu z _Install > Service_, a oba dělají víc než jen hlásí stav. Samotné služby viz [komerční aplikace a služby](22-commercial-apps-services.md).

Panel **Tailscale** připojuje a odpojuje váš tailnet (soukromou síť, kterou Tailscale vytváří z vašich strojů), přepíná mezi účty a vybírá výstupní uzel, stroj, přes který váš internetový provoz odchází (v tomto seznamu se zobrazují vaše vlastní stroje i regiony Mullvad).

Prochází také vaše stroje. Když je jeden vybraný, `s` mu posílá soubory přes Taildrop, přenos souborů Tailscale, což je nejrychlejší způsob, jak přesunout soubor do vašeho telefonu nebo jiného laptopu. `c` kopíruje IP stroje, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku stroje je také tlačítko pro odeslání, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`. Další informace viz [síťování](36-networking.md).

Panel **Dropbox** zajišťuje přihlášení, ukazuje, kolik úložiště jste použili, a uvádí nedávno synchronizované soubory.

Odebrání kterékoli služby stáhne její widget zpět z horní lišty.

## Zvuk a Bluetooth

Dva panely pokrývají vše o tom, co slyšíte a co slyší vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba se také otevírají z jejich ikon na horní liště.

### Připojování Bluetooth sluchátek, reproduktorů, myší a klávesnic

1. Přepněte zařízení do režimu párování. To je obvykle dlouhé stisknutí jeho tlačítka napájení nebo Bluetooth, dokud nezačne blikat kontrolka.
2. Otevřete panel Bluetooth pomocí `Super + Ctrl + B`. Jakmile se otevře, skenuje. Pokud je Bluetooth vypnuté, nejprve ho v panelu zapněte.
3. Najděte zařízení v části _AVAILABLE_ a stiskněte _Pair_.

To je vše. Zařízení se přesune nahoru do _CONNECTED_ a od té doby se samo znovu připojí, když je zapnuté poblíž. Zatímco je pryč, zůstává v panelu pod _PAIRED_, kde ho můžete ručně _Connect_, _Disconnect_ nebo _Forget_, abyste začali znovu.

Pokud zvuk po připojení sluchátek stále vychází z laptopu, vyberte je jako výstup v panelu Zvuk.

### Výběr, odkud zvuk vychází a kam jde

Panel Zvuk má tři části:

- _OUTPUT_ má hlasitost a každé místo, kam může zvuk jít: reproduktory laptopu, sluchátka, monitor přes HDMI, reproduktor Bluetooth. Kliknutím na jedno tam pošlete vše, včetně toho, co už hraje.
- _INPUT_ dělá totéž pro mikrofony.
- _SOURCES_ uvádí každou aplikaci, která právě teď vydává zvuk, s vlastní hlasitostí, takže můžete ztišit jednu kartu prohlížeče nebo hru, aniž byste se dotkli zbytku. Zobrazuje se jen, zatímco něco hraje.

Na klávesnici dělají klávesy hlasitosti a ztlumení to, co byste čekali, a `Alt` s hlasitostí nahoru nebo dolů se pohybuje v jemnějších krocích. `Shift + Mute` přeskočí na další výstup, což je rychlý způsob, jak přepínat mezi reproduktory a sluchátky. Klávesa ztlumení mikrofonu ztlumí mikrofon.

### Z terminálu

| Příkaz | Co dělá |
| --- | --- |
| `omarchy bluetooth status` | Zda je Bluetooth zapnuté a co je připojeno |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamatováno i po restartech |
| `omarchy bluetooth scan` | Hledat zařízení v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovat, důvěřovat a připojit zařízení, podle názvu nebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Totéž jako tlačítka panelu |
| `omarchy audio output switch` | Přeskočit na další výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitost, nebo `+1` a `-1` pro jemné kroky |
| `omarchy audio input mute` | Ztlumit nebo zrušit ztlumení mikrofonu |

Pokud zvuk nebo Bluetooth úplně přestane fungovat, viz [řešení problémů](50-troubleshooting.md).

## Indikátory

Malý shluk uprostřed je widget indikátorů. Jsou to stavové glyfy pro režimy, které jste zapnuli: nerušit, noční světlo, zařazenou [připomínku](13-reminders.md), aktivní nahrávání obrazovky a zůstat vzhůru, plus červená varování, zatímco je zapnuté sudo bez hesla nebo [přihlášení bez hesla](49-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak zůstávají stranou. Najeďte těsně vedle nich, kde by seděly ty neaktivní, a ty se ztlumeně zobrazí, takže můžete kliknout na jeden a zapnout ho, aniž byste znali jeho klávesovou zkratku. Kliknutím na aktivní ho zase vypnete. Jeden další je pouze stavový: vzdálená relace se rozsvítí červeně, zatímco je někdo připojen k tomuto stroji přes gliff. Samotné režimy jsou popsány v [přepínačích](16-toggles-idle-screensaver.md).

Pokud byste raději, aby byly vždy viditelné, nastavte `alwaysShow` na `true` u položky `omarchy.indicators` v [konfiguračním souboru](#the-config-file). A pokud vás zajímají jen některé z nich, uveďte ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Můžete mít více než jeden widget indikátorů, takže různé sekce mohou zobrazovat různé podmnožiny.

## Přeuspořádání lišty

Nemusíte kvůli přesouvání věcí otevírat konfigurační soubor. Děláte to myší:

- **Přesunutí lišty.** Chyťte prázdné místo na liště kolem středu a přetáhněte ho k jinému okraji obrazovky a lišta se tam přesune. Funguje levý, pravý, horní i spodní okraj a každý widget se přizpůsobí (svislé lišty se vrátí ke kompaktním formám pouze s ikonami). Kliknutí a podržení spustí stejné přetažení.
- **Změna jejího pozadí.** Dvojitým kliknutím levým tlačítkem na stejné prázdné místo cyklicky přepínáte pozadí lišty z průhledného přes skelné až po neprůhledné.
- **Přesunutí widgetu.** Přetáhněte libovolný widget, abyste ho přeřadili nebo hodili do jiné sekce. Ostatní widgety se rozestoupí, aby udělaly místo tam, kde přistane.

Střed lišty je box: cokoli je v něm, zůstává vycentrováno jako jedna skupina a widgety po jeho stranách visí na jeho okrajích. Zatímco přetahujete widget, box se zobrazuje jako obrys, nebo jako čára přes lištu, když je prázdný, a můžete do něj nebo vedle něj pustit. Když by puštění přistálo v boxu, box se zvětší, aby widget přijal.

Widget, který chcete mít po ruce, ale ne vždy na očích, může jít do šuplíku systémové lišty: přetáhněte ho na systémovou lištu a šuplík se otevře, aby ho přijal. Sedí tam za ikonami aplikací, zobrazí se, kdykoli se zobrazí šuplík, a udržuje svůj šuplík otevřený, zatímco je jeho panel nahoře. Přetáhněte ho zpět na lištu, abyste ho vrátili.

Pokud raději vybíráte z menu, _Appearance > Menu Bar_ má polohu a _Bar Background_ vybírá, jak se lišta kreslí: _Opaque Bar_, _Glassy Bar_ (průhledná, s rozmazaným pozadím za ní) nebo _Clear Bar_.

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

## Skrytí lišty

`Super + Shift + Space` přepíná lištu vypnutou a zpět zapnutou. Panely a klávesové zkratky dál fungují, jen získáte zpět pixely. Je to také v menu pod _Appearance > Menu Bar > Hide Bar_.

## Konfigurační soubor

Vše je uloženo v `~/.config/omarchy/shell.json` pod klíčem `bar`. Tady je zkrácená verze:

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

Každý widget je jedna položka v jednom z pěti polí rozložení a jeho nastavení sedí přímo na této položce. Neexistuje žádný samostatný soubor nastavení a žádný podobjekt `config`. Hodinové `format`, `formatAlt` (na co přepíná kliknutí pravým tlačítkem) a `verticalFormat` všechny žijí přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed lišty: vše v něm je vycentrováno na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí na obou stranách boxu, což je způsob, jak hodiny zůstávají přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Dejte do `center` více než jeden widget a budou vycentrovány společně; nechte ho prázdný a `centerBegin` a `centerEnd` se setkají uprostřed lišty.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máte vlastní `shell.json`, je to ten, který se počítá**. Dokud si nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. V okamžiku, kdy přetáhnete widget, spustíte `omarchy bar` nebo soubor sami upravíte, je váš. Omarchy neslučuje své výchozí hodnoty do vašeho souboru, takže nové výchozí widgety v budoucích vydáních Omarchy se na vaší liště automaticky neobjeví. `omarchy bar defaults` vrátí dodávané rozložení zpět, kdykoli chcete začít s čistým štítem.

Tentýž soubor také obsahuje vaše časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`. Viz [nečinnost](16-toggles-idle-screensaver.md#idle).
