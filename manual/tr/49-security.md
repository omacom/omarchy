# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünyada_ _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemi olacak şekilde tasarlandı; bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açamamalıdır. Kutudan çıktığı haliyle, sizin hiçbir şey ayarlamanıza gerek kalmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Linux'un standart disk şifrelemesi olan LUKS'u kullanır. Disk parolanız, bilgisayarınız kaybolur veya çalınırsa dosyalarınızı korur. Daha eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açık.** Bir ev ağının ihtiyaç duyduğu küçük kısım dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızlı gelir.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, rolling bir dağıtımdır, bu yüzden herhangi bir güvenlik açığına yönelik bir düzeltme paketlenir paketlenmez kullanılabilir olur. `omarchy update` çalıştırın ve düzeltmeye sahip olun.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınız nereden gelir](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizle ilgili: parolalarınız, makinenin bunları ne zaman soracağı, bir makinenin nasıl devredileceği ve Secure Boot. Parmak izi ve FIDO2 oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri önyükleme sırasında sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum ikisini de aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_ ikisini birlikte değiştirir, böylece aynı kalırlar. Geçerli sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_ öğesini yeniden çalıştırın. Şu anda sürücünün kilidini açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı ona ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` çalıştırın.

## Parolasız sudo

Bazen `sudo` komutunun sormayı bırakmasını istersiniz, en sık da bir AI agent sizin için uzun bir sistem işini yaparken. _Setup > Security > Passwordless Sudo_ erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim etkinken üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi görünür. Erişimi kapatmak için ona tıklayın veya komutu yeniden çalıştırın. `omarchy security passwordless sudo 30` ile kendi dakika sayınızı da (1 ile 1440 arasında) verebilir veya `omarchy security passwordless sudo permanent` kullanabilirsiniz.

Zamanlı erişimin süresi otomatik olarak dolar; son tarihi aşan bir askıya alma durumundan devam edildikten hemen sonra da dahil. Bilgisayarı yeniden başlatmak bunu erken bitirir. Kalıcı erişim yeniden başlatmalardan sonra da devam eder ve siz devre dışı bırakana kadar etkin kalır.

Bir Omarchy güncellemesi zamanlı erişimi erken bitirebilir. Ve komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız erişimin kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey sorulmadan root olarak her şeyi yapabilir. Bütün mesele budur ve bütün risk de budur.

## Parolasız oturum açma

Bazı makinelerin disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir agent'a devrettiğiniz bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne yerleştirir, böylece makine **Sonraki önyükleme**, **Sonraki 3 önyükleme** veya **Her zaman** için doğrudan masaüstünüze önyüklenir. Uykudan uyanmak da parolanızı sormayı bırakır. Kapatmak için yeniden çalıştırın; bu, anahtarı diskten kaldırır.

Açıkken, şifreleme makineyi onu alan birine karşı artık korumaz: anahtar makineyle birlikte gider. Yalnızca ihtiyacınız olduğu sürece açın. (Bu tür makinelerin el değmeden kurulumları için bkz. [gözetimsiz kurulumlar](06-unattended-installs.md).)

## SSH aracısı

SSH anahtarınızın bir parolası varsa, her `ssh` veya `git push` yaptığınızda size sorulur. Bir SSH aracısı kilidi açılmış anahtarı sizin için tutar, böylece parolayı bir kez yazarsınız. Omarchy kutudan çıktığı haliyle bir tane çalıştırmaz, ancak açmak tek adımdır:

1. Omarchy menüsünde _Setup > Security > SSH Agent_ öğesini seçin.
2. Her uygulamanın bundan haberdar olması için oturumu kapatıp yeniden açın.

Parolalı bir anahtarı ilk kez kullandığınızda, bir iletişim kutusu bunu sorar ve anahtarlığınızda hatırlama seçeneği sunar, böylece yeniden sorulmaz.

Kapatmak için _Remove > Services > SSH Agent_ öğesini seçin ve oturumu kapatıp yeniden açın.

SSH anahtarlarınız için 1Password kullanıyorsanız buna ihtiyacınız yoktur. 1Password'ün kendi aracısı vardır.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen gelen | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (port 5353) | Ağınızdaki yazıcıların ve diğer cihazların birbirini bulmasını sağlar. Ayrıca bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | UFW'nin standart izinleri, yönlendiricinizden bir adres alma dahil |
| Docker kapsayıcılarından DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Setup > Security > SSHD_ üzerinden açana kadar. Bu, SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak ondan sonra port 22'yi açar (brute force'a karşı hız sınırlı).
- **Docker kazara dünyaya port açamaz.** Omarchy, kapsayıcılarınızın açığa çıkmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınız nereden gelir

