# Horní lišta

Pruh podél horního okraje obrazovky je horní lišta. Ukazuje vaše pracovní plochy, hodiny a stav zvuku, sítě, baterie a všeho ostatního, a každá ikona na ní otevírá panel, kde tyto věci změníte. Je to jediný kus plochy, který je pořád na obrazovce, takže stojí za to vědět, co všechny ty malé glyfy dělají.

Horní lišta je součástí shellu Omarchy, jediného programu, který kreslí také nabídku, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Proto dokonale ladí se vším ostatním a proto se panel otevře okamžitě, místo aby spouštěl novou aplikaci.

## Co je na ní ve výchozím stavu

Horní lišta má tři části:

- **Vlevo:** logo Omarchy (které otevírá nabídku Omarchy) a indikátory pracovních ploch.
- **Uprostřed:** stavové [indikátory](#indicators), hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy.
- **Vpravo:** systémová přihrádka (ikony od běžících aplikací), rozložení klávesnice, agenti, bluetooth, zvuk, síť, displej a napájení.

![Levá část horní lišty: logo Omarchy a čísla pracovních ploch](images/top-bar-left.webp)
![Střed horní lišty: stavové indikátory, hodiny, světové hodiny a počasí](images/top-bar-center.webp)

![Pravá část horní lišty: přihrádka, potom agenti, bluetooth, zvuk, displej, síť a napájení](images/top-bar-right.webp)

Některé z nich se zobrazí jen tehdy, když mají co říct:

- Rozložení klávesnice se zobrazí jen tehdy, pokud máte nakonfigurované více než jedno rozložení nebo metodu zadávání.
- Odznak aktualizace se zobrazí jen tehdy, když čeká aktualizace Omarchy.
- Widget kamery se zobrazí vpravo, zatímco používáte webkameru, s gammou, kontrastem a sytostí pro její obraz.
- Widget Shure MV7+ se zobrazí vpravo, zatímco je zapojený tento mikrofon.

## Klikání okolo

Téměř každý widget něco dělá při levém, pravém a prostředním kliknutí a několik jich reaguje na rolování. Tohle je část, která lidem uniká: pod pravým a prostředním tlačítkem se skrývá spousta dobrých věcí.

| Widget | Levé | Pravé | Prostřední / rolování |
| --- | --- | --- | --- |
| Nabídka | Nabídka Omarchy | Nový terminál | — |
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
| Média | Přehrát/pozastavit | Vyskakovací obal alba | Prostřední: další · rolování: předchozí/další |
| Agenti | Panel agentů | Spustit vašeho agenta | Prostřední: obnovit využití |
| Přihrádka | Najetím odkryjete zásuvku | Pravé kliknutí na šipku pro správu | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v této tabulce je na vaší horní liště hned po vybalení. Widget médií (co právě hraje, s posouvající se skladbou a interpretem) a widget mikrofonu jsou oba vestavěné, ale ve výchozím stavu vypnuté. Přidejte si je, pokud je chcete, jak je popsáno v části [přeskupení lišty](#rearranging-the-bar).

## Panely

Kliknutí na ikonu na horní liště otevře panel, což je pořádné vyskakovací okno s posuvníky, seznamy a ovládáním z klávesnice, a ne jen popisek. Každý má také klávesovou zkratku, takže nikdy nemusíte mířit na 16pixelový glyf:

| Klávesová zkratka | Panel |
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

Bluetooth, Zvuk, Displej a Napájení jsou také v nabídce Omarchy pod _Nastavení > Hardware_ a Wi-Fi pod _Nastavení > Síť_, každé po dobu, kdy je jeho ikona na liště.

Panely nejsou jen údaje ke čtení. Právě v nich tu věc skutečně uděláte:

- **Zvuk** má hlavní posuvník hlasitosti, výběr výstupního zařízení a mixér pro jednotlivé aplikace, takže můžete ztišit tu jednu kartu prohlížeče, aniž byste sahali na všechno ostatní.
- **Síť** vyhledává Wi-Fi, ukazuje sílu signálu, připojuje a umožňuje vám vybrat poskytovatele DNS.
- **Bluetooth** uvádí vaše zařízení s připojením/odpojením a úrovněmi baterie. Párování nového zařízení je popsáno v části [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájení** ukazuje nabití, velikost a zdraví vaší baterie a kolik baterie spotřebovalo poslední uspání. Graficky znázorňuje posledních 24 hodin úrovně baterie a času na napájení (najetím na hodinu uvidíte, co spotřebovala) spolu s časem zapnuté obrazovky. Také omezuje nabíjení, aby šetřilo baterii (s jednorázovým dobitím na 100 % pro případy, kdy cestujete), a přepíná profily napájení (pamatuje si samostatnou volbu pro baterii a pro AC).
- **Displej** ukazuje jeden displej najednou, s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. S více než jednou obrazovkou ukazuje mapa dole všechny v jejich relativních velikostech: přetažením jedné vedle druhé je uspořádáte, pravým kliknutím na jednu ji otočíte, nebo přepnete celé uspořádání mezi Rozšířit a Zrcadlit. Další informace viz [monitory](34-monitors.md).
- **Hodiny** otevírají měsíční mřížku s čísly týdnů ISO a krokováním po měsících.
- **Světové hodiny** udržují řádek pro každé město, s jeho počasím a tím, jak mu ubíhá den. Vyhledávání nachází městečka i časová pásma, takže Fort Lauderdale je Fort Lauderdale a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste. Vyberete-li někde v jiném časovém pásmu, systémové hodiny se tam přesunou také, což se hodí, když cestujete. Najetím na město a kliknutím na tlačítko osoby řeknete, kdo tam žije: prostá jména, nebo `@` uživatelská jména z GitHubu, abyste přibrali i jejich tváře.

Každý panel přijímá klávesnici stejně jako myš: šipky se pohybují, `Return` aktivuje, `Tab` přejde k sousednímu panelu a `Esc` zavírá.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé části a přihrádku přeskakuje, protože nemá vlastní panel. Číslo tedy odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Další dva widgety se na horní liště zobrazí teprve tehdy, když nainstalujete odpovídající službu z _Instalovat > Služba_, a oba dělají víc než jen hlásí stav. Samotné služby viz [komerční aplikace a služby](22-commercial-apps-services.md).

Panel **Tailscale** připojuje a odpojuje vaši tailnet (soukromou síť, kterou Tailscale vytváří z vašich strojů), přepíná mezi účty a vybírá výstupní uzel, stroj, přes který odchází váš internetový provoz (v tomto seznamu se objeví jak vaše vlastní stroje, tak regiony Mullvad).

Umí také procházet vaše stroje. Když je jeden vybraný, `s` mu posílá soubory přes Taildrop, přenos souborů od Tailscale, což je nejrychlejší způsob, jak přesunout soubor do telefonu nebo jiného notebooku. `c` kopíruje IP adresu stroje, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku stroje je také tlačítko pro odeslání, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`. Další informace viz [sítě](36-networking.md).

Panel **Dropbox** zajišťuje přihlášení, ukazuje, kolik úložiště jste využili, a uvádí nedávno synchronizované soubory.

Odebráním kterékoli služby se její widget z horní lišty zase odstraní.

## Zvuk a Bluetooth

Dva panely pokrývají vše o tom, co slyšíte a co slyší vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba se také otevírají ze svých ikon na horní liště.

### Připojení sluchátek, reproduktorů, myší a klávesnic Bluetooth

1. Přepněte zařízení do režimu párování. To je obvykle dlouhé stisknutí jeho tlačítka napájení nebo Bluetooth, dokud kontrolka nezačne blikat.
2. Otevřete panel Bluetooth pomocí `Super + Ctrl + B`. Jakmile se otevře, začne vyhledávat. Pokud je Bluetooth vypnuté, nejprve ho v panelu zapněte.
3. Najděte zařízení pod _AVAILABLE_ a stiskněte _Pair_.

To je vše. Zařízení se přesune nahoru do _CONNECTED_ a od té doby se samo znovu připojí, když je zapnuté poblíž. Zůstává v panelu pod _PAIRED_, když je pryč, kde ho můžete ručně _Connect_, _Disconnect_ nebo _Forget_, abyste začali znovu.

Pokud po připojení sluchátek zvuk dál vychází z notebooku, vyberte je jako výstup v panelu Zvuk.

### Výběr, odkud zvuk vychází a kam jde

Panel Zvuk má tři části:

- _OUTPUT_ má hlasitost a každé místo, kam může zvuk jít: reproduktory notebooku, sluchátka, monitor přes HDMI, reproduktor Bluetooth. Kliknutím na jedno tam pošlete vše, včetně toho, co už hraje. AirPods s potlačením hluku zde také ukazují svoji baterii a tři režimy poslechu: _Noiseless_ odstíní svět, _Adaptive_ se mu přizpůsobí a _Transparent_ ho pustí dovnitř.
- _INPUT_ dělá totéž pro mikrofony.
- _SOURCES_ uvádí každou aplikaci, která právě vydává zvuk, s vlastní hlasitostí, takže můžete ztišit jednu kartu prohlížeče nebo hru, aniž byste sahali na zbytek. Zobrazí se jen tehdy, když něco hraje.

Na klávesnici dělají klávesy hlasitosti a ztlumení to, co byste čekali, a `Alt` s hlasitostí nahoru nebo dolů se pohybuje v jemnějších krocích. `Shift + Mute` přejde na další výstup, což je rychlý způsob, jak přepínat mezi reproduktory a sluchátky. Klávesa pro ztlumení mikrofonu mikrofon ztlumí.

### Z terminálu

| Příkaz | Co dělá |
| --- | --- |
| `omarchy bluetooth status` | Zda je Bluetooth zapnuté a co je připojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamatované i po restartu |
| `omarchy bluetooth scan` | Hledat zařízení v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovat, důvěřovat a připojit zařízení, podle názvu nebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Totéž jako tlačítka panelu |
| `omarchy audio output switch` | Přejít na další výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitost, nebo `+1` a `-1` pro jemné kroky |
| `omarchy audio input mute` | Ztlumit nebo zrušit ztlumení mikrofonu |

Pokud zvuk nebo Bluetooth přestanou úplně fungovat, viz [řešení potíží](50-troubleshooting.md).

## Indikátory

Malý shluk uprostřed je widget indikátorů. To jsou stavové glyfy pro režimy, které jste zapnuli: nerušit, noční světlo, zařazená [připomínka](13-reminders.md), aktivní nahrávání obrazovky a zůstat vzhůru, plus červená varování, když je zapnuté sudo bez hesla nebo [přihlášení bez hesla](49-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak zůstávají stranou. Najeďte těsně vedle nich, tam, kde by seděly ty neaktivní, a ty se slabě objeví, takže můžete kliknutím jeden zapnout, aniž byste znali jeho klávesovou zkratku. Kliknutím na aktivní ho zase vypnete. Ještě jeden je pouze stavový: vzdálená relace svítí červeně, zatímco je někdo připojený k tomuto stroji přes gliff. Samotné režimy jsou popsány v [přepínačích](16-toggles-idle-screensaver.md).

Zatímco [Omarchy Dictation](15-text-extraction-dictation.md) poslouchá, zobrazí se v liště mikrofon. Kliknutím na něj zastavíte nahrávání a vložíte text.

Pokud byste raději, aby byly pořád viditelné, nastavte `alwaysShow` na `true` u položky `omarchy.indicators` v [konfiguračním souboru](#the-config-file). A pokud vám záleží jen na některých z nich, uveďte ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Můžete mít více než jeden widget indikátorů, takže různé části mohou zobrazovat různé podmnožiny.

## Přeskupení lišty

Nemusíte kvůli přesouvání věcí otevírat konfigurační soubor. Děláte to myší:

- **Přesunutí lišty.** Chytněte prázdné místo na liště kolem středu a přetáhněte ho k jinému okraji obrazovky a lišta se tam přesune. Funguje levý, pravý, horní i dolní okraj a každý widget se přizpůsobí (svislé lišty se vrátí ke kompaktním formám pouze s ikonami). Kliknutí a podržení spustí stejné přetažení.
- **Změna jejího pozadí.** Dvojitým levým kliknutím na totéž prázdné místo přepínáte pozadí lišty z čirého na skleněné na neprůhledné.
- **Přesunutí widgetu.** Přetažením libovolného widgetu ho přeskládáte nebo ho hodíte do jiné části. Ostatní widgety se rozestoupí, aby udělaly místo tam, kde přistane.

Střed lišty je box: cokoli je v něm, zůstává vystředěné jako jedna skupina a widgety po jeho stranách visí na jeho okrajích. Zatímco widget přetahujete, box se zobrazuje jako obrys, nebo jako čára přes lištu, když je prázdný, a můžete ho pustit do něj nebo vedle něj. Když by puštění přistálo v boxu, box se zvětší, aby widget pojal.

Widget, který chcete mít po ruce, ale ne pořád na očích, může jít do zásuvky přihrádky: přetáhněte ho na přihrádku a zásuvka se otevře, aby ho přijala. Sedí tam za ikonami aplikací, objeví se vždy, když se objeví zásuvka, a nechává svou zásuvku otevřenou, zatímco je jeho panel nahoře. Přetáhněte ho zpět na lištu, abyste ho vrátili.

Pokud si raději vybíráte z nabídky, _Vzhled > Lišta nabídky_ má pozici a _Pozadí_ vybírá, jak se lišta kreslí: _Opaque_, _Glassy_ (průhledné, s tím, co je za ním, rozmazaným) nebo _Clear_.

Totéž má příkazy, což je to, co chcete pro nastavení [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Chcete-li widget úplně přidat nebo odebrat, použijte příkazy pluginů. `omarchy plugin list` vypíše každý widget, který shell zná, s jeho id, a potom:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Lišta úloh nebo lišta nabídky

Další tři widgety jsou vestavěné a ve výchozím stavu vypnuté, pro lištu, která funguje jako ta na počítači, ze kterého jste přišli. Zobrazují se na liště podél horního nebo dolního okraje.

| Widget | Co to je | Zapnutí |
| --- | --- | --- |
| Seznam oken | Okna pracovní plochy podle ikony a názvu. Kliknutím na jedno ho zaměříte, nebo minimalizujete to, ve kterém jste; prostředním kliknutím ho zavřete | `omarchy plugin enable omarchy.window-list` |
| Lišta nabídky | Nabídky pro aplikaci, ve které jste, a její okna, a jedna pro systém, když nabídka Omarchy není na liště | `omarchy plugin enable omarchy.menu-bar` |
| Název obrazovky | Verze Omarchy a volná paměť | `omarchy plugin enable omarchy.screen-title` |

Seznam oken a lišta nabídky také přinášejí zpět minimalizovaná okna. Bez nich se vypnutý dok objeví, zatímco je okno minimalizované.

Nabídka Omarchy může nést vedle svého loga slovo, například Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrytí lišty

`Super + Shift + Space` lištu vypne a zase zapne. Panely a klávesové zkratky dál fungují, jen dostanete zpět pixely. Je to také v nabídce pod _Vzhled > Lišta nabídky > Skrýt_.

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

Každý widget je jedna položka v jednom z pěti polí rozložení a jeho nastavení sedí přímo na této položce. Neexistuje žádný samostatný soubor nastavení a žádný podobjekt `config`. Hodinové `format`, `formatAlt` (na co pravé kliknutí přepíná) a `verticalFormat` všechny žijí přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed lišty: vše v něm je vystředěno na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí na obou stranách boxu, což je způsob, jak hodiny zůstávají přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Umístíte-li do `center` více než jeden widget, jsou vystředěny společně; necháte-li ho prázdný, `centerBegin` a `centerEnd` se potkají uprostřed lišty.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máte vlastní `shell.json`, je to ten, který se počítá**. Dokud si nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. Jakmile přetáhnete widget, spustíte `omarchy bar` nebo sami upravíte soubor, vlastníte ho. Omarchy neslučuje své výchozí hodnoty do vašeho souboru, takže nové výchozí widgety v budoucích vydáních Omarchy se na vaší liště automaticky neobjeví. `omarchy bar defaults` vrátí dodávané rozložení zpět, kdykoli chcete čistý list.

Stejný soubor také obsahuje vaše časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`. Viz [nečinnost](16-toggles-idle-screensaver.md#idle).
