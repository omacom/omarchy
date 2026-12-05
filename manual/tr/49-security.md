# Güvenlik

Omarchy, güvenliği son derece ciddiye alır. Bu, _Gerçek Hayatta_ _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemidir; bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açmamalıdır. Kutudan çıkar çıkmaz, sizin hiçbir şey kurmanıza gerek kalmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS'u kullanır. Bilgisayarınız kaybolur veya çalınırsa disk şifreniz dosyalarınızı korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Bir ev ağının ihtiyaç duyduğu az sayıdaki şey dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla gelir.** Omarchy'nin üzerine kurulduğu dağıtım olan Arch, sürekli güncellenen (rolling) bir dağıtımdır; bu nedenle herhangi bir güvenlik açığına yönelik düzeltme, paketlendiği anda kullanılabilir. `omarchy update` komutunu çalıştırırsınız ve düzeltme sizde olur.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın nereden geldiği](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizle ilgilidir: şifreleriniz, makinenin bunları ne zaman soracağı, bir makinenin nasıl devredileceği ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Şifrelerinizi değiştirme

Şifreli bir kurulumda iki şifre vardır: biri önyüklemede sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_, ikisini birlikte değiştirir; böylece aynı kalırlar. Önce mevcut sürücü şifresini, ardından yeni şifreyi sorar, sürücünün şifresini değiştirir ve sonra oturum açma şifrenizi de ona uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma şifrenizi değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_ işlemini yeniden çalıştırın. Şu anda sürücünün kilidini açan şifreyi sorar, değişikliği tamamlar ve oturum açma şifrenizi ona ayarlar.
- Başka bir şifreli sürücünün şifresini değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Şifresiz sudo

Bazen `sudo` komutunun sormayı bırakmasını istersiniz; bu en çok bir AI aracısı sizin için uzun süreli bir sistem işi yaparken olur. _Setup > Security > Passwordless Sudo_, erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı Olarak**. Erişim aktifken üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi görünür. Erişimi kapatmak için simgeye tıklayın veya komutu yeniden çalıştırın. Ayrıca `omarchy sudo passwordless 30` komutuyla kendi dakika sayınızı (1 ile 1440 arasında) verebilir ya da `omarchy sudo passwordless permanent` komutunu kullanabilirsiniz.

Süreli erişim, son tarihi aşan bir askıya alma durumundan devam edildikten hemen sonra da dahil olmak üzere otomatik olarak sona erer. Bilgisayarı yeniden başlatmak erişimi erken bitirir. Kalıcı erişim yeniden başlatmalardan sonra da devam eder ve siz devre dışı bırakana kadar etkin kalır.

Bir Omarchy güncellemesi süreli erişimi erken bitirebilir. Ve komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, şifresiz erişimin kapalı olduğu anlamına gelmez.

Bu konuda net olun: açıkken, sizin kullanıcınız olarak çalışan her şey, kendisine sorulmadan root olarak her şeyi yapabilir. Bütün mesele budur ve bütün risk de budur.

## Şifresiz oturum açma

Bazı makinelerin, disk şifresini yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir aracıya teslim ettiğiniz bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne koyar; böylece makine, **Sonraki önyükleme**, **Sonraki 3 önyükleme** veya **Her zaman** için doğrudan masaüstünüze önyükleme yapar. Uykudan uyanırken de şifrenizi sormayı bırakır. Kapatmak için tekrar çalıştırın; bu, anahtarı diskten kaldırır.

Açıkken şifreleme, makineyi onu alan birine karşı artık korumaz: anahtar makineyle birlikte gider. Yalnızca ihtiyacınız olduğu sürece açık bırakın. (Bu tür makinelerin müdahalesiz kurulumları için bkz. [gözetimsiz kurulumlar](06-unattended-installs.md).)

## SSH aracısı

SSH anahtarınızın bir parolası varsa, her `ssh` veya `git push` kullandığınızda sizden istenir. Bir SSH aracısı, kilidi açılmış anahtarı sizin için tutar; böylece parolayı bir kez yazarsınız. Omarchy kutudan çıkar çıkmaz bir tane çalıştırmaz, ancak açmak tek adımdır:

1. Omarchy menüsünde _Setup > Security > SSH Agent_ seçeneğini seçin.
2. Oturumu kapatıp tekrar açın; böylece her uygulama bunu bilir.

Parolası olan bir anahtarı ilk kez kullandığınızda bir iletişim kutusu parolayı sorar ve bir daha sorulmaması için anahtarlığınızda hatırlama seçeneği sunar.

Kapatmak için _Remove > Services > SSH Agent_ seçeneğini seçin ve oturumu kapatıp tekrar açın.

SSH anahtarlarınız için 1Password kullanıyorsanız buna ihtiyacınız yoktur. 1Password'ün kendi aracısı vardır.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilenler | Neden |
| --- | --- |
| 53317 numaralı bağlantı noktası | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (5353 numaralı bağlantı noktası) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden adres alma da dahil olmak üzere UFW'nin standart izinleri |
| Docker kapsayıcılarından gelen DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Setup > Security > SSHD_ aracılığıyla açana kadar. Bu, SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak ondan sonra 22 numaralı bağlantı noktasını açar (kaba kuvvete karşı hız sınırlamalıdır).
- **Docker, yanlışlıkla dünyaya bağlantı noktası açamaz.** Omarchy, kapsayıcılarınızın dışarıya açılmasını engellemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınız nereden geliyor

Varsayılan olarak Omarchy, yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine güvenir. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum bunu yapmaz. Yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch yansısı) Cloudflare'in CDN'sinde, DDoS korumasının arkasında barındırılır; bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Zaten kullandığınız bir makineyi başkasına verme

