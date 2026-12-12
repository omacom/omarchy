# 무인 설치

이 장은 Omarchy를 많은 컴퓨터나 가상 머신(VM)에 설치하면서 매번 설치 프로그램의 질문에 답하고 싶지 않은 사람을 위한 것이다. 자신의 컴퓨터에 설치하는 것이라면 건너뛰어도 된다.

Omarchy ISO는 키보드 앞에 아무도 없어도 스스로 설치할 수 있다. 작은 두 번째 드라이브에 몇 개의 파일로 답을 제공하면 된다. 설치 프로그램이 `cidata`라는 레이블이 붙은 두 번째 드라이브에서 해당 파일들을 찾으면, 파일들을 복사해 오고, 설정 마법사를 완전히 건너뛰고, 완성된 시스템으로 스스로 재부팅한다. 특별한 ISO 빌드도, 추가 부팅 메뉴 항목도 없다. 그런 드라이브가 연결되어 있지 않으면 아무것도 달라지지 않으며 평소의 마법사가 나온다.

덕분에 Omarchy는 버려도 되는 개발 환경의 베이스 이미지로 훌륭하다: Proxmox나 Packer로 VM을 만들고, 부팅하고, 재시작하면 디스크 비밀번호를 한 번 입력하고, SSH로 접속하면 된다. `cidata` 레이블은 Omarchy가 발명한 것이 아니다. 클라우드 머신을 구성하는 표준 도구인 cloud-init가 `NoCloud` 드라이브에 사용하는 레이블이라, 일반적인 가상화 도구는 이미 그런 드라이브를 연결하는 방법을 모두 알고 있다.

## 구성 파일

이 파일들은 설치 프로그램의 마법사가 직접 쓰는 것과 정확히 같으므로, 시작 세트를 얻는 가장 쉬운 방법은 대화형 설치를 한 번 실행하고(예를 들어 VM에서) `/root`에 기록된 내용을 복사하는 것이다:

| 파일 | 필수 | 용도 |
|------|----------|---------|
| `user_configuration.json` | 예 | 디스크, 호스트 이름, 시간대, 키보드 |
| `user_credentials.json` | 예 | 사용자 이름과 비밀번호 해시, 그리고 디스크 암호화 비밀번호 |
| `authorized_keys` | 아니요 | SSH 공개 키, 한 줄에 하나씩 |
| `tailscale_authkey` | 아니요 | 첫 부팅 시 tailnet(개인 Tailscale 네트워크)에 가입하기 위한 Tailscale 인증 키 |

채울 때 알아 둘 몇 가지 세부 사항:

- `user_credentials.json`의 비밀번호 해시는 `openssl passwd -6 "yourpassword"`로 생성한다.
- 디스크 암호화 비밀번호는 `user_credentials.json`의 최상위 레벨에 `encryption_password`로 들어간다. 설치 프로그램이 읽는 곳은 거기이며, `user_configuration.json`의 `disk_encryption` 블록이 아니다. 프로비저닝을 연기하지 않는 한, 이 비밀번호가 없으면 설치는 디스크를 건드리기도 전에 중단된다.
- git 커밋용 이름과 이메일은 설치에 포함되지 않는다. 머신이 올라온 뒤, 예를 들어 SSH를 통해 `omarchy setup git --name "Jane Doe" --email jane@example.com`로 한 번 설정한다.

디스크 비밀번호를 담고 있으므로, cidata 드라이브는 그에 걸맞은 비밀 취급을 하라.

### 아직 소유자가 없는 상태로 설치하기

`user_credentials.json` 대신 `defer-provisioning`이라는 빈 파일을 넣을 수도 있다. 그러면 대화형으로도 실행할 수 있는 [다른 소유자를 위해 준비하는 설치](02-getting-started.md)와 같은 설치가 실행된다: 머신은 개인 정보 없이 설치되고, 처음 부팅하는 사람이 키보드를 선택하고 사용자를 만든다. 드라이브에 누구의 자격 증명도 담겨서는 안 되는 이미징 리그용 모드가 이것이다.

## SSH 접속

`authorized_keys`가 있으면, 설치는 키를 사용자의 `~/.ssh/authorized_keys`로 설정하고, `sshd`(SSH 로그인을 받는 서비스)를 활성화하고, 이를 위해 방화벽을 연다. 기본 Omarchy 설치는 해당 서비스가 비활성화되고 포트가 닫힌 상태로 제공되므로, 그렇지 않으면 무인 머신에는 닿을 방법이 없다. 설치는 키만 추가한다. SSH 데몬의 다른 인증 설정을 느슨하게 만들지는 않는다.

`tailscale_authkey`가 있으면, 머신은 대신 첫 부팅 시 tailnet에 가입한다: Tailscale은 ISO에 번들로 포함된 패키지에서 설치되고, 방화벽은 tailnet 인터페이스를 허용하고, 백그라운드 작업은 머신에 실제로 네트워크가 연결되는 즉시 가입을 실행하며 성공할 때까지 재시도한다. 하나의 드라이브 이미지로 많은 머신을 처리할 수 있도록 재사용 가능하고 사전 승인된 키를 사용하라.

## cidata 드라이브 만들기

레이블만 맞으면 어떤 파일 시스템이든 동작한다. 작은 ISO가 쉬운 방법이다:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

그런 다음 Omarchy ISO와 함께 VM에 연결한다. 전체 Proxmox 예시는 다음과 같다:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

부팅 순서에 디스크가 먼저 나열된 것은 의도적인 것이다: 빈 디스크는 첫 부팅에서 ISO로 넘어가고, 이후로는 설치된 시스템이 디스크에서 영구히 부팅된다.

## 부팅 시 디스크 비밀번호

모든 설치는 암호화되므로, 무인 설치도 완전히 무인은 아니다: 부팅할 때마다 누군가 디스크 비밀번호를 입력해야 한다.

- 아무도 없는 상태로 부팅해야 하는 머신은 첫 부팅 후 [비밀번호 없는 로그인](49-security.md#passwordless-login)을 켤 수 있다.
- `defer-provisioning`을 쓰면, 첫 부팅은 설정을 위해 스스로 잠금이 풀리고, 그곳에서 선택한 비밀번호가 이후 드라이브를 잠금 해제한다.
