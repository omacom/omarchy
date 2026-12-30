# Horní lišta

Pruh podél horního okraje obrazovky je horní lišta. Ukazuje tvé pracovní plochy, hodiny a stav zvuku, sítě, baterie a ostatního, a každá ikona na ní otevře panel, kde tyhle věci měníš. Je to jediná část plochy, která je pořád na obrazovce, takže se vyplatí vědět, co všechny ty malé glyfy dělají.

Horní lišta je součástí Omarchy shell, jediného programu, který kreslí i menu, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Proto dokonale ladí se vším ostatním a proto se panel otevře okamžitě, místo aby spouštěl novou aplikaci.

## Co na ní ve výchozím stavu je

Horní lišta má tři části:

- **Vlevo:** logo Omarchy (které otevře menu Omarchy) a indikátory pracovních ploch.
- **Uprostřed:** stavové [indikátory](#indicators), hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy.
- **Vpravo:** systémový zásobník (ikony běžících aplikací), rozložení klávesnice, agenti, bluetooth, zvuk, síť, displej a napájení.

![Levá část horní lišty: logo Omarchy a čísla pracovních ploch](images/top-bar-left.webp)
![Střed horní lišty: stavové indikátory, hodiny, světové hodiny a počasí](images/top-bar-center.webp)

![Pravá část horní lišty: zásobník, pak agenti, bluetooth, zvuk, displej, síť a napájení](images/top-bar-right.webp)

Některé z nich se objeví, jen když mají co říct:

- Rozložení klávesnice se objeví, jen když máš nastavené víc než jedno rozložení nebo metodu vstupu.
- Odznak aktualizace se objeví, jen když čeká aktualizace Omarchy.
- Vpravo se objeví widget kamery, zatímco je tvoje webkamera v použití, s nastaveními gamma, kontrastu a sytosti jejího obrazu.
- Vpravo se objeví widget Shure MV7+, zatímco je ten mikrofon připojený.

## Klikání

Téměř každý widget něco dělá při kliknutí levým, pravým a středním tlačítkem a několik jich reaguje na posouvání. Tohle je část, která lidem uniká: pravé a střední tlačítko jsou místa, kde se skrývá spousta dobrých věcí.

| Widget | Levé | Pravé | Střední / posouvání |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovní plochy | Přepnout na tu pracovní plochu na tomto monitoru | — | Posouvání: další/předchozí pracovní plocha |
| Hodiny | Vyskakovací kalendář | Přepínat formát popisku | Střední: volba časového pásma |
| Světové hodiny | Panel světových hodin | Obnovit | Střední: obnovit |
| Počasí | Vyskakovací předpověď | Celé počasí jako oznámení | Střední: obnovit |
| Zvuk | Panel zvuku | Ztlumit | Střední: panel · posouvání: hlasitost |
| Mikrofon | Ztlumit mikrofon | — | Střední: panel zvuku · posouvání: vstupní hlasitost |
| Síť | Panel sítě | — | — |
| Bluetooth | Panel Bluetooth | Přepnout rádio | — |
| Displej | Panel displeje | — | Posouvání: jas |
| Napájení | Panel napájení | Přepnout procento baterie | — |
| Média | Přehrát/pozastavit | Vyskakovací okno s obalem alba | Střední: další · posouvání: předchozí/další |
| Agenti | Panel agentů | Spustit tvého agenta | Střední: obnovit využití |
| Zásobník | Najetím odhalit šuplík | Pravým tlačítkem na šipku spravovat | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v té tabulce je na tvé horní liště hned po instalaci. Widget médií (co právě hraje, s posouvající se skladbou a interpretem) a widget mikrofonu jsou oba vestavěné, ale ve výchozím stavu vypnuté. Přidej si je, jestli je chceš, jak je popsáno v části [přeskupování lišty](#rearranging-the-bar).

## Panely

Kliknutí na ikonu na horní liště otevře panel, což je pořádné vyskakovací okno s posuvníky, seznamy a ovládáním z klávesnice, a ne jen popisek. Každý má taky klávesovou zkratku, takže nikdy nemusíš mířit na 16pixelový glyf:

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

Bluetooth, Zvuk, Displej a Napájení jsou taky v menu Omarchy pod _Nastavení > Hardware_ a Wi-Fi pod _Nastavení > Síť_, každý tak dlouho, dokud je jeho ikona na liště.

Panely nejsou jen ukazatele. Jsou to místa, kde tu věc skutečně uděláš:

- **Zvuk** má hlavní posuvník hlasitosti, volbu výstupního zařízení a mixér pro jednotlivé aplikace, takže můžeš ztlumit právě tu jednu kartu prohlížeče, aniž bys sahal na všechno ostatní.
- **Síť** hledá Wi-Fi, ukazuje sílu signálu, připojuje a umožňuje vybrat poskytovatele DNS.
- **Bluetooth** vypisuje tvá zařízení s připojením/odpojením a úrovněmi baterie. Párování nového je popsáno v části [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájení** ukazuje nabití, velikost a zdraví tvé baterie a kolik baterie spotřeboval poslední spánek. Zaznamenává do grafu posledních 24 hodin úrovně baterie a doby na napájení (najeď na hodinu a uvidíš, co spotřebovala) spolu s dobou zapnuté obrazovky. Taky omezuje nabíjení, aby šetřilo baterii (s jednorázovým dobitím na 100 % pro chvíle, kdy cestuješ), a přepíná profily napájení (pamatuje si zvláštní volbu pro baterii a AC).
- **Displej** ukazuje jeden displej po druhém, s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. S více než jednou obrazovkou ukazuje mapa pod tím všechny v jejich relativních velikostech: přetáhni jednu vedle druhé a uspořádáš je, pravým tlačítkem na jednu ji otočíš, nebo přepneš celé uspořádání mezi Rozšířit a Zrcadlit. Další informace najdeš v části [monitory](34-monitors.md).
- **Hodiny** otevřou měsíční mřížku s čísly týdnů podle ISO a přepínáním měsíců.
- **Světové hodiny** drží řádek pro každé město, s jeho počasím a tím, jak mu ubíhá den. Vyhledávání najde městečka stejně jako časová pásma, takže Fort Lauderdale je Fort Lauderdale a ne New York. Pokud řádek nahoře uvádí špatné město, klikni na něj a řekni, kde jsi. Vyber někde jinde v jiném časovém pásmu a systémové hodiny se tam přesunou taky, což se hodí, když cestuješ. Najeď na město a klikni na tlačítko s osobou, abys řekl, kdo tam žije: prostá jména, nebo uživatelská jména na GitHubu s `@`, aby se přidaly i jejich tváře.

Každý panel přijímá klávesnici stejně jako myš: šipky se pohybují, `Return` aktivuje, `Tab` přejde na sousední panel a `Esc` zavře.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé části a přeskakuje zásobník, protože ten nemá vlastní panel. Číslo tedy odpovídá ikoně, na kterou bys ukázal.

### Tailscale a Dropbox

Další dva widgety se na horní liště objeví, až když si nainstaluješ odpovídající službu z _Instalovat > Služba_, a oba dělají víc než jen hlásí stav. Samotné služby najdeš v části [komerční aplikace a služby](22-commercial-apps-services.md).

Panel **Tailscale** připojuje a odpojuje tvůj tailnet (soukromou síť, kterou Tailscale z tvých zařízení vytváří), přepíná mezi účty a vybírá výstupní uzel, zařízení, přes které tvůj internetový provoz odchází (v tom seznamu se objeví tvoje vlastní zařízení i regiony Mullvad).

Umožňuje taky procházet tvá zařízení. Když je jedno vybrané, `s` mu pošle soubory přes Taildrop, přenos souborů od Tailscale, což je nejrychlejší způsob, jak přesunout soubor do telefonu nebo jiného laptopu. `c` zkopíruje IP zařízení, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku zařízení je taky tlačítko pro odeslání, jestli radši klikáš. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`. Další informace najdeš v části [sítě](36-networking.md).

Panel **Dropbox** se stará o přihlášení, ukazuje, kolik úložiště jsi využil, a vypisuje nedávno synchronizované soubory.

Odstranění kterékoli služby stáhne její widget zpět z horní lišty.

## Zvuk a Bluetooth

Dva panely pokrývají všechno o tom, co slyšíš a co slyší tebe: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba se taky otevřou z jejich ikon na horní liště.

### Připojení Bluetooth sluchátek, reproduktorů, myší a klávesnic

1. Přepni zařízení do režimu párování. To je obvykle dlouhé stisknutí jeho tlačítka napájení nebo Bluetooth, dokud nezačne blikat kontrolka.
2. Otevři panel Bluetooth pomocí `Super + Ctrl + B`. Jakmile se otevře, začne hledat. Pokud je Bluetooth vypnuté, nejdřív ho v panelu zapni.
3. Najdi zařízení pod _DOSTUPNÉ_ a stiskni _Spárovat_.

To je všechno. Zařízení se přesune nahoru do _PŘIPOJENO_ a od té chvíle se samo znovu připojí, kdykoli je zapnuté poblíž. Zatímco je pryč, zůstává v panelu pod _SPÁROVANÉ_, kde ho můžeš ručně _Připojit_, _Odpojit_ nebo _Zapomenout_ a začít znovu.

Pokud zvuk po připojení sluchátek dál vychází z laptopu, vyber je jako výstup v panelu Zvuk.

### Výběr, odkud zvuk vychází a kam vstupuje

Panel Zvuk má tři části:

- _VÝSTUP_ má hlasitost a každé místo, kam může zvuk jít: reproduktory laptopu, sluchátka, monitor přes HDMI, Bluetooth reproduktor. Klikni na jedno a pošli všechno tam, včetně toho, co už hraje. AirPods s potlačením hluku tu taky ukazují svou baterii a tři režimy poslechu: _Noiseless_ svět odstíní, _Adaptive_ se mu přizpůsobí a _Transparent_ ho pustí dovnitř.
- _VSTUP_ dělá totéž pro mikrofony.
- _ZDROJE_ vypisuje každou aplikaci, která právě vydává zvuk, s její vlastní hlasitostí, takže můžeš ztlumit jednu kartu prohlížeče nebo hru, aniž bys sahal na zbytek. Objeví se, jen když něco hraje.

Na klávesnici dělají klávesy hlasitosti a ztlumení to, co čekáš, a `Alt` se zvýšením nebo snížením hlasitosti se pohybuje v jemnějších krocích. `Shift + Mute` přeskočí na další výstup, což je rychlý způsob, jak přepnout mezi reproduktory a sluchátky. Klávesa ztlumení mikrofonu mikrofon ztlumí.

### Z terminálu

| Příkaz | Co dělá |
| --- | --- |
| `omarchy bluetooth status` | Zda je Bluetooth zapnuté a co je připojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamatované i po restartu |
| `omarchy bluetooth scan` | Hledat zařízení v okolí |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovat, důvěřovat a připojit zařízení podle názvu nebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Totéž co tlačítka v panelu |
| `omarchy audio output switch` | Přeskočit na další výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitost, nebo `+1` a `-1` pro jemné kroky |
| `omarchy audio input mute` | Ztlumit nebo zrušit ztlumení mikrofonu |

Pokud zvuk nebo Bluetooth přestanou fungovat úplně, podívej se do části [řešení potíží](50-troubleshooting.md).

## Indikátory

Malý shluk uprostřed je widget indikátorů. To jsou stavové glyfy pro režimy, které jsi zapnul: nerušit, noční světlo, zařazená [připomínka](13-reminders.md), aktivní nahrávání obrazovky a zůstat vzhůru, plus varování, ve většině témat červená, zatímco je zapnuté sudo bez hesla nebo [přihlášení bez hesla](49-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak se drží stranou. Najeď těsně vedle nich, kde by seděly neaktivní, a ty se tlumeně objeví, takže na jeden můžeš kliknout a zapnout ho, aniž bys znal jeho klávesovou zkratku. Kliknutí na aktivní ho zase vypne. Ještě jeden je pouze stavový: vzdálená relace se rozsvítí červeně, zatímco je někdo připojený k tomuto zařízení přes gliff. Samotné režimy jsou popsány v části [přepínače](16-toggles-idle-screensaver.md).

Zatímco [Omarchy Dictation](15-text-extraction-dictation.md) poslouchá, objeví se na liště mikrofon. Klikni na něj, abys zastavil nahrávání a vložil text.

Pokud bys radši, aby byly pořád viditelné, nastav `alwaysShow` na `true` u položky `omarchy.indicators` v [konfiguračním souboru](#the-config-file). A pokud tě zajímají jen některé z nich, vypiš ty, které chceš, v `items`: `["Dnd", "Reminder", "NightLight"]`. Widgetů indikátorů můžeš mít víc než jeden, takže různé části můžou ukazovat různé podmnožiny.

## Přeskupování lišty

Abys věci přesunul, nemusíš otevírat konfigurační soubor. Děláš to myší:

- **Přesunout lištu.** Chytni prázdné místo na liště kolem středu a přetáhni ho k jinému okraji obrazovky a lišta se tam přesune. Vlevo, vpravo, nahoře nebo dole to všechno funguje a každý widget se přizpůsobí (svislé lišty přejdou na kompaktní formy jen s ikonami). Kliknutí a podržení spustí stejné přetažení.
- **Změnit její pozadí.** Dvojitě klikni levým tlačítkem na totéž prázdné místo a cyklicky přepínej pozadí lišty z průhledného na skleněné a na neprůhledné.
- **Přesunout widget.** Přetáhni kterýkoli widget, abys změnil jeho pořadí nebo ho hodil do jiné části. Ostatní widgety se rozestoupí, aby udělaly místo tam, kde přistane.

Střed lišty je box: cokoli je v něm, zůstává vycentrované jako jedna skupina, a widgety po jeho stranách visí na jeho okrajích. Zatímco widget přetahuješ, box se ukáže jako obrys, nebo jako čára přes lištu, když je prázdný, a můžeš pustit do něj nebo vedle něj. Když by puštění přistálo v boxu, box se zvětší, aby widget přijal.

Widget, který chceš mít po ruce, ale ne pořád na očích, může jít do šuplíku zásobníku: přetáhni ho na zásobník a šuplík se otevře, aby ho přijal. Sedí tam za ikonami aplikací, objeví se, kdykoli se objeví šuplík, a drží svůj šuplík otevřený, zatímco je jeho panel nahoře. Přetáhni ho zpět na lištu, abys ho vrátil.

Pokud si radši vybíráš z menu, _Vzhled > Horní lišta_ má pozici a _Pozadí_ vybírá, jak se lišta kreslí: _Neprůhledné_, _Skleněné_ (průhledné, s rozostřeným tím, co je za ním), nebo _Průhledné_.

Tytéž věci mají příkazy, což je to, co chceš pro nastavení [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Chceš-li widget přidat nebo odebrat úplně, použij příkazy pluginů. `omarchy plugin list` vypíše každý widget, který shell zná, s jeho id, a pak:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Hlavní panel nebo lišta nabídek

Další tři widgety jsou vestavěné a ve výchozím stavu vypnuté, pro lištu, která funguje jako ta na počítači, ze kterého jsi přišel. Zobrazují se na liště podél horního nebo dolního okraje.

| Widget | Co to je | Jak ho zapnout |
| --- | --- | --- |
| Seznam oken | Okna pracovní plochy podle ikony a názvu. Klikni na jedno, abys ho zaměřil, nebo abys minimalizoval to, ve kterém jsi; kliknutí středním tlačítkem ho zavře | `omarchy plugin enable omarchy.window-list` |
| Lišta nabídek | Nabídky pro aplikaci, ve které jsi, a její okna, a jedna pro systém, když menu Omarchy není na liště | `omarchy plugin enable omarchy.menu-bar` |
| Titulek obrazovky | Verze Omarchy a volná paměť | `omarchy plugin enable omarchy.screen-title` |

Seznam oken a lišta nabídek taky vrací minimalizovaná okna zpět. Bez obou se dock, který je vypnutý, objeví, zatímco je okno minimalizované.

Menu Omarchy může nést slovo vedle svého loga, například Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menu se otevře uprostřed obrazovky. Aby se místo toho otevíralo u svého tlačítka, jako to dělá nabídka Start:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Skrytí lišty

`Super + Shift + Space` lištu vypne a zase zapne. Panely a klávesové zkratky dál fungují, jen dostaneš zpět pixely. Je to taky v menu pod _Vzhled > Horní lišta > Skrýt_.

## Konfigurační soubor

Všechno je uložené v `~/.config/omarchy/shell.json`, pod klíčem `bar`. Tady je ořezaná verze:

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

Každý widget je jedna položka v jednom z pěti polí rozložení a jeho nastavení sedí přímo na té položce. Není žádný samostatný soubor nastavení a žádný podobjekt `config`. `format`, `formatAlt` (to, na co přepne pravé tlačítko) a `verticalFormat` hodin žijí přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed lišty: všechno v něm je vycentrované na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí po obou stranách boxu, což je způsob, jak hodiny zůstávají přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Dej do `center` víc než jeden widget a budou vycentrované spolu; nech ho prázdný a `centerBegin` a `centerEnd` se potkají uprostřed lišty.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máš vlastní `shell.json`, počítá se ten tvůj**. Dokud si nic nepřizpůsobíš, shell čte výchozí soubor Omarchy. Jakmile widget přetáhneš, spustíš `omarchy bar` nebo soubor upravíš sám, je tvůj. Omarchy neslučuje své výchozí hodnoty do tvého souboru, takže nové výchozí widgety v budoucích vydáních Omarchy se na tvé liště neobjeví automaticky. `omarchy bar defaults` vrátí dodávané rozložení zpět, kdykoli chceš čistý začátek.

Týž soubor taky drží tvá časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`. Podívej se na [nečinnost](16-toggles-idle-screensaver.md#idle).
