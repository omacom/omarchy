# Horní lišta

Pás na horním okraji obrazovky je horní lišta. Zobrazuje vaše pracovní plochy, hodiny a stav zvuku, sítě, baterie a všeho ostatního, a každá ikona na ní otevře panel, kde tyhle věci měníte. Je to jediná část plochy, která je pořád na obrazovce, takže stojí za to vědět, co všechny ty malé znaky dělají.

Horní lišta je součástí shellu Omarchy, jediného programu, který kreslí i menu, oznámení, vyskakovací okna hlasitosti a jasu a uzamykací obrazovku. Proto dokonale ladí se vším ostatním a proto se panel otevře okamžitě, místo aby spouštěl novou aplikaci.

## Co na ní je ve výchozím stavu

Horní lišta má tři sekce:

- **Vlevo:** logo Omarchy (které otevře menu Omarchy) a indikátory pracovních ploch.
- **Uprostřed:** stavové [indikátory](#indicators), hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy.
- **Vpravo:** systémová lišta (ikony z běžících aplikací), rozložení klávesnice, agenti, bluetooth, zvuk, síť, displej a napájení.

![Levá část horní lišty: logo Omarchy a čísla pracovních ploch](images/top-bar-left.webp)
![Střední část horní lišty: stavové indikátory, hodiny, světové hodiny a počasí](images/top-bar-center.webp)

![Pravá část horní lišty: zásobník, pak agenti, bluetooth, zvuk, displej, síť a napájení](images/top-bar-right.webp)

Některé z nich se objeví jen tehdy, když mají co říct:

- Rozložení klávesnice se zobrazí jen tehdy, pokud máte nastavené více než jedno rozložení nebo metodu vstupu.
- Odznak aktualizace se zobrazí jen tehdy, když čeká aktualizace Omarchy.
- Widget kamery se zobrazí vpravo, zatímco používáte webkameru, s gamma, kontrastem a sytostí jejího obrazu.
- Widget Shure MV7+ se zobrazí vpravo, zatímco je tenhle mikrofon zapojený.

## Klikání

Téměř každý widget něco dělá při kliknutí levým, pravým a prostředním tlačítkem a několik jich reaguje na rolování. Tohle je část, která lidem uniká: pod pravým a prostředním tlačítkem se skrývá spousta dobrých věcí.

| Widget | Levé tlačítko | Pravé tlačítko | Prostřední tlačítko / rolování |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovní plochy | Přepnout na danou pracovní plochu na tomto monitoru | — | Rolování: další/předchozí pracovní plocha |
| Hodiny | Vyskakovací kalendář | Přepínat formát popisku | Prostřední tlačítko: výběr časového pásma |
| Světové hodiny | Panel světových hodin | Obnovit | Prostřední tlačítko: obnovit |
| Počasí | Vyskakovací předpověď | Úplné počasí jako oznámení | Prostřední tlačítko: obnovit |
| Zvuk | Panel zvuku | Ztlumit | Prostřední tlačítko: panel · rolování: hlasitost |
| Mikrofon | Ztlumit mikrofon | — | Prostřední tlačítko: panel zvuku · rolování: vstupní hlasitost |
| Síť | Panel sítě | — | — |
| Bluetooth | Panel Bluetooth | Přepnout rádio | — |
| Displej | Panel displeje | — | Rolování: jas |
| Napájení | Panel napájení | Přepnout procenta baterie | — |
| Média | Přehrát/pozastavit | Vyskakovací okno s obalem | Prostřední tlačítko: další · rolování: předchozí/další |
| Agenti | Panel agentů | Spustit vašeho agenta | Prostřední tlačítko: obnovit využití |
| Zásobník | Najetím myší odkryjete zásuvku | Pravé tlačítko na šipce pro správu | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v téhle tabulce máte na horní liště hned po instalaci. Widget médií (co právě hraje, s rolujícím názvem skladby a interpreta) a widget mikrofonu jsou oba vestavěné, ale ve výchozím stavu vypnuté. Přidejte si je, pokud je chcete, jak je popsáno v části [přeskupení lišty](#rearranging-the-bar).

## Panely

Kliknutím na ikonu na horní liště otevřete panel, což je pořádné vyskakovací okno s posuvníky, seznamy a navigací z klávesnice, a ne jen nápověda. Každý má taky klávesovou zkratku, takže nikdy nemusíte mířit na znak o velikosti 16 pixelů:

| Klávesová zkratka | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Přepnout n-tý panel v pravé sekci |

Bluetooth, Audio, Display a Power najdete taky v menu Omarchy pod _Setup > Hardware_ a Wi-Fi pod _Setup > Network_, vždycky tak dlouho, dokud je jejich ikona na liště.

Panely nejsou jen ukazatele stavu. Právě v nich věci skutečně děláte:

- **Audio** má hlavní posuvník hlasitosti, výběr výstupního zařízení a mixér pro jednotlivé aplikace, takže můžete ztlumit jednu kartu prohlížeče, aniž byste sahali na všechno ostatní.
- **Network** vyhledává Wi-Fi, zobrazuje sílu signálu, připojuje a umožňuje vám vybrat poskytovatele DNS.
- **Bluetooth** uvádí vaše zařízení s možnostmi připojení/odpojení a úrovněmi baterie. Párování nového zařízení je popsáno v části [zvuk a Bluetooth](#sound-and-bluetooth).
- **Power** zobrazuje nabití, velikost a zdraví vaší baterie a kolik baterie spotřebovala poslední uspání. Graficky znázorňuje posledních 24 hodin úrovně baterie a času na napájení (najeďte na hodinu, abyste viděli, co spotřebovala) spolu s časem zapnuté obrazovky. Taky omezuje nabíjení, aby šetřil baterii (s jednorázovým dobitím na 100 % pro případ, že cestujete), a přepíná profily napájení (pamatuje si samostatnou volbu pro baterii a AC).
- **Display** zobrazuje vždy jeden displej, s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. Při více než jedné obrazovce mapa níže zobrazuje všechny v jejich relativních velikostech: přetažením jednoho vedle druhého je uspořádáte, kliknutím pravým tlačítkem na jeden ho otočíte, nebo přepnete celé uspořádání mezi Extend a Mirror. Další informace najdete v části [monitory](34-monitors.md).
- **Clock** otevře měsíční mřížku s čísly týdnů ISO a krokováním po měsících.
- **World clock** udržuje řádek pro každé město, s jeho počasím a jak mu den ubíhá. Vyhledávání najde města stejně jako časová pásma, takže Fort Lauderdale je Fort Lauderdale a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste. Vyberete-li místo v jiném časovém pásmu, systémové hodiny se tam přesunou taky, což se hodí, když cestujete. Najeďte na město a klikněte na tlačítko osoby, abyste řekli, kdo tam žije: prostá jména, nebo popisovače GitHub `@`, aby se přidaly i jejich tváře.

Každý panel ovládáte klávesnicí stejně jako myší: šipky se pohybují, `Return` aktivuje, `Tab` přejde na sousední panel a `Esc` zavírá.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé sekci a přeskakuje zásobník, protože nemá vlastní panel. Takže číslo odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Další dva widgety se na horní liště objeví, jen když nainstalujete odpovídající službu z _Install > Service_, a oba dělají víc než jen hlásí stav. Samotné služby najdete v části [komerční aplikace a služby](22-commercial-apps-services.md).

Panel **Tailscale** připojuje a odpojuje vaši tailnet (soukromou síť, kterou Tailscale vytváří z vašich zařízení), přepíná mezi účty a vybírá výstupní uzel, zařízení, přes které vaše internetová data odcházejí (v tom seznamu se objeví jak vaše vlastní zařízení, tak regiony Mullvad).

Taky prochází vaše zařízení. Když je jedno vybrané, `s` mu pošle soubory přes Taildrop, přenos souborů Tailscale, což je nejrychlejší způsob, jak přesunout soubor do vašeho telefonu nebo jiného laptopu. `c` zkopíruje IP zařízení, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku zařízení je taky tlačítko pro odeslání, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`. Další informace najdete v části [sítě](36-networking.md).

Panel **Dropbox** zajišťuje přihlášení, ukazuje, kolik úložného prostoru jste využili, a uvádí nedávno synchronizované soubory.

Odebráním kterékoli služby se její widget z horní lišty zase odebere.

## Zvuk a Bluetooth

Dva panely pokrývají všechno, co slyšíte a co slyší vás: Audio na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba taky otevřete z jejich ikon na horní liště.

### Připojení sluchátek, reproduktorů, myší a klávesnic Bluetooth

1. Přepněte zařízení do režimu párování. To je obvykle dlouhé stisknutí jeho tlačítka napájení nebo Bluetooth, dokud nezačne blikat kontrolka.
2. Otevřete panel Bluetooth pomocí `Super + Ctrl + B`. Jakmile se otevře, začne vyhledávat. Pokud je Bluetooth vypnuté, nejprve ho zapněte v panelu.
3. Najděte zařízení pod _AVAILABLE_ a stiskněte _Pair_.

To je vše. Zařízení se přesune nahoru do _CONNECTED_ a od té chvíle se samo znovu připojí, když ho zapnete poblíž. Zatímco je pryč, zůstává v panelu pod _PAIRED_, kde ho můžete ručně _Connect_, _Disconnect_ nebo _Forget_, abyste začali znovu.

Pokud zvuk dál vychází z laptopu i po připojení sluchátek, vyberte je jako výstup v panelu Audio.

### Výběr, odkud zvuk vychází a kam jde

Panel Audio má tři části:

- _OUTPUT_ má hlasitost a každé místo, kam může zvuk jít: reproduktory laptopu, sluchátka, monitor přes HDMI, reproduktor Bluetooth. Kliknutím na jedno tam pošlete všechno, včetně toho, co už hraje.
- _INPUT_ dělá totéž pro mikrofony.
- _SOURCES_ uvádí každou aplikaci, která právě teď vydává zvuk, s vlastní hlasitostí, takže můžete ztlumit jednu kartu prohlížeče nebo hru, aniž byste sahali na zbytek. Zobrazí se jen tehdy, když něco hraje.

Na klávesnici dělají klávesy hlasitosti a ztlumení to, co čekáte, a `Alt` se zvýšením nebo snížením hlasitosti se pohybuje v jemnějších krocích. `Shift + Mute` přeskočí na další výstup, což je rychlý způsob, jak přepínat mezi reproduktory a sluchátky. Klávesa ztlumení mikrofonu mikrofon ztlumí.

### Z terminálu

| Příkaz | Co dělá |
| --- | --- |
| `omarchy bluetooth status` | Jestli je Bluetooth zapnuté a co je připojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamatované i po restartu |
| `omarchy bluetooth scan` | Vyhledat zařízení v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovat, důvěřovat a připojit zařízení, podle názvu nebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Totéž jako tlačítka v panelu |
| `omarchy audio output switch` | Přeskočit na další výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitost, nebo `+1` a `-1` pro jemné kroky |
| `omarchy audio input mute` | Ztlumit nebo zrušit ztlumení mikrofonu |

Pokud zvuk nebo Bluetooth úplně přestanou fungovat, podívejte se do části [řešení potíží](50-troubleshooting.md).

## Indikátory

Malý shluk uprostřed je widget indikátorů. To jsou stavové znaky pro režimy, které jste zapnuli: nerušit, noční světlo, zařazenou [připomínku](13-reminders.md), aktivní nahrávání obrazovky a zůstat vzhůru, plus červená varování, když je zapnuté sudo bez hesla nebo [přihlášení bez hesla](49-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak zůstávají stranou. Najeďte těsně vedle nich, kde by seděly ty neaktivní, a ty se ztlumeně objeví, takže na jeden můžete kliknout a zapnout ho, aniž byste znali jeho klávesovou zkratku. Kliknutím na aktivní ho zase vypnete. Jeden další je jen stavový: vzdálená relace svítí červeně, zatímco je někdo připojený k tomuto zařízení přes gliff. Samotné režimy jsou popsány v části [přepínače](16-toggles-idle-screensaver.md).

Pokud chcete, aby byly vždy viditelné, nastavte `alwaysShow` na `true` u položky `omarchy.indicators` v [konfiguračním souboru](#the-config-file). A pokud vám záleží jen na některých z nich, uveďte ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Můžete mít víc než jeden widget indikátorů, takže různé sekce mohou zobrazovat různé podmnožiny.

## Přeskupení lišty

Nemusíte kvůli přesouvání věcí otevírat konfigurační soubor. Děláte to myší:

- **Přesun lišty.** Chytněte prázdné místo na liště kolem středu a přetáhněte ho k jinému okraji obrazovky, a lišta se tam přesune. Funguje levý, pravý, horní i dolní okraj a každý widget se přizpůsobí (svislé lišty se přepnou do kompaktních forem jen s ikonami). Kliknutí a podržení spustí stejné přetažení.
- **Změna jejího pozadí.** Dvojitým kliknutím levým tlačítkem na totéž prázdné místo přepínáte pozadí lišty z průhledného na skelné a na neprůhledné.
- **Přesun widgetu.** Přetáhněte libovolný widget, abyste změnili jeho pořadí nebo ho hodili do jiné sekce. Ostatní widgety se rozevřou, aby udělaly místo tam, kde dopadne.

Střed lišty je box: cokoli v něm je, zůstává vystředěné jako jedna skupina, a widgety po jeho stranách visí na jeho okrajích. Zatímco widget přetahujete, box se zobrazí jako obrys, nebo jako čára přes lištu, když je prázdný, a můžete ho pustit do něj nebo vedle něj. Když by puštění dopadlo do boxu, box se zvětší, aby widget přijal.

Widget, který chcete mít po ruce, ale ne pořád na očích, může jít do zásuvky zásobníku: přetáhněte ho na zásobník a zásuvka se otevře, aby ho přijala. Sedí tam za ikonami aplikací, zobrazí se, kdykoli se zobrazí zásuvka, a nechá svou zásuvku otevřenou, zatímco je jeho panel nahoře. Přetáhněte ho zpět na lištu, abyste ho vrátili.

Pokud raději vybíráte z menu, v _Appearance > Menu Bar_ je pozice a _Background_ vybírá, jak se lišta kreslí: _Opaque_, _Glassy_ (průsvitná, s rozmazaným tím, co je za ní) nebo _Clear_.

Totéž má příkazy, což je to, co chcete pro nastavení [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Chcete-li widget úplně přidat nebo odebrat, použijte příkazy pluginů. `omarchy plugin list` vypíše každý widget, který shell zná, s jeho id, a pak:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrytí lišty

`Super + Shift + Space` přepíná lištu do vypnutého a zpět do zapnutého stavu. Panely a klávesové zkratky dál fungují, jen získáte zpět pixely. Je to taky v menu pod _Appearance > Menu Bar > Hide_.

## Konfigurační soubor

Všechno je uloženo v `~/.config/omarchy/shell.json`, pod klíčem `bar`. Tady je zkrácená verze:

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

Každý widget je jedna položka v jednom z pěti polí layoutu a jeho nastavení sedí přímo na té položce. Neexistuje žádný samostatný soubor nastavení a žádný podobjekt `config`. `format`, `formatAlt` (na co přepne kliknutí pravým tlačítkem) a `verticalFormat` hodin žijí všechny přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed lišty: všechno v něm je vystředěné na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí na obou stranách boxu, a tak hodiny zůstávají přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Dejte do `center` víc než jeden widget a budou vystředěné spolu; nechte ho prázdný a `centerBegin` a `centerEnd` se potkají uprostřed lišty.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máte vlastní `shell.json`, počítá se ten**. Dokud nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. V okamžiku, kdy přetáhnete widget, spustíte `omarchy bar` nebo soubor sami upravíte, je váš. Omarchy neslučuje své výchozí hodnoty do vašeho souboru, takže nové výchozí widgety v budoucích vydáních Omarchy se na vaší liště automaticky neobjeví. `omarchy bar defaults` vrátí dodávané rozložení, kdykoli chcete čistý list.

Tentýž soubor taky uchovává vaše časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`. Viz [nečinnost](16-toggles-idle-screensaver.md#idle).
