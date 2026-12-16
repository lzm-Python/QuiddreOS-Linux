# 电脑线正式定名：Quiddre VEK OS

日期 2026-12-16。废除旧称 Quiddre PC OS / PCOS（理由：PC 是 Windows 的类别词，不该挂在自有系统名上）。

## 命名结构

`Quiddre <中间词> OS`，中间词 VEK（三个字母、自造、无重名、硬音好记）。

| 形态 | 命名 |
| --- | --- |
| 手机 | Quiddre mode OS |
| 平板 | Quiddre Pad OS |
| 电视 | Quiddre TV OS |
| 手表 | Quiddre Watch OS |
| 适老手机 | Quiddre Old OS |
| 电脑（本仓库） | **Quiddre VEK OS** |

## 本次落地改动

根文件系统（squashfs）内：

- /etc/os-release：PRETTY_NAME="Quiddre VEK OS 0.1 (Origin)"，NAME="Quiddre VEK OS"
- /etc/issue：Quiddre VEK OS 0.1 (Origin)
- /etc/motd：字标 + Quiddre VEK OS 0.1 · Origin
- /etc/lsb-release：DISTRIB_DESCRIPTION 已改
- /etc/hostname 与 /etc/hosts：quiddre-pc-os → quiddre-vek
- /etc/live/config.conf：LIVE_HOSTNAME=quiddre-vek
- /usr/local/bin/{qinfo,quiddre}：版本行改 VEK
- /etc/profile.d/quiddre.sh、/home/quiddre/.bashrc 注释改 VEK

引导层：

- /boot/grub/grub.cfg 与 x86_64-efi/grub.cfg：Live / Safe mode 菜单项改 Quiddre VEK OS 0.1
- /isolinux/live.cfg、menu.cfg：同上
- /.disk/info：Quiddre VEK OS 0.1 (Origin) - Release amd64

## 产物

- 根文件系统：filesystem-0.2.v7.squashfs，414,695,424 字节，zstd-19 / 128K 块，sha256 63ab114db275edf5879e3bde5b3ed95a19c7418a467f6023ef9e1f1e99412e9a
- 镜像：QuiddreVEK-OS-0.2.v7.iso，1,150,156,800 字节，sha256 6b5ec4e51619e055909745b1569843c505c2c157df1ffa5c90142b85d96bb85c
- 打包方式：unsquashfs 解开 v6 → 改标识 → mksquashfs → xorriso 以 std.iso 为底替换 /live/filesystem.squashfs 与引导菜单后 replay 引导记录

## 待定

版本号口径三处不一致：镜像内为 0.1 (Origin)、ISO 文件名 0.2、旧 brand 源文件曾写 1.0 (Orbit CLI)。本次统一把系统内标识定为 0.1 (Origin)，文件名继续 0.2.v7；如需整体升到 0.2，待用户定调后一次性改。

© 2026 Quiddre (LZM). All Rights Reserved. 30 年不闭源
