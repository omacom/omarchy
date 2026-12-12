# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek İş_ yapmak için _Gerçek Dünya_'da kullanabileceğiniz, bir dizüstü bilgisayarı kaybetmenin güvenlik acil durumuna yol açamayacağı bir işletim sistemi olarak tasarlanmıştır. Kutudan çıktığı haliyle, sizin hiçbir şey kurmanıza gerek kalmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS'u kullanır. Bilgisayarınız kaybolur veya çalınırsa disk parolanız dosyalarınızı korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Bir ev ağının ihtiyaç duyduğu az sayıdaki şey dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla gelir.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, yuvarlanan bir dağıtım olduğu için herhangi bir güvenlik açığının düzeltmesi paketlenir paketlenmez kullanılabilir olur. `omarchy update` çalıştırın ve düzeltme sizde olsun.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınız nereden geliyor](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebilecekleriniz hakkındadır: parolalarınız, makinenin bunları ne zaman sorduğu, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri önyüklemede sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_ ikisini birlikte değiştirir, böylece aynı kalırlar. Önce geçerli sürücü parolasını, sonra yeni parolayı sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_'ü tekrar çalıştırın. Şu anda sürücünün kilidini açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` çalıştırın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz, en sık da bir AI agent sizin için uzun bir sistem işi yaparken. _Setup > Security > Passwordless Sudo_ erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim etkinken üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi görünür. Erişimi kapatmak için ona tıklayın veya komutu tekrar çalıştırın. Ayrıca `omarchy security passwordless sudo 30` ile kendi dakika sayınızı (1 ile 1440 arasında) verebilir ya da `omarchy security passwordless sudo permanent` kullanabilirsiniz.

Süreli erişimin süresi otomatik olarak dolar; buna, son tarihi aşmış bir askıya alma durumundan devam ettikten hemen sonrası da dahildir. Bilgisayarı yeniden başlatmak erişimi erken sonlandırır. Kalıcı erişim yeniden başlatmalardan sonra da kalır ve siz devre dışı bırakana kadar etkin kalır.

Bir Omarchy güncellemesi süreli erişimi erken sonlandırabilir. Komut bir yetkilendirme veya temizleme hatası bildirirse, tekrar denemeden önce bunu çözün: bir hata parolasız erişimin kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: bu açıkken, kullanıcınız olarak çalışan her şey sorulmadan root olarak her şeyi yapabilir. Zaten bütün mesele bu ve bütün risk de bu.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir agent'a verdiğiniz bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı önyükleme görüntüsünün içine koyar, böylece makine **Sonraki önyükleme**, **Sonraki 3 önyükleme** veya **Her zaman** için doğrudan masaüstünüze önyüklenir. Uykudan uyandığında da parolanızı sormayı bırakır. Kapatmak için tekrar çalıştırın; bu, anahtarı diskten kaldırır.

