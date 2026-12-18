# 네트워킹

Wi-Fi에 연결하려면 [상단 바](09-the-top-bar.md)에서 네트워크 아이콘을 클릭하거나 `Super + Ctrl + N`을 누르세요. 해당 패널은 Wi-Fi 네트워크를 검색하고, 신호 강도를 표시하며, 연결합니다. Ethernet은 아무것도 할 필요가 없습니다. 케이블을 연결하면 바로 작동합니다.

터미널에서 작업하는 것을 선호한다면 `nmtui`에서 동일한 제어를 할 수 있으며, `omarchy network` 명령어 그룹도 있고, 이는 [아래](#networking-from-the-terminal)에서 다룹니다. 그 뒤에서는 표준 Linux 네트워킹 서비스인 NetworkManager가 작동합니다.

## 호텔 및 공항 Wi-Fi에 로그인하기

호텔, 공항, 커피숍에서는 종종 Wi-Fi에 접속할 수는 있지만 웹 페이지에서 로그인하거나 약관에 동의하기 전까지는 인터넷이 차단됩니다. Omarchy는 네트워크에서 이런 방식을 사용할 때 이를 알아챕니다.

1. 네트워크 패널(`Super + Ctrl + N`)에서 평소와 같이 네트워크에 연결합니다.
2. 네트워크에 _로그인 필요_라고 표시되고, 패널에 _네트워크에 로그인_ 버튼이 표시됩니다. 이를 클릭합니다.
3. 작은 플로팅 창에서 네트워크 로그인 페이지가 열립니다. 로그인하거나 약관에 동의합니다.
4. 온라인 상태가 되면 창이 저절로 닫힙니다.

[Tailscale](#tailscale) 종료 노드를 사용하는 경우, 로그인 페이지는 터널을 통해 접속할 수 없으므로 Omarchy는 로그인하는 동안 이를 일시 중지하고, 온라인 상태가 되면 동일한 종료 노드를 다시 켭니다. 알림을 통해 두 작업 모두 수행 시점을 알려줍니다.

패널에 대신 _인터넷 액세스 제한됨_이라고 표시된다면, 네트워크에서 제공할 로그인 페이지가 없는 것입니다. 연결은 되어 있지만, 그 뒤의 인터넷이 응답하지 않는 상태입니다.

## Wi-Fi 공유하기

긴 비밀번호를 소리 내어 읽어주는 대신, Wi-Fi에 연결된 상태에서 Omarchy 메뉴(`Super + Space`)에서 _설정 > 네트워크 > QR Code_를 실행하세요. 그러면 모든 휴대폰 카메라로 스캔해 접속할 수 있는 QR 코드가 화면에 표시됩니다. 일단 있다는 걸 알게 되면 예상보다 자주 쓰게 될 기능 중 하나입니다.

비밀번호 자체가 실제로 필요하다면, `omarchy network password <interface>`를 실행하면 표시됩니다.

## 직장 및 대학교 Wi-Fi

eduroam이나 직장 Wi-Fi의 경우, 소속 기관의 Linux 설정 안내를 따르세요. 기관에서 제공하는 연결 프로필을 사용하거나, NetworkManager에서 기관이 지정한 인증 방식, 신뢰할 수 있는 인증서, 서버 이름을 구성하세요.

Omarchy 네트워크 패널과 해당 Wi-Fi 명령어를 이용하면 사용자 이름과 암호로 PEAP/MSCHAPv2 프로필을 만들 수 있습니다. 두 방식 모두 서버 인증서 설정을 비워 두므로, 컴퓨터가 네트워크가 소속 기관의 것인지 확인할 수 없습니다.

## 숨겨진 네트워크

이름을 브로드캐스트하지 않는 네트워크는 목록에 표시되지 않으므로, 터미널에서 이름으로 접속합니다:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

메시지가 표시되면 Wi-Fi 비밀번호를 입력하세요. NetworkManager는 다음에 사용할 수 있도록 연결을 저장합니다.

## Ethernet에서 고정 IP 사용하기

Ethernet은 자동으로 주소를 가져옵니다. 서버용이나 DHCP가 없는 네트워크용 등 고정 주소가 필요하다면 터미널에서 설정하세요:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp`는 자동 주소 할당을 복원하고, `omarchy network ethernet status`는 링크 속도와 현재 주소를 표시합니다. `--dns`로 DNS를 설정하면 유선 프로필에 해당 설정이 유지됩니다. 시스템 전체에서 자동 DNS를 복원하려면 _설정 > 네트워크 > DNS > DHCP_를 선택하세요.

## 터미널에서 네트워킹하기

네트워크 패널에서 할 수 있는 모든 작업에는 명령어가 있으며, 여러분의 에이전트도 이를 사용합니다:

| Command | What it does |
| --- | --- |
| `omarchy network wifi status` | 무선, 연결, 신호, 대역 및 IP |
| `omarchy network wifi list --rescan` | 근처 네트워크(저장된 네트워크는 `--known`) |
| `omarchy network wifi connect <ssid>` | 네트워크 접속 |
| `omarchy network wifi disconnect` | 현재 네트워크에서 나가기 |
| `omarchy network wifi forget <ssid>` | 저장된 네트워크 삭제 |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi 무선 |
| `omarchy network ethernet status` | 유선 인터페이스, 링크 속도 및 IP |
| `omarchy network ethernet static`, `dhcp` | 고정 또는 자동 주소 |

대부분 명령어에 `--json`을 추가하면 스크립트에서 읽을 수 있는 출력을 얻을 수 있습니다.

## DNS

Omarchy는 DHCP를 통해 네트워크에서 제공하는 DNS를 그대로 사용합니다. _설정 > 네트워크 > DNS_에서 전체 컴퓨터에 대해 이를 재정의할 수 있으며, Cloudflare와 Google은 클릭 한 번으로 선택할 수 있습니다. 직접 서버를 입력하려면 _사용자 지정_을 선택하세요.

터미널에서 `omarchy dns`는 현재 제공업체를 표시하고 `omarchy dns Cloudflare`는 제공업체를 설정합니다.

## Wi-Fi 대역 고정하기

라우터가 2.4GHz, 5GHz, 6GHz를 동일한 네트워크 이름으로 제공하는 경우, 노트북이 가끔 느린 대역에 계속 붙어 있을 수 있습니다. `omarchy network band`는 현재 사용 중인 대역을 표시하고, `omarchy network band 5`는 해당 대역을 고정합니다. 다시 자동으로 선택하게 하려면 `auto`를 사용하세요.

이 기능은 특정 액세스 포인트가 아닌 대역을 고정하므로, AP 간 로밍은 평소와 같이 유지됩니다.

## 속도는 얼마나 빠를까요?

_실행 > 속도 테스트 > 네트워크 속도 테스트_는 한 쌍의 다이얼로 실제 업로드 및 다운로드 속도를 측정합니다. 터미널에서는 `omarchy network speedtest down` 또는 `up`입니다. Omarchy 자체 서비스를 대상으로 측정하며 자체 테스트 전송만 계산하므로, 동시에 실행 중인 다른 다운로드가 결과를 느리게 할 수는 있지만 결과에 더해지지는 않습니다. (벤치마크할 다른 병목이 궁금하다면, 해당 메뉴 바로 옆에 디스크 속도 테스트도 있습니다.)

## 컴퓨터 이름 바꾸기

컴퓨터 이름은 네트워크와 Tailscale에서 다른 기기가 여러분의 컴퓨터를 보는 이름입니다. 설치 과정에서 이름을 선택했고, Omarchy 메뉴의 _설정 > 네트워크 > 호스트 이름_이나 터미널의 `omarchy setup hostname workshop`을 이용해 변경할 수 있습니다.

이름은 최대 63자까지 문자, 숫자, 하이픈을 사용할 수 있으며, 하이픈으로 시작하거나 끝날 수 없습니다.

## 방화벽

방화벽은 기본적으로 켜져 있어 모든 수신 트래픽을 차단하지만, 한 가지 예외가 있습니다. LocalSend 파일 공유( [GUI](20-guis.md) 참조)가 즉시 작동할 수 있도록 포트 53317은 열려 있습니다.

이 컴퓨터에 원격으로 로그인하기 위한 SSH는 _설정 > 보안 > SSH > SSH 로그인 허용_을 이용해 켤 때까지 꺼져 있으며, 이를 켜면 서비스가 시작되고, 무차별 대입 공격에 대비해 속도 제한이 걸린 포트 22가 열리며, 키가 승인됩니다. Docker도 잠겨 있어 컨테이너가 실수로 외부에 노출될 수 없습니다. 전체 내용은 [보안](49-security.md#the-firewall)을 참조하세요.

## Tailscale

[Tailscale](https://tailscale.com/)은 인터넷을 통해 모든 컴퓨터와 서버에 간단하고 안전하게 접속할 수 있게 해주는 메시 VPN입니다. _설치 > 서비스 > Tailscale_을 이용해 설치하세요.

그러면 상단 바에 Tailscale 패널이 생겨, tailnet(Tailscale에서 여러분의 개인 기기 네트워크를 부르는 이름)에 연결하고 연결을 끊으며, 계정을 전환하고, 종료 노드를 선택할 수 있습니다. 여러분의 기기와 Mullvad 지역이 모두 해당 목록에 표시됩니다.

이 패널에서는 기기들을 탐색할 수도 있으며, Tailscale의 파일 전송 기능인 Taildrop도 바로 여기에 있습니다:

| Key | On the selected machine |
| --- | --- |
| `s` | 파일 전송 |
| `c` | IP 복사 |
| `n` | 이름 복사 |
| `d` | 전체 DNS 이름 복사 |

터미널에서 동일한 작업은 `omarchy tailscale send <machine> [file...]`입니다. 여러분에게 전송된 파일은 자동으로 `~/Downloads`에 저장되며, 도착을 알리는 알림은 클릭해서 열거나 해제할 때까지 기다리므로, 자리를 비운 사이에 파일이 도착해도 돌아왔을 때 그대로 남아 있습니다.

설치하면 Tailscale 관리 콘솔용 웹 앱도 추가됩니다.

### 다른 tailnet에 접속하기

Tailscale은 한 번에 하나의 tailnet에만 연결되므로, 홈 tailnet에서 직장 기기에 접속하려면 계속 전환해야 합니다. 브리지를 사용하면 그럴 필요가 없습니다. Tailscale 패널에서 다른 연결을 선택하고 `b`를 누르거나(또는 해당 브리지 버튼을 누르고), 브라우저에서 로그인하면, Tailscale이 현재 위치를 유지한 상태로 해당 네트워크의 기기가 `<machine>.<tailnet>.local` 주소로 ssh를 통해 응답합니다:

```
ssh server.example.com.local
```

이는 git, rsync, scp, 원격 터미널 등 ssh를 경유하는 모든 것을 포함합니다. 해당 네트워크의 웹사이트는 브리징 후 브라우저가 다시 시작되면, Chromium, Chrome, Brave에서 `https://server.example.com`이나 기기의 `ts.net` 이름과 같은 고유 이름으로 열리며, Omarchy는 이를 대신 수행할지 제안합니다. 브리지가 중단된 동안에는 해당 사이트에 직접 연결되므로, Tailscale 자체가 해당 tailnet에 있을 때도 사이트가 열립니다. 브리지는 다른 tailnet에 자체 기기로 표시되며, 이 컴퓨터 이름 뒤에 `-bridge`가 붙은 이름을 사용하고, 다시 `b`를 누를 때까지 매번 로그인할 때 다시 시작됩니다. 다시 누르면 로그아웃되며, 누군가가 관리 콘솔에서 제거할 때까지 다른 tailnet의 기기 목록에 오프라인으로 남아 있습니다. 해당 기기들은 패널의 Machines 항목에서도 ssh로 접속하는 이름으로 표시되며, Taildrop은 양방향으로 여러분의 기기와 함께 작동합니다. 패널에서 파일을 전송할 수 있고, 해당 기기에서 브리지로 전송한 파일은 다른 파일과 마찬가지로 `~/Downloads`에 저장됩니다. 터미널에서 동일한 작업은 `omarchy tailscale bridge add|remove|list`입니다.

## 기타 VPN

Tailscale과 NordVPN은 _설치 > 서비스_ 아래에 설치 프로그램이 있습니다([상용 앱과 서비스](22-commercial-apps-services.md) 참조). 고용주나 제공업체에서 구성 파일로 제공하는 VPN의 경우, 터미널에서 NetworkManager를 직접 사용합니다. 네트워크 패널에는 VPN 연결이 표시되지 않으므로, 켜고 끄는 것도 터미널에서 수행합니다.

**WireGuard**는 설치할 것이 없습니다. 제공받은 `.conf` 파일을 이용해 다음을 실행합니다:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

연결 이름은 파일 이름을 따릅니다. NetworkManager는 가져온 터널에 대해 자동 연결을 활성화합니다. 수동으로 시작하고 싶은 연결의 경우, `nmcli connection modify work connection.autoconnect no`를 실행하세요. 원본 구성 파일에는 개인 키가 포함되어 있으므로 비공개로 유지하세요.

**OpenVPN**은 먼저 NetworkManager 플러그인이 필요하며, 이는 사전 설치되어 있지 않습니다:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask`는 VPN에서 사용자 이름과 비밀번호를 요구하는 경우 이를 묻습니다. `nmtui`에서도 _연결 활성화_ 아래에서 두 종류 모두 켜고 끌 수 있습니다.

## 작동이 멈췄을 때

재부팅하기 전에, 문제가 있는 부분만 따로 다시 시작해 보세요. Omarchy 메뉴에서 _업데이트 > 하드웨어 > Wi-Fi_를 선택합니다. [문제 해결](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working)을 참조하세요.

Wi-Fi 및 Bluetooth 하드웨어 자체가 작동하는지 확인하려면 `omarchy rollcall`을 실행하세요. [내 하드웨어가 모두 작동하고 있나요?](50-troubleshooting.md#is-all-my-hardware-working)를 참조하세요.
