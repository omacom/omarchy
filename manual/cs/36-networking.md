# Sítě

Chcete-li se připojit k Wi-Fi, klikněte na ikonu sítě v [horní liště](09-the-top-bar.md) nebo stiskněte `Super + Ctrl + N`. Ten panel vyhledá sítě Wi-Fi, ukáže sílu signálu a připojí vás. U Ethernetu není potřeba vůbec nic: zapojíte kabel a funguje to.

Pokud raději zůstáváte v terminálu, `nmtui` vám nabídne stejné ovládání a existuje i skupina příkazů `omarchy network`, popsaná [níže](#networking-from-the-terminal). Za tím vším stojí NetworkManager, standardní služba pro práci se sítí v Linuxu.

## Přihlašování k Wi-Fi v hotelech a na letištích

Hotely, letiště a kavárny vám často dovolí připojit se k jejich Wi-Fi, ale zablokují internet, dokud se nepřihlásíte nebo na webové stránce nepřijmete jejich podmínky. Omarchy pozná, když síť něco takového dělá.

1. Připojte se k síti jako obvykle z panelu sítě (`Super + Ctrl + N`).
2. Síť je označená jako _Vyžaduje se přihlášení_ a panel zobrazuje tlačítko _Přihlásit se k síti_. Klikněte na něj.
3. Přihlašovací stránka sítě se otevře v malém plovoucím okně. Přihlaste se nebo přijměte podmínky.
4. Jakmile budete online, okno se samo zavře.

Pokud používáte výstupní uzel služby [Tailscale](#tailscale), Omarchy ho během přihlašování pozastaví, protože přihlašovací stránku přes tunel nelze otevřít, a jakmile budete online, stejný výstupní uzel zase zapne. Oznámení vám řekne, když udělá obojí.

Pokud panel místo toho říká _Omezený přístup k internetu_, síť nemá žádnou přihlašovací stránku, kterou by mohla nabídnout. Je připojená, ale internet za ní neodpovídá.

## Sdílení vaší Wi-Fi

Místo abyste nahlas četli dlouhé heslo, spusťte při připojení k Wi-Fi _Nastavení > Síť > QR kód_ v nabídce Omarchy (`Super + Space`). Tím se na obrazovce objeví QR kód, který může naskenovat fotoaparát jakéhokoli telefonu a připojit se. Je to jedna z těch věcí, které budete používat častěji, než byste čekali, jakmile o ní víte.

Pokud skutečně potřebujete samotné heslo, vytiskne ho příkaz `omarchy network password <interface>`.

## Wi-Fi v práci a na univerzitě

U sítě eduroam nebo pracovní Wi-Fi postupujte podle pokynů vaší instituce pro nastavení v Linuxu. Použijte profil připojení, který poskytuje, nebo v NetworkManageru nakonfigurujte metodu ověřování, důvěryhodný certifikát a název serveru, které určuje.

Panel sítě v Omarchy a jeho příkaz pro Wi-Fi dokážou z uživatelského jména a přístupové fráze vytvořit profil PEAP/MSCHAPv2. Oba nechávají nastavení certifikátu serveru prázdné, takže váš počítač nemůže ověřit, že síť patří vaší instituci.

## Skryté sítě

Síť, která nevysílá své jméno, nebude na seznamu, takže se k ní připojíte podle jména z terminálu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Pokud k tomu budete vyzváni, zadejte heslo k Wi-Fi. NetworkManager připojení uloží pro příště.

## Statická IP na Ethernetu

Ethernet získá svou adresu automaticky. Pokud potřebujete pevnou, řekněme pro server nebo pro síť bez DHCP, nastavte ji z terminálu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Příkaz `omarchy network ethernet dhcp` obnoví automatické přidělování adres a `omarchy network ethernet status` ukáže rychlost linky a aktuální adresu. Pokud nastavíte DNS pomocí `--dns`, kabelový profil si toto nastavení ponechá. Chcete-li obnovit automatické DNS v celém systému, zvolte _Nastavení > Síť > DNS > DHCP_.

## Práce se sítí z terminálu

Všechno, co dělá panel sítě, má svůj příkaz, který používá i váš agent:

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

Přidejte k většině z nich `--json` pro výstup, který může číst skript.

## DNS

Omarchy používá DNS, které vaše síť předá přes DHCP. Můžete to pro celý počítač přepsat v části _Nastavení > Síť > DNS_, kde jsou Cloudflare a Google na jedno kliknutí. Vyberte _Vlastní_ a zadejte vlastní servery.

Z terminálu příkaz `omarchy dns` vytiskne aktuálního poskytovatele a `omarchy dns Cloudflare` jednoho nastaví.

## Připnutí pásma Wi-Fi

Pokud váš router dává 2.4GHz, 5GHz a 6GHz pod stejný název sítě, váš notebook se někdy bude držet toho pomalého. Příkaz `omarchy network band` ukáže, na kterém pásmu jste, a `omarchy network band 5` ho připne. Použijte `auto`, aby si zase vybíral sám.

Tím se připne pásmo, ne konkrétní přístupový bod, takže mezi AP se dál normálně přesouváte.

## Jak je to rychlé?

Část _Spouštěč > Test rychlosti > Test rychlosti sítě_ změří vaši skutečnou rychlost odesílání a stahování pomocí dvojice ručičkových ukazatelů. Z terminálu je to `omarchy network speedtest down` nebo `up`. Měří proti vlastní službě Omarchy a počítá jen své vlastní testovací přenosy, takže jiná stahování probíhající ve stejnou dobu mohou výsledek zpomalit, ale nepřičítají se k němu. (Hned vedle v té nabídce sedí test rychlosti disku, pokud zrovna měříte to druhé úzké hrdlo.)

## Přejmenování počítače

Jméno vašeho počítače je to, co ostatní stroje vidí na síti a v Tailscale. Vybrali jste ho během nastavení a změníte ho v nabídce Omarchy v části _Nastavení > Síť > Název hostitele_ nebo v terminálu příkazem `omarchy setup hostname workshop`.

Jméno může používat písmena, čísla a pomlčky, může mít až 63 znaků a nemůže začínat ani končit pomlčkou.

## Firewall

Firewall je ve výchozím nastavení zapnutý a blokuje veškerý příchozí provoz, s jednou výjimkou: portem 53317, aby sdílení souborů přes LocalSend (viz [GUI](20-guis.md)) fungovalo hned po vybalení.

SSH, pro vzdálené přihlášení k tomuto počítači, je vypnuté, dokud ho nezapnete v části _Nastavení > Zabezpečení > SSHD_, která spustí službu, otevře port 22 s omezením rychlosti proti útokům hrubou silou a autorizuje klíč. Docker je také uzamčený, takže kontejnery se nemohou náhodou vystavit světu. Celý příběh najdete v části [zabezpečení](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN, díky které je dosažení všech vašich počítačů a serverů přes internet jednoduché a bezpečné. Nainstalujte ji přes _Instalace > Služba > Tailscale_.

Díky tomu získáte panel Tailscale v horní liště, který připojuje a odpojuje váš tailnet (tak Tailscale nazývá vaši privátní síť strojů), přepíná účty a vybírá výstupní uzel. V tom seznamu se objeví jak vaše vlastní stroje, tak regiony Mullvadu.

Panel také prochází vaše stroje a právě tam žije Taildrop, posílání souborů od Tailscale:

| Klávesa | Na vybraném počítači |
| --- | --- |
| `s` | Poslat mu soubory |
| `c` | Zkopírovat jeho IP |
| `n` | Zkopírovat jeho jméno |
| `d` | Zkopírovat jeho celé jméno DNS |

Terminálový ekvivalent je `omarchy tailscale send <machine> [file...]`. Soubory poslané vám automaticky přistanou v `~/Downloads` a oznámení oznamující příchod čeká, dokud na něj nekliknete, abyste ho otevřeli, nebo ho nezavřete, takže soubor, který dorazí, když jste pryč, tam pořád bude, až se vrátíte.

Instalace přidá také webovou aplikaci pro administrační konzoli Tailscale.

## Další VPN

Tailscale a NordVPN mají instalační programy v části _Instalace > Služba_ (viz [komerční aplikace a služby](22-commercial-apps-services.md)). U VPN, kterou vám zaměstnavatel nebo poskytovatel předá jako konfigurační soubor, použijete NetworkManager přímo z terminálu. Panel sítě připojení VPN neuvádí, takže jejich zapínání a vypínání probíhá také tam.

**WireGuard** nepotřebuje nic instalovat. Se souborem `.conf`, který jste dostali:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Připojení je pojmenované podle souboru. NetworkManager u importovaného tunelu povolí automatické připojení. U připojení, které chcete spouštět ručně, spusťte `nmcli connection modify work connection.autoconnect no`. Původní konfigurační soubor uchovávejte v soukromí, protože obsahuje váš soukromý klíč.

**OpenVPN** nejprve potřebuje zásuvný modul NetworkManageru, který není předinstalovaný:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` se zeptá na uživatelské jméno a heslo, pokud je VPN chce. `nmtui` umí oba druhy také zapnout a vypnout v části _Aktivovat připojení_.

## Když to přestane fungovat

Než restartujete počítač, zkuste restartovat jen ten kus, který zlobí, samostatně: _Aktualizace > Hardware > Wi-Fi_ v nabídce Omarchy. Viz [odstraňování problémů](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Chcete-li zkontrolovat, zda hardware pro Wi-Fi a Bluetooth vůbec funguje, spusťte `omarchy rollcall`. Viz [funguje mi všechen hardware?](50-troubleshooting.md#is-all-my-hardware-working).
