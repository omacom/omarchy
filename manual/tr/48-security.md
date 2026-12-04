# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek İşler_ yapmak için _Gerçek Dünyada_ kullanabileceğiniz bir işletim sistemi olacak şekilde tasarlandı. Dizüstü bilgisayarınızı kaybetmenin bir güvenlik acil durumuna yol açamayacağı bir sistem. İşte yaptıklarımız:

1. *Tam disk şifreleme her zaman açık*: Bu, verilerinizin fiziksel korunmasını sağlamanın en önemli adımıdır. Bilgisayarınız kaybolur veya çalınırsa, veriler standart LUKS (Linux Unified Key Setup) kullanılarak tamamen şifrelenmiş olur.
2. *Güvenlik duvarı varsayılan olarak etkin*: Gelen tüm trafik varsayılan olarak engellenir; birkaç istisna vardır: [LocalSend](https://localsend.org/) için 53317 numaralı bağlantı noktası; Docker köprü adresindeki (172.17.0.1) bilgisayarın kendi çözümleyicisine yönelik, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilen DNS sorguları; ve yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlayan, ayrıca bilgisayarınızın adını da orada duyuran çok noktaya yayın DNS'i (5353 numaralı bağlantı noktası). Bunlara ek olarak güvenlik duvarı, ping, yönlendiricinizden adres alma (DHCP) ve UPnP keşfi için UFW'nin standart izinlerini korur. ssh bile, _Kurulum > Güvenlik > SSHD_ üzerinden açana kadar kapalıdır; bu işlem SSH anahtarınızı yetkilendirir, parolayla oturum açmayı kapatır ve ancak ondan sonra 22 numaralı bağlantı noktasını açar (kaba kuvvete karşı hız sınırlamalıdır). Kapsayıcılarınızın yanlışlıkla dünyaya açılmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanarak Docker erişimini bile kilitliyoruz.
3. *Arch her zaman en son güncellemelere sahiptir*: Omarchy'nin üzerine inşa edildiği temel dağıtım olan Arch, sürekli güncellenen bir dağıtımdır. Bu, herhangi bir pakette keşfedilen ve yamalanan herhangi bir güvenlik açığının `omarchy-update` kullanılarak hızla kurulabileceği anlamına gelir. Bu sayede her şeyin her zaman en son, en güvenli sürümlerini çalıştırırsınız.
4. *Omarchy kendi paketlerini ve yansısını korur*: Omarchy varsayılan olarak yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine dayanır. Doğrudan AUR'dan yazılım kurabilirsiniz, ancak temel kurulum bunu yapmaz — yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.
5. *Cloudflare bizi DDoS'tan korur*: Omarchy dağıtım altyapısı — ISO'lar, Omarchy paketleri, Arch yansısı — Cloudflare'ın zorlu DDoS kalkanının arkasında korunur ve CDN'lerinde barındırılır. Bu, olağanüstü kullanılabilirlik sağlar.

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parolanız vardır: açılışta sürücünün kilidini açan ve oturum açmak ve `sudo` için kullandığınız. Kurulum bunları aynı yapar. Omarchy menüsündeki _Güncelleme > Parola_, ikisini birden değiştirir, böylece aynı kalırlar: geçerli sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar. Sürücü şifreleme olmadan yalnızca oturum açma parolanızı değiştirir. Bir değişiklik yarıda kesilirse _Güncelleme > Parola_ işlemini yeniden çalıştırın: sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar. Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy-drive-password` çalıştırın.

## Kullandığınız bir makineyi başkasına verme

Makinenizi bir başkasına veriyorsanız, yeniden kurmanız gerekmez. Omarchy menüsünde _Kaldır > Fabrika Sıfırlaması_ işlemini çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın. Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini — ağ bağlantılarını, ana bilgisayar anahtarlarını ve her şeyi — temizler. Karşınıza çıkan, ilk açılıştaki kurulum sihirbazıdır; yeni sahibinin kendi adını ve bir parolayı girmesine hazırdır, bu parola şifreliyse sürücünün kilidini de açar.

Bu, yükleyicinin aldığı temel anlık görüntüyü geri yükleyerek çalışır, bu nedenle yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir. Ve eski yükleyicilerin izin verdiği gibi şifreleme olmadan kurulan bir sürücüde, sıfırlama güvenli silme yerine silme işlemidir, bu nedenle veriler hassassa bunun yerine yeni bir kurulum yapın. Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınan bir makine özgün önyükleyicisine geri döner, böylece sonraki sahibi Secure Boot'u baştan kurar.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz; en sık olarak bir AI aracısı sizin için uzun bir sistem çalışması yaparken. _Kurulum > Güvenlik > Parolasız Sudo_, erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim etkinken diğer menü çubuğu göstergelerinin yanında kırmızı bir uyarı simgesi görünür. Erişimi kapatmak için ona tıklayın veya komutu yeniden çalıştırın. Ayrıca `omarchy-sudo-passwordless 30` ile kendi dakika sayınızı (1 ile 1440 arasında) verebilir veya `omarchy-sudo-passwordless permanent` kullanabilirsiniz.

Süreli erişim, son tarihi aşan bir askıya alma durumundan devam edildikten hemen sonra da dahil olmak üzere otomatik olarak sona erer. Bilgisayarı yeniden başlatmak bunu erken sonlandırır. Kalıcı erişim yeniden başlatmalardan sonra da devam eder ve siz devre dışı bırakana kadar etkin kalır.

Omarchy'nin ayarlar paketini güncellemek veya kaldırmak, sona erme desteği değişmeden önce herhangi bir geçici izni sonlandırır. Komut bir yetkilendirme veya temizleme hatası bildirirse, başka bir izin etkinleştirmeye çalışmadan önce bunu çözün; bir hata, parolasız erişimin etkin olmadığı anlamına gelmez.

Buna gözünüz açık bakın: açıkken, kullanıcınız olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün mesele de bu, bütün risk de bu.

## Parolasız oturum açma

Bazı makinelerin disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir aracıya teslim ettiğiniz bir makine. _Kurulum > Güvenlik > Parolasız Oturum Açma_, diskin kilidini açan bir anahtarı açılış görüntüsüne yerleştirir, böylece makine **Sonraki açılış**, **Sonraki 3 açılış** veya **Her zaman** için doğrudan masaüstünüze açılır. Uykudan uyandırmak da parolanızı sormayı bırakır. Kapatmak için yeniden çalıştırın; bu, anahtarı diskten kaldırır.

Açıkken, şifreleme makineyi onu ele geçiren birine karşı artık korumaz: anahtar makineyle birlikte gider. Yalnızca ihtiyacınız olduğu sürece açın.

## Secure Boot

Secure Boot, bilgisayarınızın başlatmadan önce önyükleyicinin ve çekirdeğin imzalı olduğunu kontrol etmesini sağlar. [Fortnite](26-gaming.md#fortnite) gibi bazı oyunlar bunu gerektirir. Çoğu Intel ve AMD PC'de çalışır. ARM makinelerde (RTX Spark dizüstü bilgisayarlar, DGX Spark, Snapdragon dizüstü bilgisayarlar, Raspberry Pi), Mac'lerde, Steam Deck'te veya HP ZBook Ultra G3a 16'da kullanılamaz. ZBook, Secure Boot ile çakışan bir uyku geçici çözümü gerektirir.

### Başlamadan önce

- Windows'u BitLocker ile de kullanıyorsanız, UEFI ayarlarınızda herhangi bir şey değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- `omarchy update` çalıştırın ve isterse yeniden başlatın.
- UEFI ayarlarınızda **TPM 2.0** (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve **IOMMU** (Intel VT-d veya AMD-Vi) özelliğini açın.
- UEFI ayarlarınız Secure Boot anahtarlarını temizlemenize izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar buna izin vermez ve Secure Boot'u henüz kullanamaz.
- En kolay yol, Omarchy menüsündeki (`Super + Space`) _Kurulum > Güvenlik > Secure Boot_ yoludur; bu, aşağıdaki her şeyde size yol gösterir ve her yeniden başlatmadan sonra yeniden açılır. Bu menü öğesi orada değilse, Secure Boot bu kurulumda kullanılamaz.
- Önce `omarchy-boot-backend` çalıştırın. `limine` diyorsa menüyü kullanmanız gerekir, çünkü bu önce bilgisayarınızı Secure Boot'un gerektirdiği önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows açılış menüsünden düşebilir, bu nedenle başlamadan önce bilgisayarınızın kendi açılış menüsünün Windows'u başlatabildiğinden emin olun.
- Secure Boot açıkken hazırda bekletme çalışmaz ve bazı eski anlık görüntüler geri yüklenemez.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmıyorsa hazırsınız. Bir sorun bildiriyorsa, düzeltin (bkz. [Sorun Giderme](#troubleshooting)) ve kontrolü yeniden çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız, 3. adıma geçin. Başka özel Secure Boot anahtarlarına güveniyorsanız, burada durun ve bu anahtarları yöneten kişiyle kontrol edin. Bunları temizlemek başka bir işletim sisteminin açılmasını engelleyebilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri dönün, Secure Boot'u açın ve yeniden başlatın:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa, UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız, Windows'a açılış yapın ve [yeniden açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneklerini seçmeyin. Menü adları modeller arasında değişir, bu nedenle bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** seçeneğini etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. Masaüstünde ekran kartı varsa sonrasında başlatmada ekran siyah kalırsa, monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, **Provision Factory Default Keys** seçeneğini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** seçeneğini açık bırakın. |

### Windows ve BitLocker

Windows'u BitLocker ile de kullanıyorsanız, 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal açın ve şunu çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı yeniden açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi açılış menüsünden başlatın ve bunu yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız, önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot** seçeneğini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri dönün, şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız, Windows'a açılış yapın ve [yeniden açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | Secure Boot, bilgisayarınızın kendisinin oluşturduğu sürücüleri yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya `nvidia-open-dkms` için `linux-omarchy-nvidia-open` gibi Omarchy'nin imzalı sürümüyle değiştirin. Xbox denetleyicileri için `omarchy install gaming xbox-controllers` çalıştırın. İmzalı sürücüler, `linux-omarchy` çekirdeğinin tek çekirdeğiniz olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0** (Intel PTT veya AMD fTPM) özelliğini açın. Bir PCR bankası ayarı varsa **SHA-256** seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** özelliğini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` çalıştırın ve yeniden başlatın. |
| Kayıt sırasında `immutable` anahtar hatası | Ürün yazılımınız yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kurulum yapıyorsanız, **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Yeniden başlatmadan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** özelliğini açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın. |
| `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy'nin açılış dosyalarını yeniden imzaladı. `sudo omarchy boot secure status` çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata çekirdeği adlandırıyorsa, `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa, `sudo pacman -S systemd-boot-omarchy-signed` çalıştırın. Ardından `sudo omarchy-boot-rebuild` çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika sıfırlaması veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |

## İmzalama Anahtarları

Tüm ISO imzaları ve Omarchy repo paketi için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` şeklindedir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve olası güncellemelerin sorunsuz bir şekilde sunulması için kullanılacaktır.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
