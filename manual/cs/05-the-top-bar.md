# Horní panel

Pruh podél horního okraje obrazovky je panel Omarchy. Není to přišroubovaná stavová lišta, ale součást shellu Omarchy, jediného dlouho běžícího procesu Quickshell, který také kreslí menu, oznámení, vyskakovací okna OSD a zamykací obrazovku. Proto dokonale ladí se vším ostatním a proto se panel otevře okamžitě, místo aby spouštěl novou aplikaci.

Je to také jediná část plochy, která je neustále na obrazovce, takže stojí za to vědět, co všechny ty malé glyfy dělají.

## Co na něm je ve výchozím nastavení

Panel má tři části. Vlevo sedí logo Omarchy (spouštěč menu) a indikátory pracovních ploch. Uprostřed máte indikátory stavu, hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy. Vpravo: systémová lišta, rozložení klávesnice (když je nakonfigurováno více než jedno rozložení nebo metoda zadávání), agenti, bluetooth, zvuk, síť, displej a napájení.

Některé z nich se objeví jen tehdy, když mají co říct. Rozložení klávesnice se objeví jen tehdy, když jste nakonfigurovali více než jedno rozložení nebo metodu zadávání. Odznak aktualizace se objeví jen tehdy, když čeká aktualizace Omarchy. Dva další widgety sedí vpravo a objeví se jen tehdy, když se uplatní: widget kamery, zatímco je vaše webkamera v provozu, s gamma, kontrastem a sytostí pro její obraz, a widget Shure MV7+, zatímco je tento mikrofon připojen.

## Klikání

Skoro každý widget něco dělá při levém, pravém a prostředním kliknutí a několik reaguje na posouvání. To je část, kterou lidé přehlédnou — pravé a prostřední tlačítko je místo, kde se skrývá spousta dobrých věcí.

| Widget | Levé | Pravé | Prostřední / posouvání |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nový terminál | — |
| Pracovní plochy | Zaměřit danou pracovní plochu na tomto monitoru | — | Posouvání: další/předchozí pracovní plocha |
| Hodiny | Vyskakovací kalendář | Přepnout formát popisku | Prostřední: výběr časového pásma |
| Světové hodiny | Panel světových hodin | Obnovit | Prostřední: obnovit |
| Počasí | Vyskakovací předpověď | Úplné počasí jako oznámení | Prostřední: obnovit |
| Zvuk | Panel zvuku | Ztlumit | Prostřední: panel · posouvání: hlasitost |
| Mikrofon | Ztlumit mikrofon | — | Prostřední: panel zvuku · posouvání: vstupní hlasitost |
| Síť | Panel sítě | — | — |
| Bluetooth | Panel Bluetooth | Přepnout rádio | — |
| Displej | Panel displeje | — | Posouvání: jas |
| Napájení | Panel napájení | Přepnout procento baterie | — |
| Média | Přehrát/pozastavit | Vyskakovací okno s obalem | Prostřední: další · posouvání: předchozí/další |
| Agenti | Panel agentů | Spustit vašeho agenta | Prostřední: obnovit využití |
| Systémová lišta | Přejetím myší odhalit šuplík | Pravé kliknutí na šipku pro správu | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v této tabulce je na vašem panelu hned po vybalení. Widget médií (MPRIS now-playing, s posouvajícím se názvem skladby a interpretem) a widget mikrofonu jsou oba vestavěné, ale ve výchozím nastavení vypnuté — přidejte si je, pokud je chcete, jak je popsáno níže.

## Panely

Kliknutí na ikonu panelu otevře panel, což je pořádné vyskakovací okno s posuvníky, seznamy a navigací klávesnicí spíše než tooltip. Každý má také klávesovou zkratku, takže nikdy nemusíte mířit na 16pixelový glyf:

| Hotkey | Panel |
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

Panely nejsou jen údaje ke čtení. Právě tam skutečně uděláte danou věc:

