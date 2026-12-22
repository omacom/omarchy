# Síťování

Chcete-li se připojit k Wi-Fi, klikněte na ikonu sítě v [horní liště](09-the-top-bar.md) nebo stiskněte `Super + Ctrl + N`. Tento panel vyhledá sítě Wi-Fi, ukáže sílu signálu a připojí vás. Ethernet nepotřebuje vůbec nic: zapojíte kabel a funguje to.

Pokud raději zůstanete v terminálu, `nmtui` vám dá stejné ovládací prvky a existuje i skupina příkazů `omarchy network`, popsaná [níže](#networking-from-the-terminal). Za tím vším stojí NetworkManager, standardní linuxová síťová služba.

## Přihlašování k Wi-Fi v hotelech a na letištích

Hotely, letiště a kavárny vás často nechají připojit se k jejich Wi-Fi, ale zablokují internet, dokud se nepřihlásíte nebo na webové stránce nepřijmete jejich podmínky. Omarchy pozná, když síť něco takového dělá.

1. Připojte se k síti jako obvykle z panelu sítě (`Super + Ctrl + N`).
2. Síť je označená jako _Vyžaduje se přihlášení_ a panel zobrazuje tlačítko _Přihlásit se k síti_. Klikněte na něj.
3. Přihlašovací stránka sítě se otevře v malém plovoucím okně. Přihlaste se nebo přijměte podmínky.
4. Jakmile jste online, okno se samo zavře.

Pokud používáte výstupní uzel [Tailscale](#tailscale), Omarchy ho během přihlašování pozastaví, protože přihlašovací stránka není přes tunel dostupná, a jakmile jste online, stejný výstupní uzel zase zapne. Oznámení vám řekne, když udělá obojí.

Pokud panel místo toho hlásí _Omezený přístup k internetu_, síť nemá žádnou přihlašovací stránku, kterou by mohla nabídnout. Je připojená, ale internet za ní neodpovídá.

## Sdílení vaší Wi-Fi

Místo abyste nahlas četli dlouhé heslo, spusťte _Nastavení > Síť > QR kód_ v nabídce Omarchy (`Super + Space`), když jste na Wi-Fi. Tím se na obrazovce objeví QR kód, který může naskenovat fotoaparát jakéhokoli telefonu a připojit se. Je to jedna z těch věcí, které budete používat častěji, než byste čekali, jakmile o ní víte.

Pokud skutečně potřebujete samotné heslo, vytiskne ho `omarchy network password <interface>`.

## Wi-Fi v práci a na univerzitě

U sítě eduroam nebo pracovní Wi-Fi postupujte podle linuxových pokynů k nastavení od vaší instituce. Použijte profil připojení, který poskytuje, nebo v NetworkManageru nakonfigurujte metodu ověřování, důvěryhodný certifikát a název serveru, které určuje.

Panel sítě Omarchy a jeho příkaz pro Wi-Fi dokážou vytvořit profil PEAP/MSCHAPv2 z uživatelského jména a přístupové fráze. Oba nechávají nastavení certifikátu serveru prázdné, takže váš počítač nemůže ověřit, že síť patří vaší instituci.

## Skryté sítě

Síť, která nevysílá svůj název, nebude v seznamu, takže se k ní připojíte podle názvu z terminálu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Pokud budete vyzváni, zadejte heslo k Wi-Fi. NetworkManager připojení uloží pro příště.

## Statická IP na Ethernetu

Ethernet získává svou adresu automaticky. Pokud potřebujete pevnou, třeba pro server nebo pro síť bez DHCP, nastavte ji z terminálu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnoví automatické adresování a `omarchy network ethernet status` ukáže rychlost linky a aktuální adresu. Pokud nastavíte DNS pomocí `--dns`, drátový profil si toto nastavení ponechá. Chcete-li obnovit automatické DNS v celém systému, zvolte _Nastavení > Síť > DNS > DHCP_.

## Síťování z terminálu

Vše, co dělá panel sítě, má svůj příkaz, který používá i váš agent:

| Příkaz | Co dělá |
| --- | --- |
| `omarchy network wifi status` | Rádio, připojení, signál, pásmo a IP |
| `omarchy network wifi list --rescan` | Blízké sítě (`--known` pro uložené) |
| `omarchy network wifi connect <ssid>` | Připojit se k síti |
| `omarchy network wifi disconnect` | Opustit aktuální síť |
| `omarchy network wifi forget <ssid>` | Smazat uloženou síť |
| `omarchy network wifi on`, `off`, `toggle` | Rádio Wi-Fi |
| `omarchy network ethernet status` | Drátová rozhraní, rychlost linky a IP |
| `omarchy network ethernet static`, `dhcp` | Pevná nebo automatická adresa |

Přidejte k většině z nich `--json` pro výstup, který může číst skript.

## DNS

Omarchy používá jakékoli DNS, které vaše síť rozdává přes DHCP. Můžete to přepsat pro celý počítač v _Nastavení > Síť > DNS_, kde jsou Cloudflare a Google na jedno kliknutí. Zvolte _Vlastní_, chcete-li zadat vlastní servery.

Z terminálu `omarchy dns` vytiskne aktuálního poskytovatele a `omarchy dns Cloudflare` jednoho nastaví.

## Připnutí pásma Wi-Fi

Pokud váš router dává 2.4GHz, 5GHz a 6GHz pod stejný název sítě, váš notebook se někdy bude držet toho pomalého. `omarchy network band` ukáže, na kterém pásmu jste, a `omarchy network band 5` ho připne. Použijte `auto`, aby si zase vybíral sám.

Tím se připne pásmo, ne konkrétní přístupový bod, takže dál normálně přecházíte mezi APs.

## Jak je to rychlé?

_Spouštěč > Test rychlosti > Test rychlosti sítě_ změří vaši skutečnou rychlost stahování a odesílání pomocí dvojice ukazatelů. Z terminálu je to `omarchy network speedtest down` nebo `up`. Měří proti vlastní službě Omarchy a započítává pouze vlastní testovací přenosy, takže ostatní stahování běžící ve stejnou dobu mohou výsledek zpomalit, ale nepřičítají se k němu. (Hned vedle v této nabídce sedí test rychlosti disku, pokud zrovna měříte výkon toho druhého úzkého hrdla.)

## Přejmenování počítače

Název vašeho počítače je to, co ostatní počítače vidí v síti a v Tailscale. Vybrali jste ho během nastavení a změníte ho pomocí _Nastavení > Síť > Hostname_ v nabídce Omarchy nebo pomocí `omarchy setup hostname workshop` v terminálu.

Název může používat písmena, čísla a spojovníky, má až 63 znaků a nemůže začínat ani končit spojovníkem.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s jednou výjimkou: port 53317, takže sdílení souborů přes LocalSend (viz [GUIs](20-guis.md)) funguje hned po vybalení.

SSH, pro vzdálené přihlášení k tomuto počítači, je vypnuté, dokud ho nezapnete pomocí _Nastavení > Zabezpečení > SSH > Povolit přihlášení přes SSH_, což spustí službu, otevře port 22 s omezením rychlosti proti útokům hrubou silou a autorizuje klíč. Docker je také uzamčený, takže kontejnery se nemohou náhodou vystavit světu. Celý příběh najdete v [zabezpečení](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN, díky které je dosažení všech vašich počítačů a serverů přes internet jednoduché a bezpečné. Nainstalujete ji pomocí _Instalace > Služba > Tailscale_.

Tím získáte panel Tailscale v horní liště, který připojuje a odpojuje váš tailnet (tak Tailscale říká vaší soukromé síti počítačů), přepíná účty a vybírá výstupní uzel. V tomto seznamu se objeví jak vaše vlastní počítače, tak regiony Mullvad.

Panel také prochází vaše počítače a právě tam žije Taildrop, posílání souborů od Tailscale:

| Klávesa | Na vybraném počítači |
| --- | --- |
| `s` | Poslat mu soubory |
| `c` | Zkopírovat jeho IP |
| `n` | Zkopírovat jeho název |
| `d` | Zkopírovat jeho úplný název DNS |

Terminálový ekvivalent je `omarchy tailscale send <machine> [file...]`. Soubory poslané vám automaticky přistanou v `~/Downloads` a oznámení oznamující příchod čeká, dokud ho nekliknete pro otevření nebo ho nezavřete, takže soubor, který dorazí, když jste pryč, tam pořád je, když se vrátíte.

Instalace také přidá webovou aplikaci pro administrační konzoli Tailscale.

### Přístup k jinému tailnetu

Tailscale je vždy jen na jednom tailnetu, takže dosažení pracovních počítačů z vašeho domácího tailnetu znamená přepínání sem a tam. Most vás toho ušetří. Vyberte druhé připojení v panelu Tailscale a stiskněte `b` (nebo jeho tlačítko mostu), přihlaste se k němu v prohlížeči a jeho počítače odpovídají přes ssh na `<machine>.<tailnet>.local`, zatímco Tailscale zůstává tam, kde je:

```
ssh server.example.com.local
```

To pokrývá vše, co jde přes ssh, jako git, rsync, scp a vzdálené terminály. Fungují i vzdálená úložiště Git jako `https://server.example.com/app.git`, na standardním portu. Jeho webové stránky se otevírají v Chromium, Chrome a Brave pod svými vlastními názvy, jako `https://server.example.com` nebo pod názvem `ts.net` daného počítače, jakmile se prohlížeč po přemostění restartuje, což vám Omarchy nabídne udělat za vás. Zatímco je most dole, tyto stránky se připojují přímo, takže se pořád otevírají, když je Tailscale samotný na onom tailnetu. Most se v druhém tailnetu ukazuje jako počítač sám o sobě, pojmenovaný podle tohoto počítače s `-bridge` na konci, a spouští se znovu při každém přihlášení, dokud znovu nestisknete `b`. Tím se odhlásí, což ho nechá v seznamu počítačů druhého tailnetu jako offline, dokud ho někdo neodebere v administrační konzoli. Jeho počítače se také ukazují v panelu pod Počítače, pod názvem, kterým je ssh dosáhne, a Taildrop s vašimi vlastními zařízeními tam funguje oběma směry: posílejte jim soubory z panelu a to, co pošlou mostu, přistane v `~/Downloads` jako cokoli jiného. Terminálový ekvivalent je `omarchy tailscale bridge add|remove|list`.

## Další VPN

Tailscale a NordVPN mají instalátory v _Instalace > Služba_ (viz [komerční aplikace a služby](22-commercial-apps-services.md)). Pro VPN, kterou vám zaměstnavatel nebo poskytovatel předá jako konfigurační soubor, používáte NetworkManager přímo z terminálu. Panel sítě připojení VPN neuvádí, takže jejich zapínání a vypínání probíhá také tam.

**WireGuard** nepotřebuje nic instalovat. Se souborem `.conf`, který jste dostali:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Připojení je pojmenované podle souboru. NetworkManager pro importovaný tunel povolí automatické připojení. Pro připojení, které chcete spouštět ručně, spusťte `nmcli connection modify work connection.autoconnect no`. Původní konfigurační soubor uchovávejte v soukromí, protože obsahuje váš soukromý klíč.

**OpenVPN** nejdřív potřebuje plugin NetworkManageru, který není předinstalovaný:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` se v případě potřeby zeptá na uživatelské jméno a heslo, pokud je VPN chce. `nmtui` umí zapnout a vypnout oba druhy také, pod _Aktivovat připojení_.

## Když to přestane fungovat

Než restartujete, zkuste restartovat jen ten problematický kousek samotný: _Aktualizace > Hardware > Wi-Fi_ v nabídce Omarchy. Viz [řešení problémů](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Chcete-li zkontrolovat, zda hardware Wi-Fi a Bluetooth vůbec funguje, spusťte `omarchy rollcall`. Viz [funguje všechen můj hardware?](50-troubleshooting.md#is-all-my-hardware-working).