Makinenizi bir başkasına veriyorsanız yeniden kurmanız gerekmez. Omarchy menüsünde _Remove > Factory Reset_ seçeneğini çalıştırın, onaylamak için `reset` yazın, sorulursa sürücü şifreleme şifrenizi girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, ana bilgisayar anahtarları ve her şey. Tekrar açılan şey, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve bir şifreyi girmesi için hazırdır ve bu şifre, şifreliyse sürücünün kilidini de açar.

Önce bilinmesi gereken üç şey:

- Yükleyicinin aldığı temel [anlık görüntüyü](48-system-snapshots.md) geri yükleyerek çalışır; bu nedenle yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika ayarlarına sıfırlama, güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler ve şifreli bir sürücüde, orada olanları yeniden şifrelemeden şifreyi değiştirir. Veriler hassassa, yeniden kurup makineyi teslim etmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine, özgün önyükleyicisine geri döner; böylece sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır; böylece indirdiğiniz şeyin Omarchy'nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy depo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` değeridir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyici (Omarchy'yi başlatan küçük program) ve çekirdeğin, onları başlatmadan önce imzalı olduğunu kontrol etmesini sağlar; böylece kurcalanmış hiçbir şey önyüklemede yüklenemez. Günlük kullanım için ihtiyacınız yoktur, ancak [Fortnite](23-gaming.md#fortnite) gibi bazı oyunların vardır.

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 çekirdeğine (`linux-omarchy-efi-signed`, desteklenen Snapdragon dizüstü bilgisayarlar gibi) sahip UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te, HP ZBook Ultra G3a 16'da veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz. ZBook, Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyaç duyar.

Kurmanın en kolay yolu, Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ seçeneğidir; aşağıdaki her şeyde size yol gösterir ve her yeniden başlatmadan sonra tekrar açılır. Bu menü öğesi orada yoksa Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı şeyin elle yapılmasıdır.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS olarak adlandırılan donanım yazılımı kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan oraya yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunların her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel misiniz?** `omarchy update` komutunu çalıştırın ve sizden isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda, bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye ulaşabileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar izin vermez ve Secure Boot'u henüz kullanamaz.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştırın. `limine` diyorsa, aşağıdaki adımlar yerine menüyü kullanmanız gerekir; çünkü bu, bilgisayarınızı önce Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma, eski anlık görüntülerinizi siler ve Windows önyükleme menüsünden düşebilir; bu nedenle başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmıyorsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü yeniden çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma geçin. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve bu anahtarları yöneten kişiyle kontrol edin. Bunları temizlemek başka bir işletim sisteminin önyükleme yapmasını engelleyebilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri döndüğünüzde Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi önyüklemeden önce **Secure Boot** seçeneğini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede HP donanım yazılımı, yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girildiğinde bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa kaydetmeden çıkın, bir kez daha kaydedin, ardından UEFI'de **Secure Boot** seçeneğini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar Secure Boot'u bundan sonra kendi kendine açar. Sizinki açmazsa UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız Windows'a önyükleme yapın ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneklerini seçmeyin. Menü adları modeller arasında değişir; bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** seçeneğini etkinleştirin, ardından **Delete All Keys** seçeneğini seçin. Custom Mode'u açık bırakın. Ekran kartı olan bir masaüstünde başlangıçta ekran siyah kalırsa monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_ seçeneğini seçin. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, **Provision Factory Default Keys** seçeneğini kapatın, ardından _Key Management > Delete All Secure Boot Variables_ seçeneğini seçin. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_ seçeneğini seçin. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_ seçeneğini seçin. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** seçeneğini açık bırakın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu nedenle Windows'u BitLocker ile de kullanıyorsanız, Secure Boot'u kurarken askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce Windows'ta yönetici olarak bir terminal açın ve şunu çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot** seçeneğini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri döndüğünüzde şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız Windows'a önyükleme yapın ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri, bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın ya da Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrol cihazları için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücüler, `linux-omarchy` çekirdeğinin tek çekirdeğiniz olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0** (Intel PTT veya AMD fTPM) seçeneğini açın. Bir PCR bankası ayarı varsa **SHA-256** seçeneğini seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** seçeneğini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Donanım yazılımınız yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kurulum yapıyorsanız, **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Yeniden başlattıktan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** seçeneğini açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy'nin önyükleme dosyalarını yeniden imzalamıştır. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` komutunu kullanın. Hata çekirdeği adlandırıyorsa `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Ardından `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika ayarlarına sıfırlama veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
