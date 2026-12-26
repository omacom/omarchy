# Horní lišta

Pruh podél horního okraje obrazovky je horní lišta. Ukazuje vaše pracovní plochy, hodiny a stav zvuku, sítě, baterie a všeho ostatního a každá ikona na ní otevírá panel, kde tyhle věci měníte. Je to jediná část plochy, která je pořád na obrazovce, takže stojí za to vědět, co všechny ty malé znaky dělají.

Horní lišta je součástí shellu Omarchy, jediného programu, který kreslí i nabídku, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Proto dokonale ladí se vším ostatním a proto se panel otevře okamžitě, místo aby se spouštěla nová aplikace.

## Co na ní je ve výchozím stavu

Horní lišta má tři části:

- **Vlevo:** logo Omarchy (které otevírá nabídku Omarchy) a indikátory pracovních ploch.
- **Uprostřed:** stavové [indikátory](#indicators), hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy.
- **Vpravo:** systémová část (ikony z běžících aplikací), rozložení klávesnice, agenti, bluetooth, zvuk, síť, displej a napájení.

![Levá část horní lišty: logo Omarchy a čísla pracovních ploch](images/top-bar-left.webp)
![Střed horní lišty: stavové indikátory, hodiny, světové hodiny a počasí](images/top-bar-center.webp)

![Pravá část horní lišty: systémová část, potom agenti, bluetooth, zvuk, displej, síť a napájení](images/top-bar-right.webp)

Několik z nich se objeví, jen když mají co říct:

- Rozložení klávesnice se objeví, jen pokud jste si nakonfigurovali více než jedno rozložení nebo metodu vstupu.
- Odznak aktualizace se objeví, jen když čeká aktualizace Omarchy.
- Vpravo se objeví widget kamery, zatímco používáte webkameru, s nastavením gamma, kontrastu a sytosti jejího obrazu.
- Vpravo se objeví widget Shure MV7+, zatímco je připojený tenhle mikrofon.

## Klikání okolo

Téměř každý widget něco dělá na levé, pravé a prostřední kliknutí a několik jich reaguje na posouvání. Tohle je část, které si lidé nevšimnou: pravé a prostřední tlačítko jsou místa, kde se skrývá spousta dobrých věcí.

| Widget | Levé | Pravé | Prostřední / posouvání |
| --- | --- | --- | --- |
| Nabídka | Nabídka Omarchy | Nový terminál | — |
| Pracovní plochy | Zaměřit danou pracovní plochu na tomhle monitoru | — | Posouvání: další/předchozí pracovní plocha |
| Hodiny | Vyskakovací kalendář | Cyklicky měnit formát popisku | Prostřední: výběr časového pásma |
| Světové hodiny | Panel světových hodin | Obnovit | Prostřední: obnovit |
| Počasí | Vyskakovací předpověď | Úplné počasí jako oznámení | Prostřední: obnovit |
| Zvuk | Panel zvuku | Ztlumit | Prostřední: panel · posouvání: hlasitost |
| Mikrofon | Ztlumit mikrofon | — | Prostřední: panel zvuku · posouvání: vstupní hlasitost |
| Síť | Panel sítě | — | — |
| Bluetooth | Panel Bluetooth | Přepnout rádio | — |
| Displej | Panel displeje | — | Posouvání: jas |
| Napájení | Panel napájení | Přepnout procenta baterie | — |
| Média | Přehrát/pozastavit | Vyskakovací okno s obalem alba | Prostřední: další · posouvání: předchozí/další |
| Agenti | Panel agentů | Spustit vašeho agenta | Prostřední: obnovit využití |
| Systémová část | Najetím myší odhalíte zásuvku | Pravé kliknutí na šipku pro správu | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v téhle tabulce máte na horní liště hned od začátku. Widget médií (co právě hraje, s posouvajícím se názvem skladby a interpretem) a widget mikrofonu jsou oba vestavěné, ale ve výchozím stavu vypnuté. Přidejte si je, pokud je chcete, jak je popsáno v části [přeskupování lišty](#rearranging-the-bar).

## Panely

Kliknutí na ikonu na horní liště otevře panel, což je pořádné vyskakovací okno s posuvníky, seznamy a ovládáním z klávesnice, a ne jen popisek. Každý má i klávesovou zkratku, takže nikdy nemusíte mířit na 16pixelový znak:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Bluetooth, Audio, Display a Power jsou i v nabídce Omarchy pod _Setup > Hardware_ a Wi-Fi pod _Setup > Network_, každé po dobu, kdy je jeho ikona na liště.

Panely nejsou jen ukazatele. Právě v nich tu věc skutečně uděláte:

- **Audio** má hlavní posuvník hlasitosti, výběr výstupního zařízení a směšovač pro jednotlivé aplikace, takže můžete ztlumit jednu kartu prohlížeče, aniž byste sahali na všechno ostatní.
- **Network** vyhledává Wi-Fi, ukazuje sílu signálu, připojuje a umožňuje vybrat poskytovatele DNS.
- **Bluetooth** uvádí vaše zařízení s připojením/odpojením a úrovněmi baterie. Párování nového zařízení je popsáno v části [zvuk a Bluetooth](#sound-and-bluetooth).
- **Power** ukazuje nabití, velikost a zdraví vaší baterie a kolik baterie spotřeboval poslední spánek. Zobrazuje graf úrovně baterie za posledních 24 hodin a doby na napájení (najetím na hodinu uvidíte, co spotřebovala) spolu s dobou zapnuté obrazovky. Omezuje také nabíjení, aby šetřilo baterii (s jednorázovým dobitím na 100 % pro případy, kdy cestujete), a přepíná profily napájení (pamatuje si samostatnou volbu pro baterii a AC).
- **Display** ukazuje jeden displej po druhém, s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. Při více než jedné obrazovce mapa dole ukazuje všechny v jejich relativních velikostech: přetažením jednoho vedle druhého je uspořádáte, pravým kliknutím na jeden ho otočíte, nebo přepnete celé uspořádání mezi Extend a Mirror. Další informace najdete v části [monitory](34-monitors.md).
- **Clock** otevírá měsíční mřížku s čísly týdnů podle ISO a přepínáním měsíců.
- **World clock** drží řádek pro každé město, s jeho počasím a jak mu den probíhá. Vyhledávání najde města i časová pásma, takže Fort Lauderdale je Fort Lauderdale, a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste. Vyberte místo v jiném časovém pásmu a systémové hodiny se tam přesunou taky, což se hodí, když cestujete. Najeďte na město a klikněte na tlačítko osoby, abyste řekli, kdo tam žije: prostá jména, nebo `@` GitHub handles, abyste s sebou přinesli i jejich tváře.

Každý panel přijímá i klávesnici stejně jako myš: šipky se pohybují, `Return` aktivuje, `Tab` přejde na sousední panel a `Esc` zavírá.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé části, přeskakuje systémovou část, protože ta nemá vlastní panel. Číslo tak odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Dva další widgety se na horní liště objeví, až když si nainstalujete příslušnou službu z _Install > Service_, a oba dělají víc než jen hlásí stav. Samotné služby najdete v části [komerční aplikace a služby](22-commercial-apps-services.md).

Panel **Tailscale** připojuje a odpojuje vaši tailnet (soukromou síť, kterou Tailscale vytváří z vašich zařízení), přepíná mezi účty a vybírá výstupní uzel, zařízení, přes které odchází váš internetový provoz (v tomhle seznamu se objeví vaše vlastní zařízení i regiony Mullvad).

Prochází také vaše zařízení. Když je jedno vybrané, `s` mu pošle soubory přes Taildrop, přenos souborů v Tailscale, což je nejrychlejší způsob, jak přesunout soubor do telefonu nebo jiného laptopu. `c` zkopíruje IP zařízení, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku zařízení je i tlačítko pro odeslání, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`. Další informace najdete v části [síťování](36-networking.md).

Panel **Dropbox** řeší přihlášení, ukazuje, kolik úložiště jste využili, a uvádí nedávno synchronizované soubory.

Odebrání kterékoli služby stáhne její widget zpět z horní lišty.

## Zvuk a Bluetooth

Dva panely pokrývají všechno o tom, co slyšíte a co slyší vás: Audio na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba se otevírají i z jejich ikon na horní liště.

### Připojování sluchátek, reproduktorů, myší a klávesnic Bluetooth

1. Přepněte zařízení do režimu párování. To je obvykle dlouhé stisknutí jeho tlačítka napájení nebo Bluetooth, dokud nezačne blikat kontrolka.
2. Otevřete panel Bluetooth pomocí `Super + Ctrl + B`. Jakmile se otevře, začne vyhledávat. Pokud je Bluetooth vypnuté, nejdřív ho v panelu zapněte.
3. Najděte zařízení pod _AVAILABLE_ a stiskněte _Pair_.

To je vše. Zařízení se přesune nahoru do _CONNECTED_ a od té chvíle se samo znovu připojí, když ho zapnete poblíž. Zůstane v panelu pod _PAIRED_, když je pryč, kde ho můžete ručně _Connect_, _Disconnect_ nebo _Forget_, abyste začali znovu.

Pokud zvuk dál vychází z laptopu i po připojení sluchátek, vyberte je jako výstup v panelu Audio.

### Výběr, odkud zvuk vychází a kam jde

Panel Audio má tři části:

- _OUTPUT_ má hlasitost a každé místo, kam může zvuk jít: reproduktory laptopu, sluchátka, monitor přes HDMI, reproduktor Bluetooth. Kliknutím na jedno tam pošlete všechno, včetně toho, co už hraje. AirPods s potlačením hluku tu také ukazují svou baterii a tři režimy poslechu: _Noiseless_ odřízne svět, _Adaptive_ se mu přizpůsobí a _Transparent_ ho pustí dovnitř.
- _INPUT_ dělá totéž pro mikrofony.
- _SOURCES_ uvádí každou aplikaci, která právě vydává zvuk, s vlastní hlasitostí, takže můžete ztlumit jednu kartu prohlížeče nebo hru, aniž byste sahali na zbytek. Objeví se, jen když něco hraje.

Na klávesnici dělají klávesy hlasitosti a ztlumení to, co byste čekali, a `Alt` s hlasitostí nahoru nebo dolů se pohybuje v jemnějších krocích. `Shift + Mute` přeskočí na další výstup, což je rychlý způsob, jak přepínat mezi reproduktory a sluchátky. Klávesa ztlumení mikrofonu mikrofon ztlumí.

### Z terminálu

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Jestli je Bluetooth zapnuté a co je připojeno |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamatované i po restartu |
| `omarchy bluetooth scan` | Vyhledat zařízení v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovat, důvěřovat a připojit zařízení, podle názvu nebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Totéž co tlačítka panelu |
| `omarchy audio output switch` | Přeskočit na další výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitost, nebo `+1` a `-1` pro jemné kroky |
| `omarchy audio input mute` | Ztlumit nebo zrušit ztlumení mikrofonu |

Pokud zvuk nebo Bluetooth přestanou fungovat úplně, podívejte se do [řešení potíží](50-troubleshooting.md).

## Indikátory

Malý shluk uprostřed je widget indikátorů. To jsou stavové znaky pro režimy, které jste zapnuli: nerušit, noční světlo, zařazené [připomenutí](13-reminders.md), aktivní nahrávání obrazovky a zůstávání vzhůru, plus červená varování, zatímco je zapnuté sudo bez hesla nebo [přihlášení bez hesla](49-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak se drží stranou. Najeďte těsně vedle nich, tam, kde by seděly ty neaktivní, a ty se objeví ztlumené, takže můžete na jeden kliknout a zapnout ho, aniž byste znali jeho zkratku. Kliknutí na aktivní ho zase vypne. Ještě jeden je pouze stavový: vzdálená relace se rozsvítí červeně, zatímco je někdo připojený k tomuhle zařízení přes gliff. Samotné režimy jsou popsány v části [přepínače](16-toggles-idle-screensaver.md).

Pokud byste raději, aby byly vždy viditelné, nastavte `alwaysShow` na `true` u položky `omarchy.indicators` v [konfiguračním souboru](#the-config-file). A pokud vám záleží jen na některých z nich, uveďte ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Můžete mít více než jeden widget indikátorů, takže různé části mohou ukazovat různé podmnožiny.

## Přeskupování lišty

Nemusíte otevírat konfigurační soubor, abyste věci přesunuli. Děláte to myší:

- **Přesunutí lišty.** Chyťte prázdné místo na liště okolo středu a přetáhněte ho k jinému okraji obrazovky a lišta se tam přesune. Vlevo, vpravo, nahoře nebo dole to všechno funguje a každý widget se přizpůsobí (svislé lišty se vrátí ke kompaktním formám pouze s ikonami). Kliknutí a podržení spustí stejné přetažení.
- **Změna jejího pozadí.** Dvojitým levým kliknutím na totéž prázdné místo cyklicky přepnete pozadí lišty z průhledného na skelné a na neprůhledné.
- **Přesunutí widgetu.** Přetáhněte libovolný widget, abyste změnili jeho pořadí nebo ho hodili do jiné části. Ostatní widgety se rozestoupí, aby udělaly místo tam, kde dopadne.

Střed lišty je box: cokoli v něm zůstane vystředěné jako jedna skupina a widgety na obou jeho stranách visí z jeho okrajů. Zatímco widget přetahujete, box se zobrazí jako obrys, nebo jako čára přes lištu, když je prázdný, a můžete ho pustit do něj nebo vedle něj. Když by puštění dopadlo do boxu, box se zvětší, aby widget přijal.

Widget, který chcete mít po ruce, ale ne vždy na očích, může jít do zásuvky systémové části: přetáhněte ho na systémovou část a zásuvka se otevře, aby ho přijala. Sedí tam za ikonami aplikací, objeví se, kdykoli se objeví zásuvka, a nechá svou zásuvku otevřenou, zatímco je jeho panel nahoře. Přetáhněte ho zpět na lištu, abyste ho vrátili.

Pokud raději vybíráte z nabídky, _Appearance > Menu Bar_ má polohu a _Background_ vybírá, jak se lišta kreslí: _Opaque_, _Glassy_ (průhledné, s tím, co je za ním, rozmazaným), nebo _Clear_.

Tytéž věci mají příkazy, což je to, co chcete pro nastavení [dotfiles](44-dotfiles.md):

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

## Skrývání lišty

`Super + Shift + Space` lištu vypne a zase zapne. Panely a zkratky dál fungují, jen získáte zpět pixely. Je to i v nabídce pod _Appearance > Menu Bar > Hide_.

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

Každý widget je jedna položka v jednom z pěti polí rozložení a jeho nastavení sedí přímo na té položce. Neexistuje žádný samostatný soubor nastavení a žádný podobjekt `config`. Hodinové `format`, `formatAlt` (na co pravé kliknutí cyklicky přepíná) a `verticalFormat` všechny žijí přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed lišty: všechno v něm je vystředěné na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí z obou stran boxu, což je způsob, jak hodiny zůstanou přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Dejte do `center` více než jeden widget a budou vystředěné společně; nechte ho prázdný a `centerBegin` a `centerEnd` se potkají uprostřed lišty.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máte vlastní `shell.json`, je to ten, který se počítá**. Dokud si nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. V okamžiku, kdy přetáhnete widget, spustíte `omarchy bar` nebo sami upravíte soubor, vlastníte ho vy. Omarchy neslučuje své výchozí hodnoty do vašeho souboru, takže nové výchozí widgety v budoucích vydáních Omarchy se na vaší liště automaticky neobjeví. `omarchy bar defaults` vrátí dodávané rozložení, kdykoli budete chtít čistý štít.

Tentýž soubor také drží vaše časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`. Viz [nečinnost](16-toggles-idle-screensaver.md#idle).
