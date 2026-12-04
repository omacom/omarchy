# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_'da _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemi olmalı. Bir dizüstü bilgisayarı kaybetmenin güvenlik acil durumuna yol açamadığı bir sistem. İşte yaptıklarımız:

1. *Tam disk şifrelemesi her zaman açık*: Bu, verilerinizin fiziksel korunmasını sağlamanın en önemli adımıdır. Bilgisayarınız kaybolur veya çalınırsa, veriler standart LUKS (Linux Unified Key Setup) kullanılarak tamamen şifrelenmiş olur.
2. *Güvenlik duvarı varsayılan olarak etkin*: Gelen tüm trafik varsayılan olarak engellenir; birkaç istisna vardır: [LocalSend](https://localsend.org/) için 53317 numaralı bağlantı noktası; Docker köprü adresindeki (172.17.0.1) bilgisayarın kendi çözümleyicisine yapılan DNS sorguları, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir; ve yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlayan, aynı zamanda bilgisayarınızın adını da orada duyuran çok noktaya yayın DNS'i (5353 numaralı bağlantı noktası). Bunların yanında güvenlik duvarı, UFW'nun ping, yönlendiricinizden adres alma (DHCP) ve UPnP keşfi için standart izinlerini korur. SSH bile, SSH anahtarınızı yetkilendiren, şifreli oturum açmayı kapatan ve ancak ondan sonra 22 numaralı bağlantı noktasını açan (kaba kuvvete karşı hız sınırlamalı) _Kurulum > Güvenlik > SSHD_ üzerinden açana kadar kapalıdır. Kapsayıcılarınızın yanlışlıkla dünyaya açılmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanarak Docker erişimini bile kilitliyoruz.
3. *Arch her zaman en son güncellemelere sahip*: Omarchy'nin üzerine inşa edildiği temel dağıtım olan Arch, sürekli güncellenen bir dağıtımdır. Bu, herhangi bir pakette keşfedilen ve yamalanan herhangi bir güvenlik açığının `omarchy-update` kullanılarak hızla kurulabilir olduğu anlamına gelir. Bu şekilde her zaman her şeyin en son, en güvenli sürümlerini çalıştırırsınız.
4. *Omarchy kendi paketlerini ve yansısını korur*: Omarchy varsayılan olarak yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine dayanır. Yazılımı doğrudan AUR'dan kurabilirsiniz, ancak temel kurulum bunu yapmaz — yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.
5. *Cloudflare bizi DDoS'tan korur*: Omarchy dağıtım altyapısı — ISO'lar, Omarchy paketleri, Arch yansısı — Cloudflare'ın zorlu DDoS kalkanının arkasında korunur ve CDN'lerinde barındırılır. Bu, mükemmel kullanılabilirlik sağlar.

## Şifrelerinizi değiştirme

Şifreli bir kurulumda iki şifreniz vardır: açılışta sürücünün kilidini açan ve oturum açmak ve `sudo` ile kullanmak için kullandığınız. Kurulum bunları aynı yapar. Omarchy menüsündeki _Güncelle > Şifre_, ikisini birden değiştirir, böylece aynı kalırlar: geçerli sürücü şifresini, ardından yeni şifreyi sorar, sürücününkini değiştirir ve ardından oturum açma şifrenizi buna uyacak şekilde ayarlar. Sürücü şifrelemesi olmadan yalnızca oturum açma şifrenizi değiştirir. Bir değişiklik yarıda kesilirse, _Güncelle > Şifre_'yi tekrar çalıştırın: sürücünün kilidini şimdi açan şifreyi sorar, değişikliği tamamlar ve oturum açma şifrenizi ona ayarlar. Başka bir şifreli sürücünün şifresini değiştirmek için bir terminalde `omarchy-drive-password` çalıştırın.

## Kullandığınız bir makineyi başkasına verme

Makinenizi bir başkasına veriyorsanız, yeniden kurmanız gerekmez. Omarchy menüsünde _Kaldır > Fabrika Sıfırlaması_'nı çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme şifrenizi girin ve yeniden başlatın. Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler — ağ bağlantıları, ana bilgisayar anahtarları ve hepsi. Geri gelen, ilk açılıştaki kurulum sihirbazıdır; yeni sahibinin kendi adını ve şifresini girmesi için hazırdır, bu şifre şifreliyse sürücünün kilidini de açar.

Bu, yükleyicinin aldığı temel anlık görüntüyü geri yükleyerek çalışır, bu nedenle yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir. Ve eski yükleyicilerin izin verdiği gibi şifreleme olmadan kurulan bir sürücüde, sıfırlama güvenli silme yerine silmedir, bu nedenle veriler hassassa bunun yerine taze bir kurulum yapın.

## Şifresiz sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz, en sık bir AI aracısı sizin için uzun bir sistem çalışması yaparken. _Kurulum > Güvenlik > Şifresiz Sudo_, erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim etkinken diğer menü çubuğu göstergelerinin yanında kırmızı bir uyarı simgesi görünür. Kapatmak için simgeye tıklayın veya komutu tekrar çalıştırın. `omarchy-sudo-passwordless 30` ile kendi dakika sayınızı da (1 ile 1440 arasında) verebilir veya `omarchy-sudo-passwordless permanent` kullanabilirsiniz.

Süreli erişim, son tarihi geçen bir askıya almadan devam edildikten hemen sonra da dahil olmak üzere otomatik olarak sona erer. Bilgisayarı yeniden başlatmak bunu erken bitirir. Kalıcı erişim yeniden başlatmalarda korunur ve siz devre dışı bırakana kadar etkin kalır.

Omarchy'nin ayarlar paketini güncellemek veya kaldırmak, son kullanma desteği değişmeden önce herhangi bir geçici yetkiyi sona erdirir. Komut bir yetkilendirme veya temizleme hatası bildirirse, başka bir yetkiyi etkinleştirmeye çalışmadan önce bunu giderin; bir hata, şifresiz erişimin etkin olmadığı anlamına gelmez.

Bu konuda net olun: açıkken, kullanıcınız olarak çalışan her şey sorulmadan root olarak her şeyi yapabilir. Bütün mesele bu ve bütün risk de bu.

## Şifresiz oturum açma

Bazı makinelerin disk şifresini yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir aracıya verdiğiniz bir makine. _Kurulum > Güvenlik > Şifresiz Oturum Açma_, disk kilidini açan bir anahtarı açılış görüntüsüne koyar, böylece makine **Sonraki açılış**, **Sonraki 3 açılış** veya **Her zaman** için doğrudan masaüstünüze açılır. Uykudan uyanmak da şifrenizi sormayı bırakır. Kapatmak için tekrar çalıştırın, bu anahtarı diskten kaldırır.

Açıkken, şifreleme artık makineyi onu alan birine karşı korumaz: anahtar onunla birlikte seyahat eder. Yalnızca ihtiyacınız olduğu sürece açın.

## Secure Boot

Secure Boot, bilgisayarınızın başlatmadan önce önyükleyicinin ve çekirdeğin imzalı olduğunu kontrol etmesini sağlar. [Fortnite](26-gaming.md#fortnite) gibi bazı oyunların buna ihtiyacı vardır. Çoğu Intel ve AMD PC'de çalışır. Mac'ler, Steam Deck ve HP ZBook Ultra G3a 16 hariçtir. ZBook'un Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyacı vardır.

### Başlamadan önce

- Windows'u BitLocker ile de kullanıyorsanız, UEFI ayarlarınızda herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- `omarchy update` çalıştırın ve sizden isterse yeniden başlatın.
- UEFI ayarlarınızda **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- UEFI ayarlarınız Secure Boot anahtarlarını temizlemenize izin vermelidir. Birçok Razer Blades gibi bazı dizüstü bilgisayarlar buna izin vermez ve şimdilik Secure Boot kullanamaz.
- `omarchy-boot-backend` çalıştırın. `limine` diyorsa, aşağıdaki adımlar yerine Omarchy menüsündeki (`Super + Space`) _Kurulum > Güvenlik > Secure Boot_'u kullanın. Önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır, bu iki yeniden başlatma gerektirir ve geri alınamaz, ardından Secure Boot'u açmanızda size rehberlik eder. Taşıma eski anlık görüntülerinizi siler ve Windows açılış menüsünden düşebilir, bu nedenle başlamadan önce bilgisayarınızın kendi açılış menüsünün Windows'u başlatabildiğinden emin olun. Bu menü öğesi orada değilse, Secure Boot bu kurulumda kullanılabilir değildir.
- Secure Boot açıkken hazırda bekletme çalışmaz ve bazı eski anlık görüntüler geri yüklenemez.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse, düzeltin ([Sorun Giderme](#troubleshooting) bölümüne bakın) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız, 3. adıma atlayın. Diğer özel Secure Boot anahtarlarına güveniyorsanız, burada durun ve bu anahtarları yöneten kişiyle kontrol edin. Bunları temizlemek başka bir işletim sisteminin açılmasını durdurabilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedin ve çıkın.

3. Omarchy'ye geri döndüğünüzde, Secure Boot'u açın ve yeniden başlatın:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa, UEFI ayarlarınızda açın. ASUS kartlarında ayrıca **OS Type**'ı **Windows UEFI Mode** olarak ayarlayın.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız, Windows'a açılış yapın ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneklerini seçmeyin. Menü adları modeller arasında değişir, bu nedenle bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**'u etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. Masaüstünde grafik kartı varken sonrasında başlangıçta ekran siyah kalırsa, monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde, **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, **Provision Factory Default Keys**'i kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**'u açık bırakın. |

### Windows ve BitLocker

Windows'u BitLocker ile de kullanıyorsanız, 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yerde saklayın. Herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal açın ve şunu çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi açılış menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız, önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot**'u **Disabled** olarak ayarlayın.
3. Omarchy'ye geri döndüğünüzde, şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız, Windows'a açılış yapın ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | Secure Boot, bilgisayarınızın kendisinin inşa ettiği sürücüleri yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya `nvidia-open-dkms` için `linux-omarchy-nvidia-open` gibi Omarchy'nin imzalı sürümüyle değiştirin. Xbox denetleyicileri için `omarchy install gaming xbox-controllers` çalıştırın. İmzalı sürücüler, `linux-omarchy`'nin tek çekirdeğiniz olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0**'yi (Intel PTT veya AMD fTPM) açın. Bir PCR bankası ayarı varsa, **SHA-256** seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Ürün yazılımınız yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kurulum yapıyorsanız, **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Yeniden başlatma sonrası `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot**'u açın. ASUS kartlarında ayrıca **OS Type**'ı **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy'nin açılış dosyalarını yeniden imzaladı. `sudo omarchy boot secure status` çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata çekirdeği adlandırıyorsa, `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa, `sudo pacman -S systemd-boot-omarchy-signed` çalıştırın. Ardından `sudo omarchy-boot-rebuild` çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika sıfırlaması veya anlık görüntü geri yüklemesi çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |

## İmzalama Anahtarları

Tüm ISO imzaları ve Omarchy repo paketi için ortak anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` anahtarıdır ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve olası güncellemelerin sorunsuz bir şekilde sunulması için kullanılacaktır.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz, örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
