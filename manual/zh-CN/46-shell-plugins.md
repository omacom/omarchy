# Shell 插件

你在 Omarchy 桌面上看到的几乎一切都是插件：顶栏和上面的每一个小部件、从顶栏下拉的面板、emoji 选择器和剪贴板管理器这类全屏覆盖层、Omarchy 菜单本身、锁屏，以及监视你的电池并在夜间让屏幕变暖的后台服务。它们全都运行在一个名为 `omarchy-shell` 的常驻程序里，这个程序基于 Quickshell 构建。

这对你很重要，因为这意味着你可以关闭桌面的某些部分、把它们换掉、添加别人制作的插件，或者编写你自己的插件，而无需动 Omarchy 源码的一行代码。

插件有两种：

- **内置插件**随 Omarchy 一起提供，位于 `$OMARCHY_PATH/shell/plugins/`。它们的 id 都以 `omarchy.` 开头，例如 `omarchy.clock`、`omarchy.network` 和 `omarchy.notifications`。这个前缀是保留的，所以其他任何人的插件都不能占用它。
- **第三方插件**是你自己添加的任何东西，可以是你自己的实验作品，也可以是你在网上找到的东西。它们位于 `~/.config/omarchy/plugins/`，而且与内置插件相比，它们看到的 shell 视图更受限制。

## 查看你已有的插件

```
omarchy plugin list
```

这会打印出每一个插件，包括它的 id、是否已启用、是内置还是第三方、它的 kinds，以及它的显示名称。如果你要把它喂给其他东西，加上 `--json`。

## 启用和禁用它们

使用 Omarchy 菜单（`Super + Space`）里的 _Setup > Plugins_，其中有 Enable、Disable、Add、Clone 和 Remove，每一项都有一个选择器，只会提供对该操作有意义的插件。或者从终端操作：

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

顶栏本身就是一个没有关闭状态的插件。顶栏始终恰好只有一个，所以你是通过启用另一个顶栏来替换它。小部件在顶栏上的位置见[顶栏](09-the-top-bar.md)。

## 添加别人制作的插件