- **Zvuk** má hlavní posuvník hlasitosti, výběr výstupního zařízení a mixážní pult pro jednotlivé aplikace, takže můžete ztlumit tu jednu kartu prohlížeče, aniž byste se dotkli všeho ostatního.
- **Síť** vyhledává Wi-Fi, ukazuje sílu signálu, připojuje a umožňuje vybrat poskytovatele DNS.
- **Bluetooth** uvádí vaše zařízení s připojením/odpojením a úrovněmi baterie.
- **Napájení** ukazuje nabití, velikost a zdraví vaší baterie, grafy posledních 24 hodin úrovně baterie a času na napájení (přejetím nad hodinou uvidíte, co spotřebovala) spolu s časem zapnuté obrazovky, ukazuje, kolik baterie spotřeboval poslední spánek, omezuje nabíjení, aby šetřilo baterii (s jednorázovým dobitím na 100 % pro cesty), a přepíná profily napájení (pamatuje si samostatnou volbu pro baterii a AC).
- **Displej** ukazuje jeden displej najednou, s jeho jasem, velikostí textu, měřítkem, rozlišením a obnovovací frekvencí. S více než jednou obrazovkou mapa dole ukazuje všechny v jejich relativních velikostech: přetáhněte jednu vedle druhé pro jejich uspořádání, klikněte pravým tlačítkem na jednu pro její otočení, nebo přepněte celé uspořádání mezi Extend a Mirror. Viz [monitory](33-monitors.md) pro hlubší příběh.
- **Hodiny** otevře měsíční mřížku s čísly týdnů ISO a krokováním po měsících.
- **Světové hodiny** udržuje řádek pro každé město, s jeho počasím a jak jeho den probíhá. Vyhledávání nachází města i časová pásma, takže Fort Lauderdale je Fort Lauderdale a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste; vyberte si místo v jiném časovém pásmu a systémové hodiny se tam přesunou také, což je užitečné při cestování. Přejeďte nad městem a klikněte na tlačítko osoby, abyste řekli, kdo tam žije — obyčejná jména, nebo `@` GitHub handles, které přinesou i jejich tváře.

Každý panel přijímá klávesnici i myš: šipky se pohybují, Return aktivuje, Tab přejde na sousední panel a Escape zavře.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé části, přeskakuje systémovou lištu, protože nemá vlastní panel. Číslo tedy odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Dva další widgety se na panelu objeví až poté, co nainstalujete odpovídající službu z **Instalace → Služba**, a oba stojí za to znát, protože dělají víc než jen hlásí stav.

Panel **Tailscale** připojuje a odpojuje tailnet, přepíná mezi účty a vybírá výstupní uzel (vaše vlastní stroje i regiony Mullvad se v tomto seznamu objeví). Také prochází vaše stroje — a s jedním vybraným `s` odesílá soubory na něj přes Taildrop, což je nejrychlejší způsob, jak přesunout soubor do telefonu nebo jiného notebooku. `c` kopíruje IP stroje, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku stroje je také tlačítko odeslat, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** zajišťuje přihlášení, ukazuje, kolik úložiště jste využili, a uvádí nedávno synchronizované soubory.

Odebráním kterékoli služby zmizí její widget z panelu.

## Indikátory

