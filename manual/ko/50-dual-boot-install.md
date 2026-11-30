# 듀얼 부팅 설치

Windows 또는 다른 운영체제와 함께 단일 파티션에 Omarchy를 설치할 수 있다.

이 설치 방식도 기본적으로 파티션에 LUKS 암호화를 적용하므로 전체 드라이브 설치와 실질적으로 다르지 않으며, 디스크에 여유 공간만 있으면 된다.

## Windows에서 공간 만들기

Windows와 함께 설치하려면 시작 메뉴에서 `disk management`를 입력하고 **하드 디스크 파티션 만들기 및 포맷** 옵션을 선택한다.

 ![dual-boot-1](images/dual-boot-1.webp)

적절한 파티션을 찾아 마우스 오른쪽 버튼으로 클릭하고 **볼륨 축소**를 선택한다.

![dual-boot-2](images/dual-boot-2.webp)

 볼륨을 축소할 용량을 입력한다. 이 용량이 부팅 파티션을 포함한 향후 Omarchy 설치의 크기가 된다는 점에 유의한다.

 ![dual-boot-3](images/dual-boot-3.webp)

완료하면 다음과 비슷한 화면이 보일 것이다. 이 예시에서는 50GB 구간에 Omarchy를 설치할 것이다.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy 설치하기

Omarchy 설치 과정은 기본적으로 일반적인 설치와 같다. 디스크를 선택한 뒤에는 **여유 공간에 설치** 옵션이 표시된다. 전체 디스크를 지우지 않으려면 해당 옵션을 선택한다.

 ![dual-boot-5](images/dual-boot-5.webp)

모든 내용이 올바른지 확인하고 평소와 같이 설치가 끝날 때까지 기다린다.
 ![dual-boot-6](images/dual-boot-6.webp)

## 부트로더에 다른 설치 추가하기

Omarchy 설치를 마치면 이제 Limine 부트로더가 기본값이 된 것을 알 수 있다. 이를 통해 Windows 같은 다른 설치를 위한 옵션을 Limine에 추가할 수도 있다.

다른 운영체제를 추가하려면 `limine-scan`을 실행하고 안내에 따라 원하는 항목을 Limine 설정에 추가한다. 부팅 메뉴는 기본적으로 숨겨져 있으며 1초 뒤 Omarchy가 시작된다. Windows나 다른 항목을 선택하려면 Limine이 시작되자마자 아무 키나 누른다. 메뉴가 나타나면 화살표 키를 사용해 항목을 선택하고 Enter를 누른다. 키를 누르기 전에 Omarchy가 시작되면 재시작해서 다시 시도한다.

## Bitlocker

이 설치 방식은 Bitlocker와 호환되지 않는다는 점에 유의해야 한다. Bitlocker는 파티션만이 아니라 드라이브 전체를 암호화하기 때문이다. Bitlocker가 활성화되어 있다는 오류가 표시되면 Windows로 부팅해 **설정 -> 개인 정보 및 보안 -> 장치 암호화**로 이동한 뒤 Bitlocker를 끈다. 드라이브 복호화에 시간이 걸릴 수 있다.

 ![dual-boot-7](images/dual-boot-7.webp)

## Windows 재설치하기

이 컴퓨터가 Windows와 함께 출고되었다면 제품 키가 펌웨어에 저장되어 있다. `omarchy windows key`를 실행해 이를 출력하면, 나중에 이 컴퓨터에 Windows를 재설치할 때 다시 정품 인증할 수 있다.
