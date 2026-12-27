# Horní lišta

Pruh podél horního okraje vaší obrazovky je horní lišta. Ukazuje vaše pracovní plochy, hodiny a stav zvuku, sítě, baterie a ostatního a každá ikona na ní otevře panel, kde ty věci změníte. Je to jediný kousek plochy, který je pořád na obrazovce, takže stojí za to vědět, co všechny ty malé glyfy dělají.

Horní lišta je součástí shellu Omarchy, jediného programu, který kreslí i menu, oznámení, vyskakovací okna hlasitosti a jasu a zamykací obrazovku. Proto tak dokonale ladí se vším ostatním a proto se panel otevře okamžitě, místo aby spouštěl novou aplikaci.

## Co je na ní ve výchozím nastavení

Horní lišta má tři části:

- **Vlevo:** logo Omarchy (které otevře menu Omarchy) a indikátory pracovních ploch.
- **Uprostřed:** stavové [indikátory](#indicators), hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy.
- **Vpravo:** systémová část (ikony z běžících aplikací), rozložení klávesnice, agenti, bluetooth, zvuk, síť, displej a napájení.

![Levá část horní lišty: logo Omarchy a čísla pracovních ploch](images/top-bar-left.webp)
![Střed horní lišty: stavové indikátory, hodiny, světové hodiny a počasí](images/top-bar-center.webp)

![Pravá část horní lišty: systémová část, pak agenti, bluetooth, zvuk, displej, síť a napájení](images/top-bar-right.webp)

Některé z nich se ukážou, jen když mají co říct:

- Rozložení klávesnice se objeví, jen pokud jste nakonfigurovali víc než jedno rozložení nebo metodu vstupu.
- Odznak aktualizace se objeví, jen když čeká aktualizace Omarchy.
- Widget kamery se objeví vpravo, zatímco používáte webkameru, s gammou, kontrastem a sytostí pro její obraz.
- Widget Shure MV7+ se objeví vpravo, zatímco je připojený ten mikrofon.

## Klikání okolo

Téměř každý widget něco dělá při levém, pravém a prostředním kliknutí a několik jich reaguje na posouvání. Tohle je část, která lidem uniká: pod pravým a prostředním tlačítkem se skrývá spousta dobrých věcí.

| Widget | Levé | Pravé | Prostřední / posouvání |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovní plochy | Zaměřit tu pracovní plochu na tomto monitoru | — | Posouvání: další/předchozí pracovní plocha |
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
| Agenti | Panel agentů | Spustit vašeho agenta | Prostřední: obnovit využití |
| Systémová část | Najetím odhalit zásuvku | Pravé kliknutí na ševron pro správu | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v té tabulce je na vaší horní liště hned po vybalení. Widget médií (co právě hraje, s posouvajícím se názvem skladby a interpretem) i widget mikrofonu jsou vestavěné, ale ve výchozím nastavení vypnuté. Přidejte si je, pokud je chcete, jak je popsáno v části [přeskupování lišty](#rearranging-the-bar).

## Panely

Kliknutím na ikonu na horní liště otevřete panel, což je pořádné vyskakovací okno s posuvníky, seznamy a navigací klávesnicí, a ne jen popisek. Každý má taky klávesovou zkratku, takže nikdy nemusíte mířit na 16pixelový glyf:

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

Bluetooth, Zvuk, Displej a Napájení jsou taky v menu Omarchy pod _Setup > Hardware_ a Wi-Fi pod _Setup > Network_, každé tak dlouho, dokud je jeho ikona na liště.

Panely nejsou jen údaje ke čtení. Právě v nich tu věc skutečně uděláte:

- **Zvuk** má hlavní posuvník hlasitosti, výběr výstupního zařízení a mixér pro jednotlivé aplikace, takže můžete ztlumit tu jednu kartu prohlížeče, aniž byste sahali na všechno ostatní.
- **Síť** vyhledává Wi-Fi, ukazuje sílu signálu, připojuje a umožňuje vybrat poskytovatele DNS.
- **Bluetooth** vypisuje vaše zařízení s připojením/odpojením a úrovněmi baterie. Párování nového je popsáno v části [zvuk a Bluetooth](#sound-and-bluetooth).
- **Napájení** ukazuje nabití, velikost a zdraví vaší baterie a kolik baterie spotřebovalo poslední uspání. Zobrazuje graf úrovně baterie za posledních 24 hodin a doby na napájení (najetím na hodinu uvidíte, kolik spotřebovala) spolu s dobou zapnuté obrazovky. Taky omezuje nabíjení, aby šetřilo baterii (s jednorázovým dobitím na 100 % pro případy, kdy cestujete), a přepíná profily napájení (pamatuje si zvlášť volbu pro baterii a pro AC).
- **Displej** ukazuje jeden displej najednou, s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. Při více než jedné obrazovce mapa dole ukazuje všechny v jejich relativních velikostech: přetažením jedné vedle druhé je uspořádáte, pravým kliknutím na jednu ji otočíte, nebo přepnete celé uspořádání mezi Extend a Mirror. Více najdete v části [monitory](34-monitors.md).
- **Hodiny** otevřou měsíční mřížku s čísly týdnů ISO a krokováním po měsících.
- **Světové hodiny** drží řádek pro každé město, s jeho počasím a s tím, jak jeho den probíhá. Vyhledávání najde města stejně jako časová pásma, takže Fort Lauderdale je Fort Lauderdale a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste. Vyberte někde v jiném časovém pásmu a systémové hodiny se tam přesunou taky, což se hodí, když cestujete. Najeďte na město a klikněte na tlačítko osoby, abyste řekli, kdo tam žije: prostá jména, nebo handle `@` na GitHubu, abyste s nimi přinesli i jejich tváře.

Každý panel přijímá klávesnici stejně jako myš: šipky se pohybují, `Return` aktivuje, `Tab` přejde na sousední panel a `Esc` zavře.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé části, přeskakuje systémovou část, protože ta nemá vlastní panel. Takže číslo odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Další dva widgety se na horní liště objeví, jen až nainstalujete odpovídající službu z _Install > Service_, a oba dělají víc než jen hlásí stav. Samotné služby najdete v části [komerční aplikace a služby](22-commercial-apps-services.md).

Panel **Tailscale** připojuje a odpojuje vaši tailnet (privátní síť, kterou Tailscale vytváří z vašich počítačů), přepíná mezi účty a vybírá výstupní uzel, počítač, přes který odchází váš internetový provoz (v tom seznamu se ukážou vaše vlastní počítače i regiony Mullvad).

Taky prochází vaše počítače. Když je jeden vybraný, `s` mu pošle soubory přes Taildrop, přenos souborů v Tailscale, což je nejrychlejší způsob, jak přesunout soubor do telefonu nebo jiného notebooku. `c` zkopíruje IP počítače, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku počítače je taky tlačítko pro odeslání, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`. Více najdete v části [sítě](36-networking.md).

Panel **Dropbox** řeší přihlášení, ukazuje, kolik úložiště jste využili, a vypisuje nedávno synchronizované soubory.

Odstraněním kterékoli služby její widget z horní lišty zase zmizí.

## Zvuk a Bluetooth

Dva panely pokrývají všechno o tom, co slyšíte a co slyší vás: Zvuk na `Super + Ctrl + A` a Bluetooth na `Super + Ctrl + B`. Oba se taky otevřou ze svých ikon na horní liště.

### Připojování sluchátek, reproduktorů, myší a klávesnic Bluetooth

1. Přepněte zařízení do režimu párování. To je obvykle dlouhé stisknutí jeho tlačítka napájení nebo Bluetooth, dokud nezačne blikat kontrolka.
2. Otevřete panel Bluetooth pomocí `Super + Ctrl + B`. Jakmile se otevře, začne vyhledávat. Pokud je Bluetooth vypnuté, nejprve ho v panelu zapněte.
3. Najděte zařízení v části _AVAILABLE_ a stiskněte _Pair_.

To je vše. Zařízení se přesune nahoru do _CONNECTED_ a od té chvíle se samo znovu připojí, když je zapnuté poblíž. Zatímco je pryč, zůstane v panelu pod _PAIRED_, kde ho můžete ručně _Connect_, _Disconnect_ nebo _Forget_ a začít znovu.

Pokud po připojení sluchátek zvuk dál vychází z notebooku, vyberte je jako výstup v panelu Zvuk.

### Výběr, odkud zvuk vychází a kam jde

Panel Zvuk má tři části:

- _OUTPUT_ má hlasitost a každé místo, kam může zvuk jít: reproduktory notebooku, sluchátka, monitor přes HDMI, reproduktor Bluetooth. Kliknutím na jedno tam pošlete všechno, včetně toho, co už hraje. AirPods s potlačením hluku tu taky ukazují svou baterii a tři režimy poslechu: _Noiseless_ odřízne svět, _Adaptive_ se mu přizpůsobí a _Transparent_ ho pustí dovnitř.
- _INPUT_ dělá totéž pro mikrofony.
- _SOURCES_ vypisuje každou aplikaci, která právě vydává zvuk, s vlastní hlasitostí, takže můžete ztlumit jednu kartu prohlížeče nebo hru, aniž byste sahali na zbytek. Ukáže se, jen když něco hraje.

Na klávesnici klávesy hlasitosti a ztlumení dělají, co byste čekali, a `Alt` s hlasitostí nahoru nebo dolů se pohybuje v jemnějších krocích. `Shift + Mute` skočí na další výstup, což je rychlý způsob, jak přepínat mezi reproduktory a sluchátky. Klávesa ztlumení mikrofonu mikrofon ztlumí.

### Z terminálu

| Příkaz | Co dělá |
| --- | --- |
| `omarchy bluetooth status` | Zda je Bluetooth zapnuté a co je připojené |
| `omarchy bluetooth on`, `off`, `toggle` | Rádio Bluetooth, zapamatované i po restartech |
| `omarchy bluetooth scan` | Hledat zařízení poblíž |
| `omarchy bluetooth pair "AirPods Pro"` | Spárovat zařízení, důvěřovat mu a připojit ho, podle názvu nebo adresy |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Totéž jako tlačítka panelu |
| `omarchy audio output switch` | Skočit na další výstup |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Hlasitost, nebo `+1` a `-1` pro jemné kroky |
| `omarchy audio input mute` | Ztlumit mikrofon nebo zrušit jeho ztlumení |

Pokud zvuk nebo Bluetooth přestanou úplně fungovat, viz [řešení problémů](50-troubleshooting.md).

## Indikátory

Malý shluk uprostřed je widget indikátorů. To jsou stavové glyfy pro režimy, které jste zapnuli: nerušit, noční světlo, zařazená [připomínka](13-reminders.md), aktivní nahrávání obrazovky a neusínání, plus červená varování, zatímco je zapnuté sudo bez hesla nebo [přihlášení bez hesla](49-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak se drží stranou. Najeďte hned vedle nich, kde by seděly ty neaktivní, a ty se slabě objeví, takže na jeden můžete kliknout a zapnout ho, aniž byste znali jeho klávesovou zkratku. Kliknutím na aktivní ho zase vypnete. Ještě jeden je pouze stavový: vzdálená relace se rozsvítí červeně, zatímco je někdo připojený k tomuto počítači přes gliff. Samotné režimy jsou popsány v části [přepínače](16-toggles-idle-screensaver.md).

Pokud byste je raději měli pořád viditelné, nastavte `alwaysShow` na `true` u položky `omarchy.indicators` v [konfiguračním souboru](#the-config-file). A pokud vám záleží jen na některých z nich, vypište ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Můžete mít víc než jeden widget indikátorů, takže různé části mohou ukazovat různé podmnožiny.

## Přeskupování lišty

Nemusíte kvůli přesouvání věcí otevírat konfigurační soubor. Děláte to myší:

- **Přesunutí lišty.** Chyťte prázdné místo na liště okolo středu a přetáhněte ho k jinému okraji obrazovky a lišta se tam přesune. Funguje vlevo, vpravo, nahoře i dole a každý widget se přizpůsobí (svislé lišty přejdou zpět na kompaktní formy pouze s ikonami). Kliknutí a podržení spustí stejné přetažení.
- **Změna jejího pozadí.** Dvojitým levým kliknutím na totéž prázdné místo přepínáte pozadí lišty z průhledného na skelné a na neprůhledné.
- **Přesunutí widgetu.** Přetáhněte libovolný widget, abyste ho přeuspořádali nebo hodili do jiné části. Ostatní widgety se rozestoupí, aby udělaly místo tam, kam dopadne.

Střed lišty je box: cokoli je v něm, zůstává vystředěné jako jedna skupina a widgety po jeho stranách visí na jeho okrajích. Zatímco přetahujete widget, box se ukáže jako obrys, nebo jako čára přes lištu, když je prázdný, a můžete pustit dovnitř něj nebo vedle něj. Když by puštění dopadlo do boxu, box se zvětší, aby widget přijal.

Widget, který chcete mít po ruce, ale ne pořád na očích, může jít do zásuvky systémové části: přetáhněte ho na systémovou část a zásuvka se otevře, aby ho přijala. Sedí tam za ikonami aplikací, ukáže se, kdykoli se ukáže zásuvka, a zásuvku nechává otevřenou, zatímco je jeho panel nahoře. Přetažením zpět na lištu ho vrátíte.

Pokud si raději vybíráte z menu, _Appearance > Menu Bar_ má polohu a _Background_ vybírá, jak se lišta vykresluje: _Opaque_, _Glassy_ (průhledné, s rozmazaným tím, co je za ním) nebo _Clear_.

Tytéž věci mají příkazy, což je to, co chcete pro nastavení [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Chcete-li widget úplně přidat nebo odebrat, použijte příkazy pluginů. `omarchy plugin list` vytiskne každý widget, který shell zná, s jeho id, a potom:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Lišta úloh nebo lišta menu

Ještě tři widgety jsou vestavěné a ve výchozím nastavení vypnuté, pro lištu, která funguje jako ta na počítači, ze kterého jste přišli. Ukazují se na liště podél horního nebo dolního okraje.

| Widget | Co to je | Zapnutí |
| --- | --- | --- |
| Seznam oken | Okna pracovní plochy podle ikony a názvu. Kliknutím na jedno ho zaměříte, nebo minimalizujete to, ve kterém jste; prostředním kliknutím ho zavřete | `omarchy plugin enable omarchy.window-list` |
| Lišta menu | Menu pro aplikaci, ve které jste, a její okna, a jedno pro systém, když menu Omarchy není na liště | `omarchy plugin enable omarchy.menu-bar` |
| Titulek obrazovky | Verze Omarchy a volná paměť | `omarchy plugin enable omarchy.screen-title` |

Seznam oken a lišta menu taky přivedou zpět minimalizovaná okna. Bez obou se dok, který je vypnutý, ukáže, zatímco je okno minimalizované.

Menu Omarchy může vedle svého loga nést slovo, například Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrývání lišty

`Super + Shift + Space` přepíná lištu vypnutou a zase zapnutou. Panely a klávesové zkratky dál fungují, jen získáte zpět pixely. Je to taky v menu pod _Appearance > Menu Bar > Hide_.

## Konfigurační soubor

Vše je uložené v `~/.config/omarchy/shell.json`, pod klíčem `bar`. Tady je ořezaná verze:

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

Každý widget je jedna položka v jednom z pěti polí rozložení a jeho nastavení sedí přímo na té položce. Neexistuje žádný samostatný soubor nastavení a žádný podobjekt `config`. `format`, `formatAlt` (na co přepíná pravé kliknutí) a `verticalFormat` hodin všechny žijí přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed lišty: všechno v něm je vystředěné na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí po obou stranách boxu, což je způsob, jak hodiny zůstávají přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Dejte do `center` víc než jeden widget a budou vystředěné společně; nechte ho prázdné a `centerBegin` a `centerEnd` se setkají uprostřed lišty.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máte vlastní `shell.json`, je to ten, který se počítá**. Dokud si nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. V okamžiku, kdy přetáhnete widget, spustíte `omarchy bar` nebo soubor sami upravíte, je váš. Omarchy neslučuje své výchozí hodnoty do vašeho souboru, takže nové výchozí widgety v budoucích vydáních Omarchy se na vaší liště automaticky neobjeví. `omarchy bar defaults` vrátí dodávané rozložení, kdykoli chcete čistý štít.

Tentýž soubor taky drží vaše časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`. Viz [nečinnost](16-toggles-idle-screensaver.md#idle).