从 [plugins.omarchy.org](https://plugins.omarchy.org) 开始吧，那里是 Omarchy shell 插件的市场。第三方插件就是一个根目录下有 `manifest.json` 的 git 仓库，所以你可以用它的 URL 来添加它，从 _Setup > Plugins > Add Plugin_ 或终端操作：

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

在做任何事情之前，它会向你显示 URL 并请你确认。认真对待这一步：插件是在你的桌面里运行的未沙盒化代码，能触及你用户帐户能触及的一切。Omarchy 让它的身份验证服务处于第三方插件触及不到的地方，但那是唯一的一堵墙。只添加你愿意运行的仓库，并在启用它们之前先读一读。

添加插件只是复制文件。它会下载仓库，检查它是不是一个有效的插件，如果已有另一个插件占用了同一个 id 就拒绝添加，然后把它移入 `~/.config/omarchy/plugins/<id>/`。它永远不会运行插件里的任何东西，永远不会执行安装钩子，也永远不会要求 sudo。没有 `--enable` 时，它会询问你现在是否要启用它，你可以说不，先去读读代码。

要指定顶栏小部件去哪里，给它一个位置：`--section tray`、`--index 2`，或者相对于另一个小部件的 `--before`/`--after`。这样就会直接在那里启用它，不再询问。

### 更新

```
omarchy plugin update acme.weather
omarchy plugin update
```

不带 id 时，它会更新你从 git 添加的每一个插件。它会在应用之前向你显示 diff，如果你有它无法快进越过的本地修改就拒绝更新，如果新版本未通过验证就回滚。

### 移除

```
omarchy plugin remove acme.weather
```

移除时会先禁用插件，然后如果它来自 git 就删除它（仓库仍然在线），如果它是符号链接就解除链接。一个没有 git 仓库的手工制作的插件文件夹，会被移入插件目录内一个带时间戳的备份里，而不是被直接删除。

## 克隆内置插件以便修改

这是我最喜欢的部分。如果你想改变一个内置小部件的行为，不要编辑 `$OMARCHY_PATH` 下的文件。那些文件属于软件包，下一次更新会把它们覆盖掉。改为克隆它：

```
omarchy plugin clone omarchy.clock
```

这会把整个插件复制到 `~/.config/omarchy/plugins/dhh.clock`（是你的用户名，不是我的），将其重命名为 "My Clock"，启用它，并把 shell 从内置插件切换到你的副本，同时保留现有顶栏小部件的位置和设置。加上 `--edit` 就可以立即在你的 `$EDITOR` 中打开新目录，这正是菜单里的 _Setup > Plugins > Clone Plugin_ 为你做的事情。

用户名前缀让你的克隆的 id 归你所有，所以分享它时不会和任何其他人的冲突。任何引用 `omarchy.clock` 的东西都会被路由到你的克隆，所以其他任何东西都不需要更新。而且如果你把它弄得一团糟，`omarchy plugin remove dhh.clock` 会把内置插件恢复回来。

在 `~/.config/omarchy/plugins/` 下的任何地方保存文件，都会自动重新加载插件，所以你可以让编辑器一直开着，看着你的修改落地。

## 编写你自己的插件

插件是一个包含 `manifest.json` 和一些 QML 的目录，QML 是编写 Quickshell 界面所用的语言。manifest 声明 `schemaVersion: 1`、一个 `id`、`name`、`version`、一个或多个 `kinds`，以及一个 `entryPoints` 对象，该对象指向每个 kind 对应的 QML 文件：

| Kind | 它是什么 |
|------|------------|
| `bar-widget` | 当前顶栏可以放入某个区域的组件 |
| `panel` | 常驻或被唤出的浮动窗口 |
| `overlay` | 全屏覆盖层 |
| `menu` | 被唤出的菜单界面 |
| `service` | 没有 UI 的无头单例 |
| `bar` | 替换内置顶栏的完整顶栏 |

一个插件可以同时声明多个 kinds：媒体插件既是 `service` 又是 `bar-widget`。顶栏小部件会得到一个额外的 `barWidget` 块，包含显示名称、类别、可选的 `defaultSection`，以及 `allowMultiple`，它表示在顶栏上放多个这样的小部件是否有意义。大多数小部件把它设为 `false`；间隔元素和指示器把它设为 `true`。

在发布任何东西之前，先检查它：

```
omarchy plugin validate ./my-plugin
```

这会运行 shell 在加载时所做的同样检查：schema 版本、必填字段、不是保留 id、入口点是安全的相对路径并且确实存在、你声明的每一个 kind 都有一个入口点，以及文件夹内任何地方都没有符号链接。

关于插件开发，见 [shell 参考文档](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) 和[第一方插件目录](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md)。

### 第三方插件能做什么、不能做什么

- 第三方插件获得一个限定于其自身服务和生命周期的接口，无法直接访问身份验证服务。可视化插件仍然共享 shell 的 QML 场景，而且所有插件代码都以你的用户帐户所能触及的一切权限运行。
- 内置插件的克隆只保留其原版所需的配置和 UI 调用。
- 替换顶栏可以显示已安装的小部件，但依赖自身后台服务的第三方小部件在那里可能功能受限，因为顶栏不允许请求另一个插件的实时服务。如果这样的小部件需要它的配套服务，切回内置的 `omarchy.bar`。

### 启用状态如何存储

启用状态位于 `~/.config/omarchy/shell.json`。第三方插件被启用，当且仅当它的 id 出现在那个文件的某个地方：作为顶栏布局项、作为 `plugins[]` 中的一项，或作为 `bar.id`。不是顶栏小部件的内置插件则相反：它们默认开启，只有被列入 `disabledPlugins[]` 时才会关闭。

## 与全世界分享你的插件

一旦你做出了自己喜欢的东西，就把它放进一个公开的 git 仓库。这就是整个分发机制：之后任何人都可以针对你的 URL 运行 `omarchy plugin add`，并在几秒钟内让它运行起来。

为了帮人们真正找到它，把它列在 [plugins.omarchy.org](https://plugins.omarchy.org) 上。当你在琢磨是否已经有人做出了你正要写的小部件时，那里也是第一个该去看的地方。动手之前先去逛逛！
