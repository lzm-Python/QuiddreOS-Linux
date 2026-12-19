# Quiddre VEK OS 0.2 (Vertex) — 命令行版

Quiddre 电脑系统的命令行发行版。底座为 Debian 13.8 (Trixie) standard live amd64，
精简后以纯命令行模式运行，自动登录进入 `quiddre` 用户的 bash。
**从 v9 起可以把系统完整安装到硬盘，脱离 ISO 独立启动。**

> 命名：电脑系统统一叫 **Quiddre VEK OS**（VEK 是中间代词，与 Mode / Pad / TV / Watch / Old OS 并列）。
> 0.1 代号 Origin，0.2 代号 Vertex。内核研究线（QK）与本发行版是两条线，互不混合。

## 版本信息

| 项 | 值 |
| --- | --- |
| 品牌版本 | 0.2 (Vertex) |
| 镜像批次 | v9 |
| 底座 | Debian 13.8 standard live amd64 |
| 内核 | 6.12.117+deb13-amd64 |
| 主机名 | quiddre-vek |
| 界面 | 纯命令行（无图形栈） |
| 引导 | BIOS + GPT（v9 安装器写出的系统） |
| ISO 大小 | 1,199,702,016 B |
| SHA256 | `f68e7901fd30d3c839026eab20310ba54b29172d64a9ff7135acde456fb2a2e4` |

## 账户

| 用户 | 密码 | 权限 |
| --- | --- | --- |
| `quiddre` | 空（tty1 自动登录） | sudo 免密 |

关闭自动登录：`sudo rm /etc/systemd/system/getty@tty1.service.d/autologin.conf`

## 安装到硬盘（v9 新增）

```
sudo qinstall                    # 交互式选盘
sudo qinstall --disk /dev/sda --yes
quiddre install                  # 等价入口
```

`qinstall` 不依赖 debian-installer，全程自带：

1. `lsblk` 列盘，输入 `ERASE` 二次确认，拒绝装到当前 Live 介质
2. `sfdisk` 写 GPT：1 MiB BIOS boot 分区 + 剩余 ext4
3. `mkfs.ext4 -L QUIDDRE`
4. `rsync -aHAX --numeric-ids` 整根复制（排除 /proc /sys /dev /run /tmp /mnt /media /target、apt 缓存）
5. 按 UUID 重写 `/etc/fstab`、hostname、`/etc/hosts`、时区 Asia/Shanghai
6. 写 `/etc/default/grub`（console 终端、timeout 3、禁用 os-prober）
7. `chroot grub-install --target=i386-pc --recheck` + `update-grub`
8. 卸载收尾

镜像内已内置 `grub-install` / `update-grub` / `/usr/lib/grub/i386-pc/`（276 个模块），
安装过程**完全离线**可用。

## 常用命令

```
quiddre info       # 系统信息（qinfo）
quiddre version
quiddre install    # 装到硬盘
quiddre tools      # 已装工具清单
quiddre help
```

## v9 相对 v8 的变化

- 新增 `qinstall` 安装器（安装到硬盘，BIOS + GPT）
- 内置 grub 工具链（grub-common / grub2-common / grub-pc-bin / grub-pc）
- 补回 `locales` 数据，生成 `zh_CN.UTF-8` 与 `en_US.UTF-8`
- 加 Unifont 字体（后续桌面版用），删掉 jp / upper / sample 三份冗余字形
- apt 源改清华镜像（`http://mirrors.tuna.tsinghua.edu.cn/debian`），移除 `file:/run/live/medium`
- 补回 v8 rootfs 缺失的 `/sys` `/proc` `/mnt` `/media` `/srv` `/opt`
- `quiddre tools` 清单更新

详见 [docs/V9-安装器.md](docs/V9-安装器.md)。

## 已知未做

- UEFI 引导链（目前仅 BIOS + GPT）
- 安装时设置 root 密码 / 关闭自动登录
- LUKS、LVM、双系统
- 中文点阵控制台字体（纯 tty 下中文仍是方块，中文要等桌面版）

## 目录结构

```
boot/                 引导配置源（grub.cfg / isolinux.cfg / live.cfg）
rootfs-overlay/       注入 rootfs 的品牌文件与命令（相对根目录）
  etc/                os-release、motd、issue、locale.gen、autologin
  usr/local/bin/      qinfo、quiddre、qinstall
docs/                 裁剪清单与各批次说明
build/                重打镜像流程
```

底座精简过程见 `docs/` 下各批次清单。

## 许可

MIT · © 2026 Quiddre (LZM). All Rights Reserved. 30 年不闭源。
