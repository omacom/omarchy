# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Hayatta_ _Gerçek İş_ yapmak için kullanabileceğiniz bir işletim sistemi olacak şekilde tasarlanmıştır; bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açmamalıdır. Kutudan çıktığı haliyle, sizin kurmanız gereken hiçbir şey olmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS'u kullanır. Disk parolanız, bilgisayarınız kaybolur veya çalınırsa dosyalarınızı korur. Daha eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Ev ağının ihtiyaç duyduğu küçük kısım dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla ulaşır.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, yuvarlanan bir dağıtımdır, bu yüzden herhangi bir güvenlik açığına yönelik bir düzeltme, paketlendiği anda kullanılabilir olur. `omarchy update` komutunu çalıştırın ve sizde olsun.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın nereden geldiği](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizdir: parolalarınız, makinenin bunları ne zaman sorduğu, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri önyükleme sırasında sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum ikisini de aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_ ikisini birlikte değiştirir, böylece aynı kalırlar. Mevcut sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar.

- Şifrelemeli sürücüsü olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_ işlemini yeniden çalıştırın. Sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz; en sık olarak da bir AI agent sizin için uzun bir sistem işi yaparken. _Setup > Security > Passwordless Sudo_ bunu açar ve siz kapatana kadar, yeniden başlatmalar arasında da açık kalır. Kapatana kadar üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi durur. Üzerine tıklayın veya kapatmak için komutu yeniden çalıştırın. Bir terminalden, `omarchy security passwordless sudo` şeklindedir.

Komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız sudo'nun kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey sorulmadan root olarak her şeyi yapabilir. Bütün amacı budur ve bütün riski de budur.

## Disk kilidi

TPM 2.0 güvenlik çipine sahip bir bilgisayarda, _Setup > Security > Disk Lock_ şifreli diskinizi bu bilgisayara bağlar. Başlangıçta yine aynı disk parolasını yazarsınız, ancak bu yalnızca çiple birlikte çalışır, bu yüzden diski çıkaran veya kopyalayan biri onu yalnızca parolayla açamaz. Yeni bir kurulum, bilgisayar desteklediğinde bunu normalde kendiliğinden açar, ancak kendiniz hazırladığınız şifreli bir diskte kapalı bırakır.

Açmak, diskte zaten yoksa size bir kurtarma anahtarı verir. Bunu parola yöneticinizde saklayın: çip ooit sıfırlanır veya değiştirilirse diski açar. Kapatmak için Disk Lock'u yeniden seçin; diski başka bir bilgisayara taşımadan veya anakartı değiştirmeden önce bunu yapmalısınız. Bir terminalde `omarchy security tpm` aynısını yapar.

## Parolasız oturum açma

Bazı makinelerin disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir agent'a verdiğiniz bir makine. _Setup > Security > Passwordless Login_ diskin kilidini açan bir anahtarı önyükleme görüntüsüne koyar, böylece makine doğrudan masaüstünüze önyüklenir. Uykudan uyanmak da parolanızı sormayı bırakır. Siz o simgeye tıklayana veya kapatmak için yeniden çalıştırana kadar üst çubukta kırmızı bir uyarı simgesiyle açık kalır; kapatmak anahtarı diskten kaldırır.

