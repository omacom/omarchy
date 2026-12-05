# Shell 插件

Omarchy 桌面以单个长时间运行的 Quickshell 进程 `omarchy-shell` 运行，你在屏幕上看到的几乎一切都是其中的插件。顶栏是一个插件。从顶栏下拉的面板、表情符号选择器和剪贴板管理器等全屏覆盖层、Omarchy 菜单本身、锁屏、polkit 对话框，以及监控电池并在夜晚让屏幕变暖的无头服务，也都是插件。

这不仅仅是一个实现细节。这意味着你可以关闭桌面的某些部分、替换它们，或者自己写一个，而不需要动一行 Omarchy 的源代码。

第一方插件随 Omarchy 一起提供，位于 `$OMARCHY_PATH/shell/plugins/`。你自己添加的任何东西——你自己的实验作品，或者你在 GitHub 上找到的东西——位于 `~/.config/omarchy/plugins/`。两者在启动时以相同方式被发现，但内置插件会获得受信任的 shell 接口，而第三方插件只会获得限定在其自身服务和生命周期范围内的受限接口。内置插件的克隆只保留实现原有行为所需的、与源头相关的配置和 UI 调用。

## 查看你拥有的插件

```
omarchy plugin list
```

它会列出每一个被发现的插件，连同其 id、是否已启用、是第一方还是第三方、其类型以及显示名称。如果你要把它提供给其他东西处理，可以添加 `--json`。

插件 id 采用命名空间。内置插件都以 `omarchy.` 开头——`omarchy.clock`、`omarchy.network`、`omarchy.notifications`——并且该命名空间是保留的，所以第三方插件永远无法占用它。

## 启用和禁用它们

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

或者使用菜单：_设置 > 插件_ 中有启用、禁用、添加、克隆和移除，每个操作都有一个选择器，只会提供对该操作有意义的插件。

启用状态存储在 `~/.config/omarchy/shell.json` 中，两种插件的规则略有不同。第三方插件当且仅当其 id 出现在该文件的某个位置时才处于启用状态——作为顶栏布局条目、作为 `plugins[]` 中的条目，或者作为 `bar.id`。不是顶栏小组件的第一方插件则正好相反：它们默认开启，只有被列入 `disabledPlugins[]` 时才会关闭。

完整的顶栏插件根本没有关闭状态。顶栏始终恰好有一个，所以你要通过启用另一个顶栏来替换它。顶栏小组件的放置方式在[顶栏](05-the-top-bar.md)中介绍。

## 从 git 添加插件

第三方插件只是一个在根目录有 `manifest.json` 的 git 仓库。

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

在它做任何事之前，它会直白地告诉你，插件会在你长时间运行的 shell 进程内以任意的、未沙盒化的代码运行，向你显示 URL，并请你确认。请认真对待这一点。第三方插件接口不会直接暴露身份验证服务，替换顶栏也只能获得为已配置的非身份验证 UI 而设的有限能力。可视化插件仍然共享 shell 的 QML 场景，可以遍历普通的父对象，而所有插件代码都以你的用户账户能够触及的一切权限运行。身份验证状态则通过将这些服务保持在可达的宿主对象图之外来单独保护。只添加你愿意运行的仓库，并在启用它们之前仔细阅读它们。

替换顶栏可以渲染已安装的小组件，但由服务支撑的第三方小组件在那里可能功能受限，因为顶栏不被允许请求另一个插件的实时服务对象。如果这样的小组件需要其配套服务，请切换回内置的 `omarchy.bar`。

然后它会将仓库克隆到一个暂存目录，验证清单，如果另一个插件已经占用了该 id 就会拒绝安装，然后将其移入 `~/.config/omarchy/plugins/<id>/`。如果没有 `--enable`，它会问你是否现在就启用它，你可以说不，然后先去阅读代码。如果你想指定顶栏小组件的位置，可以给它一个放置位置——`--section tray`、`--index 2`，或者 `--before`/`--after` 另一个小组件——这样就会直接在那里启用它，不再多问。它永远不会运行插件中的任何东西，永远不会执行安装钩子，也永远不会要求 sudo——它只克隆文件、检查清单，并通过 IPC 翻转一个状态位。

