# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünyada_ _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemi olacak şekilde tasarlanmıştır. Bir dizüstü bilgisayarı kaybetmenin bir güvenlik acil durumuna dönüşemeyeceği bir sistem. İşte yaptıklarımız:

1. *Tam disk şifrelemesi her zaman açıktır*: Bu, verilerinizin fiziksel korumasını sağlamanın en önemli adımıdır. Bilgisayarınız kaybolur veya çalınırsa, veriler standart LUKS (Linux Unified Key Setup) kullanılarak tamamen şifrelenmiş olur.
2. *Güvenlik duvarı varsayılan olarak etkindir*: Gelen tüm trafik varsayılan olarak engellenir, birkaç istisna dışında: [LocalSend](https://localsend.org/) için 53317 numaralı bağlantı noktası; Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilen, bilgisayarın Docker köprü adresindeki (172.17.0.1) kendi çözümleyicisine yönelik DNS sorguları; ve yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlayan ve bilgisayarınızın adını da orada duyuran çok noktaya yayın DNS'i (5353 numaralı bağlantı noktası). Bunların üstüne, güvenlik duvarı UFW'nun ping, yönlendiricinizden adres alma (DHCP) ve UPnP keşfi için standart izinlerini korur. ssh bile siz _Setup > Security > SSHD_ üzerinden açana kadar kapalıdır; bu işlem SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak ondan sonra 22 numaralı bağlantı noktasını açar (kaba kuvvet saldırılarına karşı hız sınırlamalı). Docker erişimini bile [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanarak kilitleriz, böylece kapsayıcılarınız yanlışlıkla dünyaya açılmaz.
3. *Arch her zaman en son güncellemelere sahiptir*: Omarchy'nin üzerine inşa edildiği alttaki dağıtım olan Arch, yuvarlanan bir dağıtımdır. Bu, herhangi bir pakette keşfedilen ve yamalanan herhangi bir güvenlik açığının `omarchy-update` kullanılarak hızla kurulabilir hale geldiği anlamına gelir. Bu sayede her şeyin her zaman en son, en güvenli sürümlerini çalıştırırsınız.
4. *Omarchy kendi paketlerini ve yansısını sürdürür*: Omarchy varsayılan olarak yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine güvenir. Yazılımı doğrudan AUR'dan kurabilirsiniz, ancak temel kurulum bunu yapmaz — yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.
5. *Cloudflare bizi DDoS'tan korur*: Omarchy dağıtım altyapısı — ISO'lar, Omarchy paketleri, Arch yansısı — Cloudflare'ın güçlü DDoS kalkanının arkasında korunur ve onların CDN'inde barındırılır. Bu, olağanüstü kullanılabilirlik sağlar.

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parolanız vardır: açılışta sürücünün kilidini açan ve oturum açmak ve `sudo` için kullandığınız. Kurulum ikisini de aynı yapar. Omarchy menüsündeki _Update > Password_, ikisini birden değiştirir, böylece aynı kalırlar: mevcut sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar. Sürücü şifrelemesi olmadan yalnızca oturum açma parolanızı değiştirir. Bir değişiklik yarıda kesilirse, _Update > Password_'ü yeniden çalıştırın: o sırada sürücünün kilidini açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar. Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy-drive-password` çalıştırın.

## Zaten kullandığınız bir makineyi başkasına verme

Makinenizi bir başkasına devrediyorsanız, yeniden kurmak zorunda değilsiniz. Omarchy menüsünde _Remove > Factory Reset_'i çalıştırın, onaylamak için `reset` yazın, sorulursa sürücü şifreleme parolanızı girin ve yeniden başlatın. Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini — ağ bağlantılarını, ana bilgisayar anahtarlarını ve her şeyi — temizler. Karşınıza çıkan, ilk açılıştaki kurulum sihirbazıdır; yeni sahibinin kendi adını ve sürücü şifreliyse onun da kilidini açacak bir parolayı girmesi için hazırdır.

Kurulum programının aldığı temel anlık görüntüyü geri yükleyerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulmuş makinelerde kullanılabilir. Ve eskiden kurulum programlarının izin verdiği gibi şifreleme olmadan kurulmuş bir sürücüde, sıfırlama güvenli bir silme değil, yalnızca silmedir; bu yüzden veriler hassassa bunun yerine temiz bir kurulum yapın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz, en sık da bir AI ajanı sizin için uzun süreli bir sistem işi yaparken. _Setup > Security > Passwordless Sudo_, erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim etkinken diğer menü çubuğu göstergelerinin yanında kırmızı bir uyarı simgesi görünür. Kapatmak için ona tıklayın veya komutu yeniden çalıştırın. `omarchy-sudo-passwordless 30` ile kendi dakika sayınızı (1 ile 1440 arasında) da verebilirsiniz veya `omarchy-sudo-passwordless permanent` kullanabilirsiniz.

Zamanlı erişim, son tarihi geçen bir askıya alma durumundan devam edildikten hemen sonra da dahil olmak üzere otomatik olarak sona erer. Bilgisayarı yeniden başlatmak bunu erken bitirir. Kalıcı erişim yeniden başlatmalardan sonra da devam eder ve siz devre dışı bırakana kadar etkin kalır.

Omarchy'nin ayarlar paketinin güncellenmesi veya kaldırılması, sona erme desteği değişmeden önce tüm geçici izinleri sonlandırır. Komut bir yetkilendirme veya temizleme hatası bildirirse, başka bir izin etkinleştirmeyi denemeden önce bunu çözün; bir hata, parolasız erişimin etkin olmadığı anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün mesele de bu, bütün risk de bu.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir ajana verdiğiniz bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı açılış görüntüsüne koyar, böylece makine **Sonraki açılışta**, **Sonraki 3 açılışta** veya **Her zaman** doğrudan masaüstünüze açılır. Uykudan uyanırken de parolanızı sormayı bırakır. Kapatmak için yeniden çalıştırın; bu, anahtarı diskten kaldırır.

Açıkken, şifreleme makineyi onu alan birine karşı artık korumaz: anahtar da onunla birlikte gider. Yalnızca ihtiyacınız olduğu sürece açık tutun.

## Secure Boot

Secure Boot, bilgisayarınızın başlatmadan önce önyükleyicinin ve çekirdeğin imzalı olduğunu kontrol etmesini sağlar. [Fortnite](26-gaming.md#fortnite) gibi bazı oyunlar bunu gerektirir. Çoğu Intel ve AMD PC'de çalışır. Mac'ler, Steam Deck ve HP ZBook Ultra G3a 16 hariçtir. ZBook, Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyaç duyar.

### Başlamadan önce

- Windows'u BitLocker ile de kullanıyorsanız, UEFI ayarlarınızda herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- `omarchy update` çalıştırın ve sizden isterse yeniden başlatın.
- UEFI ayarlarınızda **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- `omarchy-boot-backend` çalıştırın. `limine` derse, önce Omarchy menüsündeki (`Super + Space`) _Update > Secure Bootloader_ ile systemd-boot'a geçin ve istendiğinde iki kez yeniden başlatın. Geçiş, eski anlık görüntülerinizi siler ve Windows açılış menüsünden düşebilir (onu hâlâ bilgisayarınızın kendi açılış menüsünden başlatabilirsiniz). Bu menü öğesi orada yoksa, Secure Boot bu kurulumda kullanılamaz.
- UEFI ayarlarınız Secure Boot anahtarlarını temizlemenize izin vermelidir. Birçok Razer Blades gibi bazı dizüstü bilgisayarlar bunu yapmaz ve Secure Boot'u henüz kullanamaz.
- Secure Boot açıkken hazırda bekletme çalışmaz ve bazı eski anlık görüntüler geri yüklenemez.

### Secure Boot'u Açın

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa, hazırsınız. Bir sorun bildirirse, düzeltin (bkz. [Sorun Giderme](#troubleshooting)) ve kontrolü yeniden çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız, 3. adıma geçin. Diğer özel Secure Boot anahtarlarına güveniyorsanız, burada durun ve bu anahtarları yöneten kişiyle kontrol edin. Onları temizlemek başka bir işletim sisteminin açılmasını engelleyebilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri döndüğünüzde, Secure Boot'u açın ve yeniden başlatın:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendi kendine açar. Sizinki açmazsa, UEFI ayarlarınızda açın. ASUS anakartlarda, ayrıca **OS Type**'ı **Windows UEFI Mode** olarak ayarlayın.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız, Windows'ta önyükleme yapın ve [yeniden açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults**'u seçmeyin. Menü adları modeller arasında değişir, bu yüzden bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**'u etkinleştirin, ardından **Delete All Keys**'i seçin. Custom Mode'u açık bırakın. Bir grafik kartı olan bir masaüstünde başlangıçta ekran siyah kalırsa, bunun yerine monitörü anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde, **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, **Provision Factory Default Keys**'i kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**'u açık bırakın. |

### Windows ve BitLocker

Windows'u BitLocker ile de kullanıyorsanız, 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yerde saklayın. Herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal açın ve çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı yeniden açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi açılış menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u Kapatın

1. Windows'u BitLocker ile kullanıyorsanız, önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot**'u **Disabled** olarak ayarlayın.
3. Omarchy'ye geri döndüğünüzde, çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız, Windows'ta önyükleme yapın ve [yeniden açın](#windows-and-bitlocker).

### Sorun Giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden söz ediyor | Secure Boot, bilgisayarınızın kendisinin oluşturduğu sürücüleri yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya `nvidia-open-dkms` için `linux-omarchy-nvidia-open` gibi Omarchy'nin imzalı sürümüyle değiştirin. Xbox denetleyicileri için `omarchy install gaming xbox-controllers` çalıştırın. İmzalı sürücüler, tek çekirdeğinizin `linux-omarchy` olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0**'yi (Intel PTT veya AMD fTPM) açın. Bir PCR bankası ayarı varsa, **SHA-256**'yı seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi**'yi açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Donanım yazılımınız yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kurulum yapıyorsanız, **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Yeniden başlattıktan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot**'u açın. ASUS anakartlarda, ayrıca **OS Type**'ı **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy'nin açılış dosyalarını yeniden imzalamıştır. `sudo omarchy boot secure status` çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata çekirdeği adlandırıyorsa, `sudo pacman -S linux-omarchy` ile yeniden kurun. Önyükleyiciyi adlandırıyorsa, `sudo pacman -S systemd-boot-omarchy-signed` çalıştırın. Ardından `sudo omarchy-boot-rebuild` çalıştırın. Omarchy dosyalarında `sbctl sign` kullanmayın. |
| Fabrika ayarlarına sıfırlama veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |

## İmzalama Anahtarları

Tüm ISO imzalarının ve Omarchy deposu paketinin genel anahtarı `40DFB630FF42BCFFB047046CF0134EE680CAC571`'dir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve olası güncellemelerin sorunsuz bir şekilde sunulması için kullanılacaktır.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
