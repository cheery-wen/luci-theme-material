
# LuCI Material Theme

**LuCI Material Theme** 是适用于 OpenWrt LuCI Web 管理界面的 Material Design 风格主题。

本项目基于 [Lutty Yang 原版 luci-theme-material](https://github.com/LuttyYang/luci-theme-material) 维护，保留原有 Material 视觉设计、页面布局、主题资源和交互体验，并针对新版 OpenWrt LuCI 架构进行适配与兼容性修正。

项目重点是让经典 Material 主题能够继续用于新版 OpenWrt，而不是将其改造成其他主题。

## 项目地址

- **本项目：** https://github.com/cheery-wen/luci-theme-material
- **上游项目：** https://github.com/LuttyYang/luci-theme-material

## 兼容性

| 项目 | 支持情况 |
|---|---|
| OpenWrt | 官方 25.12 分支 |
| 主要适配版本 | 25.12.6 |
| LuCI | OpenWrt 25.12 对应版本 |
| 主题名称 | Material |
| 软件包名称 | `luci-theme-material` |
| 编译系统 | OpenWrt 官方构建系统 |
| 许可证 | Apache-2.0 |

本项目以官方 OpenWrt 25.12 分支为主要适配目标。

其他 OpenWrt 分支或第三方固件是否兼容，取决于其 LuCI 版本及相关接口，不作未经验证的兼容性承诺。

## 设计与功能

本项目保留原版 Material Theme 的整体设计理念和使用体验。

### Material Design

- 保留 Material 风格的界面设计。
- 保留原有主题配色、字体、按钮和表单样式。
- 保留侧边栏布局及菜单视觉效果。
- 保留原有 CSS、图标及静态资源。
- 保留桌面端和移动端的响应式布局。

### 导航与交互

- 保留左侧导航菜单。
- 支持当前页面菜单高亮。
- 支持移动端侧边栏展开与收起。
- 支持移动端导航遮罩。
- 保留 LuCI 官方 SPA 页面导航机制。
- 保留页面加载动画及原有交互效果。
- 适配不同屏幕宽度下的菜单状态变化。

### LuCI 兼容性

针对 OpenWrt 25.12 的 LuCI 架构进行适配，主要包括：

- 使用新版 Ucode 模板机制。
- 适配 `.ut` 页面模板。
- 适配新版 LuCI 页面上下文和请求路径。
- 保留新版 LuCI 官方导航及页面生命周期机制。
- 避免依赖旧版 LuCI 已不再适用的导航处理方式。
- 使用 OpenWrt 官方 LuCI 软件包构建机制。

适配过程中以兼容新版 LuCI 为前提，尽量减少对原有主题设计和功能的影响。

## 软件包信息

| 项目 | 信息 |
|---|---|
| 软件包名称 | `luci-theme-material` |
| 主题名称 | Material |
| 版本 | `0.2.19` |
| Release | `5` |
| 依赖 | `luci-base` |
| 许可证 | Apache-2.0 |

具体版本以仓库中的 `Makefile` 为准。

## 卸载

卸载主题软件包时：

- 删除 Material 主题注册信息。
- 如果当前正在使用 Material，且系统中存在可用的 Bootstrap 主题，则恢复为 Bootstrap。
- 清理 LuCI 页面及模块缓存。
- 升级过程中不会执行卸载回退操作。

卸载处理尽量避免影响用户原有的 LuCI 主题配置。

## 项目来源与版权

本项目基于 Lutty Yang 的原版 LuCI Material Theme 进行维护和适配。

原项目及相关第三方组件的版权和许可声明应按照各自的原始许可要求保留。

主要来源：

- **LuCI Theme Material：** Copyright 2015 Lutty Yang
- **LuCI Theme Bootstrap：** Copyright 2012 Nut & Bolt
- **MUI：** https://github.com/muicss/mui

本项目的适配和维护工作不代表原作者或 OpenWrt 官方。

## 许可证

本项目采用 **Apache License 2.0**。

许可证全文见仓库中的 [LICENSE](LICENSE) 文件。

https://www.apache.org/licenses/LICENSE-2.0

## 截图

以下截图用于展示原版 Material Theme 的设计风格。实际界面以本项目当前版本及 OpenWrt LuCI 版本为准。

### 桌面端

![Material Theme Desktop 1](https://github.com/LuttyYang/luci-theme-material/blob/master/screenshot/computer-1.png?raw=true)

![Material Theme Desktop 2](https://github.com/LuttyYang/luci-theme-material/blob/master/screenshot/computer-2.png?raw=true)

![Material Theme Desktop 3](https://github.com/LuttyYang/luci-theme-material/blob/master/screenshot/computer-3.png?raw=true)

### 移动端

![Material Theme Mobile 1](https://github.com/LuttyYang/luci-theme-material/blob/master/screenshot/mobile-1.png?raw=true)

![Material Theme Mobile 2](https://github.com/LuttyYang/luci-theme-material/blob/master/screenshot/mobile-2.png?raw=true)

![Material Theme Mobile 3](https://github.com/LuttyYang/luci-theme-material/blob/master/screenshot/mobile-3.png?raw=true)

## 问题反馈

如果发现主题显示异常、页面兼容问题或功能错误，请在本项目提交 Issue：

https://github.com/cheery-wen/luci-theme-material/issues

提交问题时，建议提供：

- OpenWrt 版本。
- LuCI 版本。
- 使用的浏览器及设备。
- 问题页面截图。
- 相关错误日志。
