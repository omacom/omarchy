# Horní lišta

Pruh podél horního okraje obrazovky je lišta Omarchy. Není to přišroubovaná stavová lišta, ale součást shellu Omarchy, jediného dlouho běžícího procesu Quickshell, který kreslí také nabídku, oznámení, vyskakovací OSD a zamykací obrazovku. Proto dokonale ladí se vším ostatním a proto se panel otevře okamžitě, místo aby spouštěl novou aplikaci.

Je to také jediná část plochy, která je pořád na obrazovce, takže stojí za to vědět, co všechny ty malé glyfy dělají.

## Co je na ní ve výchozím stavu

Lišta má tři části. Vlevo sedí logo Omarchy (spouštěč nabídky) a indikátory pracovních ploch. Uprostřed máte stavové indikátory, hodiny, Elsewhen (světové hodiny), počasí a odznak aktualizace Omarchy. Vpravo: systémový tray, rozložení klávesnice (když je nakonfigurováno více než jedno rozložení nebo metoda vstupu), agenti, bluetooth, síť, zvuk, displej a napájení.

Některé z nich se objeví, jen když mají co říct. Rozložení klávesnice se objeví, jen pokud jste si nakonfigurovali více než jedno rozložení nebo metodu vstupu. Odznak aktualizace se objeví, jen když čeká aktualizace Omarchy.

## Klikání

Téměř každý widget něco dělá na levý, pravý a prostřední klik a několik jich reaguje na posun. Tohle je část, která lidem uniká — právě v pravém a prostředním tlačítku se skrývá spousta dobrých věcí.

| Widget | Levý klik | Pravý klik | Prostřední klik / posun |
| --- | --- | --- | --- |
| Nabídka | Nabídka Omarchy | Nový terminál | — |
| Pracovní plochy | Zaměřit danou pracovní plochu na tomto monitoru | — | Posun: další/předchozí pracovní plocha |
| Hodiny | Vyskakovací kalendář | Přepnout formát popisku | Prostřední: výběr časového pásma |
| Světové hodiny | Panel světových hodin | Obnovit | Prostřední: obnovit |
| Počasí | Vyskakovací předpověď | Úplné počasí jako oznámení | Prostřední: obnovit |
| Zvuk | Panel zvuku | Ztlumit | Prostřední: panel · posun: hlasitost |
| Mikrofon | Ztlumit mikrofon | — | Prostřední: panel zvuku · posun: vstupní hlasitost |
| Síť | Panel sítě | — | — |
| Bluetooth | Panel Bluetooth | Zapnout/vypnout Bluetooth | — |
| Displej | Panel displeje | — | Posun: jas |
| Napájení | Panel napájení | Přepnout procenta baterie | — |
| Média | Přehrát/pozastavit | Vyskakovací obal alba | Prostřední: další · posun: předchozí/další |
| Agenti | Panel agentů | Spustit vašeho agenta | Prostřední: obnovit využití |
| Tray | Najetím myší zobrazit zásuvku | Pravý klik na šipku pro správu | — |
| Aktualizace Omarchy | Spustit aktualizaci | — | — |

Ne všechno v té tabulce máte na liště hned po instalaci. Widget médií (MPRIS s právě hranou skladbou, s posouvající se skladbou a interpretem) i widget mikrofonu jsou vestavěné, ale ve výchozím stavu vypnuté — přidejte si je, pokud je chcete, jak je popsáno níže.

## Panely

Kliknutím na ikonu na liště otevřete panel, což je pořádné vyskakovací okno s posuvníky, seznamy a ovládáním z klávesnice, ne jen popisek. Každý má také klávesovou zkratku, takže nikdy nemusíte mířit na 16pixelový glyf:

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

Panely nejsou jen ukazatele. Právě v nich věci skutečně děláte:

