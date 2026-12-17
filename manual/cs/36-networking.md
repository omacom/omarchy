# Sítě

Chcete-li se připojit k Wi-Fi, klikněte na ikonu sítě v [horní liště](09-the-top-bar.md) nebo stiskněte `Super + Ctrl + N`. Ten panel vyhledává sítě Wi-Fi, ukazuje sílu signálu a připojí vás. Ethernet nepotřebuje vůbec nic: zapojíte ho a funguje.

Pokud raději zůstanete v terminálu, `nmtui` vám dá stejné ovládací prvky a existuje také skupina příkazů `omarchy network`, popsaná [níže](#networking-from-the-terminal). Za tím vším je NetworkManager, standardní linuxová síťová služba.

## Přihlášení k Wi-Fi v hotelu a na letišti

Hotely, letiště a kavárny vám často dovolí připojit se k jejich Wi-Fi, ale zablokují internet, dokud se nepřihlásíte nebo na webové stránce nepřijmete jejich podmínky. Omarchy si všimne, když to síť dělá.

1. Připojte se k síti jako obvykle z panelu sítě (`Super + Ctrl + N`).
2. Síť je označená jako _Vyžaduje se přihlášení_ a panel zobrazuje tlačítko _Přihlásit se k síti_. Klikněte na něj.
3. Přihlašovací stránka sítě se otevře v malém plovoucím okně. Přihlaste se nebo přijměte podmínky.
4. Okno se samo zavře, jakmile budete online.

Pokud používáte výstupní uzel [Tailscale](#tailscale), Omarchy ho během přihlašování pozastaví, protože přihlašovací stránku nelze přes tunel dosáhnout, a stejný výstupní uzel zase zapne, jakmile budete online. Oznámení vám řekne, když udělá obojí.

Pokud panel místo toho říká _Omezený přístup k internetu_, síť nemá žádnou přihlašovací stránku, kterou by nabídla. Je připojená, ale internet za ní neodpovídá.

## Sdílení vaší Wi-Fi

Místo abyste dlouhé heslo četli nahlas, spusťte _Nastavení > Síť > QR Code_ v nabídce Omarchy (`Super + Space`), když jste na Wi-Fi. Tím se na obrazovce objeví QR kód, který může naskenovat fotoaparát každého telefonu a připojit se. Je to jedna z těch věcí, které budete používat víc, než byste čekali, jakmile budete vědět, že tam je.

Pokud skutečně potřebujete samotné heslo, `omarchy network password <interface>` ho vytiskne.

## Pracovní a univerzitní Wi-Fi

U eduroam nebo pracovní Wi-Fi postupujte podle pokynů vaší instituce pro nastavení v Linuxu. Použijte profil připojení, který poskytuje, nebo v NetworkManageru nakonfigurujte metodu ověřování, důvěryhodný certifikát a název serveru, které uvádí.

Panel sítě Omarchy a jeho příkaz pro Wi-Fi mohou vytvořit profil PEAP/MSCHAPv2 z uživatelského jména a přístupové fráze. Oba nechávají nastavení certifikátu serveru prázdné, takže váš počítač nemůže ověřit, že síť patří vaší instituci.

## Skryté sítě

Síť, která nevysílá své jméno, nebude na seznamu, takže se k ní připojíte podle jména z terminálu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Pokud budete vyzváni, zadejte heslo k Wi-Fi. NetworkManager připojení uloží pro příště.

## Statická IP na Ethernetu

Ethernet získá svou adresu automaticky. Pokud potřebujete pevnou, řekněme pro server nebo pro síť bez DHCP, nastavte ji z terminálu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnoví automatické adresování a `omarchy network ethernet status` ukáže rychlost linky a aktuální adresu. Pokud nastavíte DNS pomocí `--dns`, kabelový profil si toto nastavení ponechá. Chcete-li obnovit automatické DNS v celém systému, zvolte _Nastavení > Síť > DNS > DHCP_.

## Sítě z terminálu

Všechno, co dělá panel sítě, má příkaz, který používá i váš agent:

| Příkaz | Co dělá |
| --- | --- |
| `omarchy network wifi status` | Rádio, připojení, signál, pásmo a IP |
| `omarchy network wifi list --rescan` | Blízké sítě (`--known` pro uložené) |
| `omarchy network wifi connect <ssid>` | Připojení k síti |
| `omarchy network wifi disconnect` | Odpojení od aktuální sítě |
| `omarchy network wifi forget <ssid>` | Smazání uložené sítě |
| `omarchy network wifi on`, `off`, `toggle` | Rádio Wi-Fi |
| `omarchy network ethernet status` | Kabelová rozhraní, rychlost linky a IP |
| `omarchy network ethernet static`, `dhcp` | Pevná nebo automatická adresa |

Přidejte `--json` k většině z nich pro výstup, který může číst skript.

## DNS

Omarchy používá jakékoli DNS, které vaše síť rozdá přes DHCP. To můžete přepsat pro celý počítač v _Nastavení > Síť > DNS_, kde jsou Cloudflare a Google na jedno kliknutí. Vyberte _Vlastní_, chcete-li zadat vlastní servery.

Z terminálu `omarchy dns` vytiskne aktuálního poskytovatele a `omarchy dns Cloudflare` jednoho nastaví.

## Připnutí pásma Wi-Fi

Pokud váš router dává 2.4GHz, 5GHz a 6GHz pod stejný název sítě, váš laptop se někdy bude držet toho pomalého. `omarchy network band` ukáže, na kterém pásmu jste, a `omarchy network band 5` ho připne. Použijte `auto`, aby si zase vybíral sám.

Tím se připne pásmo, nikoli konkrétní přístupový bod, takže se mezi AP nadále normálně přesouváte.

## Jak rychlé to je?

_Spouštěč > Test rychlosti > Test rychlosti sítě_ změří vaši skutečnou rychlost stahování a odesílání pomocí dvojice ciferníků. Z terminálu je to `omarchy network speedtest down` nebo `up`. Měří proti vlastní službě Omarchy a počítá pouze své vlastní testovací přenosy, takže ostatní současně běžící stahování mohou výsledek zpomalit, ale nepřičítají se k němu. (Hned vedle v té nabídce sedí test rychlosti disku, pokud měříte druhé úzké hrdlo.)

## Přejmenování počítače

Název vašeho počítače je to, co ostatní stroje vidí v síti a v Tailscale. Vybrali jste ho během nastavení a změníte ho pomocí _Nastavení > Síť > Název hostitele_ v nabídce Omarchy nebo `omarchy setup hostname workshop` v terminálu.

Název může používat písmena, čísla a pomlčky, až 63 znaků, a nesmí začínat ani končit pomlčkou.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz s jednou výjimkou: port 53317, takže sdílení souborů přes LocalSend (viz [GUI](20-guis.md)) funguje hned po vybalení.

SSH, pro vzdálené přihlášení k tomuto počítači, je vypnuté, dokud ho nezapnete pomocí _Nastavení > Zabezpečení > SSH > Povolit přihlášení přes SSH_, což spustí službu, otevře port 22 s omezením rychlosti proti útokům hrubou silou a autorizuje klíč. Docker je také uzamčený, takže kontejnery se nemohou náhodou vystavit světu. Celý příběh najdete v [zabezpečení](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN, která umožňuje jednoduše a bezpečně dosáhnout všech vašich počítačů a serverů přes internet. Nainstalujte ji pomocí _Instalace > Služba > Tailscale_.

Tím získáte panel Tailscale v horní liště, který připojuje a odpojuje váš tailnet (název Tailscale pro vaši soukromou síť strojů), přepíná účty a vybírá výstupní uzel. Vaše vlastní stroje i regiony Mullvad se v tom seznamu objeví.

Panel také prochází vaše stroje a právě tam žije Taildrop, odesílání souborů v Tailscale:

| Klávesa | Na vybraném stroji |
| --- | --- |
| `s` | Odeslat mu soubory |
| `c` | Kopírovat jeho IP |
| `n` | Kopírovat jeho název |
| `d` | Kopírovat jeho úplný název DNS |

Terminálový ekvivalent je `omarchy tailscale send <machine> [file...]`. Soubory odeslané vám automaticky přistanou v `~/Downloads` a oznámení oznamující příchod počká, dokud ho nekliknete otevřít nebo nezavřete, takže soubor, který dorazí, když jste pryč, tam stále bude, když se vrátíte.

Instalace také přidá webovou aplikaci pro administrační konzoli Tailscale.

### Dosažení jiného tailnetu

Tailscale je vždy jen na jednom tailnetu, takže dosažení pracovních strojů z vašeho domácího tailnetu znamená přepínání sem a tam. Most vám to ušetří. Vyberte jiné připojení v panelu Tailscale a stiskněte `b` (nebo jeho tlačítko mostu), přihlaste se k němu v prohlížeči a jeho stroje odpovídají přes ssh na `<machine>.<tailnet>.local`, zatímco Tailscale zůstává, kde je:

```
ssh server.example.com.local
```

To pokrývá vše, co prochází přes ssh, jako git, rsync, scp a vzdálené terminály. Jeho webové stránky se otevírají v Chromium, Chrome a Brave pod jejich vlastními názvy, jako `https://server.example.com` nebo název stroje `ts.net`, jakmile se prohlížeč po přemostění restartuje, což vám Omarchy nabídne udělat za vás. Když je most dole, tyto stránky se připojují přímo, takže se stále otevřou, když je samotný Tailscale na tom tailnetu. Most se v druhém tailnetu objeví jako samostatný stroj, pojmenovaný podle tohoto s `-bridge` na konci, a spouští se znovu při každém přihlášení, dokud znovu nestisknete `b`. Tím ho odhlásíte, což ho nechá v seznamu strojů druhého tailnetu jako offline, dokud ho někdo neodstraní v administrační konzoli. Jeho stroje se také objevují pod Stroje v panelu, pod názvem, kterým je ssh dosáhne, a Taildrop tam funguje s vašimi vlastními zařízeními oběma směry: posílejte jim soubory z panelu a to, co pošlou mostu, přistane v `~/Downloads` jako cokoli jiného. Terminálový ekvivalent je `omarchy tailscale bridge add|remove|list`.

## Další VPN

Tailscale a NordVPN mají instalátory pod _Instalace > Služba_ (viz [komerční aplikace a služby](22-commercial-apps-services.md)). U VPN, kterou vám zaměstnavatel nebo poskytovatel předá jako konfigurační soubor, používáte NetworkManager přímo z terminálu. Panel sítě neuvádí připojení VPN, takže jejich zapínání a vypínání probíhá také tam.

**WireGuard** nepotřebuje nic instalovat. Se souborem `.conf`, který jste dostali:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Připojení je pojmenované podle souboru. NetworkManager povolí automatické připojení pro importovaný tunel. U připojení, které chcete spouštět ručně, spusťte `nmcli connection modify work connection.autoconnect no`. Původní konfigurační soubor uchovávejte v soukromí, protože obsahuje váš soukromý klíč.

**OpenVPN** nejprve potřebuje plugin NetworkManageru, který není předinstalovaný:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` si vyžádá uživatelské jméno a heslo, pokud je VPN chce. `nmtui` umí oba druhy také zapnout a vypnout, pod _Aktivovat připojení_.

## Když to přestane fungovat

Než restartujete, zkuste restartovat dotčený kus samotný: _Aktualizace > Hardware > Wi-Fi_ v nabídce Omarchy. Viz [odstraňování problémů](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Chcete-li zkontrolovat, zda hardware Wi-Fi a Bluetooth vůbec funguje, spusťte `omarchy rollcall`. Viz [funguje všechen můj hardware?](50-troubleshooting.md#is-all-my-hardware-working).
