# Shell 插件

你在 Omarchy 桌面上看到的几乎一切都是插件：顶栏以及顶栏上的每个小部件、从顶栏下拉的面板、像表情符号选择器和剪贴板管理器这样的全屏覆盖层、Omarchy 菜单本身、锁屏，以及在后台监视电池并在夜间让屏幕变暖的后台服务。它们都运行在一个名为 `omarchy-shell` 的常驻程序里，这个程序基于 Quickshell 构建。

这对你来说很重要，因为这意味着你可以关闭桌面的某些部分、替换它们、添加别人做的插件，或者自己写插件，而不用碰 Omarchy 源码的一行代码。

插件有两种：

- **内置插件**随 Omarchy 一起提供，位于 `$OMARCHY_PATH/shell/plugins/`。它们的 id 都以 `omarchy.` 开头，例如 `omarchy.clock`、`omarchy.network` 和 `omarchy.notifications`。这个前缀是保留的，所以其他任何人的插件都不能占用它。
- **第三方插件**是你自己添加的任何东西，你自己的实验作品，或者你在网上找到的东西。它们位于 `~/.config/omarchy/plugins/`，并且相比内置插件，它们能看到的 shell 视图更受限制。

## 查看你拥有的插件

```
omarchy plugin list
```

这条命令会打印每个插件的 id、是否已启用、是内置还是第三方、它的 kinds，以及它的显示名称。如果你要把它喂给其他东西，就加上 `--json`。

## 开启和关闭它们

使用 Omarchy 菜单（`Super + Space`）中的 _Setup > Plugins_，里面有 Enable、Disable、Add、Clone 和 Remove，每个操作都有一个选择器，只提供对该操作有意义的插件。或者从终端操作：

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

栏本身是一个没有关闭状态的插件。始终恰好只有一个栏，所以你通过启用另一个栏来替换它。小部件在栏上的位置在[顶栏](09-the-top-bar.md)中介绍。

Omarchy 的桌面授权提示（Polkit）需要锁屏来确认你已解锁。如果你禁用了 `omarchy.lock` 又没有可用的替代品，桌面就会拒绝请求而不显示提示，即使你正在使用桌面也是如此。运行 `omarchy plugin enable omarchy.lock`，然后重试该操作。这不会改变 `sudo` 在终端中的工作方式。

## 添加别人做的插件