- **Zvuk** má hlavní posuvník hlasitosti, výběr výstupního zařízení a mixér pro jednotlivé aplikace, takže můžete ztlumit právě tu jednu kartu prohlížeče, aniž byste sahali na všechno ostatní.
- **Síť** vyhledává Wi-Fi, ukazuje sílu signálu, připojuje a nechá vás vybrat poskytovatele DNS.
- **Bluetooth** vypisuje vaše zařízení s připojením/odpojením a úrovněmi baterie.
- **Napájení** ukazuje statistiky baterie, graf úrovně baterie za posledních 24 hodin a doby na napájení (najetím na hodinu uvidíte, co spotřebovala) vedle času zapnuté obrazovky, omezuje nabíjení, aby šetřilo baterii, přepíná profily napájení (pamatuje si samostatnou volbu pro baterii a AC) a vypisuje některé informace o systému.
- **Displej** nese posuvník jasu, velikost textu, předvolby škálování monitoru a — když máte více než jednu obrazovku — ovládání pro jednotlivé monitory. Podrobnější příběh najdete v kapitole [monitory](33-monitors.md).
- **Hodiny** otevírají měsíční mřížku s čísly týdnů podle ISO a přepínáním měsíců.
- **Světové hodiny** drží řádek pro každé město, s jeho počasím a tím, jak se jeho den vyvíjí. Vyhledávání nachází města stejně jako časová pásma, takže Fort Lauderdale je Fort Lauderdale, a ne New York. Pokud řádek nahoře uvádí špatné město, klikněte na něj a řekněte, kde jste; vyberte místo v jiném časovém pásmu a systémové hodiny se tam přesunou také, což se hodí, když cestujete. Najeďte na město a klikněte na tlačítko osoby, abyste řekli, kdo tam žije — prostá jména, nebo uživatelská jména GitHubu začínající `@`, aby se s nimi vzaly i jejich tváře.

Každý panel přijímá klávesnici stejně jako myš: šipky se pohybují, Return aktivuje, Tab přejde na sousední panel a Escape zavírá.

`Super + Ctrl + 1-9` počítá panely zleva doprava v pravé části, přičemž přeskakuje tray, protože ten nemá vlastní panel. Číslo tedy odpovídá ikoně, na kterou byste ukázali.

### Tailscale a Dropbox

Další dva widgety se na liště objeví, až když nainstalujete příslušnou službu z **Install → Service**, a oba stojí za to znát, protože dělají víc než jen hlásí stav.

