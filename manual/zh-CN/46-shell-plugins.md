# Shell 插件

在 Omarchy 桌面上你看到的几乎一切都是插件：顶部栏以及上面的每一个小部件、从顶部栏下拉的面板、表情符号选择器和剪贴板管理器这样的全屏覆盖层、Omarchy 菜单本身、锁屏界面，还有在后台监测电池、夜里让屏幕变暖的服务。它们全都运行在一个基于 Quickshell 构建的常驻程序 `omarchy-shell` 里面。

这对你来说很重要，因为这意味着你可以关闭桌面的一部分、把它们换掉、添加别人做的插件，或者编写你自己的插件，而且完全不需要碰 Omarchy 源代码的任何一行。

插件有两种：

- **内置插件**随 Omarchy 一起提供，位于 `$OMARCHY_PATH/shell/plugins/`。它们的 id 全都以 `omarchy.` 开头，比如 `omarchy.clock`、`omarchy.network` 和 `omarchy.notifications`。这个前缀是保留的，所以其他任何人的插件都不能占用它。
- **第三方插件**是你自己添加的任何东西，可以是你自己的实验作品，也可以是你在网上找到的东西。它们位于 `~/.config/omarchy/plugins/`，而且与内置插件相比，它们能看到的 shell 范围更有限。

## 查看你已有的插件

```
omarchy plugin list
```

这会打印出每一个插件的 id、是否已启用、是内置插件还是第三方插件、它的类型，以及它的显示名称。如果你要把输出喂给其他东西用，就加上 `--json`。

## 启用和停用它们

使用 Omarchy 菜单（`Super + Space`）里的 _Setup > Plugins_，其中有 Enable、Disable、Add、Clone 和 Remove，每一个都带有一个选择器，而且只会提供对该操作有意义的插件。或者从终端操作：

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

栏本身也是一个没有关闭状态的插件。栏始终恰好只有一个，所以你要通过启用另一个栏来替换它。小部件在栏上的位置见[顶部栏](09-the-top-bar.md)。

Omarchy 的桌面授权提示（Polkit）需要锁屏界面来确认你已经解锁。如果你停用 `omarchy.lock` 而又没有能正常工作的替代品，桌面就会直接拒绝请求而不显示提示，哪怕你正在使用桌面也是如此。运行 `omarchy plugin enable omarchy.lock`，然后重试该操作。这不会改变 `sudo` 在终端中的工作方式。

## 添加别人做的插件