更新就是对同一个检出目录执行一次快进拉取：

```
omarchy plugin update acme.weather
omarchy plugin update
```

没有指定 id 时，它会更新你拥有的每一个由 git 管理的插件。它会在应用更新之前向你显示 diff，如果你有它无法快进越过的本地更改，它会拒绝更新，如果新版本未通过验证，它还会回滚。

```
omarchy plugin remove acme.weather
```

移除时会先禁用插件，然后如果它是一个 git 检出目录就删除它（仓库仍在上游），如果它是一个符号链接就取消链接。一个没有 git 仓库的手工制作的插件文件夹，会被移入插件目录内一个带时间戳的备份中，而不是直接删除。

## 克隆一个内置插件以便修改它

这是我最喜欢的部分。如果你想改变一个内置小组件的行为，不要编辑 `$OMARCHY_PATH` 下的文件——那些文件属于软件包，下一次更新会覆盖它们。改用克隆：

```
omarchy plugin clone omarchy.clock
```

它会把整个插件复制到 `~/.config/omarchy/plugins/dhh.clock`（是你的用户名，不是我的），将其重命名为 "My Clock"，启用它，并将 shell 从内置插件切换到你的副本——同时保留现有顶栏小组件的位置和设置。添加 `--edit` 可以立即在你的 `$EDITOR` 中打开新目录，这正是菜单中的 _设置 > 插件 > 克隆插件_ 为你做的事情。

用户名前缀让你的克隆的 id 属于你自己，所以分享它不会与任何其他人的克隆冲突。对原始内置 id 的调用会被路由到你的克隆，所以任何引用 `omarchy.clock` 的东西都不需要更新。而且如果你把它弄得一团糟，`omarchy plugin remove dhh.clock` 就能把内置插件恢复回来。

保存 `~/.config/omarchy/plugins/` 下任意位置的文件都会自动重新加载插件代码，所以你可以让编辑器保持打开，眼看着你的更改生效。

## 编写你自己的插件

插件是一个包含 `manifest.json` 和一些 QML 的目录。清单会声明 `schemaVersion: 1`、一个 `id`、`name`、`version`、一个或多个 `kinds`，以及一个 `entryPoints` 对象，该对象指向每种类型对应的 QML 文件：

| 类型 | 它是什么 |
|------|------------|
| `bar-widget` | 活动顶栏可以放入某个区段的组件 |
| `panel` | 常驻或被召唤出的浮动窗口 |
| `overlay` | 全屏覆盖层 |
| `menu` | 被召唤出的菜单界面 |
| `service` | 没有 UI 的无头单例 |
| `bar` | 替换内置顶栏的完整顶栏 |

插件可以同时声明多种类型——媒体插件既是一个 `service`，也是一个 `bar-widget`。顶栏小组件还会获得一个额外的 `barWidget` 块，其中包含显示名称、类别、可选的 `defaultSection`，以及 `allowMultiple`，后者表明在顶栏上放多个这样的小组件是否有意义。大多数小组件将其设为 `false`；间隔符和指示器将其设为 `true`。

在你发布任何东西之前，先检查它：

```
omarchy plugin validate ./my-plugin
```

它会运行 shell 在加载时所做的相同检查：schema 版本、必填字段、不是保留 id 的 id、是安全的相对路径且确实存在的入口点、你所声明的每种类型都有一个入口点，以及文件夹内任何地方都没有符号链接。

有关插件开发，请参阅 [shell 参考](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) 和[第一方插件目录](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md)。

## 与世界分享你的插件

当你做出了自己喜欢的东西后，把它放进一个公开的 git 仓库。这就是整个分发机制——之后任何人都可以对你的 URL 运行 `omarchy plugin add`，并在数秒内让它运行起来。

为了帮助人们真正找到它，请把它列在 [plugins.omarchy.org](https://plugins.omarchy.org) 上。这是一个 Omarchy shell 插件市场，当你在想是否已经有人做出了你正准备写的小组件时，这里是首先要去看的地方。在你开始之前先浏览一下它！
