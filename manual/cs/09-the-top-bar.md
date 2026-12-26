# Horní lišta

Pruh podél horního okraje vaší obrazovky je horní lišta. Zobrazuje vaše pracovní plochy, hodiny a stav zvuku, sítě, baterie a všeho ostatního a každá ikona na ní otevírá panel, kde tyto věci měníte. Je to jediná část plochy, která je pořád na obrazovce, takže stojí za to vědět, co všechny ty malé glyfy dělají.

Horní lišta je součástí shellu Omarchy, jediného programu, který kreslí také menu, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Proto dokonale ladí se vším ostatním a panel se otevře okamžitě, místo aby se spouštěla nová aplikace.

## Co je na ní ve výchozím stavu

Horní lišta má tři sekce:

- **Vlevo:** logo Omarchy (které otevírá menu Omarchy) a indikátory pracovních ploch.
- **Uprostřed:** stavové [indikátory](#indicators), hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy.
- **Vpravo:** systémová oznamovací oblast (ikony z běžících aplikací), rozložení klávesnice, agenti, bluetooth, zvuk, síť, displej a napájení.

![Levá část horní lišty: logo Omarchy a čísla pracovních ploch](images/top-bar-left.webp)
![Střed horní lišty: stavové indikátory, hodiny, světové hodiny a počasí](images/top-bar-center.webp)

![Pravá část horní lišty: oznamovací oblast, potom agenti, bluetooth, zvuk, displej, síť a napájení](images/top-bar-right.webp)

Několik z nich se objeví jen tehdy, když mají co říct:

- Rozložení klávesnice se objeví pouze tehdy, pokud jste nakonfigurovali více než jedno rozložení nebo metodu vstupu.
- Odznak aktualizace se objeví pouze tehdy, když čeká aktualizace Omarchy.
- Widget kamery se objeví vpravo, zatímco se používá vaše webkamera, s gamou, kontrastem a sytostí jejího obrazu.
- Widget Shure MV7+ se objeví vpravo, zatímco je zapojený tento mikrofon.

## Klikání sem a tam

Téměř každý widget dělá něco při kliknutí levým, pravým a prostředním tlačítkem a několik jich reaguje na rolování. Tuhle část lidé přehlížejí: právě pod pravým a prostředním tlačítkem se skrývá spousta těch dobrých věcí.

| Widget | Levé | Pravé | Prostřední / rolování |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovní plochy | Zaměřit danou pracovní plochu na tomto monitoru | — | Rolování: další/předchozí pracovní plocha |
| Hodiny | Vyskakovací kalendář | Cyklicky přepnout formát popisku | Prostřední: výběr časového pásma |
| Světové hodiny | Panel světových hodin | Obnovit | Prostřední: obnovit |
| Počasí | Vyskakovací předpověď | Úplné počasí jako oznámení | Prostřední: obnovit |
| Zvuk | Panel zvuku | Ztlumit | Prostřední: panel · rolování: hlasitost |
| Mikrofon | Ztlumit mikrofon | — | Prostřední: panel zvuku · rolování: vstupní hlasitost |
| Síť | Panel sítě | — | — |
| Bluetooth | Panel Bluetooth | Zapnout/vypnout rádio | — |
| Displej | Panel displeje | — | Rolování: jas |
| Napájení | Panel napájení | Přepnout procenta baterie | — |
| Média | Přehrát/pozastavit | Vyskakovací okno s obalem alba | Prostřední: další · rolování: předchozí/další |
| Agenti | Panel agentů | Spustit vašeho agenta | Prostřední: obnovit využití |
| Oznamovací oblast | Přejetím myší odhalíte zásuvku | Pravým tlačítkem na šipku ji spravujete | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v té tabulce máte na horní liště hned po vybalení. Widget médií (co právě hraje, s posouvající se skladbou a interpretem) i widget mikrofonu jsou oba vestavěné, ale ve výchozím stavu vypnuté. Přidejte si je, pokud je chcete, jak je popsáno v části [přeuspořádání lišty](#rearranging-the-bar).

## Panely

Kliknutí na ikonu na horní liště otevře panel, což je pořádné vyskakovací okno s posuvníky, seznamy a navigací pomocí klávesnice, a ne jen tooltip. Každý má také klávesovou zkratku, takže nikdy nemusíte mířit na 16pixelový glyf:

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

Bluetooth, Zvuk, Displej a Napájení jsou také v menu Omarchy pod _Setup > Hardware_ a Wi-Fi pod _Setup > Network_, každý tak dlouho, dokud je jeho ikona na liště.

Panely nejsou jen údaje ke čtení. Právě v nich tu věc skutečně uděláte:

- **Zvuk** má hlavní posuvník hlasitosti, výběr výstupního zařízení a mixáž pro jednotlivé aplikace, takže můžete ztlumit právě tu jednu kartu prohlížeče, aniž byste sahali na všechno ostatní.
- **Síť** vyhledává Wi-Fi, ukazuje sílu signálu, připojuje se a umožňuje vám vybrat poskytovatele DNS.
- **Bluetooth** vypisuje vaše zařízení s připojením/odpojením a úrovněmi baterie. Párování nového zařízení je popsáno v části [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájení** ukazuje nabití, velikost a kondici vaší baterie a kolik baterie spotřeboval poslední spánek. Graficky znázorňuje posledních 24 hodin úrovně baterie a času na napájení (najetím myší na hodinu uvidíte, kolik spotřebovala) spolu s časem zapnuté obrazovky. Také omezuje nabíjení, aby šetřilo baterii (s jednorázovým dobitím na 100 % pro případy, kdy cestujete), a přepíná profily napájení (pamatuje si zvlášť volbu pro baterii a pro AC).
- **Displej** ukazuje jeden displej najednou, s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. S více než jednou obrazovkou ukazuje mapa dole všechny v jejich relativních velikostech: přetažením jednoho vedle druhého je uspořádáte, kliknutím pravým tlačítkem jeden otočíte, nebo přepnete celé uspořádání mezi Extend a Mirror. Další informace najdete v části [monitory](34-monitors.md).
- **Hodiny** otevírají měsíční mřížku s čísly týdnů podle ISO a krokováním po měsících.
- **Světové hodiny** drží řádek pro každé město, s jeho počasím a tím, jak mu plyne den. Vyhledávání nachází městečka stejně jako časová pásma, takže Fort Lauderdale je Fort Lauderdale, a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste. Vyberete-li někde v jiném časovém pásmu, systémové hodiny se tam přesunou také, což se hodí, když cestujete. Najeďte na město a klikněte na tlačítko osoby, abyste řekli, kdo tam žije: prostá jména, nebo uživatelská jména `@` GitHub, která s sebou přinesou i jejich obličeje.

Každý panel přijímá klávesnici stejně jako myš: šipky se pohybují, `Return` aktivuje, `Tab` přejde k sousednímu panelu a `Esc` zavírá.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé sekci a přeskakuje oznamovací oblast, protože nemá vlastní panel. Takže číslo odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Další dva widgety se objeví na horní liště teprve tehdy, když nainstalujete odpovídající službu z _Install > Service_, a oba dělají víc než jen hlásí stav. Samotné služby najdete v části [komerční aplikace a služby](22-commercial-apps-services.md).

Panel **Tailscale** připojuje a odpojuje vaši tailnet (soukromou síť, kterou Tailscale vytváří z vašich strojů), přepíná mezi účty a vybírá výstupní uzel, stroj, přes který odchází váš internetový provoz (v tom seznamu se objeví jak vaše vlastní stroje, tak regiony Mullvad).

Také prochází vaše stroje. Když je jeden vybraný, `s` mu posílá soubory přes Taildrop, přenos souborů od Tailscale, což je nejrychlejší způsob, jak přesunout soubor do vašeho telefonu nebo jiného laptopu. `c` zkopíruje IP stroje, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku stroje je také tlačítko pro odeslání, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`. Další informace najdete v části [síťování](36-networking.md).

Panel **Dropbox** zajišťuje přihlášení, ukazuje, kolik úložiště jste využili, a vypisuje nedávno synchronizované soubory.

Odstraněním kterékoli služby se její widget z horní lišty zase odebere.

## Zvuk a Bluetooth

Dva panely pokrývají všechno o tom, co slyšíte a co slyší vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba se také otevírají ze svých ikon na horní liště.

### Připojování sluchátek, reproduktorů, myší a klávesnic Bluetooth

1. Přepněte zařízení do režimu párování. To je obvykle dlouhé stisknutí jeho tlačítka napájení nebo Bluetooth, dokud nezačne blikat kontrolka.
2. Otevřete panel Bluetooth pomocí `Super + Ctrl + B`. Jakmile se otevře, začne vyhledávat. Pokud je Bluetooth vypnuté, nejprve ho v panelu zapněte.
3. Najděte zařízení pod _AVAILABLE_ a stiskněte _Pair_.

To je vše. Zařízení se přesune nahoru do _CONNECTED_ a od té chvíle se samo znovu připojí, kdykoli ho zapnete poblíž. Zatímco je pryč, zůstává v panelu pod _PAIRED_, kde ho můžete ručně _Connect_, _Disconnect_ nebo _Forget_, abyste mohli začít znovu.

Pokud po připojení sluchátek zvuk stále vychází z laptopu, vyberte je jako výstup v panelu Zvuk.

### Výběr, odkud zvuk vychází a kam vstupuje

Panel Zvuk má tři části:

- _OUTPUT_ má hlasitost a každé místo, kam může zvuk jít: reproduktory laptopu, sluchátka, monitor přes HDMI, reproduktor Bluetooth. Kliknutím na jedno tam pošlete všechno, včetně toho, co už hraje. AirPods s potlačením hluku zde také ukazují svou baterii a tři režimy poslechu: _Noiseless_ svět odstíní, _Adaptive_ se mu přizpůsobí a _Transparent_ ho pustí dovnitř.
- _INPUT_ dělá totéž pro mikrofony.
- _SOURCES_ vypisuje každou aplikaci, která právě vydává zvuk, s vlastní hlasitostí, takže můžete ztlumit jednu kartu prohlížeče nebo hru, aniž byste sahali na zbytek. Objeví se jen tehdy, když něco hraje.

Na klávesnici dělají klávesy hlasitosti a ztlumení to, co byste čekali, a `Alt` spolu s hlasitostí nahoru nebo dolů se pohybuje v jemnějších krocích. `Shift + Mute` přeskočí na další výstup, což je rychlý způsob, jak přepínat mezi reproduktory a sluchátky. Klávesa ztlumení mikrofonu mikrofon ztlumí.

### Z terminálu

| Příkaz | Co dělá |
| --- | --- |
| `omarchy bluetooth status` | Zda je Bluetooth zapnuté a co je připojeno |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamatované i po restartech |
| `omarchy bluetooth scan` | Vyhledat zařízení v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovat, důvěřovat a připojit zařízení, podle názvu nebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Totéž jako tlačítka v panelu |
| `omarchy audio output switch` | Přeskočit na další výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitost, nebo `+1` a `-1` pro jemné kroky |
| `omarchy audio input mute` | Ztlumit nebo zrušit ztlumení mikrofonu |

Pokud zvuk nebo Bluetooth přestane úplně fungovat, podívejte se do části [řešení potíží](50-troubleshooting.md).

## Indikátory

Malý shluk uprostřed je widget indikátorů. Jsou to stavové glyfy pro režimy, které jste zapnuli: nerušit, noční světlo, zařazená [připomínka](13-reminders.md), aktivní nahrávání obrazovky a zůstat vzhůru, plus červená varování, zatímco je zapnuté sudo bez hesla nebo [přihlášení bez hesla](49-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak se drží stranou. Najeďte těsně vedle nich, tam, kde by seděly ty neaktivní, a ty se ztlumeně objeví, abyste mohli jeden zapnout kliknutím, aniž byste znali jeho zkratku. Kliknutím na aktivní ho zase vypnete. Ještě jeden je pouze stavový: vzdálená relace se rozsvítí červeně, zatímco je k tomuto stroji někdo připojen přes gliff. Samotné režimy jsou popsány v části [přepínače](16-toggles-idle-screensaver.md).

Pokud byste raději, aby byly vždy viditelné, nastavte `alwaysShow` na `true` u položky `omarchy.indicators` v [konfiguračním souboru](#the-config-file). A pokud vám záleží jen na některých z nich, uveďte ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Widgetů indikátorů můžete mít více než jeden, takže různé sekce mohou zobrazovat různé podmnožiny.

## Přeuspořádání lišty

Nemusíte otevírat konfigurační soubor, abyste věci přesunuli. Děláte to myší:

- **Přesunutí lišty.** Chytněte prázdné místo na liště kolem středu a přetáhněte ho k jinému okraji obrazovky a lišta se tam přesune. Funguje levý, pravý, horní i spodní okraj a každý widget se přizpůsobí (svislé lišty se vracejí ke kompaktním formám pouze s ikonami). Kliknutí a podržení spustí stejné přetažení.
- **Změna jejího pozadí.** Dvojitým kliknutím levým tlačítkem na totéž prázdné místo cyklicky přepínáte pozadí lišty z průhledného na skelné a na neprůhledné.
- **Přesunutí widgetu.** Přetáhněte libovolný widget, abyste ho přeřadili nebo hodili do jiné sekce. Ostatní widgety se rozestoupí, aby udělaly místo tam, kde dopadne.

Střed lišty je krabice: cokoli je v ní, zůstává vycentrované jako jedna skupina a widgety po jejích stranách visí z jejích okrajů. Zatímco widget přetahujete, krabice se ukazuje jako obrys, nebo jako čára přes lištu, když je prázdná, a můžete do ní nebo vedle ní upustit. Když by upuštění dopadlo do krabice, krabice se zvětší, aby widget přijala.

Widget, který chcete mít po ruce, ale ne vždy na očích, může jít do zásuvky oznamovací oblasti: přetáhněte ho na oznamovací oblast a zásuvka se otevře, aby ho přijala. Sedí tam za ikonami aplikací, objeví se, kdykoli se objeví zásuvka, a drží svou zásuvku otevřenou, zatímco je jeho panel nahoře. Přetáhněte ho zpět na lištu, abyste ho vrátili.

Pokud raději vybíráte z menu, _Appearance > Menu Bar_ má polohu a _Background_ vybírá, jak se lišta kreslí: _Opaque_, _Glassy_ (průhledné, s tím, co je za ním, rozostřeným), nebo _Clear_.

Tytéž věci mají příkazy, což je to, co chcete pro nastavení [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Chcete-li widget zcela přidat nebo odebrat, použijte příkazy pluginů. `omarchy plugin list` vypíše každý widget, který shell zná, s jeho id, a potom:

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

Seznam oken a lišta menu také přinášejí minimalizovaná okna zpět, takže s kteroukoli z nich zapnutou můžete dock vypnout a stále minimalizovat.

Menu Omarchy může vedle svého loga nést slovo, například Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrytí lišty

`Super + Shift + Space` lištu vypíná a zase zapíná. Panely a zkratky dál fungují, jen získáte zpět pixely. Je to také v menu pod _Appearance > Menu Bar > Hide_.

## Konfigurační soubor

Vše je uloženo v `~/.config/omarchy/shell.json`, pod klíčem `bar`. Tady je oříznutá verze:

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

Každý widget je jedna položka v jednom z pěti polí rozložení a jeho nastavení sedí přímo na té položce. Neexistuje žádný samostatný soubor nastavení a žádný podobjekt `config`. U hodin `format`, `formatAlt` (na co přepíná kliknutí pravým tlačítkem) a `verticalFormat` všechny žijí přímo tam na `{ "id": "omarchy.clock" }`.

`center` je krabice uprostřed lišty: všechno v ní je vycentrováno na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí po obou stranách krabice, což je způsob, jak hodiny zůstávají přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Dejte do `center` více než jeden widget a budou vycentrovány společně; nechte ho prázdné a `centerBegin` a `centerEnd` se setkají uprostřed lišty.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máte vlastní `shell.json`, je to ten, který se počítá**. Dokud si nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. V okamžiku, kdy přetáhnete widget, spustíte `omarchy bar` nebo soubor sami upravíte, je váš. Omarchy neslučuje své výchozí hodnoty do vašeho souboru, takže nové výchozí widgety v budoucích vydáních Omarchy se na vaší liště automaticky neobjeví. `omarchy bar defaults` vrátí dodávané rozložení, kdykoli budete chtít čistý štít.

Tentýž soubor také drží vaše časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`. Viz [nečinnost](16-toggles-idle-screensaver.md#idle).
