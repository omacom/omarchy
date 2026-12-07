# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_da _Gerçek İş_ yapmak için kullanabileceğiniz bir işletim sistemi olmalı; bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açmamalı. Kutudan çıktığı haliyle, sizin hiçbir şey kurmanıza gerek kalmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS'u kullanır. Bilgisayarınız kaybolur veya çalınırsa disk parolanız dosyalarınızı korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açık.** Bir ev ağının ihtiyaç duyduğu kadarı hariç gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla ulaşır.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, rolling bir dağıtımdır, bu yüzden herhangi bir güvenlik açığına yönelik bir düzeltme, paketlendiği anda kullanılabilir. `omarchy update` komutunu çalıştırın, düzeltme sizde olsun.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın geldiği yer](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebilecekleriniz hakkında: parolalarınız, makinenin bunları ne zaman sorduğu, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri önyüklemede sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_ ikisini birlikte değiştirir, böylece aynı kalırlar. Mevcut sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı ona uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_ ögesini tekrar çalıştırın. Sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı ona ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Parolasız sudo

Bazen, en çok da bir AI agent sizin için uzun bir sistem işi yaparken, `sudo` komutunun sormayı bırakmasını istersiniz. _Setup > Security > Passwordless Sudo_ ne kadar süreyle erişime izin verileceğini sorar: **15 minutes**, **1 Hour**, **1 Day** veya **Permanently**. Erişim aktifken üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi görünür. Erişimi kapatmak için ona tıklayın veya komutu tekrar çalıştırın. Ayrıca `omarchy security passwordless sudo 30` komutuyla kendi dakika sayınızı (1 ile 1440 arasında) verebilir veya `omarchy security passwordless sudo permanent` komutunu kullanabilirsiniz.

Süreli erişimin süresi, son tarihi aşan bir askıya alma durumundan devam edildikten hemen sonra da dahil olmak üzere, otomatik olarak dolar. Bilgisayarı yeniden başlatmak bunu erken sona erdirir. Kalıcı erişim yeniden başlatmalardan sonra da devam eder ve siz devre dışı bırakana kadar etkin kalır.

Bir Omarchy güncellemesi süreli erişimi erken sona erdirebilir. Ve komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız erişimin kapalı olduğu anlamına gelmez.

Buna gözünüz açık bakın: açıkken, kullanıcınız olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün mesele bu, bütün risk de bu.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir agent'a devrettiğiniz bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne koyar, böylece makine **Next boot**, **Next 3 boots** veya **Always** için doğrudan masaüstünüze önyüklenir. Uykudan uyanmak da artık parolanızı sormaz. Kapatmak için tekrar çalıştırın; bu, anahtarı diskten kaldırır.

Açıkken, şifreleme makineyi onu alan birine karşı artık korumaz: anahtar makineyle birlikte gider. Yalnızca ihtiyacınız olduğu süre boyunca açık tutun. (Bu tür makinelerin el değmeden kurulumları için bkz. [unattended installs](06-unattended-installs.md).)

## SSH agent

SSH anahtarınızın bir parolası varsa, her `ssh` veya `git push` yaptığınızda sizden istenir. Bir SSH agent, kilidi açılmış anahtarı sizin için tutar, böylece parolayı bir kez yazarsınız. Omarchy kutudan çıktığı haliyle bir tane çalıştırmaz, ancak açmak tek adımda olur:

1. Omarchy menüsünde _Setup > Security > SSH Agent_ ögesini seçin.
2. Oturumu kapatıp tekrar açın, böylece her app bundan haberdar olur.

Parolası olan bir anahtarı ilk kullandığınızda, bir iletişim kutusu bunu sorar ve bir daha sorulmamanız için anahtarlığınızda hatırlama seçeneği sunar.

Kapatmak için _Remove > Services > SSH Agent_ ögesini seçin ve oturumu kapatıp tekrar açın.

SSH anahtarlarınız için 1Password kullanıyorsanız buna ihtiyacınız yoktur. 1Password'un kendi agent'ı vardır.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen gelen bağlantı | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (port 5353) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP discovery | Yönlendiricinizden adres alma dahil, UFW'nin standart izinleri |
| Docker containers'dan gelen DNS queries | Yalnızca Docker bridge adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın containers'larına verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Setup > Security > SSHD_ yoluyla açana kadar. Bu, SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak ondan sonra port 22'yi açar (brute force'a karşı hız sınırlamalı).
- **Docker yanlışlıkla dünyaya port açamaz.** Omarchy, containers'ınızın açığa çıkmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınızın geldiği yer

