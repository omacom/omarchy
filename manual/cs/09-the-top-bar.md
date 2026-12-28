# Horní lišta

Proužek podél horního okraje obrazovky je horní lišta. Zobrazuje vaše pracovní plochy, hodiny a stav zvuku, sítě, baterie a ostatního, a každá ikona na ní otevře panel, kde tyhle věci měníte. Je to jediný kousek plochy, který je pořád na obrazovce, takže stojí za to vědět, co všechny ty malé glyfy dělají.

Horní lišta je součástí shellu Omarchy, jediného programu, který kreslí také nabídku, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Proto dokonale ladí se vším ostatním a proto se panel otevře okamžitě, místo aby se spouštěla nová aplikace.

## Co na ní je ve výchozím nastavení

Horní lišta má tři části:

- **Levá:** logo Omarchy (které otevírá nabídku Omarchy) a indikátory pracovních ploch.
- **Střed:** stavové [indikátory](#indicators), hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy.
- **Pravá:** systémový tray (ikony běžících aplikací), rozložení klávesnice, agenti, bluetooth, zvuk, síť, displej a napájení.

![Levá část horní lišty: logo Omarchy a čísla pracovních ploch](images/top-bar-left.webp)
![Střed horní lišty: stavové indikátory, hodiny, světové hodiny a počasí](images/top-bar-center.webp)

![Pravá část horní lišty: tray a potom agenti, bluetooth, zvuk, displej, síť a napájení](images/top-bar-right.webp)

Některé z nich se objeví, jen když mají co říct:

- Rozložení klávesnice se objeví, jen když máte nastavené víc než jedno rozložení nebo metodu vstupu.
- Odznak aktualizace se objeví, jen když čeká aktualizace Omarchy.
- Widget kamery se objeví vpravo, zatímco se používá vaše webkamera, s gamou, kontrastem a saturací jejího obrazu.
- Widget Shure MV7+ se objeví vpravo, zatímco je připojený tenhle mikrofon.

## Klikání

Téměř každý widget něco dělá při kliknutí levým, pravým a prostředním tlačítkem a několik jich reaguje na posouvání. Tohle je část, která lidem uniká: pod pravým a prostředním tlačítkem se skrývá spousta dobrých věcí.

| Widget | Levé | Pravé | Prostřední / posouvání |
| --- | --- | --- | --- |
| Nabídka | Nabídka Omarchy | Nový terminál | — |
| Pracovní plochy | Zaměřit danou pracovní plochu na tomto monitoru | — | Posouvání: další/předchozí pracovní plocha |
| Hodiny | Vyskakovací kalendář | Přepínat formát popisku | Prostřední: výběr časového pásma |
| Světové hodiny | Panel světových hodin | Obnovit | Prostřední: obnovit |
| Počasí | Vyskakovací předpověď | Úplné počasí jako oznámení | Prostřední: obnovit |
| Zvuk | Panel zvuku | Ztlumit | Prostřední: panel · posouvání: hlasitost |
| Mikrofon | Ztlumit mikrofon | — | Prostřední: panel zvuku · posouvání: vstupní hlasitost |
| Síť | Panel sítě | — | — |
| Bluetooth | Panel Bluetooth | Přepnout rádio | — |
| Displej | Panel displeje | — | Posouvání: jas |
| Napájení | Panel napájení | Přepnout procenta baterie | — |
| Média | Přehrát/pozastavit | Vyskakovací okno s obalem | Prostřední: další · posouvání: předchozí/další |
| Agenti | Panel Agenti | Spustit vašeho agenta | Prostřední: obnovit využití |
| Tray | Najetím myší odhalíte zásuvku | Pravým tlačítkem na šipku ji spravujete | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v téhle tabulce je na vaší horní liště hned od začátku. Widget médií (co právě hraje, s posouvajícím se názvem skladby a interpretem) a widget mikrofonu jsou oba vestavěné, ale ve výchozím nastavení vypnuté. Přidejte si je, pokud je chcete, jak je popsáno v části [přeuspořádání lišty](#rearranging-the-bar).

## Panely

Kliknutí na ikonu na horní liště otevře panel, což je pořádné vyskakovací okno s posuvníky, seznamy a navigací klávesnicí, a ne jen tooltip. Každý má také klávesovou zkratku, takže nikdy nemusíte mířit na 16pixelový glyf:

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

Bluetooth, Zvuk, Displej a Napájení jsou také v nabídce Omarchy pod _Setup > Hardware_ a Wi-Fi pod _Setup > Network_, každé tak dlouho, dokud je jeho ikona na liště.

Panely nejsou jen ukazatele. Právě v nich tu věc skutečně uděláte:

- **Zvuk** má hlavní posuvník hlasitosti, výběr výstupního zařízení a mixáž pro jednotlivé aplikace, takže můžete ztlumit právě tu jednu kartu prohlížeče, aniž byste se dotkli všeho ostatního.
- **Síť** prohledává Wi-Fi, zobrazuje sílu signálu, připojuje a umožňuje vám vybrat poskytovatele DNS.
- **Bluetooth** uvádí vaše zařízení s připojením/odpojením a úrovněmi baterie. Párování nového je popsáno v části [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájení** zobrazuje nabití, velikost a zdraví vaší baterie a kolik baterie spotřeboval poslední spánek. Zaznamenává do grafu posledních 24 hodin úrovně baterie a doby na napájení (najetím na hodinu uvidíte, kolik spotřebovala) spolu s dobou zapnuté obrazovky. Také omezuje nabíjení, aby šetřilo baterii (s jednorázovým dobitím na 100 % pro případy, kdy cestujete), a přepíná profily napájení (pamatuje si samostatnou volbu pro baterii a pro AC).
- **Displej** zobrazuje vždy jeden displej s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. Při více než jedné obrazovce mapa dole zobrazuje všechny v jejich relativních velikostech: přetažením jednoho vedle druhého je uspořádáte, kliknutím pravým tlačítkem na jeden ho otočíte, nebo přepnete celé uspořádání mezi Extend a Mirror. Další informace viz [monitory](34-monitors.md).
- **Hodiny** otevírají měsíční mřížku s čísly týdnů podle ISO a krokováním po měsících.
- **Světové hodiny** mají řádek pro každé město s jeho počasím a tím, jak probíhá jeho den. Vyhledávání nachází i městečka, nejen časová pásma, takže Fort Lauderdale je Fort Lauderdale, a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste. Vyberete-li někde v jiném časovém pásmu, přesunou se tam i systémové hodiny, což se hodí, když cestujete. Najeďte na město a klikněte na tlačítko osoby, abyste řekli, kdo tam žije: prostá jména, nebo `@` GitHub handles, abyste s sebou přinesli i jejich tváře.

Každý panel přijímá i klávesnici stejně jako myš: šipky se pohybují, `Return` aktivuje, `Tab` přejde k sousednímu panelu a `Esc` zavírá.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé části a přeskakuje tray, protože ten nemá vlastní panel. Číslo tedy odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Další dva widgety se na horní liště objeví, až když si z _Install > Service_ nainstalujete odpovídající službu, a oba dělají víc než jen hlásí stav. Samotné služby viz [komerční aplikace a služby](22-commercial-apps-services.md).

Panel **Tailscale** připojuje a odpojuje váš tailnet (soukromou síť, kterou Tailscale vytváří z vašich zařízení), přepíná mezi účty a vybírá výstupní uzel, zařízení, přes které odchází váš internetový provoz (v tomhle seznamu se objeví vaše vlastní zařízení i regiony Mullvad).

Také prochází vaše zařízení. Když je jedno vybrané, `s` mu posílá soubory přes Taildrop, přenos souborů od Tailscale, což je nejrychlejší způsob, jak přesunout soubor do telefonu nebo jiného laptopu. `c` kopíruje IP zařízení, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku zařízení je také tlačítko pro odeslání, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`. Další informace viz [síťování](36-networking.md).

Panel **Dropbox** obstarává přihlášení, zobrazuje, kolik úložiště jste využili, a uvádí nedávno synchronizované soubory.

Odebrání kterékoli služby zase sundá její widget z horní lišty.

## Zvuk a Bluetooth

Dva panely pokrývají všechno o tom, co slyšíte a co slyší vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba se také otevírají z jejich ikon na horní liště.

### Připojení Bluetooth sluchátek, reproduktorů, myší a klávesnic

1. Uveďte zařízení do režimu párování. Obvykle to je dlouhé stisknutí jeho tlačítka napájení nebo Bluetooth, dokud neblikne kontrolka.
2. Otevřete panel Bluetooth pomocí `Super + Ctrl + B`. Jakmile se otevře, začne skenovat. Pokud je Bluetooth vypnuté, nejprve ho v panelu zapněte.
3. Najděte zařízení pod _AVAILABLE_ a stiskněte _Pair_.

To je vše. Zařízení se přesune nahoru do _CONNECTED_ a od té doby se samo znovu připojí, když je zapnuté poblíž. Když je pryč, zůstává v panelu pod _PAIRED_, kde ho můžete ručně _Connect_, _Disconnect_ nebo _Forget_, abyste začali znovu.

Pokud po připojení sluchátek zvuk dál vychází z laptopu, vyberte je jako výstup v panelu Zvuk.

### Výběr, odkud zvuk vychází a kam jde

Panel Zvuk má tři části:

- _OUTPUT_ má hlasitost a každé místo, kam může zvuk jít: reproduktory laptopu, sluchátka, monitor přes HDMI, reproduktor Bluetooth. Kliknutím na jedno tam pošlete všechno, včetně toho, co už hraje. AirPods s potlačením hluku tu také zobrazují svou baterii a tři režimy poslechu: _Noiseless_ odřízne svět, _Adaptive_ se mu přizpůsobí a _Transparent_ ho pustí dovnitř.
- _INPUT_ dělá totéž pro mikrofony.
- _SOURCES_ uvádí každou aplikaci, která právě vydává zvuk, s vlastní hlasitostí, takže můžete ztlumit jednu kartu prohlížeče nebo hru, aniž byste se dotkli ostatních. Objeví se, jen když něco hraje.

Na klávesnici klávesy hlasitosti a ztlumení dělají, co byste čekali, a `Alt` s hlasitostí nahoru nebo dolů se pohybuje v jemnějších krocích. `Shift + Mute` přeskočí na další výstup, což je rychlý způsob, jak přepínat mezi reproduktory a sluchátky. Klávesa ztlumení mikrofonu ztlumí mikrofon.

### Z terminálu

| Příkaz | Co dělá |
| --- | --- |
| `omarchy bluetooth status` | Jestli je Bluetooth zapnuté a co je připojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamatované i po restartech |
| `omarchy bluetooth scan` | Hledat zařízení v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovat, důvěřovat a připojit zařízení podle názvu nebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Totéž jako tlačítka panelu |
| `omarchy audio output switch` | Přeskočit na další výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitost, nebo `+1` a `-1` pro jemné kroky |
| `omarchy audio input mute` | Ztlumit nebo zrušit ztlumení mikrofonu |

Pokud zvuk nebo Bluetooth přestanou fungovat úplně, viz [řešení potíží](50-troubleshooting.md).

## Indikátory

Malý shluk uprostřed je widget indikátorů. Tohle jsou stavové glyfy pro režimy, které jste zapnuli: nerušit, noční světlo, zařazená [připomínka](13-reminders.md), aktivní nahrávání obrazovky a zůstat vzhůru, plus varování, ve většině témat červená, zatímco je zapnuté sudo bez hesla nebo [přihlášení bez hesla](49-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak se drží stranou. Najeďte těsně vedle nich, kde by seděly ty neaktivní, a ty se objeví ztlumeně, takže na jeden můžete kliknout a zapnout ho, aniž byste znali jeho klávesovou zkratku. Kliknutí na aktivní ho zase vypne. Ještě jeden je jen stavový: vzdálená relace se rozsvítí červeně, zatímco je někdo připojený k tomuto zařízení přes gliff. Samotné režimy jsou popsány v [přepínačích](16-toggles-idle-screensaver.md).

Zatímco [Omarchy Dictation](15-text-extraction-dictation.md) poslouchá, objeví se v liště mikrofon. Kliknutím na něj zastavíte nahrávání a vložíte text.

Pokud byste je raději měli pořád viditelné, nastavte `alwaysShow` na `true` u položky `omarchy.indicators` v [konfiguračním souboru](#the-config-file). A pokud vám záleží jen na některých z nich, uveďte ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Můžete mít víc než jeden widget indikátorů, takže různé části mohou zobrazovat různé podmnožiny.

## Přeuspořádání lišty

Nemusíte kvůli přesouvání věcí otevírat konfigurační soubor. Děláte to myší:

- **Přesun lišty.** Chytněte prázdné místo na liště kolem středu a přetáhněte ho k jinému okraji obrazovky a lišta se tam přesune. Funguje levý, pravý, horní i dolní okraj a každý widget se přizpůsobí (svislé lišty se přepnou na kompaktní formy jen s ikonami). Kliknutí a podržení spustí stejné přetahování.
- **Změna jejího pozadí.** Dvojitým kliknutím levým tlačítkem na totéž prázdné místo přepínáte pozadí lišty z průhledného přes skelné až po neprůhledné.
- **Přesun widgetu.** Přetáhněte kterýkoli widget, abyste ho přeřadili nebo hodili do jiné části. Ostatní widgety se rozestoupí, aby udělaly místo tam, kde přistane.

Střed lišty je box: cokoli je v něm, zůstává vystředěné jako jedna skupina a widgety po jeho stranách visí z jeho okrajů. Zatímco přetahujete widget, box se zobrazí jako obrys, nebo jako čára přes lištu, když je prázdný, a můžete pustit dovnitř nebo vedle něj. Když by puštění přistálo v boxu, box se zvětší, aby widget přijal.

Widget, který chcete mít po ruce, ale ne pořád na očích, může jít do zásuvky traye: přetáhněte ho na tray a zásuvka se otevře, aby ho přijala. Sedí tam za ikonami aplikací, objeví se pokaždé, když se objeví zásuvka, a nechává svou zásuvku otevřenou, zatímco je jeho panel nahoře. Přetáhněte ho zpět na lištu, abyste ho vrátili.

Pokud si raději vyberete z nabídky, _Appearance > Menu Bar_ má polohu a _Background_ vybírá, jak se lišta kreslí: _Opaque_, _Glassy_ (průhledné, s rozmazaným tím, co je za ním) nebo _Clear_.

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

### Lišta úloh nebo pruh nabídek

Další tři widgety jsou vestavěné a ve výchozím nastavení vypnuté, pro lištu, která funguje jako ta na počítači, ze kterého jste přišli. Zobrazují se na liště podél horního nebo dolního okraje.

| Widget | Co to je | Zapnutí |
| --- | --- | --- |
| Seznam oken | Okna pracovní plochy podle ikony a názvu. Kliknutím na jedno ho zaměříte, nebo minimalizujete to, ve kterém jste; kliknutí prostředním tlačítkem ho zavře | `omarchy plugin enable omarchy.window-list` |
| Pruh nabídek | Nabídky pro aplikaci, ve které jste, a její okna, a jedna pro systém, když nabídka Omarchy není na liště | `omarchy plugin enable omarchy.menu-bar` |
| Titulek obrazovky | Verze Omarchy a volná paměť | `omarchy plugin enable omarchy.screen-title` |

Seznam oken a pruh nabídek také přinášejí zpět minimalizovaná okna. Bez obou se vypnutý dock objeví, zatímco je okno minimalizované.

Nabídka Omarchy může vedle svého loga nést slovo, například Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrytí lišty

`Super + Shift + Space` lištu vypne a zase zapne. Panely a klávesové zkratky dál fungují, jen získáte zpět pixely. Je to také v nabídce pod _Appearance > Menu Bar > Hide_.

## Konfigurační soubor

Vše je uložené v `~/.config/omarchy/shell.json` pod klíčem `bar`. Tady je zkrácená verze:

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

Každý widget je jedna položka v jednom z pěti polí layoutu a jeho nastavení sedí přímo v té položce. Neexistuje samostatný soubor nastavení a žádný podobjekt `config`. Hodinový `format`, `formatAlt` (na co přepíná kliknutí pravým tlačítkem) a `verticalFormat` všechny žijí přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed lišty: všechno v něm je vystředěné na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí z obou stran boxu, což je způsob, jak hodiny zůstávají přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Dejte do `center` víc než jeden widget a budou vystředěné dohromady; nechte ho prázdný a `centerBegin` a `centerEnd` se setkají uprostřed lišty.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máte vlastní `shell.json`, počítá se ten váš**. Dokud si nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. V okamžiku, kdy přetáhnete widget, spustíte `omarchy bar` nebo soubor sami upravíte, vlastníte ho vy. Omarchy do vašeho souboru neslučuje své výchozí hodnoty, takže nové výchozí widgety v budoucích vydáních Omarchy se na vaší liště neobjeví automaticky. `omarchy bar defaults` vrátí dodávané rozložení, kdykoli budete chtít čistý štít.

Tentýž soubor také obsahuje vaše časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`. Viz [nečinnost](16-toggles-idle-screensaver.md#idle).
