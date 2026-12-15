# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek İşler_ yapmak için _Gerçek Dünyada_ kullanabileceğiniz ve bir dizüstü bilgisayarı kaybetmenin bir güvenlik acil durumuna yol açamayacağı bir işletim sistemi olacak şekilde tasarlanmıştır. Kutusundan çıktığı haliyle, sizin hiçbir şey kurmanıza gerek kalmadan:

- **Geçerli Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS kullanır. Bilgisayarınız kaybolur veya çalınırsa disk parolanız dosyalarınızı korur. Daha eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Gelen tüm trafik, bir ev ağının ihtiyaç duyduğu küçük kısım dışında engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla gelir.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, rolling bir dağıtımdır; bu yüzden herhangi bir güvenlik açığına yönelik düzeltme, paketlenir paketlenmez kullanılabilir olur. `omarchy update` komutunu çalıştırın ve düzeltmeye sahip olun.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın nereden geldiği](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebilecekleriniz hakkındadır: parolalarınız, makinenin bunları ne zaman sorduğu, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri önyüklemede sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_ ikisini birlikte değiştirir, böylece aynı kalırlar. Geçerli sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve sonra oturum açma parolanızı buna uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_ öğesini tekrar çalıştırın. Sürücünün kilidini şimdi açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Parolasız sudo

Bazen `sudo` komutunun sormayı bırakmasını istersiniz; en sık olarak bir AI agent sizin için uzun bir sistem çalışması yaparken. _Setup > Security > Passwordless Sudo_, erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim etkinken üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi görünür. Erişimi kapatmak için simgeye tıklayın veya komutu tekrar çalıştırın. Ayrıca `omarchy security passwordless sudo 30` ile kendi dakika sayınızı (1 ile 1440 arasında) verebilir veya `omarchy security passwordless sudo permanent` kullanabilirsiniz.

Süreli erişim, son tarihi aşan bir askıya alma durumundan devam edildikten hemen sonra da dahil olmak üzere, otomatik olarak sona erer. Bilgisayarı yeniden başlatmak erişimi erken bitirir. Kalıcı erişim yeniden başlatmalardan sonra da kalır ve siz devre dışı bırakana kadar etkin kalır.

Bir Omarchy güncellemesi süreli erişimi erken bitirebilir. Ve komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız erişimin kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün mesele budur ve bütün risk de budur.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzaktaki bir makine, bir ev sunucusu veya bir agent'a devrettiğiniz bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne koyar, böylece makine **Sonraki önyükleme**, **Sonraki 3 önyükleme** veya **Her zaman** için doğrudan masaüstünüze önyüklenir. Uykudan uyanmak da parolanızı sormayı bırakır. Kapatmak için tekrar çalıştırın; bu, anahtarı diskten kaldırır.

Açıkken, şifreleme makineyi onu alan birine karşı artık korumaz: anahtar makineyle birlikte gider. Yalnızca ihtiyacınız olduğu süre boyunca açın. (Bu tür makinelerin el değmeden kurulumları için bkz. [katılımsız kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

2016'dan bu yana çoğu dizüstü bilgisayara yerleşik olan güvenlik çipi TPM'ye sahip her bilgisayarın, o çipe bağlı kendi SSH anahtarı olabilir. Bilgisayarlarınız arasında gizli hiçbir şey kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek, bir anahtarı kaldırmak demektir. Bu bilgisayarın genel anahtarını görmek için `omarchy security ssh key` komutunu çalıştırın. İlk seferde bir tane oluşturur.

Anahtar bir parolasız ifade veya istem olmadan çalışır ve dosyası başka herhangi bir makinede işe yaramaz, bu yüzden kopyalanıp başka bir yerde kullanılamaz. Bu bilgisayarda siz olarak çalışan bir program, çalışırken anahtarı yine de kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır ve hem GitHub hem OpenSSH bunu kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar Omarchy'den anahtar almaz. Bir parolasız ifadeyle kendi anahtarınızı getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için, SSH menüsünde Publish ve Revoke öğelerini göstermek üzere `gh auth login` ile oturum açın.

1. Her bilgisayarda _Setup > Security > SSH > Publish SSH Key to GitHub_ öğesini seçin veya `omarchy security ssh publish` komutunu çalıştırın. Henüz yoksa anahtarı oluşturur, kopyalar ve eklemeniz için GitHub sayfasını açar. Bilgisayarın adıyla başlık verin, böylece onları ayırt edebilirsiniz. Bu aynı zamanda SSH üzerinden `git push` yapmanızı sağlar.
2. Oturum açmak istediğiniz bir bilgisayarda _Setup > Security > SSH > Allow SSH Logins_ öğesini seçin ve anahtarlarınızı GitHub'dan almayı seçin.
3. Bir bilgisayar eklediğinizde veya emekliye ayırdığınızda, oturum açtığınız bilgisayarlarda _Setup > Security > SSH > Sync SSH Keys from GitHub_ öğesini seçin (veya `omarchy security ssh sync` komutunu çalıştırın). O zamandan beri yayımlanan anahtarları ekler ve GitHub'dan sildiğiniz anahtarları kaldırır. Elle eklediğiniz anahtarlara dokunulmaz. Her hesap, GitHub hesap ID'sine sabitlenir; böylece başka biri kullanıcı adınızı ele geçirirse, senkronizasyon onların anahtarlarını içeri almak yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı senkronize edin.

Bir bilgisayarı emekliye ayırmak veya kaybettiğiniz bir bilgisayarın erişimini kesmek için _Setup > Security > SSH > Revoke SSH Key on GitHub_ öğesini seçin (veya `omarchy security ssh revoke` komutunu çalıştırın). GitHub'daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru olanı silebilirsiniz; ardından 3. adımda olduğu gibi senkronize edin. GitHub hesabınızdaki son anahtarı silerseniz, senkronizasyon sizi dışarıda kilitlemek yerine reddeder; bu yüzden `~/.ssh/authorized_keys` içindeki `github:` satırını elle kaldırın.

Senkronize edilen bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa, senkronizasyon GitHub hesap ID'sini `~/.ssh/authorized_keys` içinde bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlı anahtarlarınızı korurken senkronizasyonu durdurmak için o yorumu kaldırın.

GitHub, kendisiyle bir yıldır kullanılmayan anahtarları kaldırır. Yalnızca diğer bilgisayarlarınızda oturum açan bir bilgisayar bu şekilde düşer ve sonraki senkronizasyon erişimini kaldırır.

## SSH agent

TPM'si olan bir bilgisayarda Omarchy kutusundan çıktığı haliyle bir SSH agent çalıştırır: bu bilgisayarın anahtarını tutan TPM agent. `ssh-add` ile eklediğiniz diğer anahtarlar, arkasındaki OpenSSH'nin kendi agent'ına gider; böylece tek bir agent ikisine de hizmet verir ve bir anahtarın parolasız ifadesini oturum açma başına bir kez yazarsınız.

Daha önce eski gcr agent'ını kurduysanız Omarchy ona dokunmamıştır. Geçiş yapmak için _Setup > Security > SSH > Switch SSH to TPM_ öğesini seçin, ardından oturumu kapatıp tekrar açın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config`, ssh'yi gcr'ye gönderiyorsa, o satırı TPM agent'a yönlendirir ve eski dosyayı `~/.ssh/config.bak` olarak korur. gcr'nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her oturum açmadan sonra `ssh-add path/to/private-key` komutunu çalıştırın.

SSH için 1Password kullanıyorsanız, `~/.ssh/config` içindeki `IdentityAgent` satırı ssh'yi bu bilgisayarın anahtarını geçerek gönderir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için o satırı kaldırın veya ikisini de koruyun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM agent'ın 1Password anahtarlarına da ulaşmasına nasıl izin verileceğini gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (port 5353) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden adres alma da dahil olmak üzere UFW'nin standart izinleri |
| Docker kapsayıcılarından DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Setup > Security > SSH > Allow SSH Logins_ yoluyla açana kadar. Bu, SSH anahtarınızı yetkilendirir, parolayla oturum açmayı kapatır ve ancak ondan sonra port 22'yi açar (kaba kuvvete karşı hız sınırlıdır). Aynı menüdeki _Stop SSH Logins_ tekrar kapatır.
- **Docker yanlışlıkla dünyaya port açamaz.** Omarchy, kapsayıcılarınızın açığa çıkmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınızın nereden geldiği

Varsayılan olarak Omarchy yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine dayanır. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum bunu yapmaz. Yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch yansısı) Cloudflare'in CDN'sinde, DDoS korumasının arkasında barındırılır ve bu onu kullanılabilir tutar. Her şey imzalıdır; bkz. [imzalama anahtarları](#signing-keys).

## Kullandığınız bir makineyi devretme

Makinenizi başka birine devrediyorsanız yeniden kurmanız gerekmez. Omarchy menüsünde _Remove > Factory Reset_ öğesini çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan bu yana yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, host anahtarları ve her şey. Tekrar açılan şey, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve sürücü şifreliyse kilidini de açan bir parolayı girmesi için hazırdır.

Önce bilmeniz gereken üç şey:

- Kurulum programının aldığı temel [anlık görüntü](48-system-snapshots.md) geri yüklenerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika ayarlarına sıfırlama, güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler ve şifreli bir sürücüde orada bulunanları yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurmadan ve makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınan bir makine özgün önyükleyicisine geri döner, böylece sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy repo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` değeridir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy'yi başlatan küçük program) ve kernel'i başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey önyüklemede yüklenemez. Günlük kullanım için ihtiyacınız yoktur, ancak [Fortnite](23-gaming.md#fortnite) gibi bazı oyunların vardır.

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 kernel'i (`linux-omarchy-efi-signed`, örneğin desteklenen Snapdragon dizüstü bilgisayarlar) olan UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te, HP ZBook Ultra G3a 16'da veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz. ZBook, Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyaç duyar.

Kurmanın en kolay yolu Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ öğesidir; aşağıdaki her şeyde size yol gösterir ve her yeniden başlatmadan sonra tekrar açılır. Bu menü öğesi orada değilse, Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı şeyin elle yapılmasıdır.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS olarak adlandırılan ürün yazılımı kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan oraya yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunlardan her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel misiniz?** `omarchy update` komutunu çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda, bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye erişebileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar izin vermez ve Secure Boot'u henüz kullanamaz.
- **Hâlâ MBR diskiyle Limine'da mısınız?** Omarchy, Secure Boot için systemd-boot'a geçmeden önce, EFI sistem bölümünüzü tutan disk GPT kullanmalıdır. Geçiş, MBR (`dos`) bulursa değişiklik yapmadan önce durur.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştırın. `limine` derse, aşağıdaki adımlar yerine menüyü kullanmalısınız, çünkü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows önyükleme menüsünden düşebilir; bu yüzden başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse sorunu düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma geçin. Diğer özel Secure Boot anahtarlarına güveniyorsanız burada durun ve o anahtarları yöneten kişiyle kontrol edin. Onları temizlemek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarına yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri döndüğünüzde Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi önyüklemeden önce **Secure Boot** öğesini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede, HP ürün yazılımı yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girerken bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa, kaydetmeden çıkın, bir kez daha kaydedin ve ardından UEFI'de **Secure Boot** öğesini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** öğesini **Windows UEFI Mode** olarak ayarlayın.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** öğelerini seçmeyin. Menü adları modeller arasında değişir, bu yüzden bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** öğesini etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. InsydeH2O _Security_ menüsü olan modellerde (XPS 13 DX13260 gibi), **Secure Boot** öğesini **Enabled**, **Select Secure Mode** öğesini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** öğesini etkinleştirin ve **Delete all Keys** öğesini **YES** olarak ayarlayın; yeniden başlatmada gösterilen herhangi bir onay kodunu kabul edin. Bkz. [Sorun giderme](#troubleshooting). Masaüstü bilgisayarda grafik kartıyla başlatma sonrasında ekran siyah kalırsa, monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, **Provision Factory Default Keys** öğesini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** öğesini açık bırakın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız, Secure Boot'u kurarken askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal açın ve çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarına yeniden başlatın ve **Secure Boot** öğesini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri döndüğünüzde şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri, bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrol cihazları için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücüler, `linux-omarchy` kernel'inin tek kernel'iniz olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0** (Intel PTT veya AMD fTPM) öğesini açın. Bir PCR bank ayarı varsa **SHA-256** öğesini seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** öğesini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kaydetme sırasında bir `immutable` anahtar hatası | Ürün yazılımınız yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kuruyorsanız, **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Kurulum sizden anahtarları temizlemenizi istemeye devam ediyor veya UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell ürün yazılımında tüm Secure Boot anahtarlarını temizleyin ve UEFI'de **Audit Mode** öğesini seçin. XPS 13 DX13260 InsydeH2O ürün yazılımında (_Security_ sekmesi), **Secure Boot** öğesini **Enabled**, **Select Secure Mode** öğesini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** öğesini **Enabled** ve **Delete all Keys** öğesini **YES** olarak ayarlayın ve yeniden başlatmada gösterilen onay kodunu kabul edin. Ürün yazılımı Audit Mode'dayken Secure Boot zorlaması kapalı kalır. Omarchy'yi önyükleyin ve _Setup > Security > Secure Boot_ öğesini açın. Sunulursa **Re-enroll Secure Boot keys** öğesini seçin, ardından **Enable Secure Boot now?** öğesini onaylayın ve sihirbazın yeniden başlatma talimatlarını izleyin. |
| Yeniden başlatmadan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** öğesini açın. ASUS kartlarda ayrıca **OS Type** öğesini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy'nin önyükleme dosyalarını yeniden imzalamıştır. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata kernel'i adlandırıyorsa `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Ardından `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika ayarlarına sıfırlama veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