从 [plugins.omarchy.org](https://plugins.omarchy.org) 开始看，那里是 Omarchy shell 插件的市场。第三方插件就是一个根目录下有 `manifest.json` 的 git 仓库，所以你用它的 URL 来添加它，可以从 _Setup > Plugins > Add_ 操作，也可以在终端里执行：

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

在做任何事情之前，它会向你显示这个 URL，并请你确认。认真对待这一步：插件是在你的桌面内部运行的未沙箱化代码，能触及你用户账户能触及的一切。Omarchy 让它的身份验证服务处于第三方插件无法触及的范围之外，但那是唯一的一堵墙。只添加你愿意运行的仓库，而且要在启用它们之前先读一读它们的代码。

添加插件只是复制文件。它会下载仓库，检查它是否为有效的插件，如果已有另一个插件占用了相同的 id 就拒绝添加，然后把它移动到 `~/.config/omarchy/plugins/<id>/`。它从不会运行插件里的任何东西，从不会执行安装钩子，也从不会要求 sudo。如果不带 `--enable`，它会询问你现在是否要启用它，你可以说不，先去读读代码。

要指定栏小部件的位置，就给它一个放置参数：`--section tray`、`--index 2`，或者用 `--before`/`--after` 指定在另一个小部件之前或之后。这会直接在那个位置启用它，不再询问你。

### 更新

```
omarchy plugin update acme.weather
omarchy plugin update
```

不带 id 时，它会更新你从 git 添加的每一个插件。它会在应用更新之前向你显示 diff，并拒绝那些会覆盖本地编辑或被忽略文件的更新。它会在更改已安装的副本之前，把更新内容连同任何保留的本地编辑一起进行验证。如果验证失败，已安装的版本和本地编辑会保持原样。

### 移除

```
omarchy plugin remove acme.weather
```

移除时会先停用插件，然后如果它来自 git 就删除它（仓库仍然在线上），如果是符号链接就解除链接。一个没有 git 仓库的手工制作的插件文件夹，会被移动到插件目录内带时间戳的备份中，而不是直接删除。

## 克隆内置插件来修改它

这是我最喜欢的部分。如果你想改变一个内置小部件的行为，不要去编辑 `$OMARCHY_PATH` 下的文件。那些文件属于软件包，下一次更新就会覆盖它们。应该改为克隆它：

```
omarchy plugin clone omarchy.clock
```

这会把整个插件复制到 `~/.config/omarchy/plugins/dhh.clock`（那是你的用户名，不是我 的），把它改名为 "My Clock"，启用它，并把 shell 从内置插件切换到你的副本，同时保留已有栏小部件的位置和设置。加上 `--edit` 就能立即在你的 `$EDITOR` 中打开新目录，这也正是菜单里的 _Setup > Plugins > Clone_ 为你做的事情。

用户名前缀能让你的克隆的 id 归你所有，所以你分享它时不会与任何其他人的冲突。任何引用 `omarchy.clock` 的地方都会被路由到你的克隆，因此其他任何东西都不需要更新。而且如果你把它弄得一团糟，`omarchy plugin remove dhh.clock` 就能把内置插件恢复回来。

保存 `~/.config/omarchy/plugins/` 下任何位置的文件都会自动重新加载插件，所以你可以让编辑器一直开着，看着你的更改生效。

## 编写你自己的插件

插件是一个包含 `manifest.json` 和一些 QML 的目录，QML 是编写 Quickshell 界面所用的语言。清单里声明了 `schemaVersion: 1`、一个 `id`、`name`、`version`、一个或多个 `kinds`，以及一个 `entryPoints` 对象，该对象为每一种类型指向对应的 QML 文件：

| Kind | What it is |
|------|------------|
| `bar-widget` | 可被当前栏放入某个区域的组件 |
| `panel` | 常驻或被唤出的浮动窗口 |
| `overlay` | 全屏覆盖层 |
| `menu` | 被唤出的菜单界面 |
| `service` | 没有 UI 的无头单例 |
| `bar` | 取代内置栏的完整栏 |

一个插件可以同时声明几种类型：媒体插件既是 `service` 也是 `bar-widget`。栏小部件还会额外得到一个 `barWidget` 块，其中包含显示名称、类别、可选的 `defaultSection`，以及 `allowMultiple`，后者表明在栏上放多个这样的小部件是否有意义。大多数小部件把它设为 `false`；间隔组件和指示器把它设为 `true`。

在你发布任何东西之前，先检查它：

```
omarchy plugin validate ./my-plugin
```

这会运行 shell 在加载时所做的相同检查：schema 版本、必填字段、未被保留的 id、作为安全的相对路径且实际存在的入口点、你所声明的每一种类型都有对应的入口点，以及文件夹内部任何地方都没有符号链接。

关于插件开发，请参阅 [shell 参考文档](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) 和[第一方插件目录](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md)。

### 第三方插件能做什么、不能做什么

- 第三方插件会获得一个限定在其自身服务和生命周期范围内的接口，无法直接访问身份验证服务。可视插件仍然共享 shell 的 QML 场景，而且所有插件代码运行时都能触及你用户账户能触及的一切。
- 内置插件的克隆只保留其原始版本所需要的配置和 UI 调用。
- 替换用的栏可以显示已安装的小部件，但依赖自身后台服务的第三方小部件在那里可能功能受限，因为栏不允许请求另一个插件的实时服务。如果这样的小部件需要它的配套服务，就切换回内置的 `omarchy.bar`。

### 启用状态如何存储

启用状态存放在 `~/.config/omarchy/shell.json` 中。当一个第三方插件的 id 出现在该文件的某个位置时，它就正好处于启用状态：作为栏布局条目、作为 `plugins[]` 中的条目，或者作为 `bar.id`。不是栏小部件的内置插件则相反：它们默认开启，只有被列入 `disabledPlugins[]` 时才会关闭。

## 把你的插件分享给全世界

一旦你做出了自己喜欢的东西，就把它放进一个公开的 git 仓库里。这就是整个分发机制：之后任何人都能对你的 URL 运行 `omarchy plugin add`，几秒钟内就能让它运行起来。

为了帮人们真正找到它，把它列在 [plugins.omarchy.org](https://plugins.omarchy.org) 上。当你想知道是否已经有人做出了你正打算编写的小部件时，那里也是第一个该去看的地方。开始动手之前，先去逛逛！
