# Horní lišta

Pruh podél horního okraje obrazovky je horní lišta. Ukazuje vaše pracovní plochy, hodiny a stav zvuku, sítě, baterie a všeho ostatního a každá ikona na ní otevře panel, kde tyto věci změníte. Je to jediný kus pracovní plochy, který je pořád na obrazovce, takže stojí za to vědět, co všechny ty malé glyfy dělají.

Horní lišta je součástí shellu Omarchy, jediného programu, který kreslí také menu, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Proto dokonale ladí se vším ostatním a proto se panel otevře okamžitě, místo aby spouštěl novou aplikaci.

## Co na ní je ve výchozím stavu

Horní lišta má tři části:

- **Vlevo:** logo Omarchy (které otevře menu Omarchy) a indikátory pracovních ploch.
- **Uprostřed:** stavové [indikátory](#indicators), hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy.
- **Vpravo:** systémová lišta (ikony z běžících aplikací), rozložení klávesnice, agenti, bluetooth, zvuk, síť, displej a napájení.

![Levá část horní lišty: logo Omarchy a čísla pracovních ploch](images/top-bar-left.webp)
![Střed horní lišty: stavové indikátory, hodiny, světové hodiny a počasí](images/top-bar-center.webp)

![Pravá část horní lišty: systémová lišta, potom agenti, bluetooth, zvuk, displej, síť a napájení](images/top-bar-right.webp)

Pár z nich se ukáže jen tehdy, když mají co říct:

- Rozložení klávesnice se objeví jen tehdy, pokud jste nastavili víc než jedno rozložení nebo metodu vstupu.
- Odznak aktualizace se objeví jen tehdy, když čeká aktualizace Omarchy.
- Napravo se objeví widget kamery, zatímco používáte webkameru, s hodnotami gamma, kontrastu a sytosti pro její obraz.
- Napravo se objeví widget Shure MV7+, zatímco je tento mikrofon zapojený.

## Klikání okolo

Téměř každý widget něco dělá při kliknutí levým, pravým a prostředním tlačítkem a několik jich reaguje na rolování. Tohle je část, která lidem uniká: pod pravým a prostředním tlačítkem se skrývá spousta dobrých věcí.

| Widget | Levé tlačítko | Pravé tlačítko | Prostřední / rolování |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovní plochy | Přepnout na tu pracovní plochu na tomto monitoru | — | Rolování: další/předchozí pracovní plocha |
| Hodiny | Vyskakovací kalendář | Přepínat formát popisku | Prostřední: výběr časového pásma |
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
| Systémová lišta | Najetím odkryjete zásuvku | Pravé tlačítko na šipce pro správu | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v té tabulce máte na horní liště hned po instalaci. Widget médií (co právě hraje, s posouvající se skladbou a interpretem) a widget mikrofonu jsou oba vestavěné, ale ve výchozím stavu vypnuté. Přidejte si je, pokud je chcete, jak je popsáno v části o [přeskupení lišty](#rearranging-the-bar).

## Panely

Kliknutím na ikonu na horní liště otevřete panel, což je pořádné vyskakovací okno s posuvníky, seznamy a ovládáním z klávesnice, a ne tooltip. Každý má také klávesovou zkratku, takže nikdy nemusíte mířit na 16pixelový glyf:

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

Panely nejsou jen údaje ke čtení. Právě v nich tu věc skutečně uděláte:

- **Zvuk** má hlavní posuvník hlasitosti, výběr výstupního zařízení a mixér pro jednotlivé aplikace, takže můžete ztišit tu jednu kartu prohlížeče, aniž byste sahali na všechno ostatní.
- **Síť** vyhledává Wi-Fi, ukazuje sílu signálu, připojuje se a umožňuje vám vybrat poskytovatele DNS.
- **Bluetooth** uvádí vaše zařízení s připojením/odpojením a úrovněmi baterie. Párování nového zařízení je popsáno v části [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájení** ukazuje nabití, velikost a zdraví vaší baterie a kolik baterie spotřeboval poslední spánek. Zobrazuje graf posledních 24 hodin úrovně baterie a času na napájení (najetím na hodinu uvidíte, co spotřebovala) spolu s časem zapnuté obrazovky. Také omezuje nabíjení, aby šetřilo baterii (s jednorázovým dobitím na 100 % pro případ, když cestujete), a přepíná profily napájení (pamatuje si zvláštní volbu pro baterii a pro AC).
- **Displej** ukazuje jeden displej po druhém, s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. Při víc než jedné obrazovce mapa dole ukazuje všechny v jejich relativních velikostech: přetažením jednoho vedle druhého je uspořádáte, kliknutím pravým tlačítkem na jeden ho otočíte, nebo přepnete celé uspořádání mezi Extend a Mirror. Další informace viz [monitory](34-monitors.md).
- **Hodiny** otevřou měsíční mřížku s čísly týdnů podle ISO a krokováním po měsících.
- **Světové hodiny** udržují řádek pro každé město, s jeho počasím a tím, jak jeho den probíhá. Vyhledávání nachází i městečka stejně jako časová pásma, takže Fort Lauderdale je Fort Lauderdale a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste. Vyberete-li někde v jiném časovém pásmu, systémové hodiny se tam přesunou taky, což se hodí, když cestujete. Najetím na město a kliknutím na tlačítko osoby řeknete, kdo tam žije: prostá jména, nebo `@` GitHub handles, abyste s sebou vzali i jejich tváře.

Každý panel přijímá i klávesnici stejně jako myš: šipky se pohybují, `Return` aktivuje, `Tab` přejde na sousední panel a `Esc` zavře.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé části a přeskakuje systémovou lištu, protože nemá vlastní panel. Číslo tedy odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Další dva widgety se na horní liště objeví až poté, co nainstalujete odpovídající službu z _Instalace > Služba_, a oba dělají víc než jen hlásí stav. Samotné služby viz [komerční aplikace a služby](22-commercial-apps-services.md).

Panel **Tailscale** připojuje a odpojuje váš tailnet (soukromou síť, kterou Tailscale z vašich zařízení vytváří), přepíná mezi účty a vybírá výstupní uzel, zařízení, přes které váš internetový provoz odchází (v tom seznamu se objeví jak vaše vlastní zařízení, tak oblasti Mullvad).

Prochází také vaše zařízení. Když je jedno vybrané, `s` mu pošle soubory přes Taildrop, přenos souborů v Tailscale, což je nejrychlejší způsob, jak přesunout soubor do telefonu nebo jiného laptopu. `c` zkopíruje IP adresu zařízení, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku zařízení je také tlačítko pro odeslání, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`. Další informace viz [sítě](36-networking.md).

Panel **Dropbox** řeší přihlášení, ukazuje, kolik úložiště jste využili, a uvádí nedávno synchronizované soubory.

Odebráním kterékoli služby se její widget z horní lišty zase sundá.

## Zvuk a Bluetooth

Dva panely pokrývají všechno o tom, co slyšíte a co slyší vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba se také otevírají ze svých ikon na horní liště.

### Připojování sluchátek, reproduktorů, myší a klávesnic přes Bluetooth

1. Přepněte zařízení do režimu párování. To je obvykle dlouhé stisknutí jeho tlačítka napájení nebo Bluetooth, dokud nezačne blikat kontrolka.
2. Otevřete panel Bluetooth pomocí `Super + Ctrl + B`. Jakmile se otevře, začne vyhledávat. Pokud je Bluetooth vypnuté, nejprve ho v panelu zapněte.
3. Najděte zařízení v části _DOSTUPNÉ_ a stiskněte _Spárovat_.

To je vše. Zařízení se přesune nahoru do části _PŘIPOJENO_ a od té doby se samo znovu připojí, když je zapnuté poblíž. Zatímco je pryč, zůstává v panelu v části _SPÁROVÁNO_, kde ho můžete ručně _Připojit_, _Odpojit_ nebo ho _Zapomenout_, abyste začali znovu.

Pokud po připojení sluchátek zvuk dál vychází z laptopu, vyberte je jako výstup v panelu Zvuk.

### Výběr, odkud zvuk vychází a kam jde

Panel Zvuk má tři části:

- _VÝSTUP_ má hlasitost a každé místo, kam zvuk může jít: reproduktory laptopu, sluchátka, monitor přes HDMI, reproduktor Bluetooth. Kliknutím na jedno tam pošlete všechno, včetně toho, co už hraje.
- _VSTUP_ dělá totéž pro mikrofony.
- _ZDROJE_ uvádí každou aplikaci, která právě vydává zvuk, s vlastní hlasitostí, takže můžete ztišit jednu kartu prohlížeče nebo hru, aniž byste sahali na zbytek. Objeví se jen tehdy, když něco hraje.

Na klávesnici klávesy hlasitosti a ztlumení dělají, co byste čekali, a `Alt` spolu se zvýšením nebo snížením hlasitosti se pohybuje v jemnějších krocích. `Shift + Mute` přeskočí na další výstup, což je rychlý způsob, jak přepínat mezi reproduktory a sluchátky. Klávesa ztlumení mikrofonu ztlumí mikrofon.

### Z terminálu

| Příkaz | Co dělá |
| --- | --- |
| `omarchy bluetooth status` | Zda je Bluetooth zapnuté a co je připojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamatované i po restartech |
| `omarchy bluetooth scan` | Hledat zařízení v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovat, důvěřovat a připojit zařízení, podle názvu nebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Totéž jako tlačítka v panelu |
| `omarchy audio output switch` | Přeskočit na další výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitost, nebo `+1` a `-1` pro jemné kroky |
| `omarchy audio input mute` | Ztlumit nebo zrušit ztlumení mikrofonu |

Pokud zvuk nebo Bluetooth přestane úplně fungovat, viz [řešení potíží](50-troubleshooting.md).

## Indikátory

Malý shluk uprostřed je widget indikátorů. Jsou to stavové glyfy pro režimy, které jste zapnuli: nerušit, noční světlo, zařazená [připomínka](13-reminders.md), aktivní nahrávání obrazovky a zůstat vzhůru, plus červená varování, zatímco je zapnuté sudo bez hesla nebo [přihlášení bez hesla](49-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak zůstávají stranou. Najedete-li těsně vedle nich, kde by seděly ty neaktivní, ty se objeví ztlumené, takže na jeden můžete kliknout a zapnout ho, aniž byste znali jeho klávesovou zkratku. Kliknutím na aktivní ho zase vypnete. Jeden další je pouze stavový: vzdálená relace se rozsvítí červeně, zatímco je k tomuto počítači někdo připojený přes gliff. Samotné režimy jsou popsány v části [přepínače](16-toggles-idle-screensaver.md).

Pokud byste raději, aby byly vždy viditelné, nastavte `alwaysShow` na `true` na položce `omarchy.indicators` v [konfiguračním souboru](#the-config-file). A pokud vám záleží jen na některých z nich, uveďte ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Můžete mít víc než jeden widget indikátorů, takže různé části mohou ukazovat různé podmnožiny.

## Přeskupení lišty

Nemusíte otevírat konfigurační soubor, abyste věci přesunuli. Uděláte to myší:

- **Přesunutí lišty.** Chyťte prázdné místo na liště okolo středu a přetáhněte ho k jinému okraji obrazovky a lišta se tam přesune. Funguje vlevo, vpravo, nahoře i dole a každý widget se přizpůsobí (svislé lišty se vrátí ke kompaktním formám pouze s ikonami). Kliknutí a podržení spustí stejné přetažení.
- **Změna jejího pozadí.** Dvojitým kliknutím levým tlačítkem na stejné prázdné místo přepínáte pozadí lišty z průhledného na skelné a na neprůhledné.
- **Přesunutí widgetu.** Přetažením libovolného widgetu ho přeřadíte nebo ho hodíte do jiné části. Ostatní widgety se rozestoupí, aby udělaly místo tam, kde dopadne.

Střed lišty je box: cokoli v něm je, zůstává vystředěné jako jedna skupina a widgety po jeho stranách visí na jeho okrajích. Zatímco widget přetahujete, box se ukazuje jako obrys, nebo jako čára přes lištu, když je prázdný, a můžete pustit dovnitř něj nebo vedle něj. Když by puštění dopadlo do boxu, box se zvětší, aby widget přijal.

Widget, který chcete mít po ruce, ale ne vždy na očích, může jít do zásuvky systémové lišty: přetáhněte ho na systémovou lištu a zásuvka se otevře, aby ho přijala. Sedí tam za ikonami aplikací, objeví se vždy, když se objeví zásuvka, a nechává svou zásuvku otevřenou, zatímco je jeho panel nahoře. Přetažením zpět na lištu ho vrátíte.

Pokud si raději vybíráte z menu, _Vzhled > Lišta menu_ má polohu a _Pozadí_ vybírá, jak se lišta kreslí: _Neprůhledné_, _Skelné_ (průhledné, s tím, co je za ním, rozmazaným), nebo _Průhledné_.

Tytéž věci mají příkazy, což je to, co chcete pro nastavení [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Chcete-li widget zcela přidat nebo odebrat, použijte příkazy pluginů. `omarchy plugin list` vytiskne každý widget, který shell zná, s jeho id, a pak:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrytí lišty

`Super + Shift + Space` lištu vypne a zase zapne. Panely a klávesové zkratky dál fungují, jen získáte zpět pixely. Je to také v menu pod _Vzhled > Lišta menu > Skrýt_.

## Konfigurační soubor

Vše je uloženo v `~/.config/omarchy/shell.json`, pod klíčem `bar`. Tady je ořezaná verze:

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

Každý widget je jedna položka v jednom z pěti polí rozložení a jeho nastavení sedí přímo na té položce. Neexistuje žádný samostatný soubor nastavení a žádný podobjekt `config`. Hodinové `format`, `formatAlt` (na co přepíná kliknutí pravým tlačítkem) a `verticalFormat` všechny žijí přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed lišty: všechno v něm je vystředěno na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí na obou stranách boxu, což je způsob, jak hodiny zůstávají přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Dejte do `center` víc než jeden widget a budou vystředěny společně; nechte ho prázdný a `centerBegin` a `centerEnd` se potkají uprostřed lišty.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máte vlastní `shell.json`, je to ten, který se počítá**. Dokud si nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. V okamžiku, kdy přetáhnete widget, spustíte `omarchy bar` nebo soubor sami upravíte, je váš. Omarchy neslučuje své výchozí hodnoty do vašeho souboru, takže nové výchozí widgety v budoucích vydáních Omarchy se na vaší liště automaticky neobjeví. `omarchy bar defaults` vrátí dodávané rozložení, kdykoli budete chtít čistý štít.

Tentýž soubor také obsahuje vaše časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`. Viz [nečinnost](16-toggles-idle-screensaver.md#idle).