从 [plugins.omarchy.org](https://plugins.omarchy.org) 开始，那里是 Omarchy shell 插件的市场。第三方插件就是一个根目录下有 `manifest.json` 的 git 仓库，所以你可以用它的 URL 添加它，从 _Setup > Plugins > Add_ 或终端操作：

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

在它做任何事情之前，它会向你显示 URL 并要求你确认。认真对待这一步：插件是在你的桌面内部运行的无沙箱代码，能触及你的用户账户能触及的一切。Omarchy 会让它的身份验证服务处于第三方插件无法触及的范围之外，但那是唯一的墙。只添加你愿意运行的仓库，并在启用它们之前先阅读它们。

添加插件只会复制文件。它会下载仓库，检查它是否为有效的插件，如果另一个插件已经占用了相同的 id 则拒绝添加，然后把它移动到 `~/.config/omarchy/plugins/<id>/`。它永远不会运行插件中的任何东西，永远不会执行安装钩子，也永远不会要求 sudo。如果没有 `--enable`，它会询问你是否现在就启用它，你可以拒绝，然后先去阅读代码。

要指定栏小部件的位置，给它一个 placement：`--section tray`、`--index 2`，或者在另一个小部件的 `--before`/`--after`。这会直接在那里启用它，不再询问。

### 更新

```
omarchy plugin update acme.weather
omarchy plugin update
```

如果没有 id，它会更新你从 git 添加的每一个插件。它会在应用更新之前向你显示 diff，如果你有它无法 fast-forward 越过的本地更改，它会拒绝更新，如果新版本未通过验证，它会回滚。

### 移除

```
omarchy plugin remove acme.weather
```

移除操作会先禁用插件，然后如果它来自 git 就删除它（仓库仍然在线），如果它是一个符号链接就取消链接它。一个没有 git 仓库的手工制作的插件文件夹会被移动到插件目录内一个带时间戳的备份中，而不是被直接删除。

## 克隆内置插件进行修改

这是我最喜欢的部分。如果你想改变一个内置小部件的行为，不要编辑 `$OMARCHY_PATH` 下的文件。那些文件属于软件包，下一次更新会覆盖它们。应该改为克隆它：

```
omarchy plugin clone omarchy.clock
```

这会把整个插件复制到 `~/.config/omarchy/plugins/dhh.clock`（是你的用户名，不是我的），把它重命名为 "My Clock"，启用它，并把 shell 从内置版本切换到你的副本，同时保留现有栏小部件的位置和设置。加上 `--edit` 可以立即在你的 `$EDITOR` 中打开新目录，这正是菜单中的 _Setup > Plugins > Clone_ 为你做的事情。

用户名前缀让你的克隆的 id 归你所有，所以分享它不会与任何其他人的冲突。任何引用 `omarchy.clock` 的内容都会被路由到你的克隆，所以其他任何东西都不需要更新。如果你把它搞得一团糟，`omarchy plugin remove dhh.clock` 会把内置版本放回去。

在 `~/.config/omarchy/plugins/` 下的任何位置保存文件都会自动重新加载插件，所以你可以让编辑器保持打开状态，看着你的更改生效。

## 编写你自己的插件

插件是一个包含 `manifest.json` 和一些 QML 的目录，QML 是编写 Quickshell 界面的语言。manifest 声明 `schemaVersion: 1`、一个 `id`、`name`、`version`、一个或多个 `kinds`，以及一个 `entryPoints` 对象，该对象指向每种 kind 对应的 QML 文件：

| Kind | 它是什么 |
|------|------------|
| `bar-widget` | 活动栏可以放入某个 section 的组件 |
| `panel` | 常驻或被召唤出的浮动窗口 |
| `overlay` | 全屏覆盖层 |
| `menu` | 被召唤出的菜单界面 |
| `service` | 没有 UI 的无头单例 |
| `bar` | 替换内置栏的完整栏 |

一个插件可以同时声明多种 kind：媒体插件既是 `service` 又是 `bar-widget`。栏小部件会得到一个额外的 `barWidget` 块，包含显示名称、类别、可选的 `defaultSection`，以及 `allowMultiple`，后者表明在栏上放多个是否有意义。大多数小部件把它设为 `false`；间隔符和指示器把它设为 `true`。

在发布任何东西之前，先检查它：

```
omarchy plugin validate ./my-plugin
```

这会运行 shell 在加载时所做的相同检查：schema 版本、必填字段、未被保留的 id、作为安全的相对路径且确实存在的 entry points、你声明的每种 kind 都有一个 entry point，以及文件夹内任何位置都没有符号链接。

有关插件开发，请参阅 [shell 参考文档](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md)和[第一方插件目录](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md)。

### 第三方插件能做什么、不能做什么

- 第三方插件会得到一个限定于它自己的服务和生命周期的接口，无法直接访问身份验证服务。可视化插件仍然共享 shell 的 QML 场景，并且所有插件代码都以你的用户账户能触及的一切权限运行。
- 内置插件的克隆只保留其原件所需的配置和 UI 调用。
- 替换栏可以显示已安装的小部件，但依赖其自身后台服务的第三方小部件在那里可能功能受限，因为栏不允许请求另一个插件的实时服务。如果这样的小部件需要它的配套服务，就切换回内置的 `omarchy.bar`。

### 启用状态如何存储

启用状态位于 `~/.config/omarchy/shell.json` 中。第三方插件恰好在其 id 出现在该文件的某个位置时启用：作为栏布局条目、作为 `plugins[]` 中的条目，或作为 `bar.id`。不是栏小部件的内置插件则相反：它们默认开启，只有在被列入 `disabledPlugins[]` 时才会关闭。

## 把你的插件分享给全世界

一旦你做出了自己喜欢的东西，就把它放进一个公开的 git 仓库。这就是整个分发机制：然后任何人都可以对你的 URL 运行 `omarchy plugin add`，并在几秒内让它运行起来。

为了帮助人们真正找到它，把它列在 [plugins.omarchy.org](https://plugins.omarchy.org) 上。当你在想是否已经有人做出了你正要写的小部件时，它也是第一个要去查看的地方。开始之前先浏览一下！
