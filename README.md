# Quiddre PC OS 0.1 (Origin)

Quiddre 第三个发行版的第一个命令行预览版。底座为 Debian 13.8 (Trixie) standard live amd64，
经精简后以纯命令行 live 模式运行，自动登录进入 `quiddre` 用户的 bash。

> 状态：0.1 预研阶段。本版仍以 Linux 底座裁剪为主；后续版本再逐步替换为自研内核架构。

## 版本信息

| 项 | 值 |
| --- | --- |
| 品牌版本 | 0.1 (Origin) |
| 底座 | Debian 13.8 standard live amd64 |
| 内核 | 6.12.117+deb13-amd64 |
| 主机名 | quiddre-pc-os |
| 界面 | 纯命令行（无图形栈） |
| locale | C.UTF-8 |

## 账户

- 普通用户：`quiddre`（uid/gid 1000，shell `/bin/bash`，家目录 `/home/quiddre`）
- 已加入 `sudo` 组，`/etc/sudoers.d/quiddre` 配置免密 sudo
- root 密码锁定，不直接登录
- 这是 live 演示环境，口令为弱口令；密码哈希不纳入本仓库

## 目录结构

```
quiddre-pc-os-origin/
├── rootfs-overlay/            # 叠加到根文件系统的定制文件（相对根目录）
│   ├── etc/os-release         # 发行版标识
│   ├── etc/issue             # 登录前横幅
│   ├── etc/motd              # 登录后横幅与命令帮助
│   ├── etc/hostname          # 主机名 quiddre-pc-os
│   ├── etc/hosts
│   ├── etc/locale.conf       # LANG=C.UTF-8
│   ├── etc/live/config.conf  # live-config 变量：用户名/主机名/组/locale
│   ├── etc/profile.d/quiddre.sh  # shell 提示符、别名、环境变量
│   ├── etc/sudoers.d/quiddre # 免密 sudo
│   ├── etc/systemd/system/getty@tty1.service.d/autologin.conf
│   ├── home/quiddre/.bashrc
│   └── usr/local/bin/
│       ├── quiddre           # 主命令：info/version/tools/install/help
│       └── qinfo             # 系统信息横幅
├── boot/                      # ISO 引导配置（isolinux / grub）
│   ├── live.cfg  menu.cfg  grub.cfg  isolinux.cfg  stdmenu.cfg  disk-info
├── docs/
│   ├── 0.1-删减清单.txt       # 0.1 Origin 裁剪内容与体积对比
│   └── 0.2-裁剪清单.txt      # 0.2 第一轮剥离（词典/盲文/X字体/微码固件）与更名记录
│   （底座包清单由底座 `dpkg -l` 生成，属构建快照，未随源码归档）
├── build/
│   └── README-build.md        # 解包、定制、打包 ISO 的命令记录
├── LICENSE
└── .gitignore
```

## 常用命令（系统内）

- `quiddre help` / `q` — 命令帮助
- `qinfo` — 系统信息（CPU / 内存 / 磁盘 / 运行时间 / IP）
- `quiddre version` — 版本
- `quiddre tools` — 已装工具一览
- `quiddre install` — 安装到磁盘的提示

## 已验证

- live 启动自动登录进入 `quiddre@quiddre-pc-os` 的 bash
- 不再出现 `Authentication failure`
- 无 `en_US.UTF-8` locale 警告
- `sudo` / `su` / `passwd` 保留 setuid root 位

## 已知限制（下一版处理）

- `libllvm19` / `libz3-4` 因互相依赖未完全删净，仍占约 154M；下版改用 apt 依赖求解后补齐
- 图形栈残留依赖待进一步清理
- 本版为 Debian 底座裁剪，非自研内核；自研微内核在后续路线推进

## 路线（备忘）

1. 0.x：Linux 底座持续精简，命令行可用工具补齐
2. 中期：自研微内核，参考 Linux 能力边界逐步扩大；兼容 Linux 软件的同时保留自研运行时
3. 后期：多核异构 → 桌面图形；自研 BL 工具链 + 原生编译器；自带商店（上架授权），无广告
