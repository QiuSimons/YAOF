<p align="center">
<img width="768" src="https://raw.githubusercontent.com/QiuSimons/Others/master/YAOF.png" >
</p>
<p align="center">
<img src="https://github.com/Tired-Fox/cargors/raw/aabd34c/assets/badges/built_with_love.svg">
<p>
<p align="center">
<img alt="GitHub All Releases" src="https://img.shields.io/github/downloads/QiuSimons/YAOF/total?style=for-the-badge">
<img alt="GitHub" src="https://img.shields.io/github/license/QiuSimons/YAOF?style=for-the-badge">
<p>
<p align="center">
<img src="https://github.com/QiuSimons/YAOF/workflows/R2C-OpenWrt/badge.svg">
<img src="https://github.com/QiuSimons/YAOF/workflows/R2S-OpenWrt/badge.svg">
<img src="https://github.com/QiuSimons/YAOF/workflows/R3S-OpenWrt/badge.svg">
<img src="https://github.com/QiuSimons/YAOF/workflows/R4S-OpenWrt/badge.svg">
<img src="https://github.com/QiuSimons/YAOF/workflows/X86-OpenWrt/badge.svg">
<p>

<h1 align="center">请勿用于商业用途!!!</h1>

### 特性

- 基于 OpenWrt 官方 ImageBuilder 与 [OpenWrt-Add](https://github.com/QiuSimons/OpenWrt-Add) 预编译 APK 签名源组装，默认管理地址 192.168.1.1
- 纯 JS 现代 LuCI 界面，彻底淘汰老旧 Lua CBI 与 luci-compat
- 首次开机动态初始化中文环境、国内 NTP、国内软件源镜像及 Vantage 现代主题与实时网络仪表盘
- 插件包含：HomeProxy、Nikki、Honk / dae (基于 eBPF 的透明代理)、FlowCone (基于 eBPF 的 FullCone NAT)、WireGuard、ZeroTier、SQM (CAKE / FQ_Codel)、NATMap-T、Bandix (实时流量监控)、AP-Modem、ARP 绑定、AirConnect、DDNS、UPnP、3cat
- 底层优化：集成 BBR 拥塞控制，网卡上线自适应拉满 RX/TX Ring Buffer
- 支持 iOS / Android 手机 USB 共享网络 (RNDIS / CDC-Ether / usbmuxd 随身 WiFi)
- X86: 覆盖 Intel、Realtek 2.5G、Mellanox 10G/25G、VirtIO/VMXNet3 虚拟化网卡及 Intel 核显 (i915 DRM)
- NanoPi 系列：支持 R2S / R2C / R3S / R4S，适配 PWM 温控风扇驱动
- 如有任何问题，请先尝试 ssh 进入后台，输入 fuck 后回车，等待机器重启后确认问题是否已经解决

### 硬件支持与 Profile

| 设备型号 | 架构 Target/Subtarget | 官方 Profile 名 | 固件输出标识 |
| :--- | :--- | :--- | :--- |
| **X86** | `x86/64` | `generic` | `YAOF-x86-64-...` |
| **NanoPi R2S** | `rockchip/armv8` | `friendlyarm_nanopi-r2s` | `YAOF-nanopi-r2s-...` |
| **NanoPi R2C** | `rockchip/armv8` | `friendlyarm_nanopi-r2c` | `YAOF-nanopi-r2c-...` |
| **NanoPi R3S** | `rockchip/armv8` | `friendlyarm_nanopi-r3s` | `YAOF-nanopi-r3s-...` |
| **NanoPi R4S** | `rockchip/armv8` | `friendlyarm_nanopi-r4s` | `YAOF-nanopi-r4s-...` |

### 构建缓存与清理

- GitHub Actions 缓存官方 ImageBuilder 原始压缩包，以运行环境、Target/Subtarget 和完整 OpenWrt 版本精确匹配；R2S / R2C / R3S / R4S 共用 `rockchip/armv8` 缓存，X86 使用独立缓存。首次下载成功后立即保存，后续固件组装失败也可复用。首次并行构建仍可能各自下载，共用缓存从后续运行开始生效。
- 每轮构建结束后，按 Git ref（分支或标签）和平台仅保留最近创建的一份 IB 缓存，自动删除同组旧缓存；“最新”按缓存创建时间判断，不比较 OpenWrt 版本号。每周一北京时间 09:01 的 Cleaning 流程也会执行，可手动运行 Cleaning 触发。只清理本项目 `ib-v1-` 前缀下已支持平台的缓存。
- 本地运行也会复用 `.cache/imagebuilder/` 中的压缩包，可通过 `IB_CACHE_DIR` 指定目录；本地缓存不自动清理。每个 Profile 独立解压，避免混入其他设备的构建结果。软件包、软件源索引、宿主机 APT 和已解压构建目录未配置 Actions 缓存。
- 其他保留策略：固件 Artifact 上传时保留 7 天；每周清理超过 3 天的 Artifact（保留最近 3 份）、超过 3 天的工作流记录，Release 保留最近 20 份并清理对应旧标签。

### 固件下载

- 选择自己设备对应的固件下载：[Releases](https://github.com/QiuSimons/YAOF/releases)

### 鸣谢

|               [ImmortalWrt](https://github.com/immortalwrt)               |              [coolsnowwolf](https://github.com/coolsnowwolf)              |                    [Lienol](https://github.com/Lienol)                    |
| :-----------------------------------------------------------------------: | :-----------------------------------------------------------------------: | :-----------------------------------------------------------------------: |
| <img width="60" src="https://avatars.githubusercontent.com/u/53193414"/>  | <img width="60" src="https://avatars.githubusercontent.com/u/31687149" /> | <img width="60" src="https://avatars.githubusercontent.com/u/23146169" /> |
|            [NoTengoBattery](https://github.com/NoTengoBattery)            |                    [tty228](https://github.com/tty228)                    |                  [destan19](https://github.com/destan19)                  |
| <img width="60" src="https://avatars.githubusercontent.com/u/11285513" /> | <img width="60" src="https://avatars.githubusercontent.com/u/33397881" /> | <img width="60" src="https://avatars.githubusercontent.com/u/3950091" />  |
|                 [jerrykuku](https://github.com/jerrykuku)                 |                    [lisaac](https://github.com/lisaac)                    |             [rufengsuixing](https://github.com/rufengsuixing)             |
| <img width="60" src="https://avatars.githubusercontent.com/u/9485680" />  | <img width="60" src="https://avatars.githubusercontent.com/u/3320969" />  | <img width="60" src="https://avatars.githubusercontent.com/u/22387141" /> |
|                     [ElonH](https://github.com/ElonH)                     |                   [NateLol](https://github.com/NateLol)                   |                   [kiddin9](https://github.com/kiddin9)                   |
| <img width="60" src="https://avatars.githubusercontent.com/u/32666230" /> | <img width="60" src="https://avatars.githubusercontent.com/u/5166306" />  | <img width="60" src="https://avatars.githubusercontent.com/u/48883331" /> |
|              [AmadeusGhost](https://github.com/AmadeusGhost)              |                [1715173329](https://github.com/1715173329)                |                 [vernesong](https://github.com/vernesong)                 |
| <img width="60" src="https://avatars.githubusercontent.com/u/42570690" /> | <img width="60" src="https://avatars.githubusercontent.com/u/22235437" /> | <img width="60" src="https://avatars.githubusercontent.com/u/42875168" /> |