Varsayılan olarak Omarchy, yalnızca Arch'ın kendi core/extra/multilib depolarından (ARM makinelerinde Arch Linux ARM'ınkilerden) ve kendi Omarchy Package Repository'sinden gelen paketlere güvenir. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum bunu yapmaz. Yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch mirror'ı) Cloudflare'in CDN'inde, onun DDoS koruması arkasında barındırılır, bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imza anahtarları](#signing-keys).

## Kullandığınız bir makineyi devretme

Makinenizi başka birine devrediyorsanız yeniden kurmanıza gerek yok. Omarchy menüsünde _Remove > Factory Reset_ ögesini çalıştırın, onaylamak için `reset` yazın, sorulursa sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, host keys ve hepsi. Geri açılan şey, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve bir parolayı girmesi için hazırdır, bu parola şifreliyse sürücünün kilidini de açar.

Önce bilinmesi gereken üç şey:

- Kurulum programının aldığı temel [snapshot](48-system-snapshots.md) geri yüklenerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Factory reset güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler ve şifreli bir sürücüde, orada olanı yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurup makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine özgün bootloader'ına geri döner, böylece sonraki sahibi Secure Boot'u baştan kurar.

## İmza Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy repo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` anahtarıdır ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın bootloader'ın (Omarchy'yi başlatan küçük program) ve kernel'ın başlatmadan önce imzalı olduğunu kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey önyüklemede yüklenemez. Günlük kullanım için buna ihtiyacınız yok, ancak bazı oyunların var; örneğin [Fortnite](23-gaming.md#fortnite).

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 kernel (`linux-omarchy-efi-signed`, örneğin desteklenen Snapdragon dizüstü bilgisayarlar) bulunan UEFI ARM64 makinelerinde çalışır. Mac'lerde, Raspberry Pi'da, Steam Deck'te, HP ZBook Ultra G3a 16'da veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerinde kullanılamaz. ZBook'un Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyacı vardır.

Kurmanın en kolay yolu Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ ögesidir; aşağıdaki her şeyde size yol gösterir ve her yeniden başlatmadan sonra tekrar açılır. Bu menü ögesi orada yoksa, Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı şeyin elle yapılmasıdır.

Birkaç adım UEFI settings'inizde, eskiden BIOS denen firmware kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan oraya yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken Hibernation çalışmaz.
- Bazı eski snapshots geri yüklenemez.

Ardından bunların her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI settings'inizde herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel misiniz?** `omarchy update` komutunu çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI settings'inizde **TPM 2.0** ögesini, bilgisayarınızdaki güvenlik çipini (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye erişebileceğini sınırlayan **IOMMU** ögesini (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI settings'iniz buna izin vermeli. Birçok Razer Blades gibi bazı dizüstü bilgisayarlar buna izin vermez ve şimdilik Secure Boot'u kullanamaz.
- **Hangi bootloader?** `omarchy boot backend` komutunu çalıştırın. `limine` diyorsa, aşağıdaki adımlar yerine menüyü kullanmanız gerekir, çünkü bu önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu bootloader olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Bu taşıma eski snapshots'ınızı siler ve Windows önyükleme menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmıyorsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma geçin. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve bu anahtarları yöneten kişiyle görüşün. Bunları temizlemek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI settings'inize yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri döndüğünüzde Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, Omarchy'yi önyüklemeden önce `systemctl reboot --firmware-setup` ile doğrudan UEFI settings'e yeniden başlatın ve **Secure Boot** ögesini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede, HP firmware'i, doğrudan UEFI'ye girildiğinde bile, yeni kaydedilen anahtarları bir kez silebilir; UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa kaydetmeden çıkın, bir kez daha kaydedin, ardından UEFI'de **Secure Boot** ögesini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa UEFI settings'inizde açın. ASUS kartlarında ayrıca **OS Type** ögesini **Windows UEFI Mode** olarak ayarlayın.

5. Çalıştığını kontrol edin. Her satır `PASS` demeli:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneklerini seçmeyin. Menü adları modeller arasında değişir, bu yüzden bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ögesini etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. Ekran kartı olan bir masaüstünde başlatma sırasında ekran daha sonra siyah kalırsa, monitörü bunun yerine anakarta bağlayın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde, **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ögesini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ögesini **Custom** olarak ayarlayın, **Provision Factory Default Keys** ögesini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ögesini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ögesini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ögesini açık bırakın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız, Secure Boot'u kurarken onu askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce, 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal açın ve şunu çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız, önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI settings'inize yeniden başlatın ve **Secure Boot** ögesini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri döndüğünüzde şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Düzeltme |
|---|---|
| Kontrol DKMS modules'den bahsediyor | DKMS modules, bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox controllers için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücülerin, tek kernel'ınızın `linux-omarchy` olması ve güncellemelerden geri tutulmaması gerekir. |
| TPM 2.0 eksik | UEFI settings'inizde **TPM 2.0** (Intel PTT veya AMD fTPM) ögesini açın. Bir PCR bank ayarı varsa **SHA-256** ögesini seçin. |
| IOMMU kullanılamıyor | UEFI settings'inizde **Intel VT-d** veya **AMD-Vi** ögesini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Firmware'iniz yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kurulum yapıyorsanız, **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Yeniden başlattıktan sonra `SecureBoot=0` | UEFI settings'inizde **Secure Boot** ögesini açın. ASUS kartlarında ayrıca **OS Type** ögesini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy'nin önyükleme dosyalarını yeniden imzalamış. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` komutunu kullanın. Hata kernel'ı adlandırıyorsa, `sudo pacman -S linux-omarchy` ile yeniden kurun. Loader'ı adlandırıyorsa, `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Ardından `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Factory reset veya snapshot restore çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
