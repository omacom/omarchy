# 安装和移除软件

Omarchy 基于 Arch 构建，Arch 拥有大量已打包好、可直接安装的丰富软件。软件有两个来源：Arch 官方仓库，以及 Arch User Repository (AUR)，社区几乎把其他所有软件都打包到了 AUR 里。

一切都通过 Omarchy 菜单（`Super + Space`）进行：

| 你想要 | 菜单 | 终端 |
| --- | --- | --- |
| 安装官方软件包 | _安装 > 软件包_ | `omarchy pkg add [package]` |
| 从 AUR 安装 | _安装 > AUR_ | |
| 移除软件包 | _移除 > 软件包_ | `omarchy pkg drop [package]` |

每个菜单项都会打开一个软件包列表，并随着你的输入进行模糊筛选。要移除你在应用网格中能看到的应用，还有更快捷的方法：见[卸载应用](#uninstalling-an-app)。移除软件包还会一并移除它安装的系统级配置文件，以及任何不再被其他软件包需要的自动安装的依赖。你在主目录中为它保存的个人设置会保留下来。

只要记住，AUR 并没有经过 Arch 团队的审核。它就像 RubyGems 或 npm。任何人都可以上传。

_安装_菜单还为常见之选提供了一键安装程序，并已设置为契合 Omarchy：见[浏览器](18-browsers.md)、[开发工具](31-development-tools.md)、[AI](32-ai.md)、[商业应用与服务](22-commercial-apps-services.md)、[Web 应用](19-web-apps.md)和[游戏](23-gaming.md)。要清除 Omarchy 自带的软件，见[FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software)。

## Flatpak

Omarchy 开箱并未设置 Flatpak，因为几乎所有软件都已经有 Arch 或 AUR 软件包，而且它们会通过与系统其余部分相同的更新保持最新。但有些应用只提供 Flatpak 版本，添加它只需一条命令：

```
omarchy install flatpak
```

此后，`flatpak install` 就能像在其他任何地方一样工作，应用也会与其他所有应用一起出现在 Omarchy 菜单和应用网格中。Omarchy 自身的更新不会处理它们，所以请时不时自己运行 `flatpak update`。_安装 > 游戏_下的 NVIDIA GeForce NOW 以 Flatpak 形式提供，并会为你完成这项设置。

## AppImages

AppImage 是单个文件，整个应用就在其中。无需安装任何东西：将其设为可执行并运行即可。

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

如果它抱怨 FUSE，就在运行时加上 `--appimage-extract-and-run`，或者用 `omarchy pkg add fuse2` 安装它缺少的组件。

它不会出现在 Omarchy 菜单或应用网格中，而且它要么自我更新，要么根本不更新。如果同一个应用在 AUR 中也有，那通常是更好的选择。

## 卸载应用

移除应用最快的方法是从应用网格（`Super + Alt + Space`）中进行：右键单击该应用，或者选中它并按 `Delete`。无论它来自软件包、Flatpak，还是你的某个[Web 应用](19-web-apps.md)，这种方法都适用。

你通过_安装_菜单安装的大多数内容，在_移除_下都有对应的条目，而_移除 > 软件包_可以处理其他所有情况。
