# 듀얼 부팅 설치

Windows 또는 다른 설치와 함께 단일 파티션에 Omarchy를 설치할 수 있습니다.

이 설치 방식도 기본적으로 파티션에 LUKS 암호화가 적용되므로 전체 드라이브에 설치하는 것과 실질적으로 다를 바 없으며, 디스크에 여유 공간만 확보하면 됩니다.

## Windows에서 공간 확보하기

Windows와 함께 설치하려면 시작 메뉴에 `disk management`를 입력하고 **하드 디스크 파티션 만들기 및 포맷** 옵션을 선택합니다.

 ![dual-boot-1](images/dual-boot-1.webp)

Windows에서 BitLocker를 사용하고 있다면 먼저 [끄십시오](#bitlocker). 그런 다음 파티션을 마우스 오른쪽 버튼으로 클릭하고 **볼륨 축소**를 선택합니다.

![dual-boot-2](images/dual-boot-2.webp)

 볼륨을 축소할 용량을 입력합니다. 이 용량이 부팅 파티션을 포함한 향후 Omarchy 설치 공간의 크기가 된다는 점에 유의하십시오.

 ![dual-boot-3](images/dual-boot-3.webp)

완료하면 이 예시에서 Omarchy를 설치할 50GB 구간이 표시된 것과 같은 화면이 나타납니다.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy 설치하기

Omarchy 설치 과정은 기본적으로 일반적인 과정과 동일합니다. 디스크를 선택한 뒤에는 **여유 공간 설치** 옵션이 제공됩니다. 전체 디스크가 지워지지 않도록 이 옵션을 선택하십시오.

 ![dual-boot-5](images/dual-boot-5.webp)

모든 내용이 올바른지 확인하고 평소와 같이 설치가 완료될 때까지 기다립니다.
 ![dual-boot-6](images/dual-boot-6.webp)

## 부팅 시 운영체제 선택하기

어떤 부팅 메뉴를 사용하는지 확인하려면 `omarchy-boot-backend`를 실행합니다:

- **`systemd-boot`:** Windows가 메뉴에 자동으로 표시됩니다. 메뉴가 나타나지 않으면 컴퓨터가 시작될 때 `Space`를 길게 누르십시오. Windows가 목록에 없으면 대신 컴퓨터 자체의 부팅 메뉴에서 Windows Boot Manager를 선택하십시오.
- **`limine`:** `limine-scan`을 실행해 Windows를 메뉴에 추가합니다. Limine이 시작되자마자 아무 키나 눌러 메뉴를 엽니다.

## BitLocker

디스크에서 여전히 BitLocker를 사용하고 있으면 설치 프로그램이 중단됩니다. Windows에서 **제어판 > BitLocker 드라이브 암호화**를 통해 해당 디스크의 모든 드라이브에 대해 BitLocker를 끄거나, **설정 > 개인 정보 및 보안 > 장치 암호화**를 끄십시오. 복호화가 완료될 때까지 기다린 뒤 볼륨을 축소하십시오. BitLocker를 일시 중단하는 것만으로는 충분하지 않습니다.

 ![dual-boot-7](images/dual-boot-7.webp)

나중에 BitLocker를 다시 켠다면 Secure Boot를 설정하기 전에 [일시 중단하십시오](48-security.md#windows-and-bitlocker).

## Windows 재설치

이 컴퓨터가 Windows가 설치된 상태로 출고되었다면 제품 키가 펌웨어에 저장되어 있습니다. `omarchy windows key`를 실행해 출력해 두면, 나중에 이 컴퓨터에 Windows를 재설치할 때 다시 정품 인증할 수 있습니다.
