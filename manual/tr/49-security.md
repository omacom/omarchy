# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_'da _Gerçek İş_ yapmak için kullanabileceğiniz bir işletim sistemi olacak şekilde tasarlanmıştır; öyle ki bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açamaz. Kutudan çıkar çıkmaz, sizin hiçbir şey kurmanıza gerek kalmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS kullanır. Bilgisayarınız kaybolur veya çalınırsa disk parolanız dosyalarınızı korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Bir ev ağının ihtiyaç duyduğu az sayıdaki şey dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla ulaşır.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, sürekli güncellenen bir dağıtımdır, bu yüzden herhangi bir güvenlik açığına yönelik düzeltme paketlendiği anda kullanılabilir olur. `omarchy update` çalıştırmanız yeterlidir.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın geldiği yer](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizdir: parolalarınız, makinenin bunları ne zaman soracağı, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri açılışta sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_ her ikisini birlikte değiştirir, böylece aynı kalırlar. Önce mevcut sürücü parolasını, ardından yenisini sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar.

- Şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_ öğesini yeniden çalıştırın. Şu anda sürücünün kilidini açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için terminalde `omarchy drive password` çalıştırın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz; bu en sık bir AI agent sizin için uzun bir sistem çalışması yaparken olur. _Setup > Security > Passwordless Sudo_ bunu açar ve siz kapatana kadar, yeniden başlatmalar arasında da açık kalır. Tüm süre boyunca üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi durur. Parolasız sudo'yu kapatmak için simgeye tıklayın veya komutu yeniden çalıştırın. Terminalden karşılığı `omarchy security passwordless sudo` komutudur.

Komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız sudo'nun kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey sorulmadan root olarak her şeyi yapabilir. Bütün amacı budur ve bütün riski de budur.

## Disk kilidi

TPM 2.0 güvenlik çipine sahip bir bilgisayarda _Setup > Security > Disk Lock_, şifreli diskinizi bu bilgisayara bağlar. Başlangıçta yine aynı disk parolasını yazarsınız, ancak bu yalnızca çiple birlikte çalışır; bu yüzden diski çıkaran veya kopyalayan biri yalnızca parolayla açamaz. Yeni bir kurulum, bilgisayar desteklediğinde bunu normalde kendiliğinden açar, ancak kendiniz hazırladığınız şifreli bir diskte kapalı bırakır.

Açmak, diskte zaten yoksa size bir kurtarma anahtarı verir. Bunu parola yöneticinizde saklayın: çip sıfırlanır veya değiştirilirse diski açar. Kapatmak için Disk Lock öğesini yeniden seçin; bunu diski başka bir bilgisayara taşımadan veya anakartı değiştirmeden önce yapmalısınız. Terminalde `omarchy security tpm` aynı şeyi yapar.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzaktaki bir makine, bir ev sunucusu veya bir agent'a teslim ettiğiniz bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı açılış görüntüsüne koyar, böylece makine doğrudan masaüstünüze açılır. Uykudan uyanmak da parolanızı sormayı bırakır. Bu simgeye tıklayana veya kapatmak için yeniden çalıştırana kadar üst çubukta kırmızı bir uyarı simgesiyle açık kalır; kapatmak anahtarı diskten kaldırır.