Panel **Tailscale** připojuje a odpojuje tailnet, přepíná mezi účty a vybírá výstupní uzel (v tom seznamu se objeví vaše vlastní stroje i regiony Mullvad). Prochází také vaše stroje — a když je jeden vybraný, `s` mu pošle soubory přes Taildrop, což je nejrychlejší způsob, jak přesunout soubor do telefonu nebo jiného laptopu. `c` kopíruje IP stroje, `n` jeho název a `d` jeho úplný název DNS. Na každém řádku stroje je také tlačítko pro odeslání, pokud raději klikáte. Totéž z terminálu je `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** obstarává přihlášení, ukazuje, kolik úložiště jste využili, a vypisuje nedávno synchronizované soubory.

Odebráním kterékoli služby se její widget z lišty zase sundá.

## Indikátory

Malý shluk uprostřed je widget indikátorů. Jsou to stavové glyfy pro režimy, které jste zapnuli: nerušit, noční světlo, zařazená [připomínka](09-reminders.md), aktivní nahrávání obrazovky a zůstat vzhůru, plus varování, když je zapnuté sudo bez hesla nebo je někdo připojený ke vzdálené relaci. Rozsvítí se, když je režim aktivní, a jinak zůstávají stranou — najeďte těsně vedle nich, tam, kde by seděly ty neaktivní, abyste se na ně podívali. Kliknutím na indikátor daný režim přepnete. Jeden další je jen stavový: vzdálená relace svítí červeně, když je k tomuto stroji někdo připojený přes gliff.

Pokud chcete, aby byly vždy viditelné, nastavte u widgetu `alwaysShow` na `true`. A pokud vás zajímají jen některé z nich, vypište ty, které chcete, v `items`: `["Dnd", "Reminder", "NightLight"]`. Widgetů indikátorů můžete mít více než jeden, takže různé části mohou ukazovat různé podmnožiny.

## Přeskládání lišty

Lišta se konfiguruje sama. Nemusíte kvůli přesouvání věcí otevírat konfigurační soubor.

Uchopte prázdné místo na liště kolem středu a táhněte je k jinému okraji obrazovky a lišta se tam přesune — vlevo, vpravo, nahoře i dole funguje všechno a každý widget se přizpůsobí (svislé lišty přejdou na kompaktní formy jen s ikonami). Stejné tažení zahájí kliknutí a podržení. Dvojitým kliknutím levým tlačítkem na totéž prázdné místo přepnete pozadí lišty z průhledného na skelné a na neprůhledné. A kterýkoli widget přetáhněte, abyste změnili jeho pořadí nebo ho hodili do jiné části; ostatní widgety se rozestoupí, aby udělaly místo tam, kde přistane.

Střed lišty je box: cokoli je v něm, zůstává vycentrované jako jedna skupina a widgety po jeho stranách visí na jeho okrajích. Když widget táhnete, box se ukáže jako obrys, nebo jako čára přes lištu, když je prázdný, a můžete ho pustit do něj nebo vedle něj. Když by puštění přistálo v boxu, box se zvětší, aby widget pojal.

Widget, který chcete mít po ruce, ale ne pořád na očích, může jít do zásuvky traye: přetáhněte ho na tray a zásuvka se otevře, aby ho přijala. Sedí tam za ikonami aplikací, objeví se, kdykoli se objeví zásuvka, a nechá svou zásuvku otevřenou, dokud je jeho panel nahoře. Přetáhněte ho zpět na lištu, abyste ho vrátili.

Pokud raději vybíráte z nabídky, **Appearance → Menu Bar** má polohu a **Bar Background** vybírá, jak se lišta kreslí: **Opaque Bar**, **Glassy Bar** (průhledná, s tím, co je za ní, rozmazaným) nebo **Clear Bar**.

Tytéž věci mají příkazy, což je to, co chcete pro nastavení s [dotfiles](31-dotfiles.md):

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

`Super + Shift + Space` přepíná lištu pryč a zpět, aniž by zabilo shell — panely a klávesové zkratky dál fungují, jen získáte zpět pixely. Je to také v nabídce pod **Appearance → Menu Bar → Hide Bar**.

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

Každý widget je jedna položka v jednom z pěti polí layoutu a jeho nastavení sedí přímo v té položce — není žádný samostatný soubor nastavení a žádný podobjekt `config`. `format`, `formatAlt` (to, na co přepne pravý klik) a `verticalFormat` hodin žijí všechny přímo tam na `{ "id": "omarchy.clock" }`.

`center` je box uprostřed lišty: všechno v něm je vycentrováno na obrazovce jako jedna skupina. `centerBegin` a `centerEnd` visí po obou stranách boxu, což je způsob, jak hodiny zůstávají přesně uprostřed, i když počasí a odznak aktualizace přicházejí a odcházejí. Dejte do `center` více než jeden widget a budou vycentrovány společně; nechte ho prázdný a `centerBegin` a `centerEnd` se setkají uprostřed lišty.

Jedno pravidlo, které stojí za to si vštípit: **jakmile máte vlastní `shell.json`, je směrodatný**. Dokud si nic nepřizpůsobíte, shell čte výchozí soubor Omarchy. V okamžiku, kdy přetáhnete widget, spustíte `omarchy bar` nebo soubor sami upravíte, patří vám — nedochází k žádnému hlubokému slučování, takže nové výchozí widgety v budoucích vydáních Omarchy se na vaší liště automaticky neobjeví. `omarchy bar defaults` vrátí dodávané rozložení, kdykoli chcete čistý štít.

Stejný soubor drží na nejvyšší úrovni, mimo klíč `bar`, také vaše časování nečinnosti: `idle.screensaver` a `idle.lock`, obojí v sekundách od chvíle, kdy jste přestali být aktivní. Výchozí spořič obrazovky se tedy spustí po 150 sekundách a zámek po 300.