Açıkken, şifreleme makineyi onu alan birine karşı artık korumaz: anahtar onunla birlikte gider. Yalnızca ihtiyacınız olduğu sürece açın. (Bu tür makinelerin başında durmadan yapılan kurulumları için bkz. [katılımsız kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

2016'dan bu yana çoğu dizüstü bilgisayara yerleştirilmiş güvenlik çipi olan TPM'ye sahip her bilgisayarın, o çipe bağlı kendi SSH anahtarı olabilir. Hiçbir gizli bilgi bilgisayarlarınız arasında asla kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek bir anahtarı kaldırmak anlamına gelir. Bu bilgisayarın genel anahtarını görmek için `omarchy security ssh key` komutunu çalıştırın. İlk seferde bir tane oluşturur.

Anahtar, parola ifadesi veya istem olmadan çalışır ve dosyası başka herhangi bir makinede işe yaramaz, bu yüzden kopyalanıp başka bir yerde kullanılamaz. Bu bilgisayarda siz olarak çalışan bir program, çalışırken yine de onu kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır; GitHub ve OpenSSH ikisi de bunu kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar Omarchy'den anahtar almaz. Parola ifadesiyle kendi anahtarınızı getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için `gh auth login` ile oturum açın; böylece SSH menüsünde Publish ve Revoke görünür.

1. Her bilgisayarda _Setup > Security > SSH > Publish Key to GitHub_ seçeneğini seçin veya `omarchy security ssh publish` komutunu çalıştırın. Henüz yoksa anahtarı oluşturur, kopyalar ve eklemeniz için GitHub sayfasını açar. Onları ayırt edebilmek için bilgisayarın adıyla başlıklandırın. Bu aynı zamanda SSH üzerinden `git push` yapmanızı da sağlar.
2. Oturum açmak istediğiniz bir bilgisayarda _Setup > Security > SSH > Allow Logins_ seçeneğini seçin ve anahtarlarınızı GitHub'dan almayı seçin.
3. Bir bilgisayar eklediğinizde veya emekliye ayırdığınızda, oturum açtığınız bilgisayarlarda _Setup > Security > SSH > Sync Keys from GitHub_ seçeneğini seçin (veya `omarchy security ssh sync` komutunu çalıştırın). O zamandan beri yayımlanan anahtarları ekler ve GitHub'dan sildiklerinizi kaldırır. Elle eklediğiniz anahtarlara dokunulmaz. Her hesap, GitHub hesap ID'sine sabitlenir, bu yüzden başka biri ooit kullanıcı adınızı ele geçirirse sync, onların anahtarlarını içeri almak yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı senkronize edin.

Bir bilgisayarı emekliye ayırmak veya kaybettiğiniz birinin erişimini kesmek için _Setup > Security > SSH > Revoke Key on GitHub_ seçeneğini seçin (veya `omarchy security ssh revoke` komutunu çalıştırın). GitHub'daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru olanı silebilirsiniz, ardından 3. adımdaki gibi senkronize edin. GitHub hesabınızdaki son anahtarı silerseniz sync, sizi dışarıda bırakmamak için reddeder, bu yüzden `~/.ssh/authorized_keys` dosyasındaki `github:` satırını elle kaldırın.

Senkronize edilmiş bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa, sync onun GitHub hesap ID'sini `~/.ssh/authorized_keys` içinde bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlı anahtarlarınızı korurken senkronizasyonu durdurmak için o yorumu kaldırın.

GitHub, kendisiyle bir yıl boyunca kullanılmamış anahtarları kaldırır. Yalnızca diğer bilgisayarlarınıza oturum açan bir bilgisayar bu şekilde düşer ve bir sonraki sync onun erişimini kaldırır.

## SSH agent

TPM'ye sahip bir bilgisayarda Omarchy kutudan çıktığı haliyle bir SSH agent çalıştırır: bu bilgisayarın anahtarını tutan TPM agent. `ssh-add` ile eklediğiniz diğer anahtarlar onun arkasındaki OpenSSH'nin kendi agent'ına gider, böylece tek bir agent ikisine de hizmet verir ve bir anahtarın parola ifadesini oturum başına bir kez yazarsınız.

Daha önce eski gcr agent'ını kurduysanız Omarchy ona dokunmamıştır. Geçiş yapmak için _Setup > Security > SSH > Switch to TPM_ seçeneğini seçin, ardından oturumu kapatıp yeniden açın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config` ssh'yi gcr'ye gönderiyorsa, o satırı TPM agent'ına yönlendirir ve eski dosyayı `~/.ssh/config.bak` olarak korur. gcr'nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her oturum açıştan sonra `ssh-add path/to/private-key` komutunu çalıştırın.

SSH için 1Password kullanıyorsanız, `~/.ssh/config` içindeki `IdentityAgent` satırı ssh'yi bu bilgisayarın anahtarının yanından geçirir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için o satırı kaldırın veya ikisini de koruyun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM agent'ının 1Password'ün anahtarlarına da nasıl ulaşabileceğini gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen gelen | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (port 5353) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden adres alma dahil UFW'nin standart izinleri |
| Docker kapsayıcılarından DNS sorguları | Yalnızca Docker bridge adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**, siz onu _Setup > Security > SSH > Allow Logins_ üzerinden açana kadar; bu, SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak ondan sonra 22 numaralı bağlantı noktasını açar (kaba kuvvete karşı hız sınırlı). Aynı menüdeki _Stop Logins_ onu yeniden kapatır.
- **Docker yanlışlıkla dünyaya bağlantı noktaları açamaz.** Omarchy, kapsayıcılarınızın açığa çıkmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınızın nereden geldiği

Varsayılan olarak Omarchy yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine güvenir. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum bunu yapmaz. Üçüncü taraf tarayıcılar gibi yalnızca birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch aynası) Cloudflare'in CDN'sinde, onun DDoS koruması arkasında barındırılır; bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Zaten kullandığınız bir makineyi devretme

Makinenizi başka birine veriyorsanız yeniden kurmanız gerekmez. Omarchy menüsünde _Remove > Factory Reset_ işlemini çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan bu yana yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, host anahtarları ve hepsi. Geri gelen, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve sürücü şifreliyse onun da kilidini açan bir parolayı girmesine hazırdır.

Önce bilmeniz gereken üç şey:

- Kurulum sırasında yükleyicinin aldığı temel [snapshot](48-system-snapshots.md) geri yüklenerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Factory reset güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler ve şifreli bir sürücüde orada olanı yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurup makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [onu kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine özgün önyükleyicisine geri döner, bu yüzden sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy repo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` şeklindedir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de onu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz, örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar, örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy'yi başlatan küçük program) ve kernel'i başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey önyükleme sırasında yüklenemez. Günlük kullanım için buna ihtiyacınız yok, ancak [Fortnite](23-gaming.md#fortnite) gibi bazı oyunların var.

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 kernel'ine (`linux-omarchy-efi-signed`, desteklenen Snapdragon dizüstü bilgisayarlar gibi) sahip UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'da, Steam Deck'te veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz.

Kurmanın en kolay yolu Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ seçeneğidir; kurulum boyunca size rehberlik eder ve her yeniden başlatmadan sonra yeniden açılır. O menü öğesi orada değilse Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar elle yapılan aynı şeydir. MSI kartlarda ayrıca [Secure Boot'u açma](#turn-on-secure-boot) içindeki 4. adımda firmware ön ayarını kontrol edin.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS olarak adlandırılan firmware kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan ona yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski snapshot'lar geri yüklenemez.

Ardından bunların her birini kontrol edin:

- **BitLocker'lı Windows mu?** Herhangi bir şeyi UEFI ayarlarınızda değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel mi?** `omarchy update` komutunu çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda, bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye ulaşabileceğini çitleyen **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar izin vermez ve Secure Boot'u henüz kullanamaz.
- **Hâlâ MBR diskli Limine'da mısınız?** Omarchy Secure Boot için systemd-boot'a geçmeden önce, EFI sistem bölümünüzü tutan disk GPT kullanmalıdır. Geçiş, MBR (`dos`) bulursa değişiklik yapmadan durur.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştırın. `limine` derse, aşağıdaki adımlar yerine menüyü kullanmanız gerekir, çünkü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski snapshot'larınızı siler ve Windows önyükleme menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse sorunu düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü yeniden çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma atlayın. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve o anahtarları yöneten kişiyle kontrol edin. Bunları temizlemek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi takdirde `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri döndüğünüzde Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi önyüklemeden önce **Secure Boot** seçeneğini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede, HP firmware'i yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girerken bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa kaydetmeden çıkın, bir kez daha yeniden kaydedin, ardından UEFI'de **Secure Boot** seçeneğini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın.

   MSI kartlarda, UEFI ayarlarınızda **Secure Boot Preset** seçeneği varsa, Secure Boot otomatik olarak açılsa bile **Maximum Security** olarak ayarlandığından emin olun. Bunu, askıya aldıysanız BitLocker'ı sürdürmeden önce yapın. **Hardware/OS Compatibility** ön ayarı, imza kontrollerinde başarısız olan önyükleme bileşenlerine izin verebilir.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [onu yeniden açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneklerini seçmeyin. Menü adları modeller arasında değişir, bu yüzden bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** seçeneğini etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. InsydeH2O _Security_ menüsüne sahip modellerde (XPS 13 DX13260 gibi), **Secure Boot** seçeneğini **Enabled**, **Select Secure Mode** seçeneğini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** seçeneğini etkinleştirin ve **Delete all Keys** seçeneğini **YES** olarak ayarlayın; yeniden başlatmada gösterilen herhangi bir onay kodunu kabul edin. Bkz. [Sorun giderme](#troubleshooting). Sonrasında masaüstü bilgisayarda grafik kartıyla başlangıçta ekran siyah kalırsa monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde, **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, **Provision Factory Default Keys** seçeneğini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** seçeneğini açık bırakın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız Secure Boot'u kurarken onu askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayardan başka bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce Windows'ta yönetici olarak bir terminal açın ve şunu çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı yeniden açmaya hazır olduğunuzda Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız önce [onu askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot** seçeneğini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri döndüğünüzde şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [onu yeniden açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Düzeltme |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri, bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya `nvidia-open-dkms` için `linux-omarchy-nvidia-open` gibi Omarchy'nin imzalı sürümüyle değiştirin. Xbox kontrolcüleri için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücülerin, tek kernel'iniz olarak `linux-omarchy`'ye ihtiyacı vardır ve güncellemelerden geri tutulmaması gerekir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0**'yi (Intel PTT veya AMD fTPM) açın. Bir PCR bank ayarı varsa **SHA-256** seçeneğini seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** seçeneğini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Firmware'iniz yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kuruyorsanız **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Kurulum anahtarları temizlemenizi istemeye devam ediyor veya UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell firmware'inde, tüm Secure Boot anahtarlarını temizleyin ve UEFI'de **Audit Mode** seçeneğini seçin. XPS 13 DX13260 InsydeH2O firmware'inde (_Security_ sekmesi), **Secure Boot** seçeneğini **Enabled**, **Select Secure Mode** seçeneğini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** seçeneğini **Enabled** ve **Delete all Keys** seçeneğini **YES** olarak ayarlayın ve yeniden başlatmada gösterilen onay kodunu kabul edin. Firmware Audit Mode'dayken Secure Boot zorlaması kapalı kalır. Omarchy'yi önyükleyin ve _Setup > Security > Secure Boot_ seçeneğini açın. Sunulursa **Re-enroll Secure Boot keys** seçeneğini seçin, ardından **Enable Secure Boot now?** seçeneğini onaylayın ve sihirbazın yeniden başlatma talimatlarını izleyin. |
| Yeniden başlatmadan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** seçeneğini açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy'nin önyükleme dosyalarını yeniden imzaladı. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata kernel'i adlandırıyorsa `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Ardından `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Factory reset veya snapshot geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