Açıkken şifreleme, makineyi onu alan birine karşı artık korumaz: anahtar onunla birlikte gider. Yalnızca ihtiyaç duyduğunuz süre boyunca açık tutun. (Bu tür makinelerin gözetimsiz kurulumları için bkz. [gözetimsiz kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

TPM'ye, 2016'dan beri çoğu dizüstü bilgisayara yerleşik güvenlik çipine sahip her bilgisayarın, o çipe bağlı kendisine ait bir SSH anahtarı olabilir. Gizli hiçbir şey bilgisayarlarınız arasında asla kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek tek bir anahtarı kaldırmak anlamına gelir. Bu bilgisayarın genel anahtarını görmek için `omarchy security ssh key` çalıştırın. İlk seferde bir tane oluşturur.

Anahtar parolasız veya istem olmadan çalışır ve dosyası başka herhangi bir makinede işe yaramaz, bu yüzden kopyalanıp başka yerde kullanılamaz. Bu bilgisayarda siz olarak çalışan bir program, çalışırken yine de onu kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır; GitHub ve OpenSSH her ikisini de kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar Omarchy'den anahtar almaz. Parolalı kendi anahtarınızı getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için `gh auth login` ile oturum açarak SSH menüsünde Publish ve Revoke öğelerini gösterin.

1. Her bilgisayarda _Setup > Security > SSH > Publish SSH Key to GitHub_ öğesini seçin veya `omarchy security ssh publish` çalıştırın. Henüz yoksa anahtarı oluşturur, kopyalar ve eklemeniz için GitHub sayfasını açar. Bilgisayarın adıyla başlık verin, böylece ayırt edebilirsiniz. `git push` işlemini SSH üzerinden yapmanızı sağlayan da budur.
2. Oturum açmak istediğiniz bir bilgisayarda _Setup > Security > SSH > Allow SSH Logins_ öğesini seçin ve anahtarlarınızı GitHub'dan almayı seçin.
3. Bir bilgisayar eklediğinizde veya emekliye ayırdığınızda, oturum açtığınız bilgisayarlarda _Setup > Security > SSH > Sync SSH Keys from GitHub_ öğesini seçin (veya `omarchy security ssh sync` çalıştırın). O zamandan beri yayımlanan anahtarları ekler ve GitHub'dan sildiğinizi kaldırır. Elle eklediğiniz anahtarlara dokunulmaz. Her hesap GitHub hesap ID'sine sabitlenir, bu yüzden başka biri kullanıcı adınızı ele geçirirse sync, anahtarlarının girmesine izin vermek yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı senkronize edin.

Bir bilgisayarı emekliye ayırmak veya kaybettiğiniz birinin erişimini kesmek için _Setup > Security > SSH > Revoke SSH Key on GitHub_ öğesini seçin (veya `omarchy security ssh revoke` çalıştırın). GitHub'daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru olanı silebilirsiniz; ardından 3. adımdaki gibi senkronize edin. GitHub hesabınızdaki son anahtarı silerseniz sync, sizi dışarıda bırakmamak için reddeder; bu yüzden `~/.ssh/authorized_keys` içindeki `github:` satırını elle kaldırın.

Senkronize edilen bir hesaptaki her anahtar zaten yerel SSH kısıtlamalarına sahipse sync, GitHub hesap ID'sini `~/.ssh/authorized_keys` içinde bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlı anahtarlarınızı korurken senkronizasyonu durdurmak için bu yorumu kaldırın.

GitHub, kendisiyle bir yıldır kullanılmayan anahtarları kaldırır. Yalnızca diğer bilgisayarlarınızda oturum açan bir bilgisayar bu şekilde düşer ve bir sonraki sync erişimini kaldırır.

## SSH aracısı

TPM'ye sahip bir bilgisayarda Omarchy kutudan çıkar çıkmaz bir SSH aracısı çalıştırır: bu bilgisayarın anahtarını tutan TPM aracısı. `ssh-add` ile eklediğiniz diğer anahtarlar arkasındaki OpenSSH'in kendi aracısına gider, böylece tek bir aracı her ikisine de hizmet verir ve bir anahtarın parolasını oturum açma başına bir kez yazarsınız.

Daha eski gcr aracısını daha önce kurduysanız Omarchy ona dokunmamıştır. Taşınmak için _Setup > Security > SSH > Switch SSH to TPM_ öğesini seçin, ardından oturumu kapatıp yeniden açın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config`, ssh'yi gcr'ye gönderiyorsa o satırı TPM aracısına yönlendirir ve eski dosyayı `~/.ssh/config.bak` olarak korur. gcr'nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her oturum açıştan sonra `ssh-add path/to/private-key` çalıştırın.

SSH için 1Password kullanıyorsanız `~/.ssh/config` içindeki `IdentityAgent` satırı ssh'yi bu bilgisayarın anahtarının ötesine gönderir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için o satırı kaldırın veya her ikisini koruyun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM aracısının 1Password anahtarlarına da ulaşmasına nasıl izin verileceğini gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (port 5353) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP discovery | Yönlendiricinizden adres alma dahil UFW'nin standart izinleri |
| Docker container'larından DNS sorguları | Yalnızca Docker bridge adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın container'larına verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Setup > Security > SSH > Allow SSH Logins_ yoluyla açana kadar. Bu, SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak bundan sonra port 22'yi açar (kaba kuvvete karşı hız sınırlamalı). Aynı menüdeki _Stop SSH Logins_ yeniden kapatır.
- **Docker yanlışlıkla dünyaya port açamaz.** Omarchy, container'larınızın açığa çıkmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınızın geldiği yer

Varsayılan olarak Omarchy yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine dayanır. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum bunu yapmaz. Yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch mirror'ı) Cloudflare'in CDN'sinde, DDoS koruması arkasında barındırılır, bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Kullanılmış bir makineyi devretmek

Makinenizi başkasına devrediyorsanız yeniden kurmanız gerekmez. Omarchy menüsünde _Remove > Factory Reset_ çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, host anahtarları ve her şey. Geri açılan şey ilk açılıştaki kurulum sihirbazıdır; yeni sahibinin kendi adını ve bir parolayı girmesine hazırdır, bu parola şifreliyse sürücünün kilidini de açar.

Önce bilmeniz gereken üç şey:

- Yükleyicinin aldığı temel [anlık görüntü](48-system-snapshots.md) geri yüklenerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika ayarlarına sıfırlama güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler ve şifreli bir sürücüde orada bulunanları yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurmadan ve makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine özgün bootloader'ına geri döner, böylece sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy repo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` şeklindedir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını URL'sine `.sig` ekleyerek bulabilirsiniz, örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar, örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın bootloader'ın (Omarchy'yi başlatan küçük program) ve kernel'ın başlamadan önce imzalı olduğunu kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey açılışta yüklenemez. Günlük kullanım için buna ihtiyacınız yoktur, ancak bazı oyunlar ihtiyaç duyar, örneğin [Fortnite](23-gaming.md#fortnite).

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 kernel'ına (`linux-omarchy-efi-signed`, desteklenen Snapdragon dizüstü bilgisayarlar gibi) sahip UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te, HP ZBook Ultra G3a 16'da veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz. ZBook, Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyaç duyar.

Kurmanın en kolay yolu Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ öğesidir; kurulum boyunca size rehberlik eder ve her yeniden başlatmadan sonra yeniden açılır. Bu menü öğesi yoksa Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar elle yapılan aynı şeydir. MSI kartlarda ayrıca [Secure Boot'u açma](#turn-on-secure-boot) bölümünün 4. adımındaki firmware ön ayarını kontrol edin.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS denen firmware kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan ona yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunların her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel mi?** `omarchy update` çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye ulaşabileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar izin vermez ve Secure Boot'u henüz kullanamaz.
- **MBR diskli Limine'da mı kalıyorsunuz?** Omarchy Secure Boot için systemd-boot'a geçmeden önce EFI sistem bölümünüzü tutan disk GPT kullanmalıdır. MBR (`dos`) bulursa geçiş değişiklik yapmadan durur.
- **Hangi bootloader?** `omarchy boot backend` çalıştırın. `limine` diyorsa aşağıdaki adımlar yerine menüyü kullanmalısınız, çünkü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu bootloader olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows açılış menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarınızın kendi açılış menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü yeniden çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma atlayın. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve o anahtarları yöneten kişiyle kontrol edin. Bunları temizlemek başka bir işletim sisteminin açılmasını durdurabilir. Aksi takdirde `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri döndüğünüzde Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, Omarchy'yi başlatmadan önce `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve **Secure Boot** seçeneğini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk açılışta HP firmware'i, yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girerken bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa kaydetmeden çıkın, bir kez daha kaydedin, ardından UEFI'de **Secure Boot** seçeneğini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın.

   MSI kartlarda, UEFI ayarlarınızda **Secure Boot Preset** seçeneği varsa, Secure Boot otomatik açılsa bile **Maximum Security** olarak ayarlandığından emin olun. Askıya aldıysanız BitLocker'ı sürdürmeden önce bunu yapın. **Hardware/OS Compatibility** ön ayarı, imza kontrollerinde başarısız olan açılış bileşenlerine izin verebilir.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız Windows'a açılış yapın ve [yeniden açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneklerini seçmeyin. Menü adları modeller arasında değişir, bu yüzden bulamazsanız bilgisayarınızın kılavuzunu kontrol edin.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** seçeneğini etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. InsydeH2O _Security_ menüsüne sahip modellerde (XPS 13 DX13260 gibi), **Secure Boot** seçeneğini **Enabled**, **Select Secure Mode** seçeneğini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** seçeneğini etkinleştirin ve **Delete all Keys** seçeneğini **YES** olarak ayarlayın; yeniden başlatmada gösterilen herhangi bir onay kodunu kabul edin. Bkz. [Sorun giderme](#troubleshooting). Bundan sonra grafik kartlı bir masaüstünde başlangıçta ekran siyah kalırsa monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, **Provision Factory Default Keys** seçeneğini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** seçeneğini açık bırakın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve açılış kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız Secure Boot'u kurarken askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce Windows'ta yönetici olarak bir terminal açın ve çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı yeniden açmaya hazır olduğunuzda Windows'u bilgisayarınızın kendi açılış menüsünden başlatın ve bunu yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot** seçeneğini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri döndüğünüzde çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız Windows'a açılış yapın ve [yeniden açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri bilgisayarınızın kendisinin oluşturduğu sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy'nin imzalı sürümüyle değiştirin, örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox controller'ları için `omarchy install gaming xbox-controllers` çalıştırın. İmzalı sürücüler, tek kernel'ınızın `linux-omarchy` olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0** (Intel PTT veya AMD fTPM) seçeneğini açın. PCR bank ayarı varsa **SHA-256** seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** seçeneğini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` çalıştırın ve yeniden başlatın. |
| Kayıt sırasında `immutable` anahtar hatası | Firmware'iniz yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kuruyorsanız **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Kurulum anahtarları temizlemenizi istemeye devam ediyor veya UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell firmware'inde tüm Secure Boot anahtarlarını temizleyin ve UEFI'de **Audit Mode** seçin. XPS 13 DX13260 InsydeH2O firmware'inde (_Security_ sekmesi), **Secure Boot** seçeneğini **Enabled**, **Select Secure Mode** seçeneğini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** seçeneğini **Enabled** ve **Delete all Keys** seçeneğini **YES** olarak ayarlayın ve yeniden başlatmada gösterilen onay kodunu kabul edin. Firmware Audit Mode'dayken Secure Boot zorlaması kapalı kalır. Omarchy'yi başlatın ve _Setup > Security > Secure Boot_ öğesini açın. Sunulursa **Re-enroll Secure Boot keys** seçeneğini seçin, ardından **Enable Secure Boot now?** seçeneğini onaylayın ve sihirbazın yeniden başlatma talimatlarını izleyin. |
| Yeniden başlattıktan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** seçeneğini açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın. |
| `extra signature` hatası | `sbctl sign` gibi başka bir araç Omarchy'nin açılış dosyalarını yeniden imzalamıştır. `sudo omarchy boot secure status` çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata kernel'ı adlandırıyorsa `sudo pacman -S linux-omarchy` ile yeniden kurun. Loader'ı adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` çalıştırın. Ardından `sudo omarchy boot rebuild` çalıştırın. Omarchy dosyalarında `sbctl sign` kullanmayın. |
| Fabrika ayarlarına sıfırlama veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