Varsayılan olarak Omarchy, yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerinde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine dayanır. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum bunu yapmaz. Yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch yansısı) Cloudflare'in CDN'inde, onun DDoS koruması arkasında barındırılır ve bu onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Kullanmış olduğunuz bir makineyi devretme

Makinenizi bir başkasına devrediyorsanız yeniden kurmanız gerekmez. Omarchy menüsünde _Remove > Factory Reset_ çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, host anahtarları ve hepsi. Geri gelen, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve sürücü şifreliyse kilidini de açan bir parolayı girmesi için hazırdır.

Önce bilinmesi gereken üç şey:

- Kurulum programının aldığı temel [anlık görüntü](48-system-snapshots.md) geri yüklenerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika ayarlarına sıfırlama güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler, şifreli bir sürücüde ise orada olanı yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, makineyi yeniden kurup devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine orijinal önyükleyicisine geri döner, böylece sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy repo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` anahtarıdır ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliği makinenize bu yolla ulaşır.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy'yi başlatan küçük program) ve kernel'i başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey önyükleme sırasında yüklenemez. Günlük kullanım için buna ihtiyacınız yoktur, ancak bazı oyunların vardır; örneğin [Fortnite](23-gaming.md#fortnite).

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 kernel'i (`linux-omarchy-efi-signed`, örneğin desteklenen Snapdragon dizüstü bilgisayarlar) olan UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te, HP ZBook Ultra G3a 16'da veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz. ZBook, Secure Boot ile çakışan bir uyku çözümüne ihtiyaç duyar.

Kurmanın en kolay yolu Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ öğesidir; sizi aşağıdaki her şeyde adım adım yönlendirir ve her yeniden başlatmadan sonra yeniden açılır. Bu menü öğesi orada değilse, Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı şeyin elle yapılmasıdır.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS diye adlandırılan firmware kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan oraya yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunların her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel misiniz?** `omarchy update` çalıştırın ve sizden isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda, bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'ı (genellikle Intel PTT veya AMD fTPM diye adlandırılır) ve cihazların bellekte neye erişebileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız bunu yapmanıza izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar izin vermez ve henüz Secure Boot kullanamaz.
- **Hâlâ MBR diskle Limine'da mısınız?** Omarchy, Secure Boot için systemd-boot'a geçmeden önce, EFI sistem bölümünüzü tutan disk GPT kullanmalıdır. Geçiş, MBR (`dos`) bulursa değişiklik yapmadan önce durur.
- **Hangi önyükleyici?** `omarchy boot backend` çalıştırın. `limine` derse, aşağıdaki adımlar yerine menüyü kullanmalısınız, çünkü bilgisayarınızı önce Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows önyükleme menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse sorunu düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü yeniden çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma geçin. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve bu anahtarları yöneten kişiyle görüşün. Bunları temizlemek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri döndüğünüzde Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi önyüklemeden önce **Secure Boot** seçeneğini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede, HP firmware'i yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girildiğinde bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa, kaydetmeden çıkın, bir kez daha kaydedin, ardından UEFI'de **Secure Boot** seçeneğini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar Secure Boot'u bundan sonra kendiliğinden açar. Sizinki açmazsa, UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız, Windows'a önyükleyin ve [yeniden açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneğini seçmeyin. Menü adları modeller arasında değişir, bu yüzden bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** seçeneğini etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. Daha sonra grafik kartlı bir masaüstünde ekran başlangıçta siyah kalırsa, monitörü bunun yerine anakarta bağlayın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, **Provision Factory Default Keys** seçeneğini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** seçeneğini açık bırakın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız, Secure Boot'u kurarken onu askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce, 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal açın ve çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı yeniden açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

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

4. BitLocker'ı askıya aldıysanız, Windows'a önyükleyin ve [yeniden açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrol cihazları için `omarchy install gaming xbox-controllers` çalıştırın. İmzalı sürücüler, `linux-omarchy` kernel'inin tek kernel'iniz olmasını ve güncellemelerden alıkonulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0** (Intel PTT veya AMD fTPM) seçeneğini açın. Bir PCR bank ayarı varsa **SHA-256** seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** seçeneğini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Firmware'iniz yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kuruyorsanız, **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Yeniden başlatmadan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** seçeneğini açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç Omarchy'nin önyükleme dosyalarını yeniden imzalamıştır. `sudo omarchy boot secure status` çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata kernel'i adlandırıyorsa `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` çalıştırın. Ardından `sudo omarchy boot rebuild` çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika ayarlarına sıfırlama veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
