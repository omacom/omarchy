# Sítě

Chcete-li se připojit k Wi-Fi, klikněte na ikonu sítě v [horní liště](09-the-top-bar.md) nebo stiskněte `Super + Ctrl + N`. Tento panel vyhledá sítě Wi-Fi, ukáže sílu signálu a připojí vás. Ethernet nepotřebuje vůbec nic: zapojíte ho a funguje.

Pokud raději zůstanete v terminálu, `nmtui` vám dá stejné ovládací prvky a je tu také skupina příkazů `omarchy network`, popsaná [níže](#networking-from-the-terminal). Za tím vším stojí NetworkManager, standardní linuxová služba pro práci se sítí.

## Přihlašování k Wi-Fi v hotelu a na letišti

Hotely, letiště a kavárny vás často nechají připojit se k jejich Wi-Fi, ale zablokují internet, dokud se nepřihlásíte nebo na webové stránce nepřijmete jejich podmínky. Omarchy pozná, když síť dělá právě tohle.

1. Připojte se k síti jako obvykle z panelu sítě (`Super + Ctrl + N`).
2. Síť je označená jako _Vyžaduje přihlášení_ a panel zobrazuje tlačítko _Přihlásit se k síti_. Klikněte na něj.
3. Přihlašovací stránka sítě se otevře v malém plovoucím okně. Přihlaste se nebo přijměte podmínky.
4. Okno se samo zavře, jakmile budete online.

Pokud používáte výstupní uzel [Tailscale](#tailscale), Omarchy ho během přihlašování pozastaví, protože přihlašovací stránku nelze přes tunel otevřít, a stejný výstupní uzel zase zapne, jakmile budete online. Oznámení vám řekne, když udělá obojí.

Pokud panel místo toho říká _Omezený přístup k internetu_, síť nemá žádnou přihlašovací stránku, kterou by mohla nabídnout. Je připojená, ale internet za ní neodpovídá.

## Sdílení vaší Wi-Fi

Místo abyste dlouhé heslo četli nahlas, spusťte v nabídce Omarchy (`Super + Space`), když jste připojení k Wi-Fi, _Nastavení > Síť > QR Code_. Tím se na obrazovce zobrazí QR kód, který naskenuje fotoaparát libovolného telefonu a připojí se. Je to jedna z těch věcí, které budete používat častěji, než byste čekali, jakmile víte, že tam je.

Pokud skutečně potřebujete samotné heslo, vypíše ho `omarchy network password <interface>`.

## Pracovní a univerzitní Wi-Fi

U eduroam nebo pracovní Wi-Fi postupujte podle pokynů vaší instituce pro nastavení v Linuxu. Použijte profil připojení, který poskytuje, nebo v NetworkManageru nakonfigurujte metodu ověřování, důvěryhodný certifikát a název serveru, které určuje.

Panel sítě Omarchy a jeho příkaz pro Wi-Fi umí z uživatelského jména a přístupové fráze vytvořit profil PEAP/MSCHAPv2. Oba nechávají nastavení certifikátu serveru prázdné, takže váš počítač nemůže ověřit, že síť patří vaší instituci.

## Skryté sítě

Síť, která nevysílá své jméno, nebude na seznamu, takže se k ní z terminálu připojíte podle jména:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Pokud budete vyzváni, zadejte heslo k Wi-Fi. NetworkManager připojení uloží pro příště.

## Statická IP na Ethernetu

Ethernet získává adresu automaticky. Pokud potřebujete pevnou, třeba pro server nebo pro síť bez DHCP, nastavte ji z terminálu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` obnoví automatické adresování a `omarchy network ethernet status` ukáže rychlost linky a aktuální adresu. Pokud nastavíte DNS pomocí `--dns`, profil kabelového připojení si toto nastavení ponechá. Chcete-li obnovit automatické DNS v celém systému, zvolte _Nastavení > Síť > DNS > DHCP_.

## Síťování z terminálu

Vše, co umí panel sítě, má také příkaz, který používá i váš agent:

| Příkaz | Co dělá |
| --- | --- |
| `omarchy network wifi status` | Rádio, připojení, signál, pásmo a IP |
| `omarchy network wifi list --rescan` | Blízké sítě (`--known` pro uložené) |
| `omarchy network wifi connect <ssid>` | Připojit se k síti |
| `omarchy network wifi disconnect` | Opustit aktuální síť |
| `omarchy network wifi forget <ssid>` | Smazat uloženou síť |
| `omarchy network wifi on`, `off`, `toggle` | Rádio Wi-Fi |
| `omarchy network ethernet status` | Kabelová rozhraní, rychlost linky a IP |
| `omarchy network ethernet static`, `dhcp` | Pevná nebo automatická adresa |

K většině z nich přidejte `--json` pro výstup, který může číst skript.

## DNS

Omarchy používá jakékoli DNS, které vaše síť předává přes DHCP. To můžete pro celý počítač přepsat v _Nastavení > Síť > DNS_, kde jsou Cloudflare a Google na jedno kliknutí. Vyberte _Vlastní_ a zadejte vlastní servery.

Z terminálu `omarchy dns` vypíše aktuálního poskytovatele a `omarchy dns Cloudflare` jednoho nastaví.

## Připnutí pásma Wi-Fi

Pokud váš router dává 2.4GHz, 5GHz a 6GHz pod stejný název sítě, váš notebook se někdy bude držet toho pomalého. `omarchy network band` ukáže, ve kterém pásmu jste, a `omarchy network band 5` ho připne. Použijte `auto`, aby si znovu vybíral sám.

Tím se připne pásmo, nikoli konkrétní přístupový bod, takže dál normálně přecházíte mezi AP.

## Jak je to rychlé?

_Spouštěč > Test rychlosti > Test rychlosti sítě_ změří vaši skutečnou rychlost stahování a odesílání pomocí dvojice ciferníků. Z terminálu je to `omarchy network speedtest down` nebo `up`. Měří proti vlastní službě Omarchy a počítá pouze své vlastní testovací přenosy, takže ostatní souběžně běžící stahování mohou výsledek zpomalit, ale nepřičítají se do něj. (V té nabídce hned vedle sedí test rychlosti disku, pokud měříte výkon toho druhého úzkého hrdla.)

## Přejmenování počítače

Jméno vašeho počítače je to, co ostatní stroje vidí v síti a v Tailscale. Vybrali jste ho při nastavení a změníte ho pomocí _Nastavení > Síť > Název hostitele_ v nabídce Omarchy nebo `omarchy setup hostname workshop` v terminálu.

Název může používat písmena, čísla a spojovníky, až 63 znaků, a nesmí začínat ani končit spojovníkem.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s jednou výjimkou: port 53317, takže sdílení souborů přes LocalSend (viz [GUI](20-guis.md)) funguje hned po vybalení.

SSH, tedy vzdálené přihlašování k tomuto stroji, je vypnuté, dokud ho nezapnete pomocí _Nastavení > Zabezpečení > SSH > Povolit přihlašování přes SSH_, což spustí službu, otevře port 22 s omezením rychlosti proti útokům hrubou silou a autorizuje klíč. Také Docker je uzamčený, takže se kontejnery nemohou náhodou vystavit světu. Celý příběh najdete v [zabezpečení](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN, díky které je dosažení všech vašich počítačů a serverů přes internet jednoduché a bezpečné. Nainstalujete ho pomocí _Instalace > Služba > Tailscale_.

Tím získáte panel Tailscale v horní liště, který připojuje a odpojuje váš tailnet (tak Tailscale říká vaší soukromé síti strojů), přepíná účty a vybírá výstupní uzel. V tomto seznamu se zobrazují jak vaše vlastní stroje, tak regiony Mullvad.

Panel také prochází vaše stroje a právě tam žije Taildrop, posílání souborů od Tailscale:

| Klíč | Na vybraném stroji |
| --- | --- |
| `s` | Poslat mu soubory |
| `c` | Kopírovat jeho IP |
| `n` | Kopírovat jeho jméno |
| `d` | Kopírovat jeho úplné jméno DNS |

Ekvivalent v terminálu je `omarchy tailscale send <machine> [file...]`. Soubory poslané vám automaticky přistanou v `~/Downloads` a oznámení oznamující příchod čeká, dokud ho kliknutím neotevřete nebo nezavřete, takže soubor, který dorazí, když jste pryč, tam stále je, až se vrátíte.

Jeho instalace také přidá webovou aplikaci pro administrační konzoli Tailscale.

## Další VPN

Tailscale a NordVPN mají instalátory v _Instalace > Služba_ (viz [komerční aplikace a služby](22-commercial-apps-services.md)). U VPN, kterou vám zaměstnavatel nebo poskytovatel předá jako konfigurační soubor, používáte NetworkManager přímo z terminálu. Panel sítě připojení VPN neuvádí, takže jejich zapínání a vypínání probíhá také tam.

**WireGuard** nepotřebuje nic instalovat. S `.conf` souborem, který jste dostali:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Připojení je pojmenované podle souboru. NetworkManager u importovaného tunelu povolí automatické připojení. U připojení, které chcete spouštět ručně, spusťte `nmcli connection modify work connection.autoconnect no`. Původní konfigurační soubor uchovávejte v soukromí, protože obsahuje váš soukromý klíč.

**OpenVPN** nejprve potřebuje plugin NetworkManageru, který není předinstalovaný:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` si vyžádá uživatelské jméno a heslo, pokud je VPN chce. `nmtui` umí oba druhy také zapnout a vypnout, v části _Aktivovat připojení_.

## Když to přestane fungovat

Než budete restartovat počítač, zkuste samostatně restartovat problematický kus: _Aktualizace > Hardware > Wi-Fi_ v nabídce Omarchy. Viz [řešení potíží](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Chcete-li zkontrolovat, zda hardware Wi-Fi a Bluetooth vůbec funguje, spusťte `omarchy rollcall`. Viz [funguje všechen můj hardware?](50-troubleshooting.md#is-all-my-hardware-working).
