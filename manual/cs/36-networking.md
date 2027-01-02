# Síťové připojení

Chcete-li se připojit k Wi-Fi, klikněte na ikonu sítě v [horní liště](09-the-top-bar.md) nebo stiskněte `Super + Ctrl + N`. Ten panel vyhledá sítě Wi-Fi, ukáže sílu signálu a připojí vás. Ethernet nepotřebuje vůbec nic: zapojíte kabel a funguje to.

Pokud raději zůstanete v terminálu, `nmtui` vám dá stejné ovládací prvky a je tu také skupina příkazů `omarchy network`, popsaná [níže](#networking-from-the-terminal). Za tím vším stojí NetworkManager, standardní linuxová služba pro práci se sítí.

## Přihlášení k Wi-Fi v hotelu a na letišti

Hotely, letiště a kavárny vám často dovolí připojit se k jejich Wi-Fi, ale zablokují internet, dokud se nepřihlásíte nebo na webové stránce nepřijmete jejich podmínky. Omarchy pozná, když síť něco takového dělá.

1. Připojte se k síti jako obvykle z panelu sítě (`Super + Ctrl + N`).
2. Síť je označená jako _Vyžaduje se přihlášení_ a panel zobrazuje tlačítko _Přihlásit se k síti_. Klikněte na něj.
3. Přihlašovací stránka sítě se otevře v malém plovoucím okně. Přihlaste se nebo přijměte podmínky.
4. Jakmile budete online, okno se samo zavře.

Pokud používáte výstupní uzel [Tailscale](#tailscale), Omarchy ho během přihlašování pozastaví, protože přihlašovací stránku přes tunel nelze otevřít, a stejný výstupní uzel znovu zapne, jakmile budete online. Oznámení vám řekne, když udělá obojí.

Pokud panel místo toho říká _Omezený přístup k internetu_, síť nemá žádnou přihlašovací stránku, kterou by mohla nabídnout. Je připojená, ale internet za ní neodpovídá.

## Sdílení vaší Wi-Fi

Spíše než abyste dlouhé heslo četli nahlas, spusťte _Nastavení > Síť > QR kód_ v nabídce Omarchy (`Super + Space`), když jste na Wi-Fi. Tím se na obrazovce zobrazí QR kód, který může naskenovat fotoaparát jakéhokoli telefonu a připojit se. Je to jedna z těch věcí, které budete používat častěji, než byste čekali, jakmile o ní víte.

Pokud skutečně potřebujete samotné heslo, vytiskne ho `omarchy network password <interface>`.

## Pracovní a univerzitní Wi-Fi

V případě eduroam nebo pracovní Wi-Fi postupujte podle pokynů vaší instituce pro nastavení v Linuxu. Použijte profil připojení, který poskytuje, nebo v NetworkManageru nakonfigurujte metodu ověřování, důvěryhodný certifikát a název serveru, které uvádí.

Panel sítě Omarchy a jeho příkaz pro Wi-Fi umí z uživatelského jména a hesla vytvořit profil PEAP/MSCHAPv2. Oba nechávají nastavení certifikátu serveru prázdné, takže váš počítač nemůže ověřit, že síť patří vaší instituci.

## Skryté sítě

Síť, která nevysílá své jméno, nebude na seznamu, takže se k ní připojíte podle jména z terminálu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Pokud budete vyzváni, zadejte heslo k Wi-Fi. NetworkManager připojení uloží pro příště.

## Statická IP adresa na Ethernetu

Ethernet dostává svou adresu automaticky. Pokud potřebujete pevnou, třeba pro server nebo pro síť bez DHCP, nastavte ji z terminálu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnoví automatické přidělování adres a `omarchy network ethernet status` ukáže rychlost linky a aktuální adresu. Pokud nastavíte DNS pomocí `--dns`, kabelový profil si toto nastavení ponechá. Chcete-li v celém systému obnovit automatické DNS, zvolte _Nastavení > Síť > DNS > DHCP_.

## Síťové připojení z terminálu

Všechno, co panel sítě dělá, má svůj příkaz, který používá i váš agent:

| Příkaz | Co dělá |
| --- | --- |
| `omarchy network wifi status` | Rádio, připojení, signál, pásmo a IP |
| `omarchy network wifi list --rescan` | Okolní sítě (`--known` pro uložené) |
| `omarchy network wifi connect <ssid>` | Připojit se k síti |
| `omarchy network wifi disconnect` | Opustit aktuální síť |
| `omarchy network wifi forget <ssid>` | Smazat uloženou síť |
| `omarchy network wifi on`, `off`, `toggle` | Rádio Wi-Fi |
| `omarchy network ethernet status` | Kabelová rozhraní, rychlost linky a IP |
| `omarchy network ethernet static`, `dhcp` | Pevná nebo automatická adresa |

K většině z nich přidejte `--json`, abyste dostali výstup, který může číst skript.

## DNS

Omarchy používá DNS, které vaše síť rozdává přes DHCP. To můžete přepsat pro celý počítač v části _Nastavení > Síť > DNS_, kde jsou Cloudflare a Google na jedno kliknutí. Zvolte _Vlastní_, chcete-li zadat vlastní servery.

Z terminálu `omarchy dns` vytiskne aktuálního poskytovatele a `omarchy dns Cloudflare` jednoho nastaví.

## Připnutí pásma Wi-Fi

Pokud váš router dává 2.4GHz, 5GHz a 6GHz pod stejný název sítě, váš laptop se občas bude držet toho pomalého. `omarchy network band` ukáže, na kterém pásmu jste, a `omarchy network band 5` ho připne. Použijte `auto`, chcete-li ho nechat znovu vybírat samo.

Tím se připne pásmo, nikoli konkrétní přístupový bod, takže mezi AP se dál normálně přesouváte.

## Jak rychlé to je?

_Spustit > Test rychlosti > Síť_ měří vaši skutečnou rychlost stahování a odesílání pomocí dvojice ciferníků. Z terminálu je to `omarchy network speedtest down` nebo `up`. Měří proti vlastní službě Omarchy a počítá jen své vlastní testovací přenosy, takže ostatní stahování běžící ve stejnou dobu mohou výsledek zpomalit, ale nepřičítají se k němu. (V té nabídce hned vedle sedí test rychlosti disku, pokud měříte druhé úzké hrdlo.)

## Přejmenování počítače

Jméno vašeho počítače je to, co ostatní počítače vidí na síti a v Tailscale. Vybrali jste ho během nastavení a změníte ho v nabídce Omarchy v části _Nastavení > Síť > Název hostitele_, nebo v terminálu příkazem `omarchy setup hostname workshop`.

Název může používat písmena, čísla a pomlčky, může mít až 63 znaků a nemůže začínat ani končit pomlčkou.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s jednou výjimkou: port 53317, takže sdílení souborů přes LocalSend (viz [GUI aplikace](20-guis.md)) funguje okamžitě bez dalšího nastavování.

SSH, pro vzdálené přihlášení k tomuto počítači, je vypnuté, dokud ho nezapnete v části _Nastavení > Zabezpečení > SSH > Povolit přihlášení_, která spustí službu, otevře port 22 s omezením rychlosti proti útokům hrubou silou a autorizuje klíč. Docker je také uzamčený, takže kontejnery se nemohou náhodou vystavit světu. Celý příběh najdete v části [zabezpečení](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN, díky které je přístup ke všem vašim počítačům a serverům přes internet jednoduchý a bezpečný. Nainstalujete ji v části _Instalace > Služba > Tailscale_.

Tím získáte panel Tailscale v horní liště, který připojuje a odpojuje váš tailnet (tak Tailscale říká vaší soukromé síti počítačů), přepíná účty a vybírá výstupní uzel. Vaše vlastní počítače i regiony Mullvad se v tom seznamu zobrazují.

Panel také prochází vaše počítače a právě tam žije Taildrop, odesílání souborů od Tailscale:

| Klávesa | Na vybraném počítači |
| --- | --- |
| `s` | Odeslat mu soubory |
| `c` | Kopírovat jeho IP |
| `n` | Kopírovat jeho jméno |
| `d` | Kopírovat jeho úplné jméno DNS |

Terminálový ekvivalent je `omarchy tailscale send <machine> [file...]`. Soubory odeslané vám automaticky přistanou v `~/Downloads` a oznámení o příchodu čeká, dokud ho nekliknete otevřít nebo ho nezavřete, takže soubor, který dorazí, když jste pryč, tam bude i po vašem návratu.

Instalace přidá také webovou aplikaci pro administrační konzoli Tailscale.

### Přístup k jinému tailnetu

Tailscale je vždy jen na jednom tailnetu, takže přístup k pracovním počítačům z vašeho domácího tailnetu znamená přepínat sem a tam. Most vám to ušetří. Vyberte druhé připojení v panelu Tailscale a stiskněte `b` (nebo jeho tlačítko mostu), přihlaste se k němu v prohlížeči a jeho počítače odpovídají přes ssh na adrese `<machine>.<tailnet>.local`, zatímco Tailscale zůstává tam, kde je:

```
ssh server.example.com.local
```

To pokrývá vše, co prochází přes ssh, jako git, rsync, scp a vzdálené terminály. Vzdálená úložiště Gitu jako `https://server.example.com/app.git` fungují také, na standardním portu. Jeho webové stránky se otevírají v prohlížečích Chromium, Chrome a Brave pod jejich vlastními jmény, jako `https://server.example.com` nebo jméno `ts.net` daného počítače, jakmile se prohlížeč po vytvoření mostu restartuje, což vám Omarchy nabídne udělat za vás. Když most neběží, tyto stránky se připojují přímo, takže se pořád otevírají, když je samotný Tailscale na daném tailnetu. Most se v druhém tailnetu zobrazuje jako samostatný počítač, pojmenovaný podle tohoto počítače s příponou `-bridge` na konci, a znovu se spouští při každém přihlášení, dokud znovu nestisknete `b`. Tím se odhlásí, což ho v seznamu počítačů druhého tailnetu zanechá jako offline, dokud ho někdo neodstraní v administrační konzoli. Jeho počítače se také zobrazují v panelu v části Počítače, pod jménem, na kterém je ssh najde, a Taildrop tam s vašimi vlastními zařízeními funguje oběma směry: posílejte jim soubory z panelu a to, co pošlou mostu, přistane v `~/Downloads` jako cokoli jiného. Terminálový ekvivalent je `omarchy tailscale bridge add|remove|list`.

## Další VPN

Tailscale a NordVPN mají instalátory v části _Instalace > Služba_ (viz [komerční aplikace a služby](22-commercial-apps-services.md)). Pro VPN, kterou vám zaměstnavatel nebo poskytovatel předá jako konfigurační soubor, použijete NetworkManager přímo z terminálu. Panel sítě připojení VPN neuvádí, takže jejich zapínání a vypínání probíhá také tam.

**WireGuard** nepotřebuje nic instalovat. S předaným souborem `.conf`:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Připojení je pojmenované podle souboru. NetworkManager pro importovaný tunel povolí automatické připojení. U připojení, které chcete spouštět ručně, spusťte `nmcli connection modify work connection.autoconnect no`. Původní konfigurační soubor uchovávejte v soukromí, protože obsahuje váš soukromý klíč.

**OpenVPN** nejprve potřebuje plugin NetworkManageru, který není předinstalovaný:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` se zeptá na uživatelské jméno a heslo, pokud je VPN chce. `nmtui` umí zapnout a vypnout oba druhy také, v části _Aktivovat připojení_.

## Když to přestane fungovat

Před restartováním zkuste restartovat jen vadný kus samostatně: _Aktualizace > Hardware > Wi-Fi_ v nabídce Omarchy. Viz [řešení potíží](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Chcete-li zkontrolovat, zda hardware pro Wi-Fi a Bluetooth vůbec funguje, spusťte `omarchy rollcall`. Viz [funguje všechen můj hardware?](50-troubleshooting.md#is-all-my-hardware-working).
