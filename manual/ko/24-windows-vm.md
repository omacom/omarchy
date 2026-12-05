# Windows VM

Microsoft Office처럼 반드시 써야 하는 Windows 프로그램이 있을 때는, Omarchy 데스크톱에서 바로 Windows 11을 가상 머신(VM)으로 실행할 수 있습니다. 일반 애플리케이션용입니다. GPU 패스스루가 없으므로 게임이나 동영상 편집에는 적합하지 않습니다. x86_64 기기에서만 사용할 수 있습니다.

## 설치하기

시작하기 전에 두 가지를 확인하세요.

- **가상화.** 기기에 Linux에 내장된 가상화인 KVM이 필요하며, 대부분의 기기가 이를 지원합니다. BIOS에서 꺼져 있는 경우도 있는데, 그런 경우 설치 프로그램이 알려줍니다.
- **디스크 공간.** Windows에 할당할 용량에 이미지 자체를 위한 약 10GB가 추가로 필요합니다.

그런 다음:

1. Omarchy 메뉴(`Super + Space`)에서 _설치 > Windows_를 선택합니다.
2. RAM 용량, CPU 코어 수, 할당할 디스크 용량을 답합니다(64GB 이상이 합리적인 최소치입니다).
3. Windows 사용자 이름과 비밀번호를 선택합니다. 비워 두면 `docker` / `admin`이 됩니다.
4. 다운로드가 끝날 때까지 기다립니다. 10-15분이 정상이며, 브라우저에서 `http://127.0.0.1:8006`으로 진행 상황을 확인할 수 있습니다. 브라우저는 콘솔을 열기 전에 같은 사용자 이름과 비밀번호를 묻습니다.

![Omarchy 위의 창에서 Outlook이 열려 있는 Windows 데스크톱](images/windows-vm.webp)

## 사용하기

설치가 끝나면 Omarchy 메뉴(`Super + Space`)에서 _Windows_를 실행합니다. 그러면 VM이 실행 중이 아니면 시작하고, Windows 자체 원격 데스크톱 프로토콜인 RDP를 통해 전체 화면으로 연결합니다. 콜드 스타트 시에는 15-30초 정도 기다리세요.

세션에서는 사운드, 마이크, 공유 클립보드가 지원되므로 Linux와 Windows 사이에서 텍스트를 복사하면 그냥 됩니다. 해상도는 창을 따라가고, Omarchy가 디스플레이 배율을 그대로 전달하므로 HiDPI 화면에서도 흐릿하게 엉망이 되지 않습니다.

창을 닫으면 VM이 자동으로 종료됩니다. 안에 무언가를 계속 돌려 두는 등 차라리 계속 실행해 두고 싶다면, 대신 `omarchy windows vm launch --keep-alive`로 실행하세요.

나머지 제어 기능도 같은 명령에 있습니다.

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## 파일 공유하기

홈 디렉터리의 `~/Windows` 디렉터리는 VM과 자동으로 공유됩니다. Windows에서 접근해야 할 파일은 거기에 넣으세요. VM 자체의 가상 디스크는 `~/.windows`에 있습니다.

Windows는 파일 시스템의 다른 어떤 것에도 접근할 수 없으므로, Windows 쪽에 있는 어떤 나쁜 것으로부터도 안전합니다. 네트워크상의 어떤 것도 Windows에 접근할 수 없습니다. Windows의 포트는 localhost에서만 응답하고, 8006 포트의 웹 콘솔은 Windows 사용자 이름과 비밀번호를 묻기 때문에, 다른 로컬 계정이 VM을 조작할 수 없습니다.

두 폴더 모두 본인이 소유한 디렉터리를 가리키는 심링크일 수 있어, 가상 디스크를 더 큰 드라이브에 두고 싶을 때 편리합니다. 설치 프로그램은 `~/.windows`를 실제로 담고 있는 파일 시스템의 여유 공간을 측정합니다. 두 폴더는 별도의 디렉터리로 유지하고, 하나를 다른 하나 안에 넣지 마세요. 제거할 때는 디스크 디렉터리는 비우고 공유 디렉터리는 유지하는데, Omarchy는 둘을 구분할 수 없으면 어떤 것도 제거하지 않습니다.

## 라이선스

설치되는 버전은 정품 인증되지 않은 Windows 11 Pro입니다. 인증이 필요한 기능을 사용하려면 본인의 라이선스 키가 필요합니다.

이 컴퓨터가 Windows와 함께 출고되었다면, Omarchy를 설치한 후에도 OEM 키는 펌웨어에 여전히 남아 있습니다. `omarchy windows key`로 출력하세요. 이 키는 이 기기에 묶여 있습니다. 이 하드웨어에 다시 설치한 Windows는 정품 인증할 수 있지만, 보통 VM은 정품 인증하지 못합니다.

## 변경하거나 제거하기

나중에 리소스 할당을 변경하려면 터미널에서 `omarchy windows vm install`을 실행하세요. 답한 내용을 바탕으로 VM 구성을 다시 작성합니다.

VM의 Docker Compose 파일은 `/var/lib/omarchy/windows/docker-compose.yml`에 있으며 root가 소유하므로, 본인 권한으로 실행되는 프로세스는 이를 다시 쓸 수 없습니다. 직접 편집해야 한다면(예를 들어 USB 장치를 마운트하려는 경우) `sudo`로 편집하고, 모든 옵션은 [Dockur Windows 프로젝트](https://github.com/dockur/windows)에서 확인하세요.

전체를 없애려면 Omarchy 메뉴에서 _제거 > Windows_를 사용하세요. 그러면 `~/.windows`에 있는 VM 디스크와 Windows 안에 설치된 모든 것이 삭제되므로, 먼저 필요한 것은 VM 밖으로 복사해 두세요. 공유 폴더인 `~/Windows`는 그대로 남습니다.