Bu açıkken şifreleme makineyi onu ele geçiren birine karşı artık korumaz: anahtar makineyle birlikte gider. Bunu yalnızca ihtiyacınız olduğu süre boyunca açın. (Bu tür makinelerin müdahalesiz kurulumları için bkz. [katılımsız kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

2016'dan beri çoğu dizüstü bilgisayarda bulunan güvenlik çipi olan TPM'ye sahip her bilgisayar, o çipe bağlı kendi SSH anahtarına sahip olabilir. Gizli hiçbir şey bilgisayarlarınız arasında asla kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek tek bir anahtarı kaldırmak anlamına gelir. Bu bilgisayarın ortak anahtarını görmek için `omarchy security ssh key` çalıştırın. İlk seferde bir tane oluşturur.

Anahtar, parola veya komut istemi olmadan çalışır ve dosyası başka hiçbir makinede işe yaramaz, bu nedenle kopyalanıp başka bir yerde kullanılamaz. Bu bilgisayarda sizin adınıza çalışan bir program çalıştığı sürece onu yine de kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır ve GitHub ile OpenSSH bunu kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar Omarchy'den anahtar almaz. Parolalı olarak kendi anahtarınızı getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için SSH menüsünde Publish ve Revoke seçeneklerinin görünmesi amacıyla `gh auth login` ile oturum açın.

1. Her bilgisayarda _Setup > Security > SSH > Publish SSH Key to GitHub_ seçeneğini seçin veya `omarchy security ssh publish` çalıştırın. Henüz yoksa anahtarı oluşturur, kopyalar ve eklemeniz için GitHub'ın sayfasını açar. Bilgisayarın adıyla başlıklandırın, böylece onları birbirinden ayırt edebilirsiniz. SSH üzerinden `git push` yapabilmenizi sağlayan da budur.
2. Oturum açmak istediğiniz bir bilgisayarda _Setup > Security > SSH > Allow SSH Logins_ seçeneğini seçin ve anahtarlarınızı GitHub'dan almayı seçin.
3. Bir bilgisayar eklediğinizde veya kullanımdan kaldırdığınızda, oturum açtığınız bilgisayarlarda _Setup > Security > SSH > Sync SSH Keys from GitHub_ seçeneğini seçin (veya `omarchy security ssh sync` çalıştırın). O zamandan beri yayımlanan anahtarları ekler ve GitHub'dan sildiklerinizi kaldırır. El ile eklediğiniz anahtarlara dokunulmaz. Her hesap GitHub hesap ID'sine sabitlenir, bu nedenle başka biri kullanıcı adınızı ele geçirirse eşitleme, onların anahtarlarının girmesine izin vermek yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı eşitleyin.

Bir bilgisayarı kullanımdan kaldırmak veya kaybettiğiniz bir bilgisayarın erişimini kesmek için _Setup > Security > SSH > Revoke SSH Key on GitHub_ seçeneğini seçin (veya `omarchy security ssh revoke` çalıştırın). GitHub'daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru anahtarı silebilirsiniz; ardından 3. adımdaki gibi eşitleyin. GitHub hesabınızdaki son anahtarı silerseniz, eşitleme sizi dışarıda bırakmak yerine reddeder, bu nedenle `~/.ssh/authorized_keys` içindeki `github:` satırını el ile kaldırın.

Eşitlenmiş bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa, eşitleme GitHub hesap ID'sini `~/.ssh/authorized_keys` içindeki `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlı anahtarlarınızı korurken eşitlemeyi durdurmak için bu yorumu kaldırın.

GitHub, kendisiyle bir yıldır kullanılmayan anahtarları kaldırır. Yalnızca diğer bilgisayarlarınızda oturum açan bir bilgisayar bu şekilde düşer ve sonraki eşitleme erişimini kaldırır.

## SSH agent

TPM'ye sahip bir bilgisayarda Omarchy kutudan çıktığı haliyle bir SSH agent çalıştırır: bu bilgisayarın anahtarını tutan TPM agent. `ssh-add` ile eklediğiniz diğer anahtarlar arkasındaki OpenSSH'nin kendi agent'ına gider, böylece tek bir agent ikisine de hizmet verir ve bir anahtarın parolasını oturum başına bir kez yazarsınız.

Daha önce eski gcr agent'ı kurduysanız, Omarchy ona dokunmamıştır. Taşınmak için _Setup > Security > SSH > Switch SSH to TPM_ seçeneğini seçin, ardından oturumu kapatıp tekrar açın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config` ssh'yi gcr'ye gönderiyorsa, o satırı TPM agent'ı gösterecek şekilde değiştirir ve eski dosyayı `~/.ssh/config.bak` olarak korur. gcr'nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her oturum açışınızdan sonra `ssh-add path/to/private-key` çalıştırın.

SSH için 1Password kullanıyorsanız, `~/.ssh/config` içindeki `IdentityAgent` satırı ssh'yi bu bilgisayarın anahtarını atlatarak gönderir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için bu satırı kaldırın veya ikisini de tutun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM agent'ın 1Password anahtarlarına da ulaşmasını nasıl sağlayacağınızı gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen gelen | Neden |
| --- | --- |
| 53317 numaralı port | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (5353 numaralı port) | Ağınızdaki yazıcıların ve diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden adres alma dahil UFW'nin standart izinleri |
| Docker konteynerlerinden gelen DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın konteynerlerine verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Setup > Security > SSH > Allow SSH Logins_ aracılığıyla açana kadar. Bu, SSH anahtarınızı yetkilendirir, parolayla oturum açmaları kapatır ve ancak ondan sonra 22 numaralı portu açar (kaba kuvvet saldırılarına karşı hız sınırlı). Aynı menüdeki _Stop SSH Logins_ bunu tekrar kapatır.
- **Docker kazara dünyaya port açamaz.** Omarchy, konteynerlerinizin açıkta kalmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınız nereden geliyor

Varsayılan olarak Omarchy yalnızca Arch'ın kendi core/extra/multilib depolarından (ARM makinelerde Arch Linux ARM'ınkilerden) ve kendi Omarchy Package Repository'sinden gelen paketlere güvenir. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum bunu yapmaz. Yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch yansısı) Cloudflare'in CDN'inde, DDoS korumasının arkasında barındırılır ve bu onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Kullandığınız bir makineyi devretme

Makinenizi başka birine devrediyorsanız, yeniden kurulum yapmanız gerekmez. Omarchy menüsünde _Remove > Factory Reset_ seçeneğini çalıştırın, onaylamak için `reset` yazın, sorulursa sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan bu yana yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, ana bilgisayar anahtarları ve hepsi. Geri gelen, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve parolasını girmesi için hazırdır, bu parola şifreliyse sürücünün kilidini de açar.

Önce bilmeniz gereken üç şey:

- Kurulum programının aldığı temel [anlık görüntüyü](48-system-snapshots.md) geri yükleyerek çalışır, bu nedenle yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika ayarlarına sıfırlama güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler, şifreli bir sürücüde ise orada bulunanları yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurup makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine özgün önyükleyicisine geri döner, böylece sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy deposu paketleri için ortak anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` değeridir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliği makinenize bu yolla ulaşır.

Herhangi bir ISO sürümünün imzasını URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy'yi başlatan küçük program) ve çekirdeği başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey önyüklemede yüklenemez. Günlük kullanım için ihtiyacınız yoktur, ancak [Fortnite](23-gaming.md#fortnite) gibi bazı oyunların vardır.

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 çekirdeğine (`linux-omarchy-efi-signed`, desteklenen Snapdragon dizüstü bilgisayarlar gibi) sahip UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te, HP ZBook Ultra G3a 16'da veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz. ZBook, Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyaç duyar.

Kurmanın en kolay yolu, Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ seçeneğidir; aşağıdaki her şeyde size rehberlik eder ve her yeniden başlatmadan sonra tekrar açılır. Bu menü öğesi orada değilse, Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı şeyin el ile yapılmasıdır.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS olarak adlandırılan donanım yazılımı kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan oraya yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunlardan her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel mi?** `omarchy update` çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye ulaşabileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar izin vermez ve henüz Secure Boot kullanamaz.
- **Hala MBR disk ile Limine'de misiniz?** Omarchy Secure Boot için systemd-boot'a geçmeden önce, EFI sistem bölümünüzü tutan diskin GPT kullanması gerekir. Geçiş, MBR (`dos`) bulursa değişiklik yapmadan durur.
- **Hangi önyükleyici?** `omarchy boot backend` çalıştırın. `limine` derse, aşağıdaki adımlar yerine menüyü kullanmanız gerekir, çünkü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows önyükleme menüsünden düşebilir, bu nedenle başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse, düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız, 3. adıma atlayın. Başka özel Secure Boot anahtarlarına güveniyorsanız, burada durun ve bu anahtarları yöneten kişiyle kontrol edin. Bunları temizlemek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri dönünce Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi önyüklemeden önce **Secure Boot** seçeneğini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede, HP donanım yazılımı yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girerken bile); UEFI hala **Platform Key: Not Enrolled** gösteriyorsa, kaydetmeden çıkın, bir kez daha kaydedin, ardından UEFI'de **Secure Boot** seçeneğini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendi kendine açar. Sizinki açmazsa, UEFI ayarlarınızdan açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız, Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneklerini seçmeyin. Menü adları modeller arasında farklılık gösterir, bu nedenle bulamazsanız bilgisayarınızın kılavuzunu kontrol edin.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** seçeneğini etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. Ekran kartı olan bir masaüstünde sonrasında başlangıçta ekran siyah kalırsa, monitörü anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, **Provision Factory Default Keys** seçeneğini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** seçeneğini açık bırakın. |

### Windows ve BitLocker

BitLocker Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu nedenle Windows'u BitLocker ile de kullanıyorsanız, Secure Boot'u kurarken askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal açın ve çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız, önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot** seçeneğini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri dönünce çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız, Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrol cihazları için `omarchy install gaming xbox-controllers` çalıştırın. İmzalı sürücüler, `linux-omarchy`'nin tek çekirdeğiniz olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0**'yi (Intel PTT veya AMD fTPM) açın. Bir PCR bankası ayarı varsa **SHA-256** seçeneğini seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** seçeneğini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Donanım yazılımınız yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kurulum yapıyorsanız, **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Yeniden başlatmadan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** seçeneğini açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç Omarchy'nin önyükleme dosyalarını yeniden imzalamıştır. `sudo omarchy boot secure status` çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata çekirdeği adlandırıyorsa, `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa, `sudo pacman -S systemd-boot-omarchy-signed` çalıştırın. Ardından `sudo omarchy boot rebuild` çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika ayarlarına sıfırlama veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