Malý shluk uprostřed je widget indikátorů. Jedná se o stavové glyfy pro režimy, které jste zapnuli: nerušit, noční osvětlení, zařazená [připomínka](09-reminders.md), aktivní nahrávání obrazovky a zůstat vzhůru, plus červená varování, když je zapnuté sudo bez hesla nebo [přihlášení bez hesla](48-security.md#passwordless-login). Rozsvítí se, když je režim aktivní, a jinak zůstávají stranou — přejeďte těsně vedle nich, kde by seděly neaktivní, abyste se na ně podívali. Kliknutím na indikátor přepnete daný režim. Jeden další je pouze stavový: vzdálená relace se rozsvítí červeně, když je někdo připojen k tomuto stroji přes gliff.

Pokud byste raději, aby byly vždy viditelné, nastavte `alwaysShow` na `true` na widgetu. A pokud vám záleží jen na některých z nich, uveďte ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Můžete mít více než jeden widget indikátorů, takže různé části mohou zobrazovat různé podmnožiny.

## Přeskupování panelu

Panel se konfiguruje sám. Nemusíte otevírat konfigurační soubor, abyste věci přesunuli.

Uchopte prázdné místo na panelu kolem středu a přetáhněte je směrem k jinému okraji obrazovky a panel se tam přesune — vlevo, vpravo, nahoře nebo dole to vše funguje a každý widget se přizpůsobí (svislé panely se vrátí ke kompaktním formám pouze s ikonami). Kliknutí a podržení spustí stejné přetažení. Dvojité levé kliknutí na stejné prázdné místo přepne pozadí panelu z průhledného na skleněné na neprůhledné. A přetáhněte libovolný widget, abyste jej přeuspořádali nebo hodili do jiné části; ostatní widgety se posunou stranou, aby uvolnily místo tam, kde přistane.

Střed panelu je box: cokoliv v něm zůstane vycentrováno jako jedna skupina a widgety po jeho stranách visí z jeho okrajů. Zatímco přetahujete widget, box se zobrazí jako obrys nebo jako čára přes panel, když je prázdný, a můžete pustit do něj nebo vedle něj. Když by puštění přistálo v boxu, box se zvětší, aby widget přijal.

Widget, který chcete mít po ruce, ale ne vždy na očích, může jít do šuplíku systémové lišty: přetáhněte jej na systémovou lištu a šuplík se otevře, aby jej přijal. Sedí tam za ikonami aplikací, objeví se, kdykoli se objeví šuplík, a udržuje svůj šuplík otevřený, zatímco je jeho panel nahoře. Přetáhněte jej zpět na panel, abyste jej vrátili.

Pokud raději vybíráte z menu, **Vzhled → Panel nabídky** má pozici a **Pozadí panelu** vybírá, jak se panel kreslí: **Neprůhledný panel**, **Skleněný panel** (průhledný, s rozmazaným pozadím) nebo **Průhledný panel**.

Stejné věci mají příkazy, což je to, co chcete pro nastavení [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Chcete-li widget zcela přidat nebo odebrat, použijte příkazy pluginů. `omarchy plugin list` vypíše každý widget, který shell zná, s jeho id, a poté:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrytí panelu

`Super + Shift + Space` přepíná panel vypnuto a zpět zapnuto, aniž by zabil shell — panely a klávesové zkratky dál fungují, jen získáte zpět pixely. Je to také v menu pod **Vzhled → Panel nabídky → Skrýt panel**.

## Konfigurační soubor

Vše je uloženo v `~/.config/omarchy/shell.json`, pod klíčem `bar`. Zde je zkrácená verze:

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

Každý widget je jednou položkou v jednom z pěti polí layoutu a jeho nastavení sedí inline na této položce — neexistuje samostatný soubor nastavení a žádný podobjekt `config`. `format`, `formatAlt` hodin (na co přepne pravé kliknutí) a `verticalFormat` všechny žijí přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed panelu: vše v něm je vycentrováno na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí z obou stran boxu, což je způsob, jak hodiny zůstanou přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Vložte více než jeden widget do `center` a budou vycentrovány společně; nechte jej prázdný a `centerBegin` a `centerEnd` se setkají uprostřed panelu.

Jedno pravidlo, které stojí za to si osvojit: **jakmile máte vlastní `shell.json`, je kanonický**. Dokud nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. V okamžiku, kdy přetáhnete widget, spustíte `omarchy bar` nebo soubor sami upravíte, vlastníte jej — neexistuje žádné hluboké slučování, takže nové výchozí widgety v budoucích vydáních Omarchy se na vašem panelu automaticky neobjeví. `omarchy bar defaults` vrátí dodávaný layout, kdykoli chcete čistý štít.

Stejný soubor také obsahuje vaše časování nečinnosti na nejvyšší úrovni, mimo klíč `bar`: `idle.screensaver` a `idle.lock`, obojí v sekundách od doby, kdy jste se stali nečinnými. Výchozí spořič obrazovky tedy naskočí po 150 sekundách a zámek po 300.
